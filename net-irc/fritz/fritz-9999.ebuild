# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
# Written by Claude Sonnet 5.5
# @BAKE ebuild @FILE manifest clean install @STOP

EAPI=8

PYTHON_COMPAT=( python3_{12..14} )

inherit git-r3 python-single-r1

DESCRIPTION="OpenRC multi-instance service and default config for Fritz IRC bot"
HOMEPAGE="https://github.com/8e8m/fritz-prog"
EGIT_REPO_URI="https://github.com/8e8m/fritz-prog.git"

LICENSE="0BSD"
SLOT="0"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"

RDEPEND="
	${PYTHON_DEPS}
	$(python_gen_cond_dep '
		dev-python/fritz[arsenal,${PYTHON_USEDEP}]
	')
	acct-user/fritz
	sys-apps/openrc
"

src_unpack() {
	export GIT_DEFAULT_HASH=sha256
	git-r3_src_unpack
}

src_install() {
	emake DESTDIR="${D}" SYSCONFDIR="${EPREFIX}/etc" install
	# pin the interpreter fritz was built for
	sed -i "s|:=/usr/bin/python3}|:=${PYTHON}}|" "${ED}/etc/init.d/fritz" || die
}

pkg_postinst() {
	elog "Default bot: rc-update add fritz default; edit /etc/fritz/fritz.py"
	elog "More bots:   cp /etc/fritz/fritz.py /etc/fritz/NAME.py"
	elog "             ln -s fritz /etc/init.d/fritz.NAME"
}
