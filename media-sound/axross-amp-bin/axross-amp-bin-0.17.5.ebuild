# Copyright 2026 c0decave
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop xdg

DESCRIPTION="Music player with gapless playback, equalizer, visualizations and internet radio"
HOMEPAGE="https://github.com/c0decave/axross-amp"
SRC_URI="https://github.com/c0decave/axross-amp/releases/download/v${PV}/axross-amp-${PV}-linux-x86_64.tar.gz"
S="${WORKDIR}/axross-amp-${PV}-linux-x86_64"

LICENSE="Apache-2.0 MIT MPL-2.0 Unicode-3.0 OFL-1.1 UbuntuFontLicense-1.0"
SLOT="0"
KEYWORDS="-* ~amd64"
RESTRICT="mirror strip"

RDEPEND="
	dev-libs/wayland
	media-libs/alsa-lib
	media-libs/fontconfig
	media-libs/libglvnd
	media-libs/vulkan-loader
	x11-libs/libX11
	x11-libs/libXcursor
	x11-libs/libXi
	x11-libs/libxkbcommon[X]
"

QA_PREBUILT="opt/axross-amp/axross-amp"

src_install() {
	exeinto /opt/axross-amp
	doexe axross-amp
	dosym -r /opt/axross-amp/axross-amp /usr/bin/axross-amp
	# Portage updates the program: the release's own update check stays off
	insinto /etc/axross-amp
	newins - no-update-check </dev/null
	newicon -s scalable axross-amp.svg axross-amp.svg
	domenu axross-amp.desktop
	dodoc README.md NOTICE THIRD_PARTY_LICENSES.md
}
