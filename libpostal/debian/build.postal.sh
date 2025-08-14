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

COMMIT=019f9ae
BASEDIR=$(pwd)
DESTDIR=$BUILDDIR/exe
PREFIX=/usr
PYVER=${PYVERSION%.*}
TAG="$IMAGE.$TARGETARCH.$TARGETVARIANT"
TAG=${TAG%.}

show IMAGE       $IMAGE
show COMMIT      $COMMIT
show BASEDIR     $BASEDIR
show BUILDDIR    $BUILDDIR
show PREFIX      $PREFIX
show DESTDIR     $DESTDIR
show TAG         $TAG

mkdir -p $BUILDDIR && cd $BUILDDIR

if [ ! -d $BUILDDIR/libpostal ]
then
    git clone https://github.com/openvenues/libpostal.git
    (cd libpostal && git checkout -b work $COMMIT)
fi

cd libpostal
DATE="$(git log -1 $COMMIT --format=%cd --date=format:'%Y%m%d')"

# build
./bootstrap.sh
./configure --prefix $PREFIX --datadir $PREFIX/share
make

# install
make DESTDIR=$BUILDDIR/exe install
mkdir -p $BUILDDIR/exe/$PREFIX/share
cp -r /usr/share/libpostal $BUILDDIR/exe/$PREFIX/share
cp $BUILDDIR/libpostal/src/address_parser $BUILDDIR/exe/$PREFIX/bin

# packing
cd $BUILDDIR
tar -C $BUILDDIR/exe -zcvf $BUILDDIR/libpostal.$TAG.$DATE.$COMMIT.tgz .
fakeroot alien --to-deb libpostal.$TAG.$DATE.$COMMIT.tgz

info "generated $BUILDDIR/libpostal.$TAG.$DATE.$COMMIT.*"
