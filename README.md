# Homebrew tap for mud

[`mud`](https://github.com/flicksell/mudskipper) is a build and package tool for C and C++. On macOS and Linux:

```sh
brew install flicksell/mud/mud
```

`brew upgrade mud` takes a newer version, and `brew uninstall mud` removes it.

The formula installs the program from the [releases](https://github.com/flicksell/mudskipper/releases) of `mud` and builds nothing. It follows them by itself: [`update.yml`](.github/workflows/update.yml) looks for a new release every six hours and writes its version and SHA-256 values into [`mud.rb`](Formula/mud.rb). [`install.yml`](.github/workflows/install.yml) then installs it as above on macOS and Linux, and builds and runs a new project with it.

Report a problem with `mud` or this formula in the [issues of `mud`](https://github.com/flicksell/mudskipper/issues).
