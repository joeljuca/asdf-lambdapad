**IMPORTANT: This project has moved to the Lambdapad org: [github.com/lambdapad/asdf-lambdapad](https://github.com/lambdapad/asdf-lambdapad).**

This repo will be archived and made read-only.

---

# [asdf-lambdapad](https://github.com/joeljuca/asdf-lambdapad)

[![Build](https://github.com/joeljuca/asdf-lambdapad/actions/workflows/checks.yml/badge.svg)](https://github.com/joeljuca/asdf-lambdapad/actions/workflows/checks.yml)
[![Author](https://img.shields.io/badge/joeljuca.com-white?logo=google-chrome)](https://joeljuca.com)

[asdf](https://asdf-vm.com) plugin for [Lambdapad](https://lambdapad.com).

# Contents

- [Dependencies](#dependencies)
- [Install](#install)
- [Contributing](#contributing)
- [License](#license)

# Dependencies

- `bash`, `curl`, `git`, `tar`, and [POSIX utilities](https://pubs.opengroup.org/onlinepubs/9699919799/idx/utilities.html).
- Erlang/OTP and Elixir (e.g. via [asdf-erlang](https://github.com/asdf-vm/asdf-erlang) and [asdf-elixir](https://github.com/asdf-vm/asdf-elixir)) — versions are built from source on install, and `lpad` runs on `escript` from Erlang/OTP.

> Versions before 0.4.0 are hidden from `list all`: they depend on a repository that no longer exists and can never build. 0.4.0–0.8.0 are available but require Erlang/OTP ≤ 25; 0.9.0 and newer build with current releases.

# Install

Plugin:

```shell
asdf plugin add lambdapad
# or
asdf plugin add lambdapad https://github.com/joeljuca/asdf-lambdapad.git
```

Lambdapad:

```shell
# Show all installable versions
asdf list all lambdapad

# Install latest version
asdf install lambdapad latest

# Set a version globally (on your ~/.tool-versions file)
asdf set -u lambdapad latest

# Now lambdapad commands are available
lpad --version
```

Check [asdf-vm.com](https://asdf-vm.com/) for more instructions on how to install & manage versions.

# Contributing

Contributions of any kind welcome! See the [contributing guide](CONTRIBUTING.md).

[Thanks goes to these contributors](https://github.com/joeljuca/asdf-lambdapad/graphs/contributors)!

# License

See [LICENSE](LICENSE) © [Joel Jucá](https://github.com/joeljuca/)
