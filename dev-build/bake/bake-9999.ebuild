# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8
inherit git-r3

DESCRIPTION="Run file-embedded scripts."
HOMEPAGE="https://github.com/BasedProject/bake"
EGIT_REPO_URI="https://github.com/BasedProject/bake.git"

LICENSE="GPL-3.0-ONLY"
SLOT="0"
IUSE="+man perl"
BDEPEND="!perl? ( sys-devel/flex )"
RDEPEND="perl? ( dev-lang/perl )"

if [[ ${PV} != 9999 ]]; then
	EGIT_COMMIT="v${PV}"
	KEYWORDS="amd64 x86"
fi

src_install() {
	local myargs=()
	use perl && myargs+=( --perl )

	TARGET="${ED}/usr" NOMAN=1 sh install.sh "${myargs[@]}" || die
	rm -f "${ED}"/usr/share/man/man1/bake.1.gz
	use man && doman bake.1
}
