# Homebrew tap for lsdx and portdx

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

The formula builds from source with Go. It installs the `portdx` binary,
`portdx.1` man page, README, and uses the MIT license.

## Maintainer workflow

After tagging a release in `devinatencio/portdx`, update
`Formula/portdx.rb`:

1. Build the source release asset from the portdx checkout:

   ```sh
   cd ../portdx
   ./scripts/package-homebrew-source.sh
   ```

   The release asset is written to `dist/portdx-<version>-source.tar.gz`.
   Upload that exact file to the GitHub release for the tag.

3. Bump `url` and `sha256` in `Formula/portdx.rb`.

4. Test with:

   ```sh
   brew install --build-from-source devinatencio/tap/portdx
   brew test devinatencio/tap/portdx
   ```

5. Commit and push this tap.

The same workflow applies to `lsdx`; update `Formula/lsdx.rb` and its release
asset or archive URL.
