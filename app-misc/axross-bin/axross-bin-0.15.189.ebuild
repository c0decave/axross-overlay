# Copyright 2026 c0decave
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop optfeature xdg

DESCRIPTION="A multi-protocol file manager with a scripting surface and MCP server"
HOMEPAGE="https://github.com/c0decave/axross"
# the release's single-file Linux build (Python and Qt inside; glibc >= 2.36)
SRC_URI="https://github.com/c0decave/axross/releases/download/v${PV}/axross-full-glibc2.36 -> ${P}-linux-x86_64"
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

QA_PREBUILT="opt/axross/axross"

src_unpack() {
	cp "${DISTDIR}/${P}-linux-x86_64" "${S}/axross" || die
}

src_install() {
	exeinto /opt/axross
	doexe axross
	# Portage updates the program: its own update check stays off
	newbin - axross <<-EOT
		#!/bin/sh
		AXROSS_NO_UPDATE_CHECK=1 exec /opt/axross/axross "\$@"
	EOT
	newicon -s scalable "${FILESDIR}"/io.github.c0decave.axross.svg io.github.c0decave.axross.svg
	domenu "${FILESDIR}"/io.github.c0decave.axross.desktop
	insinto /usr/share/metainfo
	doins "${FILESDIR}"/io.github.c0decave.axross.metainfo.xml
}

pkg_postinst() {
	xdg_pkg_postinst
	optfeature "SSH keys and the ssh agent" net-misc/openssh
	optfeature "rsync transfers" net-misc/rsync
	optfeature "stored passwords (keyring)" gnome-base/gnome-keyring kde-frameworks/kwallet app-admin/keepassxc
	optfeature "Android phones over ADB" dev-util/android-tools
}
