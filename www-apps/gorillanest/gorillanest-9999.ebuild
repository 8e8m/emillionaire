# Copyright 2026
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit git-r3

DESCRIPTION="Git server with a web frontend and SSH interface"
HOMEPAGE="https://github.com/basedproject/gorillanest"
EGIT_REPO_URI="https://github.com/basedproject/gorillanest.git"

LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS=""

RDEPEND="
	acct-user/git[git]
	dev-go/hivemind
	dev-lang/perl
	dev-perl/CGI-Tiny
	dev-perl/Config-INI-Reader-Ordered
	dev-perl/DBD-SQLite
	dev-perl/DBI
	dev-perl/FCGI
	dev-perl/File-Slurp
	dev-perl/Git-Repository
	dev-perl/Linux-Inotify2
	dev-perl/Net-OpenSSH
	dev-perl/Path-Tiny
	dev-perl/String-Util
	dev-perl/Syntax-Keyword-Try
	dev-perl/Template-Toolkit
	dev-python/asyncssh
	dev-python/configobj
	dev-vcs/git
	net-misc/openssh
	sys-apps/bubblewrap
	sys-apps/coreutils
	www-servers/lighttpd
"

src_prepare() {
	default
	eapply "${FILESDIR}/${PN}-gentoo.patch"
}

src_install() {
	insinto /usr/libexec/gorillanest
	doins -r perl-modules service www PATH

	exeinto /usr/libexec/gorillanest
	doexe gorillanest gn-cgi gn-check gn-daemon gn-fcgi gn-init gn-web user-permission-cache.pl

	insinto /usr/libexec/gorillanest
	doins -r utility
	exeinto /usr/libexec/gorillanest/utility
	doexe utility/*

	exeinto /usr/libexec/gorillanest/PATH/daemon
	doexe PATH/daemon/*

	insinto /etc/gorillanest
	newins gorillanest.default.ini gorillanest.default.ini
	newins "${FILESDIR}/gorillanest.ini" gorillanest.ini

	newinitd "${FILESDIR}/gorillanest.initd" gorillanest
	dodoc README.md
}
