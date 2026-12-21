#!/bin/sh
# Decompress the GDS files that were gzip-compressed to stay under GitHub's 100 MB file limit,
# then check them against the SHA-256 of the original files.
set -e
cd "$(dirname "$0")"
while read -r sum path; do
  if [ ! -f "$path" ] && [ -f "$path.gz" ]; then
    echo "gunzip $path.gz"
    gunzip -k "$path.gz"
  fi
done < COMPRESSED_FILES.sha256
sha256sum -c COMPRESSED_FILES.sha256
