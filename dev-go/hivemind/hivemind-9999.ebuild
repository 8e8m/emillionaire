# Copyright 2026
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module git-r3

EGIT_REPO_URI="https://github.com/DarthSim/hivemind.git"

DESCRIPTION="Process manager for Procfile-based applications"
HOMEPAGE="https://github.com/DarthSim/hivemind"

LICENSE="MIT Apache-2.0 BSD-2 BSD-3"
SLOT="0"
KEYWORDS=""

src_unpack() {
	git-r3_src_unpack
	go-module_live_vendor
}

src_compile() {
	ego build -trimpath -buildvcs=false -o hivemind .
}

src_install() {
	dobin hivemind
	dodoc README.md
}
