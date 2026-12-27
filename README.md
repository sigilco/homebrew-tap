# sigilco/homebrew-tap

Homebrew tap for [sigilco](https://github.com/sigilco) tools.

```bash
brew tap sigilco/tap
brew install pyscriptc
```

## Updating pyscriptc

After the pyscriptc GitHub release assets are published, update the formula with:

```bash
scripts/bump-pyscriptc 0.13.2
```

The script reads the release's `sha256sums.txt`, rewrites the four macOS and Linux binary URLs, and refuses to update when any asset checksum is missing.
