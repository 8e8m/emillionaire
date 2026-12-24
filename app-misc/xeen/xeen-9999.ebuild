# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

EGIT_REPO_URI="https://bis64wqhh3louusbd45iyj76kmn4rzw5ysawyan5bkxwyzihj67c5lid.onion/~anon/xeen.git"
inherit git-r3-tor

DESCRIPTION="Code screenshooter utility."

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
