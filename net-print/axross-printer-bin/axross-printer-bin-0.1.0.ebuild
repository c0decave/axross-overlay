# Copyright 2026 c0decave
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop optfeature xdg

DESCRIPTION="Print directly to network and USB printers (not yet tested on a real printer)"
HOMEPAGE="https://github.com/c0decave/axross-printer"
SRC_URI="https://github.com/c0decave/axross-printer/releases/download/v${PV}/axross-printer-${PV}-linux-x86_64.tar.gz"
S="${WORKDIR}/axross-printer-${PV}-linux-x86_64"

LICENSE="Apache-2.0 MIT BSD ISC Unicode-3.0 CDLA-Permissive-2.0 OFL-1.1 UbuntuFontLicense-1.0"
SLOT="0"
KEYWORDS="-* ~amd64"
RESTRICT="mirror strip"

# the window system and OpenGL libraries are loaded at run time (dlopen)
RDEPEND="
	>=sys-libs/glibc-2.34
	dev-libs/wayland
	media-libs/libglvnd
	x11-libs/libX11
	x11-libs/libXcursor
	x11-libs/libXi
	x11-libs/libXrender
	x11-libs/libxcb
	x11-libs/libxkbcommon[X]
"

QA_PREBUILT="opt/axross-printer/*"

src_install() {
	exeinto /opt/axross-printer
	doexe axross-printer axross-printer-gui
	dosym -r /opt/axross-printer/axross-printer /usr/bin/axross-printer
	dosym -r /opt/axross-printer/axross-printer-gui /usr/bin/axross-printer-gui
	# Portage updates the program: the release's own update check stays off
	insinto /etc/axross-printer
	newins - no-update-check </dev/null
	newicon -s scalable io.github.c0decave.axross-printer.svg io.github.c0decave.axross-printer.svg
	domenu io.github.c0decave.axross-printer.desktop
	insinto /usr/share/metainfo
	doins io.github.c0decave.axross-printer.metainfo.xml
	doman axross-printer.1 axross-printer-gui.1
	dodoc README.md THIRD_PARTY_LICENSES.md NOTICE LICENSE-FONTS.txt
}

pkg_postinst() {
	xdg_pkg_postinst
	optfeature "opening a file from the file browser" x11-misc/xdg-utils
}
