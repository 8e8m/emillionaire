# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

EGIT_REPO_URI="https://github.com/agvxov/ts-md2man.git"
inherit git-r3

DESCRIPTION="Tree-sitter based markdown to manual page converter."

LICENSE="BSD-2"
SLOT="0"
KEYWORDS="amd64 x86"

BDEPEND="
    dev-build/make
    sys-devel/flex
    dev-lang/tbsp
"

src_install() {
    dobin ts-md2man
}
