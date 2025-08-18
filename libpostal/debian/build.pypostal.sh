#!/bin/bash
# native macos build
#   TARGETOS=darwin TARGETARCH=aarch64 TARGETVARIANT="" ./build.postal.sh build
set -e
function info { echo "⚡ $@" >&2; }
function show { echo "🔦 $@" >&2; }
function error { echo "❌ $@" >&2; exit 1; }
function ureadlink {
    if readlink -m . >& /dev/null
    then
        readlink "$@"
    else
        if greadlink -m . >& /dev/null
        then
            greadlink "$@"
        else
            error "readlink -m not supported (on macos 'brew install greadlink')"
        fi
    fi
}

[ $# -lt 1 ] && error "build.sh <build-dir> {<python>}"
[ $# -ge 1 ] && BUILDDIR="$(ureadlink -m "$1")" || true

[ -z "$TARGETOS" ] && error "missing TARGETOS"
[ -z "$TARGETARCH" ] && error "missing TARGETARCH"

COMMIT=465d3e7
BASEDIR=$(pwd)
DESTDIR=$BUILDDIR/exe
PREFIX=/usr
PYVER=${PYVERSION%.*}
TAG="$IMAGE.$TARGETARCH.$TARGETVARIANT"
TAG=${TAG%.}
PY3=$(which python3)


show IMAGE       $IMAGE
show COMMIT      $COMMIT
show BASEDIR     $BASEDIR
show BUILDDIR    $BUILDDIR
show PREFIX      $PREFIX
show DESTDIR     $DESTDIR
show TAG         $TAG
show PYTHON      $PY3 "($($PY3 -V))"


mkdir -p $BUILDDIR/$IMAGE && cd $BUILDDIR

if [ ! -d $BUILDDIR/pypostal ]
then
    git clone https://github.com/openvenues/pypostal
    (cd pypostal && git checkout -b work $COMMIT)
fi
DATE="$(git --git-dir pypostal/.git log -1 $COMMIT --format=%cd --date=format:'%Y%m%d')"

cd pypostal
python3 -m venv .venv
.venv/bin/pip install build
.venv/bin/python -m build .

ls -l dist/postal-1.1.10-cp311-cp311-linux_x86_64.whl
mv dist/postal-1.1.10-cp311-cp311-linux_x86_64.whl $BUILDDIR/$IMAGE

info "generated $BUILDDIR/$IMAGE/postal-1.1.10-cp311-cp311-linux_x86_64.whl"
