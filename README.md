# Flecha Homebrew tap

This is the official Homebrew tap for the [Flecha programming language](https://flecha-lang.org/).
The package installs the Flecha compiler, Longbow build tool, language server,
runtime, and standard library from the qualified Flecha release bundles.

## Install

```sh
brew install flecha-lang/tap/flecha
```

The following commands are installed:

- `flecha`
- `longbow`
- `flecha-lsp`

Verify the installation with:

```sh
flecha --version
longbow --version
command -v flecha-lsp
```

## Upgrade

```sh
brew update
brew upgrade flecha-lang/tap/flecha
```

Release notes and alternative installation methods are available at
[flecha-lang.org](https://flecha-lang.org/releases/).

## License

Flecha is distributed under the [MIT license](https://github.com/segfaultcafe/flecha/blob/master/LICENSE).
