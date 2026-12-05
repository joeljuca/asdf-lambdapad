# Contributing

Testing Locally:

```shell
asdf plugin test <plugin-name> <plugin-url> [--asdf-tool-version <version>] [--asdf-plugin-gitref <git-ref>] [test-command*]

asdf plugin test lambdapad https://github.com/joeljuca/asdf-lambdapad.git --asdf-tool-version latest
```

> Note: asdf 0.20 validates the plugin's structure and that installation succeeds, but does not execute the optional test command. When `--asdf-tool-version` is omitted, it installs the first version from `list-all` (0.4.0 for Lambdapad, which requires Erlang/OTP ≤ 25) — pass `latest` or an exact version.

Tests are automatically run in GitHub Actions on push and PR.
