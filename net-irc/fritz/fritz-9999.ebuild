# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
# Written by Claude Sonnet 5.5
# @BAKE ebuild @FILE manifest clean install @STOP

EAPI=8

PYTHON_COMPAT=( python3_{12..14} )
PYTHON_REQ_USE="ssl"

inherit python-r1 toolchain-funcs

DESCRIPTION="IRC bot framework relaying events to FastCGI handler processes"
HOMEPAGE="https://github.com/agvxov/fritz"

if [[ ${PV} == 9999 ]] ; then
	inherit git-r3
	EGIT_REPO_URI="https://github.com/agvxov/fritz.git"
else
	# no upstream tags; snapshot of master
	EGIT_COMMIT="a4484b644c91b91e2eed36f2b444a00187c4a6e6"
	SRC_URI="https://github.com/agvxov/fritz/archive/${EGIT_COMMIT}.tar.gz -> ${P}.tar.gz"
	S="${WORKDIR}/${PN}-${EGIT_COMMIT}"
	KEYWORDS="~amd64"
fi

LICENSE="0BSD"
SLOT="0"
IUSE="+arsenal"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"
# no tests in tree usable without cmdtest + miniircd
RESTRICT="test"

RDEPEND="
	${PYTHON_DEPS}
	dev-python/fcgi-client[${PYTHON_USEDEP}]
	dev-python/irc[${PYTHON_USEDEP}]
	arsenal? (
		dev-libs/fcgi
		dev-lang/perl
		dev-perl/FCGI
		app-text/figlet
	)
"
DEPEND="arsenal? ( dev-libs/fcgi )"
# Makefile hardcodes -std=c23
BDEPEND="arsenal? ( || ( >=sys-devel/gcc-14 >=llvm-core/clang-18 ) )"

ARMDIR="/usr/libexec/${PN}/arsenal"

src_prepare() {
	default
	# figlet font dir was cwd-relative
	sed -i "s|'-d', 'arsenal/'|'-d', '${EPREFIX}${ARMDIR}/'|" arsenal/ascii.pl || die
}

src_compile() {
	use arsenal || return
	# Makefile ignores LDFLAGS; fold it into CFLAGS
	emake CC="$(tc-getCC)" CFLAGS="${CFLAGS} ${LDFLAGS}" arsenal/hibot/hibot.out
}

python_install() {
	python_domodule fritz.py
}

src_install() {
	python_foreach_impl python_install

	if use arsenal ; then
		exeinto "${ARMDIR}"
		doexe arsenal/{AM,AM2,ascii,hate,parrot,tell}.pl
		newexe arsenal/hibot/hibot.out hibot
		insinto "${ARMDIR}"
		doins arsenal/Small.flf
	fi

	dodoc README.md documentation/{dev_notes,TODO}.md
	docinto examples
	dodoc example_run_script.py documentation/fritz-openrc-example
}

pkg_postinst() {
	elog "No CLI. Write a run script; see ${EPREFIX}/usr/share/doc/${PF}/examples."
	use arsenal && elog "Arms live in ${EPREFIX}${ARMDIR}; add to PATH in the run script."
	elog "Arms create *.sock in the working directory."
}
