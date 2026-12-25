# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

EGIT_REPO_URI="https://github.com/agvxov/xeen.git"
inherit git-r3

DESCRIPTION="Code screenshooter utility."
HOMEPAGE="https://github.com/agvxov/xeen"

IUSE="+stb freetype"
REQUIRED_USE="^^ ( stb freetype )"

LICENSE="BSD-2"
SLOT="0"
KEYWORDS="amd64 x86"

BDEPEND="freetype? ( media-libs/freetype )"
RDEPEND="freetype? ( media-libs/freetype )"

src_configure() {
    if use freetype; then
        RENDERER="freetype"
    else
        RENDERER="stb"
    fi
}

src_compile() {
    emake RENDERER="${RENDERER}"
}

src_install() {
	dobin xeen
}
