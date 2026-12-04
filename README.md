# Homebrew tap for lsdx

Install [lsdx](https://github.com/devinatencio/lsdx) on macOS:

```sh
brew install devinatencio/tap/lsdx
```

Upgrade:

```sh
brew update
brew upgrade lsdx
```

Or build the latest `main`:

```sh
brew install --HEAD devinatencio/tap/lsdx
```

The formula builds from source with Go, so no prebuilt binary, code signing,
or notarization is involved. Homebrew installs the man page and bash, zsh and
fish completions alongside the `lsdx` binary.

## Maintainer workflow

After tagging a release in `devinatencio/lsdx`, update `Formula/lsdx.rb`:

1. Bump `url` to the new tag or release asset.
2. Run `brew fetch --force --build-from-source devinatencio/tap/lsdx` and
   replace `sha256` with the reported checksum.
3. Test with `brew install --build-from-source devinatencio/tap/lsdx` and
   `brew test devinatencio/tap/lsdx`.
4. Commit and push this tap.
