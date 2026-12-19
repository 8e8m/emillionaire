# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
# Written by Claude Sonnet 5.5
# @BAKE ebuild @FILE manifest clean install @STOP

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{12..14} )

inherit distutils-r1 pypi

DESCRIPTION="FastCGI Python3 client"
HOMEPAGE="https://github.com/darkpills/fcgi-client https://pypi.org/project/fcgi-client/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
