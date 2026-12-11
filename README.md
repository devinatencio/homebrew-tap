# Homebrew tap for lsdx, portdx and histdx

## histdx

Install [histdx](https://github.com/devinatencio/histdx) on macOS:

```sh
brew install devinatencio/tap/histdx
```

Upgrade:

```sh
brew update
brew upgrade histdx
```

Or build the latest `main`:

```sh
brew install --HEAD devinatencio/tap/histdx
```

## lsdx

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

## portdx

Install [portdx](https://github.com/devinatencio/portdx):

```sh
brew install devinatencio/tap/portdx
```

Upgrade:

```sh
brew update
brew upgrade portdx
```

Or build the latest `main`:

```sh
brew install --HEAD devinatencio/tap/portdx
```

The formula builds from source with Go. It installs the `histdx` binary,
`histdx.1` man page, README and docs, and uses the MIT license.

## Maintainer workflow

After tagging a release in `devinatencio/portdx`, update
`Formula/portdx.rb`:

1. Bump `url` to the new tag.
2. Run:

   ```sh
   brew fetch --force --build-from-source devinatencio/tap/portdx
   ```

3. Replace `sha256` with the checksum reported by `brew fetch`.
4. Test with:

   ```sh
   brew install --build-from-source devinatencio/tap/portdx
   brew test devinatencio/tap/portdx
   ```

5. Commit and push this tap.

The same workflow applies to `lsdx` and `histdx`. For `histdx`, the `url`
points at the source tarball attached to the GitHub release
(`releases/download/vX.Y.Z/histdx-X.Y.Z.tar`) rather than the tag archive;
the release workflow uploads that exact file and prints its `sha256`.
