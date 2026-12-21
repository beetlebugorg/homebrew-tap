#!/bin/sh
# Checks a release of ztk or ztcl before the tap uses it.
#
#   scripts/verify-release.sh DIR FILE...
#
# DIR has SHA256SUMS, SHA256SUMS.sig, and each FILE of the release. The
# signature (Ed25519, 128 hex digits) of the bytes of SHA256SUMS must check
# against the public key of the owner in keys/release.pub (64 hex digits,
# the key of src/bundle/runtime-key.txt in ztk). The environment variable
# RELEASE_PUB names another key file, for the tests. Then the SHA-256 of
# each FILE must be the one in SHA256SUMS. Any mismatch prints a message
# and exits with 1.
set -eu

fail() { echo "verify-release: $*" >&2; exit 1; }

[ $# -ge 2 ] || { echo "usage: verify-release.sh DIR FILE..." >&2; exit 2; }
dir=$1; shift
here=$(cd "$(dirname "$0")" && pwd)
pub=${RELEASE_PUB:-$here/../keys/release.pub}
[ -f "$dir/SHA256SUMS" ] || fail "no SHA256SUMS in $dir"
[ -f "$dir/SHA256SUMS.sig" ] || fail "no SHA256SUMS.sig: the release is not signed"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

pubhex=$(tr -d ' \t\r\n' < "$pub")
sighex=$(tr -d ' \t\r\n' < "$dir/SHA256SUMS.sig")
case $pubhex in *[!0-9a-fA-F]*) fail "the public key is not hex" ;; esac
case $sighex in *[!0-9a-fA-F]*) fail "SHA256SUMS.sig is not hex" ;; esac
[ ${#pubhex} -eq 64 ] || fail "the public key is not 64 hex digits"
[ ${#sighex} -eq 128 ] || fail "SHA256SUMS.sig is not 128 hex digits"

# The raw key in the DER form of a public key (RFC 8410), as a PEM.
printf '302a300506032b6570032100%s' "$pubhex" | xxd -r -p > "$work/pub.der"
openssl pkey -pubin -inform DER -in "$work/pub.der" -out "$work/pub.pem" 2> /dev/null || fail "the public key is not an Ed25519 key"
printf '%s' "$sighex" | xxd -r -p > "$work/sig.bin"
openssl pkeyutl -verify -pubin -inkey "$work/pub.pem" -rawin -in "$dir/SHA256SUMS" -sigfile "$work/sig.bin" > /dev/null 2>&1 ||
    fail "SHA256SUMS.sig is not a signature of SHA256SUMS by the key of the owner"

sha() {
    if command -v sha256sum > /dev/null; then sha256sum "$1" | cut -d' ' -f1; else shasum -a 256 "$1" | cut -d' ' -f1; fi
}
for f in "$@"; do
    [ -f "$dir/$f" ] || fail "$f is not in $dir"
    want=$(sed -n "s/^\([0-9a-f]\{64\}\)  *\*\{0,1\}$f\$/\1/p" "$dir/SHA256SUMS" | head -n 1)
    [ -n "$want" ] || fail "$f is not in SHA256SUMS"
    [ "$(sha "$dir/$f")" = "$want" ] || fail "$f does not match SHA256SUMS"
done
echo "verify-release: signature ok, $# files match SHA256SUMS"
