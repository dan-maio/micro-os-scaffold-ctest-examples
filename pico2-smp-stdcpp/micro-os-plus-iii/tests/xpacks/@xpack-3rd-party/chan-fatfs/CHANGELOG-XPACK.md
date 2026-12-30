# Change & release log

Releases in reverse chronological order.

Please check
[GitHub](https://github.com/xpack-3rd-party/chan-fatfs-xpack/issues)
and close existing issues and pull requests.

## 2026-12-17

- e573590 update the maintainer notes
- 34f53ff keep the change log in CHANGELOG-XPACK.md
- 23bc5ed spell the name as FatFs
- 7b019d0 top-templates.json: set the permalink name
- 4432298 regenerate top commons
- 130aba6 regenerate top commons

## 2026-12-16

- cef6796 CHANGELOG: update
- e7e3250 regenerate top commons
- ae11fd4 prepare the next release
- 7c4eab5 regenerate top commons
- e30b6ea cmake template: put message() on its own line
- 2a8c3a1 package.json: restore the lost metadata
- aa96405 rename the CMake targets
- d92731d regenerate top commons

## 2026-12-11

- 9e71eef README-MAINTAINER-XPACK.md: remove a contraction
- fb73e09 reformat with clang-format
- 775ded0 update the copyright notices to 2026

## 2026-12-08

- 98eab0e package.json: use npm pack --dry-run

## 2026-11-27

- 0a46a4a 0.13.1-6
- 689c8fa prepare v0.13.1-6
- 147e73d silence the clang 20 and 21 warnings

## 2026-11-21

- cd7a423 cmake copyright cosmetics

## 2025-08-19

- b28595a 0.13.1-5
- 64f9a0a prepare v0.13.1-5
- 85d6c81 package.json add xpm action link
- 21d0921 silence clang -Wswitch-default

## 2023-10-11

- acadec3 .npmignore update
- 5265763 0.13.1-4
- 8173055 .npmignore update
- 5342b9b prepare v0.13.1-4
- dda03e3 silence warnings

## 2023-07-22

- 51fa9b3 README updates

## 2023-07-21

- 1c83771 README updates
- 7b37d6e README updates

## 2023-07-18

- a3747ad README update

## 2023-07-14

- 9153af4 README update
- b0adb5f README update
- 214d333 README updates
- 372faaa README updates
- 8667835 README updates

## 2023-07-13

- 5bf8b1d README update
- 82a67cb 0.13.1-3
- 057c7a4 prepare v0.13.1-3
- cfdb57a package.json: minXpm 0.16.2

## 2023-07-11

- 3cdeb04 package.json: 0.13.1-3.pre.2
- f3cb3ee xpacks-helper.sh: comment out the include folder

## 2023-06-22

- 9c981e3 update copyright notice

## 2023-06-21

- ddc5fb0 package.json: 0.13.1-3.pre.1
- d1cc4b6 chan-fatfs-file.cpp: use static_cast<>
- 674cb8a add #pragma to silence warnings

## 2023-06-17

- 951a60e remove .project

## 2023-06-08

- 6e0903c package.json: 0.13.1-2
- ea4cf5a utils.cpp: skip define timegm() on linux
- 5f905e4 add #pragma to silence warnings
- a4ac15b package.json: 0.13.1-1
- eb00d52 ff.c: fix typos in comments
- efaca8b #9: fix buffer underflow
- 788bbcf commet out struct & class
- 2059c2a add #pragma to silence warnings

## 2023-06-06

- 3c68d22 README updates
- 11ca6bf package.json: update description
- d2ac116 add CMakeLists.txt xpacks::chan-fatfs
- afb042e source: remove duplicate diskio.c ffsystem.c
- 493773a silence clang warnings
- 74599a1 move headers to include/chang-fatfs

## 2023-06-05

- 9e80ce4 add package.json and make the project an xPack

## 2018-06-29

- ceecab9 [#3] deinitialise device in mkfs & umount

## 2018-04-14

- 8567ab2 utils: FR_NO_FILESYSTEM as ENODATA
- 3d2f559 utils: FR_MKFS_ABORTED as ECANCELED
- eaa3840 utils: use timegm() in timestamp conversion
- 6d58a50 file-system: stat S_IFDIR/S_IFREG
- 1465f8a file-system: stat clears all fields first

## 2018-04-12

- 7bda976 add deallocate in destructor
- 52b40a6 compile with clang

## 2018-04-10

- f9a5c77 remove all self references

## 2018-04-06

- 1da225b add support for statvfs()

## 2018-03-31

- a74a9ba [#1] Make FF_MIN_SS, FF_MAX_SS configurable

## 2018-03-26

- 203f425 rename classes to chan_fatfs_*
- 0262925 update for renamed block_device

## 2018-03-22

- 86b41f9 trace conditional compile

## 2018-03-21

- 3ea2b5c add glue code for posix-io integration

## 2018-03-06

- 62d6e4c Merge branch 'originals' into xpack
- 0f6ca4c ff13a.zip
- 28f01fc ff13.zip
- 1443a05 ff12c.zip
- 699e355 ff12b.zip
- a428f01 ff12a.zip
- 094bdc0 ff12.zip
- f945840 prepare.sh: fix variable and update README

## 2016-01-06

- 7f36bbd update prepare.sh local archive definition

## 2015-12-29

- ac0f3b5 xpack.json: update archive url to xpacks

## 2015-12-24

- ed8cd75 update module version
- 3d5b688 Merge branch 'originals' into xpack
- 7b09964 add xpack.json and .xcdl.json
- c1bbd48 Merge commit '156754ede03a3a232f18bbf14545222da5afcd38' into xpack
- c5f51d1 make Eclipse project
- 88fa42c prepare.sh: add original documentation notice
- 258a5c2 ff11a.zip
- a8cbbd6 ff11.zip
- 97f322d ff10c.zip
- 0fb1db0 ff10b.zip
- b7c9307 ff10a.zip
- f2a3fca ff10.zip
- 85c8c14 ff9b.zip
- 17c0756 ff9a.zip
- cbc3a9c ff9.zip
- a4f2fc0 ff8b.zip
- 73608d3 ff8a.zip
- b7aec61 ff8.zip
- cfe4cde ff7e.zip
- 5bae991 ff7c.zip
- 6e686d0 ff7a.zip
- 59c632a ff6.zip
- 6619c7b ff5a.zip
- a1e545b ff5.zip
- f09ed9c ff4b.zip
- a4b2ddb ff4a.zip
- c40695d ff4.zip
- e455e4d ff3a.zip
- 0c77cbb ff3.zip
- e72ba71 ff2a.zip
- 7479ce1 ff2.zip
- 156754e ff1.zip

## 2015-12-23

- 37add52 update master README
- 5235af2 Initial commit
