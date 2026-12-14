# Copyright 2026 c0decave
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop xdg

DESCRIPTION="Full control of an Android phone from the desktop over USB or Wi-Fi debugging"
HOMEPAGE="https://github.com/c0decave/axross-android-buddy"
SRC_URI="https://github.com/c0decave/axross-android-buddy/releases/download/v${PV}/axross-android-buddy-${PV}-linux-x86_64.tar.gz"
S="${WORKDIR}/axross-android-buddy-${PV}-linux-x86_64"

LICENSE="Apache-2.0 MIT"
SLOT="0"
KEYWORDS="-* ~amd64"
RESTRICT="mirror strip"

RDEPEND="
	dev-libs/wayland
	dev-util/android-tools
	media-libs/fontconfig
	media-libs/libglvnd
	x11-libs/libX11
	x11-libs/libXcursor
	x11-libs/libXi
	x11-libs/libxkbcommon[X]
"

QA_PREBUILT="opt/axross-android-buddy/axross-android-buddy"

src_install() {
	# the program finds the phone-side helpers (jar, APK) beside itself
	insinto /opt/axross-android-buddy
	doins ./*.jar ./*.apk
	exeinto /opt/axross-android-buddy
	doexe axross-android-buddy
	dosym -r /opt/axross-android-buddy/axross-android-buddy /usr/bin/axross-android-buddy
	# Portage updates the program: the release's own update check stays off
	insinto /etc/axross-android-buddy
	newins - no-update-check </dev/null
	newicon axross-android-buddy.png axross-android-buddy.png
	domenu axross-android-buddy.desktop
	dodoc README.md NOTICE CHANGELOG.md SECURITY.md COMPANION.txt THIRD_PARTY_LICENSES.md OPENH264-BINARY-LICENSE.txt
}
