# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

EGIT_REPO_URI="https://github.com/agvxov/histui.git"
inherit git-r3

DESCRIPTION="Alternative shell history frontend."
HOMEPAGE="https://github.com/agvxov/histui"

LICENSE="BSD-2"
SLOT="0"
KEYWORDS="amd64 x86"

BDEPEND="
	dev-build/make
	dev-util/pkgconf
	sys-devel/bison
	sys-devel/flex
"

DEPEND="
	dev-db/sqlite
	sys-libs/ncurses
	sys-libs/readline
"

RDEPEND="${DEPEND}"

src_compile() {
	emake
}

src_install() {
	dobin histui
}
