#!/bin/bash
# Dry run of an ebuild's src_unpack/src_install without Portage: the install helpers are stubs that only check
# that every file they are given exists. Catches wrong paths and names in the ebuilds; not a replacement for
# `ebuild ... install` / pkgcheck on a Gentoo system.
#   tools/dry-install.sh EBUILD DISTDIR
set -eu
EB="$(realpath "$1")"; export DISTDIR="$(realpath "$2")"
PN_PV="$(basename "$EB" .ebuild)"; export PV="${PN_PV##*-}"; export PN="${PN_PV%-*}"; export P="$PN_PV"
export FILESDIR="$(dirname "$EB")/files"
WORKDIR="$(mktemp -d)"; export WORKDIR; trap 'rm -rf "$WORKDIR"' EXIT
fail() { echo "dry-install: FAIL $P: $*" >&2; exit 1; }
need() { for f in "$@"; do case "$f" in -*) ;; *) [ -e "$f" ] || fail "missing $f (in $PWD)";; esac; done; }
inherit() { :; }; die() { fail "die: $*"; }
exeinto() { :; }; insinto() { :; }; dosym() { :; }; optfeature() { :; }; xdg_pkg_postinst() { :; }
doexe() { need "$@"; }; doins() { need "$@"; }; doman() { need "$@"; }; optfeature() { :; }; dodoc() { need "$@"; }; domenu() { need "$@"; }
newbin() { [ "$1" = - ] && cat >/dev/null || need "$1"; }
newins() { [ "$1" = - ] && cat >/dev/null || need "$1"; }
newicon() { [ "$1" = -s ] && shift 2; need "$1"; }
# shellcheck disable=SC1090
source "$EB"
cd "$WORKDIR"
if declare -F src_unpack >/dev/null; then mkdir -p "$S"; src_unpack; else
  for u in $SRC_URI; do case "$u" in *.tar.gz) tar xzf "$DISTDIR/$(basename "$u")";; esac; done; fi
cd "$S"; src_install
echo "dry-install: ok $P"
