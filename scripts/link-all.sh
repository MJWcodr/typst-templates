#!/usr/bin/env sh
# Link every package in this repo into the local Typst package store with utpm.
#
#   ./scripts/link-all.sh
#
# Only directories with a typst.toml manifest are linked, so empty template
# directories are skipped.
#
# utpm 0.3.0 cannot overwrite an existing link: `prj link --force` fails with a
# bare IO error and a plain re-link fails when the link already exists. Each
# package is therefore unlinked first, which also clears out old versions after
# a `utpm prj bump`.

set -eu

root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)

for pkg in "$root"/*/; do
  [ -f "$pkg/typst.toml" ] || continue
  echo "==> linking $(basename "$pkg")"
  (
    cd "$pkg"
    package=$(utpm prj metadata -f name)
    utpm pkg unlink -y "@local/$package" >/dev/null 2>&1 || true
    utpm prj link --no-copy
  )
done
