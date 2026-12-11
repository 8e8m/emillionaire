# Copyright 2026
# Distributed under the terms of the GNU General Public License v2

EAPI=9

inherit git-r3 toolchain-funcs

DESCRIPTION="Utility for creating executable wrappers with the set-user-ID bit"
HOMEPAGE="https://github.com/thiagorb/suid-wrapper"
EGIT_REPO_URI="https://github.com/thiagorb/suid-wrapper.git"
EGIT_BRANCH="main"

LICENSE="MIT"
SLOT="0"
KEYWORDS=""

BDEPEND="dev-build/make"

if [[ ${PV} != 9999 ]]; then
    EGIT_COMMIT="v${PV}"
    KEYWORDS="~amd64"
fi

src_prepare() {
	default

	# Respect the user's toolchain flags instead of upstream's hard-coded -O3.
	sed -i \
		-e "s|CCFLAGS='-O3 -Wall'|CCFLAGS='\$(CPPFLAGS) \$(CFLAGS)'|" \
		-e 's|$(CC) -o bin/$(TARGET)/suid-wrapper|$(CC) $(CFLAGS) $(LDFLAGS) -o bin/$(TARGET)/suid-wrapper|' \
		Makefile || die
}

src_compile() {
	emake release CC="$(tc-getCC)"
}

src_install() {
	dobin bin/release/suid-wrapper
	dodoc README.md LICENSE
}
