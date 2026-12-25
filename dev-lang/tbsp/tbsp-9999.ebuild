# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

EGIT_REPO_URI="https://github.com/agvxov/tbsp.git"
inherit git-r3

DESCRIPTION="Tree-Based Source-Processing language."
HOMEPAGE="https://github.com/agvxov/tbsp"

LICENSE="BSD-2"
SLOT="0"
KEYWORDS="amd64 x86"

DEPEND=""
RDEPEND=""
BDEPEND="
    sys-devel/flex
    sys-devel/bison
"

src_install() {
	dobin tbsp
}
