#!/usr/bin/env bash

set -euo pipefail

GH_REPO="https://github.com/lambdapad/lambdapad"
TOOL_NAME="lambdapad"
TOOL_TEST="lpad --version"

fail() {
	echo -e "asdf-$TOOL_NAME: $*"
	exit 1
}

curl_opts=(-fsSL)

sort_versions() {
	sed 'h; s/[+-]/./g; s/.p\([[:digit:]]\)/.z\1/; s/$/.z/; G; s/\n/ /' |
		LC_ALL=C sort -t. -k 1,1 -k 2,2n -k 3,3n -k 4,4n -k 5,5n | awk '{print $2}'
}

list_github_tags() {
	# tags are plain (0.13.0, no v prefix); stripping it would break the download URL below
	git ls-remote --tags --refs "$GH_REPO" |
		grep -o 'refs/tags/.*' | cut -d/ -f3-
}

list_all_versions() {
	# Skip dead releases: every version before 0.4.0 depends on the
	# github.com/manuel-rubio/earmark repository, which no longer exists, so
	# they can never build. 0.4.0–0.8.0 stay listed — they still build with
	# Erlang/OTP ≤ 25.
	list_github_tags | grep -Ev '^0\.[0-3]\.'
}

download_release() {
	local version="$1"
	local filename="$2"

	local url="$GH_REPO/archive/refs/tags/${version}.tar.gz"

	echo "* Downloading $TOOL_NAME release $version..."
	curl "${curl_opts[@]}" -o "$filename" -C - "$url" ||
		fail "Could not download $url"
}

install_version() {
	local install_type="$1"
	local version="$2"
	local install_path="${3%/bin}"

	if [ "$install_type" != "version" ]; then
		fail "asdf-$TOOL_NAME supports release installs only"
	fi

	(
		command -v mix >/dev/null 2>&1 ||
			fail "Elixir is required to build $TOOL_NAME $version. Install Erlang/OTP and Elixir (e.g. via asdf) first."

		cd "$ASDF_DOWNLOAD_PATH"

		# fresh Elixir installs don't ship Hex
		mix hex.info >/dev/null 2>&1 || mix local.hex --force

		# prod matches lambdapad's release builds; verified for 0.9.0–0.13.0
		MIX_ENV=prod mix deps.get
		MIX_ENV=prod mix escript.build

		local tool_cmd
		tool_cmd="$(echo "$TOOL_TEST" | cut -d' ' -f1)"
		mkdir -p "$install_path/bin"
		cp "$tool_cmd" "$install_path/bin/$tool_cmd"

		test -x "$install_path/bin/$tool_cmd" ||
			fail "Expected $install_path/bin/$tool_cmd to be executable."

		echo "$TOOL_NAME $version installation was successful!"
	) || (
		rm -rf "$install_path"
		fail "An error occurred while installing $TOOL_NAME $version."
	)
}
