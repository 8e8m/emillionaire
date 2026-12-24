# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

EGIT_REPO_URI="https://github.com/agvxov/bsleep.git"
inherit git-r3 savedconfig

DESCRIPTION="Banner SLEEP; resettable TUI dead-man's-switch."
HOMEPAGE="https://github.com/agvxov/bsleep"

LICENSE="BSD-2"
SLOT="0"
KEYWORDS="amd64 x86"

BDEPEND="
    dev-build/make
    sys-libs/ncurses
"

RDEPEND="
    sys-libs/ncurses
"

src_configure() {
    default

	restore_config const/config.h
}

src_install() {
	dobin bsleep

    save_config const/config.h
}
