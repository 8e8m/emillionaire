# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

EGIT_REPO_URI="https://github.com/agvxov/syntax.git"
inherit git-r3

DESCRIPTION="Code highlighter."
HOMEPAGE="https://github.com/agvxov/syntax"

LICENSE="BSD-2"
SLOT="0"
KEYWORDS="amd64 x86"

BDEPEND="
    dev-build/make
"

src_compile() {
    emake hl
}

src_install() {
	dobin hl
}
