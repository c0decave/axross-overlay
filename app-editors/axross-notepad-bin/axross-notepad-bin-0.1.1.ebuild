# Copyright 2026 c0decave
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop xdg

DESCRIPTION="Text editor with tabs, syntax highlighting and huge files"
HOMEPAGE="https://github.com/c0decave/axross-notepad"
SRC_URI="https://github.com/c0decave/axross-notepad/releases/download/v${PV}/axross-notepad-${PV}-linux-x86_64.tar.gz"
S="${WORKDIR}/axross-notepad-${PV}-linux-x86_64"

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

QA_PREBUILT="opt/axross-notepad/*"

src_install() {
	exeinto /opt/axross-notepad
	doexe axross-notepad
	dosym -r /opt/axross-notepad/axross-notepad /usr/bin/axross-notepad
	# Portage updates the program: the release's own update check stays off
	insinto /etc/axross-notepad
	newins - no-update-check </dev/null
	newicon -s scalable io.github.c0decave.axross-notepad.svg io.github.c0decave.axross-notepad.svg
	domenu io.github.c0decave.axross-notepad.desktop
	insinto /usr/share/metainfo
	doins io.github.c0decave.axross-notepad.metainfo.xml
	doman axross-notepad.1
	dodoc README.md THIRD_PARTY_LICENSES.md
}
