# Copyright 2026
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools

DESCRIPTION="SQLite table backend for OpenSMTPD"
HOMEPAGE="https://github.com/OpenSMTPD/table-sqlite"

SRC_URI="https://codeload.github.com/opensmtpd/table-sqlite/tar.gz/${PV} -> ${P}.tar.gz"
S="${WORKDIR}/table-sqlite-${PV}"

LICENSE="ISC"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	dev-db/sqlite:3=
"

RDEPEND="
	dev-db/sqlite:3=
	>=mail-mta/opensmtpd-7.6.0_p1
"

DOCS=( README.md )

src_prepare() {
	default
	eautoreconf
}

src_install() {
    exeinto /usr/libexec/opensmtpd
    doexe table-sqlite

    doman table-sqlite.5
    einstalldocs
}
