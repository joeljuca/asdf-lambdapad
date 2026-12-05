# Changelog

Based on [Keep a Changelog](https://keepachangelog.com).

<!--
Templates:

    ## [Unreleased]

    ### Added

    ### Changed

    ### Fixed

    ### Removed

    ## [X.Y.Z] - 1970-01-01

    ### Added

    ### Changed

    ### Fixed

    ### Removed
-->

## [Unreleased]

### Added

- Installs Lambdapad with asdf: `bin/list-all` reads [Lambdapad's Git tags](https://github.com/lambdapad/lambdapad/tags), `bin/download` fetches the source of a chosen tag, `bin/install` builds it, and `bin/latest-stable` resolves the newest version
- Builds the `lpad` escript from source with `MIX_ENV=prod mix deps.get` followed by `MIX_ENV=prod mix escript.build`, installing it into a per-version directory so multiple Lambdapad versions coexist on the same machine (the asdf shims pick the version from `.tool-versions`)
- Bootstrapped from the official [asdf plugin template](https://github.com/asdf-vm/asdf-plugin-template), keeping its `bin/*` scripts untouched and all customization in `lib/utils.bash`, in the same style as [asdf-chicken](https://github.com/joeljuca/asdf-chicken) and [asdf-gambit](https://github.com/joeljuca/asdf-gambit)
- README with installation instructions and a note on which Lambdapad versions build with which Erlang/OTP releases
- CONTRIBUTING with instructions for testing the plugin, an Apache-2.0 LICENSE, and a `Makefile` with `fmt` and `lint` targets (shellcheck + shfmt)
- `checks` CI workflow: lint plus a Build matrix on Ubuntu and macOS that installs the plugin from the checkout, then installs `latest` and `0.9.0` and checks `lpad --version`; runs on pushes, pull requests, and a weekly schedule, with Dependabot keeping the GitHub Actions pins up to date

### Fixed

- `list-all` no longer offers the pre-0.4.0 versions (0.2.0, 0.3.0, 0.3.1, 0.3.2), which can never build — their `earmark` dependency points to a GitHub repository that no longer exists. Versions 0.4.0 and up stay listed; 0.4.0–0.8.0 still need Erlang/OTP ≤ 25 to build, as the README documents
