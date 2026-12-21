#!/bin/sh
# Tests scripts/verify-release.sh and scripts/write-formula.sh with a key of
# the test: a good release, a signature of another key, a changed archive, a
# changed SHA256SUMS, and a release with no signature.
# Copyright (c) 2026 Jeremy Collins
# SPDX-License-Identifier: BSD-2-Clause
set -eu
cd "$(dirname "$0")/.."
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
fail=0
ok() { echo "ok $1"; }
bad() { echo "FAIL $1"; fail=1; }

# A key pair; the public key as 64 hex digits (the last 32 bytes of its DER form).
newkey() {
    openssl genpkey -algorithm ed25519 -out "$tmp/$1.pem"
    openssl pkey -in "$tmp/$1.pem" -pubout -outform DER | tail -c 32 | xxd -p -c 64 > "$tmp/$1.pub"
}
sign() { openssl pkeyutl -sign -rawin -inkey "$tmp/$1.pem" -in "$tmp/rel/SHA256SUMS" | xxd -p -c 128 > "$tmp/rel/SHA256SUMS.sig"; }
newkey owner; newkey other
export RELEASE_PUB=$tmp/owner.pub

v=1.0.0-test
mkrel() {
    rm -rf "$tmp/rel"; mkdir "$tmp/rel"
    for t in aarch64-macos x86_64-macos aarch64-linux-musl x86_64-linux-musl; do
        printf '%s %s\n' "$1" "$t" > "$tmp/rel/$1-$v-$t.tar.gz"
    done
    (cd "$tmp/rel" && { sha256sum -- ./* 2> /dev/null || shasum -a 256 -- ./*; } | sed 's|  ./|  |' > ../sums && mv ../sums SHA256SUMS)
}
files() { for t in aarch64-macos x86_64-macos aarch64-linux-musl x86_64-linux-musl; do printf '%s ' "$1-$v-$t.tar.gz"; done; }
check() { sh scripts/verify-release.sh "$tmp/rel" $(files ztk) > "$tmp/out" 2>&1; }

mkrel ztk; sign owner
check && ok "good release" || bad "good release: $(cat "$tmp/out")"
sign other
check && bad "a signature of another key passes" || ok "signature of another key stops"
sign owner; echo changed >> "$tmp/rel/ztk-$v-x86_64-macos.tar.gz"
check && bad "a changed archive passes" || { grep -q "does not match" "$tmp/out" && ok "changed archive stops"; } || bad "changed archive: $(cat "$tmp/out")"
mkrel ztk; sign owner; echo 0 >> "$tmp/rel/SHA256SUMS"
check && bad "a changed SHA256SUMS passes" || ok "changed SHA256SUMS stops"
mkrel ztk; sign owner; rm "$tmp/rel/SHA256SUMS.sig"
check && bad "no signature passes" || { grep -q "not signed" "$tmp/out" && ok "no signature stops"; } || bad "no signature: $(cat "$tmp/out")"

# The formula.
mkrel ztcl; sign owner
copy=$tmp/tap; mkdir -p "$copy"; cp -R scripts templates "$copy/"
sh "$copy/scripts/write-formula.sh" ztcl "$v" "$tmp/rel"
if grep -q "version \"$v\"" "$copy/Formula/ztcl.rb" && ! grep -q '@' "$copy/Formula/ztcl.rb" &&
    grep -q "$(sed -n "s/^\([0-9a-f]*\)  ztcl-$v-aarch64-macos.tar.gz\$/\1/p" "$tmp/rel/SHA256SUMS")" "$copy/Formula/ztcl.rb"; then ok "formula"; else bad "formula"; fi
exit $fail
