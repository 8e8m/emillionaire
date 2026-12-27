# Copyright 2026
# Distributed under the terms of the GNU General Public License v2

EAPI=8

EGO_SUM=(
	"github.com/BurntSushi/toml v0.3.1/go.mod"
	"github.com/DarthSim/godotenv v1.3.1"
	"github.com/DarthSim/godotenv v1.3.1/go.mod"
	"github.com/cpuguy83/go-md2man/v2 v2.0.0-20190314233015-f79a8a8ca69d"
	"github.com/cpuguy83/go-md2man/v2 v2.0.0-20190314233015-f79a8a8ca69d/go.mod"
	"github.com/joho/godotenv v1.4.0"
	"github.com/joho/godotenv v1.4.0/go.mod"
	"github.com/pkg/term v1.2.0-beta.2"
	"github.com/pkg/term v1.2.0-beta.2/go.mod"
	"github.com/pmezard/go-difflib v1.0.0"
	"github.com/pmezard/go-difflib v1.0.0/go.mod"
	"github.com/russross/blackfriday/v2 v2.0.1"
	"github.com/russross/blackfriday/v2 v2.0.1/go.mod"
	"github.com/shurcooL/sanitized_anchor_name v1.0.0"
	"github.com/shurcooL/sanitized_anchor_name v1.0.0/go.mod"
	"github.com/urfave/cli v1.22.5"
	"github.com/urfave/cli v1.22.5/go.mod"
	"golang.org/x/sys v0.0.0-20200909081042-eff7692f9009/go.mod"
	"golang.org/x/sys v0.0.0-20211124211545-fe61309f8881"
	"golang.org/x/sys v0.0.0-20211124211545-fe61309f8881/go.mod"
	"gopkg.in/check.v1 v0.0.0-20161208181325-20d25e280405/go.mod"
	"gopkg.in/yaml.v2 v2.2.2/go.mod"
)

inherit go-module

go-module_set_globals

DESCRIPTION="Process manager for Procfile-based applications"
HOMEPAGE="https://github.com/DarthSim/hivemind"
SRC_URI="
	https://github.com/DarthSim/hivemind/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	${EGO_SUM_SRC_URI}
"

LICENSE="MIT Apache-2.0 BSD-2 BSD-3"
SLOT="0"
KEYWORDS=""

src_compile() {
	ego build -trimpath -buildvcs=false -o hivemind .
}

src_install() {
	dobin hivemind
	dodoc README.md
}
