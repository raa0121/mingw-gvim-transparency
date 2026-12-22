# Maintainer: raa0121 <raa0121@gmail.com>
pkgname="${MINGW_PACKAGE_PREFIX}-gvim-transparency"
pkgver=9.2.1569
pkgrel=1
pkgdesc="Vi Improved, a highly configurable, improved version of the vi text editor."
arch=('any')
url="http://www.vim.org"
license=('vim')
groups=('edior')
# MINGW64 no longer ships the unversioned lua (5.5); only lua54 is left there.
case "$MINGW_PACKAGE_PREFIX" in
        *ucrt*) _lua_pkg=lua _lua_pc=lua ;;
        *) _lua_pkg=lua54 _lua_pc=lua5.4 ;;
esac
depends=("${MINGW_PACKAGE_PREFIX}-python"
         "${MINGW_PACKAGE_PREFIX}-${_lua_pkg}")
makedepends=("patch" "${MINGW_PACKAGE_PREFIX}-make" "${MINGW_PACKAGE_PREFIX}-pkgconf")
checkdepends=()
optdepends=()
provides=()
conflicts=()
replaces=()
backup=()
options=()
install=
changelog=
source=("https://github.com/vim/vim/archive/v$pkgver.tar.gz"
        "https://github.com/koron/vim-kaoriya-patches/raw/refs/heads/master/master/2020-windows_transparency.diff"
        "Makefile")
md5sums=('9f7c9bf56a56e7fd64c1d4ea835e81ca'
         '0f19845fd837e85561bca13da08bdcb8'
         '0c87e86d155b9272ee52979e5478fc37')

noextract=("v$pkgver.tar.gz")
validpgpkeys=()
_pkgname=vim

prepare() {
        bsdtar -xf v$pkgver.tar.gz || bsdtar -xf v$pkgver.tar.gz
        cd "$_pkgname-$pkgver"
        patch -p1 -i "$srcdir/2020-windows_transparency.diff"
        sed -i 's|^.*\(#define SYS_.*VIMRC_FILE.*"\) .*$|\1|' src/feature.h
        sed -i 's|^.*\(#define VIMRC_FILE.*"\) .*$|\1|' src/feature.h
}

build() {
        cd "$_pkgname-$pkgver/src"
        # MINGW_PREFIX differs between MINGW64 and UCRT64, so look at CARCH.
        [ "$CARCH" == "x86_64" ] && TARGET_ARCH="x86-64" || TARGET_ARCH="i686"
        export PATH=$MINGW_PREFIX/bin:$PATH
        python_ver=$(pkgconf --modversion python3)
        # Make_ming.mak defaults to lua53.dll, which MSYS2 does not ship.
        lua_ver=$(pkgconf --modversion $_lua_pc | cut -d. -f1,2 | tr -d .)
        # lua54 puts its headers in include/lua5.4, not in $LUA/include.
        lua_inc=$(pkgconf --cflags-only-I $_lua_pc | sed 's/^-I//; s/ .*//')
        # The libXpm.a bundled with Vim is built against msvcrt and fails to
        # link with UCRT (undefined __iob_func), and MSYS2 has no libxpm.
        xpm_opt=
        case "$MINGW_PACKAGE_PREFIX" in
                *ucrt*) xpm_opt="XPM=no" ;;
        esac
        mingw32-make -f Make_ming.mak $xpm_opt \
                GUI=yes IME=yes MBYTE=yes ICONV=yes \
                PYTHON3=$MINGW_PREFIX DYNAMIC_PYTHON3=yes PYTHON3_VER=$(echo $python_ver | tr -d .) \
                PYTHON3INC=$(pkgconf --cflags python3) \
                DYNAMIC_PYTHON3_DLL=libpython${python_ver}.dll \
                LUA=$MINGW_PREFIX LUA_INCDIR="${lua_inc:-$MINGW_PREFIX/include}" \
                DYNAMIC_LUA=yes LUA_VER=$lua_ver \
                CSCOPE=yes NETBEANS=yes ARCH=$TARGET_ARCH DIRECTX=yes \
                STATIC_STDCPLUS=yes DEBUG=no TERMINAL=yes \
                VIMRCLOC=$MINGW_PREFIX/etc VIMRUNTIMEDIR=$MINGW_PREFIX/share/$_pkgname/runtime
}

package() {
        # FIXME: after install VIMRUNTIMEDIR is setting to $MINGW_PREFIX/bin
        cd "$_pkgname-$pkgver"
        install -Dm 755 src/gvim.exe $pkgdir$MINGW_PREFIX/bin/gvim.exe
        install -Dm 755 src/vimrun.exe $pkgdir$MINGW_PREFIX/bin/vimrun.exe
        make -f $srcdir/Makefile SRCDIR=$srcdir/$_pkgname-$pkgver DISTDIR=$pkgdir$MINGW_PREFIX/share/$_pkgname install
        install -Dm 644 runtime/doc/uganda.txt "${pkgdir}${MINGW_PREFIX}"/share/licenses/${pkgname}/license.txt
}
