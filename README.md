# axross-overlay

Gentoo ebuild repository for the axross tools (amd64): binary packages of the official GitHub releases.
This is a separate overlay, not part of ::gentoo or GURU, and it is not listed in repositories.xml.

```sh
eselect repository add axross-overlay git https://github.com/c0decave/axross-overlay.git
emaint sync -r axross-overlay
echo '*/*::axross-overlay ~amd64' >> /etc/portage/package.accept_keywords/axross
emerge -av app-misc/axross-bin            # or app-text/axross-markdown-bin, media-sound/axross-amp-bin,
                                          #    app-misc/axross-files-matrix-bin, dev-util/axross-android-buddy-bin,
                                          #    app-editors/axross-notepad-bin, net-print/axross-printer-bin
```

| Package | Version | Release file |
|---|---|---|
| app-misc/axross-bin | 0.15.191 | `axross-full-glibc2.36` (single file, glibc >= 2.36) |
| app-text/axross-markdown-bin | 0.17.5 | `axross-markdown-0.17.5-linux-x86_64` |
| media-sound/axross-amp-bin | 0.18.0 (and 0.17.5, 0.17.4) | `axross-amp-0.18.0-linux-x86_64.tar.gz` |
| app-misc/axross-files-matrix-bin | 0.2.3 (and 0.2.2, 0.2.1) | `axross-files-matrix-0.2.3-linux-x86_64.tar.gz` |
| dev-util/axross-android-buddy-bin | 0.3.0 (and 0.2.2) | `axross-android-buddy-0.3.0-linux-x86_64.tar.gz` |
| app-editors/axross-notepad-bin | 0.1.1 (and 0.1.0) | `axross-notepad-0.1.1-linux-x86_64.tar.gz` |
| net-print/axross-printer-bin | 0.1.1 (and 0.1.0; not yet tested on a real printer) | `axross-printer-0.1.1-linux-x86_64.tar.gz` |

The Manifest hashes were made from files checked against each release's Ed25519-signed `SHA256SUMS`. The programs'
own update checks are off in the installed commands (from amp 0.17.5, files-matrix 0.2.2, buddy 0.3.0, notepad and printer 0.1.0
on through the marker `/etc/<program>/no-update-check`): Portage updates them. Each package keeps the previous version beside the current one.

Checks: `tools/dry-install.sh <ebuild> <distdir>` (paths in the ebuilds, without Portage); on Gentoo
`pkgcheck scan` and `ebuild <ebuild> manifest clean install`.
