#!/bin/sh
# Writes Formula/REPO.rb for a release of ztk or ztcl into this tap, from
# templates/REPO.rb.in. It replaces the job "Homebrew tap" of the release
# workflows. Run scripts/verify-release.sh on the files first.
#
#   scripts/write-formula.sh REPO VERSION DIR
#
# REPO is ztk or ztcl. VERSION is the tag with no v (1.0.0-beta.26). DIR has
# the archives REPO-VERSION-TARGET.tar.gz of the release for aarch64-macos,
# x86_64-macos, aarch64-linux-musl, and x86_64-linux-musl.
set -eu

repo=${1:?usage: write-formula.sh REPO VERSION DIR}
version=${2:?usage: write-formula.sh REPO VERSION DIR}
dist=${3:?usage: write-formula.sh REPO VERSION DIR}
case $repo in ztk | ztcl) ;; *) echo "write-formula: REPO is ztk or ztcl" >&2; exit 2 ;; esac
here=$(cd "$(dirname "$0")/.." && pwd)
releases="https://github.com/beetlebugorg/$repo/releases/download/v$version"

sha() {
    f=$dist/$repo-$version-$1.tar.gz
    if command -v sha256sum > /dev/null; then sha256sum "$f" | cut -d' ' -f1; else shasum -a 256 "$f" | cut -d' ' -f1; fi
}

mkdir -p "$here/Formula"
sed -e "s|@VERSION@|$version|g" \
    -e "s|@RELEASES@|$releases|g" \
    -e "s|@SHA_AARCH64_MACOS@|$(sha aarch64-macos)|" \
    -e "s|@SHA_X86_64_MACOS@|$(sha x86_64-macos)|" \
    -e "s|@SHA_AARCH64_LINUX@|$(sha aarch64-linux-musl)|" \
    -e "s|@SHA_X86_64_LINUX@|$(sha x86_64-linux-musl)|" \
    "$here/templates/$repo.rb.in" > "$here/Formula/$repo.rb"
