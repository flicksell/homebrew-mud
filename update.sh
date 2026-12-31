#!/usr/bin/env bash
# Writes the newest published release of mud into Formula/mud.rb: its version, and the SHA-256 of
# each archive from the .sha256 file next to it. Changes nothing when the formula has that release
# or a newer one. Needs gh, and a token for it in GH_TOKEN.
set -euo pipefail

formula=Formula/mud.rb
repository=flicksell/mudskipper

# GitHub's own releases/latest leaves pre-releases out, so mud's repository names its newest release.
tag=$(gh api -H "Accept: application/vnd.github.raw" "repos/$repository/contents/.github/release/newest.txt")
[[ $tag =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "the newest release has the tag '$tag', which is no version"; exit 1; }
release=$(gh api "repos/$repository/releases/tags/$tag")
new=${tag#v}
old=$(sed -n 's|^  url ".*/releases/download/v\([^/]*\)/.*|\1|p' "$formula")
[ -n "$old" ] || { echo "no version found in $formula"; exit 1; }
if [ "$(printf '%s\n' "$old" "$new" | sort -V | tail -n 1)" = "$old" ]; then
  echo "the formula has $old, the newest release is $new: nothing to do"
  exit 0
fi

sed -i.old "s|/releases/download/v[^/]*/|/releases/download/$tag/|" "$formula"
for archive in $(sed -n 's|^ *url ".*/\([^/]*\)"$|\1|p' "$formula"); do
  sha=$(curl -fsSL --retry 3 "https://github.com/$repository/releases/download/$tag/$archive.sha256" | cut -d' ' -f1)
  [[ $sha =~ ^[0-9a-f]{64}$ ]] || { echo "$archive.sha256 holds no SHA-256"; exit 1; }
  # What GitHub computed when the archive was uploaded.
  digest=$(jq -r --arg name "$archive" '.assets[] | select(.name == $name) | .digest' <<< "$release")
  [ "$digest" = "sha256:$sha" ] || { echo "$archive.sha256 says $sha, but the archive has $digest"; exit 1; }
  sed -i.old "\|/$archive\"\$|{n;s/\"[0-9a-f]*\"/\"$sha\"/;}" "$formula"
  echo "$archive $sha"
done
rm "$formula.old"
echo "updated $old to $new"
