# sigilco/homebrew-tap

Homebrew tap for [sigilco](https://github.com/sigilco) tools.

```bash
brew tap sigilco/tap
brew trust sigilco/tap
brew install pyscriptc
```

Homebrew 7 requires the explicit `brew trust` step for third-party taps before it will load the formula.

The prebuilt Linux binaries require glibc 2.38 or newer (ubuntu-24.04 or newer). On older Linux hosts, install the PyPI wheel instead.

## Updating pyscriptc

After the pyscriptc GitHub release assets are published, update the formula with:

```bash
scripts/bump-pyscriptc 0.13.2
```

The script reads the release's `sha256sums.txt`, rewrites the four macOS and Linux binary URLs, and refuses to update when any asset checksum is missing.
