# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

EGIT_REPO_URI="https://github.com/agvxov/plug.git"
inherit git-r3

DESCRIPTION="PLUG - PlacehoLder Un- and Generator"

LICENSE="BSD-2"
SLOT="0"
KEYWORDS="amd64 x86"
RESTRICT="test"

RDEPEND=">=dev-lang/python-3.10.15_p2"

src_install() {
	dobin plug
}
