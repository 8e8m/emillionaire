# Copyright 2026
# Distributed under the terms of the GNU General Public License v2

EAPI=9

inherit git-r3 go-module

DESCRIPTION="Bridge messages between different chat networks and protocols"
HOMEPAGE="https://github.com/matterbridge-org/matterbridge"

EGIT_REPO_URI="https://github.com/matterbridge-org/matterbridge.git"
EGIT_BRANCH="master"

LICENSE="AGPL-3"
SLOT="0"
KEYWORDS=""

# Upstream's go.mod currently specifies go 1.26.0.
BDEPEND+=" >=dev-lang/go-1.26:="

if [[ ${PV} != 9999 ]]; then
    EGIT_COMMIT="v${PV}"
    KEYWORDS="~amd64"
fi

src_unpack() {
	git-r3_src_unpack
	go-module_live_vendor
}

src_compile() {
	export CGO_ENABLED=0
	ego build -trimpath -tags goolm -o matterbridge .
}

src_install() {
	dobin matterbridge
	dodoc README.md
	dodoc -r docs
}
