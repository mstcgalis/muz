#!/usr/bin/env bash
# Deploy a new muz release and update the Homebrew tap.
# Usage: ./deploy.sh <version>  (e.g. ./deploy.sh 1.0.0)

set -euo pipefail

TAP_DIR="$HOME/src/homebrew-tap"
FORMULA="$TAP_DIR/Formula/muz.rb"

if [[ -z "${1:-}" ]]; then
  echo "Usage: ./deploy.sh <version>"
  echo "  e.g. ./deploy.sh 1.0.0"
  exit 1
fi

VERSION="$1"
TAG="v$VERSION"

# update version in script
sed -i '' "s/^readonly VERSION=.*/readonly VERSION=\"$VERSION\"/" muz

# commit, tag, push
git add muz README.md LICENSE deploy.sh
git commit -m "Release $TAG"
git tag "$TAG"
git push && git push --tags

# create github release
gh release create "$TAG" --title "$TAG" --generate-notes

# get sha256 of the tarball
SHA=$(curl -sL "https://github.com/mstcgalis/muz/archive/refs/tags/$TAG.tar.gz" | shasum -a 256 | awk '{print $1}')

# update formula
sed -i '' "s|/tags/v[0-9]*\.[0-9]*\.[0-9]*\.tar\.gz|/tags/$TAG.tar.gz|" "$FORMULA"
sed -i '' "s/sha256 \".*\"/sha256 \"$SHA\"/" "$FORMULA"

# commit and push tap
cd "$TAP_DIR"
git add Formula/muz.rb
git commit -m "Bump muz to $TAG"
git push

# upgrade local install (pull tap directly to avoid cache race)
cd "$(brew --repository mstcgalis/tap)" && git pull
brew reinstall muz

echo ""
echo "Deployed muz $TAG"
muz --version
