# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
# Written by Claude (Claude Sonnet 5.6)

EAPI=8

USE_RUBY="ruby32 ruby33 ruby34 ruby40"
inherit git-r3 ruby-single wrapper

DESCRIPTION="xUnit style testing of command line programs"
HOMEPAGE="https://github.com/holmberg556/cmdtest"
EGIT_REPO_URI="https://github.com/holmberg556/cmdtest.git"

LICENSE="GPL-3+"
SLOT="0"
IUSE="test"
RESTRICT="!test? ( test )"

RDEPEND="${RUBY_DEPS}"
BDEPEND="test? ( ${RUBY_DEPS} )"

src_test() {
	# the suite calls "cmdtest" from PATH
	mkdir "${T}/bin" || die
	ln -s "${S}/bin/cmdtest.rb" "${T}/bin/cmdtest" || die
	local -x PATH="${T}/bin:${PATH}" LC_ALL=C.UTF-8
	ruby bin/cmdtest.rb --quiet t || die
}

src_install() {
	insinto /usr/share/${PN}
	doins -r lib
	exeinto /usr/share/${PN}/bin
	doexe bin/cmdtest.rb

	# wrapper, not symlink: cmdtest.rb finds lib/ relative to __FILE__
	make_wrapper cmdtest "ruby \"${EPREFIX}/usr/share/${PN}/bin/cmdtest.rb\""

	dodoc README.rst CHANGES.txt doc/cmdtest.txt
	docinto html
	dodoc doc/cmdtest.html doc/rst.css
	docinto examples
	dodoc examples/*.rb
}
