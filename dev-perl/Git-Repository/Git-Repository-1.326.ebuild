# Copyright 2026
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DIST_AUTHOR=BOOK
DIST_VERSION=1.326
inherit perl-module

DESCRIPTION="Perl interface to Git repositories"
SLOT="0"
KEYWORDS=""

RDEPEND="
	dev-perl/Git-Version-Compare
	dev-perl/System-Command
	dev-perl/namespace-clean
"
