# Copyright 2026 c0decave
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop xdg

DESCRIPTION="Your files as a 3D city you fly through, Matrix style, with real file access"
HOMEPAGE="https://github.com/c0decave/axross-files-matrix"
SRC_URI="https://github.com/c0decave/axross-files-matrix/releases/download/v${PV}/axross-files-matrix-${PV}-linux-x86_64.tar.gz"
S="${WORKDIR}/axross-files-matrix-${PV}-linux-x86_64"

LICENSE="Apache-2.0 MIT"
SLOT="0"
KEYWORDS="-* ~amd64"
RESTRICT="mirror strip"

RDEPEND="
	dev-libs/wayland
	media-libs/fontconfig
	media-libs/libglvnd
	media-libs/vulkan-loader
	x11-libs/libX11
	x11-libs/libXcursor
	x11-libs/libXi
	x11-libs/libxkbcommon[X]
"

QA_PREBUILT="opt/axross-files-matrix/axross-files-matrix"

src_install() {
	exeinto /opt/axross-files-matrix
	doexe axross-files-matrix
	dosym -r /opt/axross-files-matrix/axross-files-matrix /usr/bin/axross-files-matrix
	# Portage updates the program: the release's own update check stays off
	insinto /etc/axross-files-matrix
	newins - no-update-check </dev/null
	newicon -s scalable axross-files-matrix.svg axross-files-matrix.svg
	domenu axross-files-matrix.desktop
	dodoc README.md NOTICE README-full.md THIRD_PARTY_LICENSES.md
}
