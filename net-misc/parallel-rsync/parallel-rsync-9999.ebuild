# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit git-r3

DESCRIPTION="Parallelised rsync wrapper using GNU Parallel"
HOMEPAGE="https://github.com/nathanhaigh/parallel-rsync"
EGIT_REPO_URI="https://github.com/nathanhaigh/parallel-rsync.git"
EGIT_BRANCH="main"

LICENSE="MIT"
SLOT="0"
KEYWORDS=""

RDEPEND="
	net-misc/rsync
	sys-process/parallel
"

src_install() {
	dobin prsync
	dodoc README.md LICENCE
}
