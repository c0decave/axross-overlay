# Copyright 2026 c0decave
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop xdg

DESCRIPTION="A Markdown viewer with an outline and themes - shown, never run"
HOMEPAGE="https://github.com/c0decave/axross-markdown"
# the release's single-file Linux build (Python and Qt inside; glibc >= 2.36)
SRC_URI="https://github.com/c0decave/axross-markdown/releases/download/v${PV}/axross-markdown-${PV}-linux-x86_64 -> ${P}-linux-x86_64"
S="${WORKDIR}"

LICENSE="Apache-2.0 GPL-3"
SLOT="0"
KEYWORDS="-* ~amd64"
RESTRICT="mirror strip"

RDEPEND="
	>=sys-libs/glibc-2.36
	dev-libs/glib:2
	media-libs/fontconfig
	media-libs/libglvnd
	media-libs/libpng
	sys-apps/dbus
	virtual/krb5
	x11-libs/libX11
	x11-libs/libxcb
	x11-libs/libxkbcommon[X]
	x11-libs/xcb-util-cursor
	x11-libs/xcb-util-image
	x11-libs/xcb-util-keysyms
	x11-libs/xcb-util-renderutil
	x11-libs/xcb-util-wm
"


QA_PREBUILT="opt/axross-markdown/axross-markdown"

src_unpack() {
	cp "${DISTDIR}/${P}-linux-x86_64" "${S}/axross-markdown" || die
}

src_install() {
	exeinto /opt/axross-markdown
	doexe axross-markdown
	# Portage updates the program: its own update check stays off
	newbin - axross-markdown <<-EOT
		#!/bin/sh
		AXROSS_MARKDOWN_NO_UPDATE_CHECK=1 exec /opt/axross-markdown/axross-markdown "\$@"
	EOT
	local s
	for s in 16 32 64 128 256; do
		newicon -s ${s} "${FILESDIR}"/io.github.c0decave.axross-markdown-${s}.png io.github.c0decave.axross-markdown.png
	done
	domenu "${FILESDIR}"/io.github.c0decave.axross-markdown.desktop
	insinto /usr/share/metainfo
	doins "${FILESDIR}"/io.github.c0decave.axross-markdown.metainfo.xml
}
