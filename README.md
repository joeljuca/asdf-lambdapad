<div align="center">

# asdf-lambdapad [![Build](https://github.com/joeljuca/asdf-lambdapad/actions/workflows/build.yml/badge.svg)](https://github.com/joeljuca/asdf-lambdapad/actions/workflows/build.yml) [![Lint](https://github.com/joeljuca/asdf-lambdapad/actions/workflows/lint.yml/badge.svg)](https://github.com/joeljuca/asdf-lambdapad/actions/workflows/lint.yml)

[lambdapad](https://lambdapad.com) plugin for the [asdf version manager](https://asdf-vm.com).

</div>

# Contents

- [Dependencies](#dependencies)
- [Install](#install)
- [Contributing](#contributing)
- [License](#license)

# Dependencies

**TODO: adapt this section**

- `bash`, `curl`, `tar`, and [POSIX utilities](https://pubs.opengroup.org/onlinepubs/9699919799/idx/utilities.html).
- `SOME_ENV_VAR`: set this environment variable in your shell config to load the correct version of tool x.

# Install

Plugin:

```shell
asdf plugin add lambdapad
# or
asdf plugin add lambdapad https://github.com/joeljuca/asdf-lambdapad.git
```

lambdapad:

```shell
# Show all installable versions
asdf list-all lambdapad

# Install specific version
asdf install lambdapad latest

# Set a version globally (on your ~/.tool-versions file)
asdf global lambdapad latest

# Now lambdapad commands are available
lpad --version
```

Check [asdf](https://github.com/asdf-vm/asdf) readme for more instructions on how to
install & manage versions.

# Contributing

Contributions of any kind welcome! See the [contributing guide](contributing.md).

[Thanks goes to these contributors](https://github.com/joeljuca/asdf-lambdapad/graphs/contributors)!

# License

See [LICENSE](LICENSE) © [Joel Jucá](https://github.com/joeljuca/)
