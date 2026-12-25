#!/usr/bin/env bash
# Usage: archive.sh <version> <mozilla-release revision>
# Publishes Mozilla's unbranded builds of that revision as a release of this repo.
set -euo pipefail
version=$1 rev=$2 tag="rev-$2"

if gh release view "$tag" >/dev/null 2>&1; then
  echo "$tag is already archived"
  exit 0
fi

dir=$(mktemp -d)
for platform in linux64:tar.xz macosx64:dmg; do
  os=${platform%%:*} ext=${platform#*:}
  base="https://firefox-ci-tc.services.mozilla.com/api/index/v1/task/gecko.v2.mozilla-release.revision.$rev.firefox.$os-add-on-devel/artifacts/public"
  file="firefox-$os.$ext"
  curl -sSfL --retry 5 -o "$dir/$file" "$base/build/target.$ext"
  sha=$(curl -sSfL --retry 5 "$base/chain-of-trust.json" | jq -er --arg a "public/build/target.$ext" '.artifacts[$a].sha256')
  (cd "$dir" && echo "$sha  $file" | tee -a SHA256SUMS | sha256sum -c -)
done

gh release create "$tag" "$dir"/firefox-* "$dir/SHA256SUMS" --title "Firefox $version" \
  --notes "Unbranded Firefox $version, built by Mozilla from [mozilla-release@${rev:0:12}](https://hg.mozilla.org/releases/mozilla-release/rev/$rev)."
