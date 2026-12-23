# mingw-gvim-transparency
[![Build Vim](https://github.com/raa0121/mingw-gvim-transparency/workflows/Build%20Vim/badge.svg)](https://github.com/raa0121/mingw-gvim-transparency/actions)

This provides Vim packages for mingw64 and ucrt64. This Vim has +python3/dyn and +lua/dyn, iconv/dyn and [kaoriya's transparency patch](https://github.com/koron/vim-kaoriya-patches/blob/master/master/2020-windows_transparency.diff) enabled.

The packages will be built at 0:00 UTC everyday.

mingw32 (i686) packages are no longer provided, because MSYS2 is phasing out its 32-bit environments and the dependencies are no longer available there.

## How to use
### Install
Add `/etc/pacman.conf`
```
[mingw-raa0121]
Server = https://github.com/raa0121/mingw-gvim-transparency/releases/latest/download
SigLevel = Never
```

```
pacman -Sy mingw-w64-x86_64-gvim-transparency
```
or
```
pacman -Sy mingw-w64-ucrt-x86_64-gvim-transparency
```

### Verify
The packages have [artifact attestations](https://docs.github.com/en/actions/concepts/security/artifact-attestations) that prove they were built by this repository's GitHub Actions workflow. pacman does not check them, so use the [GitHub CLI](https://cli.github.com/) to verify a package downloaded from [Releases](https://github.com/raa0121/mingw-gvim-transparency/releases) or found in `/var/cache/pacman/pkg`.

```
gh attestation verify mingw-w64-ucrt-x86_64-gvim-transparency-<version>-any.pkg.tar.zst \
  --repo raa0121/mingw-gvim-transparency \
  --signer-workflow raa0121/mingw-gvim-transparency/.github/workflows/build-package.yml \
  --source-ref refs/tags/<version>
```

`<version>` is the release tag, such as `9.2.1541-1`. The attested source commit is the one the tag points to.

### Setting
Set your enviroment.

#### msys2 bash
```
VIM=/mingw64/share/vim
VIMRUNTIME=/mingw64/share/vim/runtime
```
or
```
VIM=/ucrt64/share/vim
VIMRUNTIME=/ucrt64/share/vim/runtime
```

#### Windows native
```
VIM=C:\msys64\mingw64\share\vim
VIMRUNTIME=C:\msys64\mingw64\share\vim\runtime
```
or
```
VIM=C:\msys64\ucrt64\share\vim
VIMRUNTIME=C:\msys64\ucrt64\share\vim\runtime
```

## TODO
- [ ] Signing package
- [ ] Testing after build
