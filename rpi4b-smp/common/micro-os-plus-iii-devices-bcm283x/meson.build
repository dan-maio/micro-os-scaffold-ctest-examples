# -----------------------------------------------------------------------------
# DO NOT EDIT! Automatically generated from template file:
# xcdl-package.jsonc
#
# This file is part of the µOS++ project (https://micro-os-plus.github.io/).
# Copyright (c) 2022-2026 Liviu Ionescu. All rights reserved.
#
# Permission to use, copy, modify, and/or distribute this software for any
# purpose is hereby granted, under the terms of the MIT license.
#
# If a copy of the license was not distributed with this file, it can be
# obtained from https://opensource.org/licenses/mit.
#
# -----------------------------------------------------------------------------

# This file is intended to be used by applications via:
#
# `subdir('xpacks/@micro-os-plus/micro-os-plus-iii-devices-bcm283x')`
#
# This creates dependencies that can be linked to a target with:
#
# `dependencies: [micro_os_plus_iii_soc_bcm2837_dependency],`
# `dependencies: [micro_os_plus_iii_soc_bcm2711_dependency],`
# `dependencies: [micro_os_plus_iii_devices_sd_posix_dependency],`
# `dependencies: [micro_os_plus_iii_devices_sdhost_posix_dependency],`
# `dependencies: [micro_os_plus_iii_devices_usb_dependency],`

# Note: the Meson configuration is provided only as a proof of concept;
# for production it might need some refinements.

# -----------------------------------------------------------------------------

# µOS++ III Broadcom BCM283x devices: BCM2837 and BCM2711 SoC support, SD and USB drivers.
message('Processing xpm package @micro-os-plus/micro-os-plus-iii-devices-bcm283x...')

# -----------------------------------------------------------------------------

# Meson's DSL does not provide introspection methods on dependency objects
# to retrieve their properties after creation. The `_local_*` variables
# therefore serve a dual purpose: populating the dependency object and
# iterating over its components for the `message()` calls at the end.

_local_compile_args = [] # Common C/C++ args.
_local_compile_c_args = [] # C only args.
_local_compile_cpp_args = [] # C++ only args.
_local_include_directories = []
_local_sources = []
_local_compile_definitions = []
_local_dependencies = []
_local_link_args = []
_local_link_with = []

_local_include_directories += [
  'soc/bcm2837/include',
]

# https://mesonbuild.com/Reference-manual_functions.html#declare_dependency
micro_os_plus_iii_soc_bcm2837_dependency = declare_dependency(
  include_directories: include_directories(_local_include_directories),
  compile_args: _local_compile_args,
  sources: files(_local_sources),
  dependencies: _local_dependencies,
  link_args: _local_link_args,
  link_with: _local_link_with,
)

# Meson dependencies cannot differentiate between C and C++ compile args;
# they are therefore exposed as separate variables alongside the dependency.
micro_os_plus_iii_soc_bcm2837_dependency_compile_c_args = _local_compile_c_args
micro_os_plus_iii_soc_bcm2837_dependency_compile_cpp_args = _local_compile_cpp_args

foreach name : _local_include_directories
  message('+ -I ' + name)
endforeach
foreach name : _local_sources + _local_compile_definitions + _local_compile_args + _local_compile_c_args + _local_compile_cpp_args + _local_link_args
  message('+ ' + name)
endforeach
message('> micro_os_plus_iii_soc_bcm2837_dependency')

# -----------------------------------------------------------------------------
# Alias.

micro_os_plus::devices_usb_dependency = declare_dependency(
  include_directories: include_directories(_local_include_directories),
  compile_args: _local_compile_args,
  sources: files(_local_sources),
  dependencies: _local_dependencies,
  link_args: _local_link_args,
  link_with: _local_link_with,
)

# Meson dependencies cannot differentiate between C and C++ compile args;
# they are therefore exposed as separate variables alongside the dependency.
micro_os_plus::devices_usb_dependency_compile_c_args = _local_compile_c_args
micro_os_plus::devices_usb_dependency_compile_cpp_args = _local_compile_cpp_args

foreach name : _local_include_directories
  message('+ -I ' + name)
endforeach
foreach name : _local_sources + _local_compile_definitions + _local_compile_args + _local_compile_c_args + _local_compile_cpp_args + _local_link_args
  message('+ ' + name)
endforeach
message('> micro_os_plus::devices_usb_dependency')

# -----------------------------------------------------------------------------

_local_compile_args = [] # Common C/C++ args.
_local_compile_c_args = [] # C only args.
_local_compile_cpp_args = [] # C++ only args.
_local_include_directories = []
_local_sources = []
_local_compile_definitions = []
_local_dependencies = []
_local_link_args = []
_local_link_with = []

_local_include_directories += [
  'soc/bcm2711/include',
]

# https://mesonbuild.com/Reference-manual_functions.html#declare_dependency
micro_os_plus_iii_soc_bcm2711_dependency = declare_dependency(
  include_directories: include_directories(_local_include_directories),
  compile_args: _local_compile_args,
  sources: files(_local_sources),
  dependencies: _local_dependencies,
  link_args: _local_link_args,
  link_with: _local_link_with,
)

# Meson dependencies cannot differentiate between C and C++ compile args;
# they are therefore exposed as separate variables alongside the dependency.
micro_os_plus_iii_soc_bcm2711_dependency_compile_c_args = _local_compile_c_args
micro_os_plus_iii_soc_bcm2711_dependency_compile_cpp_args = _local_compile_cpp_args

foreach name : _local_include_directories
  message('+ -I ' + name)
endforeach
foreach name : _local_sources + _local_compile_definitions + _local_compile_args + _local_compile_c_args + _local_compile_cpp_args + _local_link_args
  message('+ ' + name)
endforeach
message('> micro_os_plus_iii_soc_bcm2711_dependency')

# -----------------------------------------------------------------------------
# Alias.

micro_os_plus::devices_usb_dependency = declare_dependency(
  include_directories: include_directories(_local_include_directories),
  compile_args: _local_compile_args,
  sources: files(_local_sources),
  dependencies: _local_dependencies,
  link_args: _local_link_args,
  link_with: _local_link_with,
)

# Meson dependencies cannot differentiate between C and C++ compile args;
# they are therefore exposed as separate variables alongside the dependency.
micro_os_plus::devices_usb_dependency_compile_c_args = _local_compile_c_args
micro_os_plus::devices_usb_dependency_compile_cpp_args = _local_compile_cpp_args

foreach name : _local_include_directories
  message('+ -I ' + name)
endforeach
foreach name : _local_sources + _local_compile_definitions + _local_compile_args + _local_compile_c_args + _local_compile_cpp_args + _local_link_args
  message('+ ' + name)
endforeach
message('> micro_os_plus::devices_usb_dependency')

# -----------------------------------------------------------------------------

_local_compile_args = [] # Common C/C++ args.
_local_compile_c_args = [] # C only args.
_local_compile_cpp_args = [] # C++ only args.
_local_include_directories = []
_local_sources = []
_local_compile_definitions = []
_local_dependencies = []
_local_link_args = []
_local_link_with = []

_local_include_directories += [
  'drivers/$<IF:$<STREQUAL:${CMAKE_SYSTEM_PROCESSOR},aarch64>,aarch64,aarch32>/include',
]

_local_sources += [
  'drivers/$<IF:$<STREQUAL:${CMAKE_SYSTEM_PROCESSOR},aarch64>,aarch64,aarch32>/src/sd.cpp',
]

# The dependencies are single objects; enclose them in brackets,
# to append them as elements of the list.
_local_dependencies += [
  micro_os_plus_devices_storage_sd_dependency,
  micro_os_plus_devices_storage_posix_dependency,
]

# The dependencies' C/C++ args are lists; add them without brackets,
# to concatenate their elements rather than nest the lists.
_local_compile_c_args += micro_os_plus_devices_storage_sd_dependency_compile_c_args
_local_compile_cpp_args += micro_os_plus_devices_storage_sd_dependency_compile_cpp_args
_local_compile_c_args += micro_os_plus_devices_storage_posix_dependency_compile_c_args
_local_compile_cpp_args += micro_os_plus_devices_storage_posix_dependency_compile_cpp_args

# https://mesonbuild.com/Reference-manual_functions.html#declare_dependency
micro_os_plus_iii_devices_sd_posix_dependency = declare_dependency(
  include_directories: include_directories(_local_include_directories),
  compile_args: _local_compile_args,
  sources: files(_local_sources),
  dependencies: _local_dependencies,
  link_args: _local_link_args,
  link_with: _local_link_with,
)

# Meson dependencies cannot differentiate between C and C++ compile args;
# they are therefore exposed as separate variables alongside the dependency.
micro_os_plus_iii_devices_sd_posix_dependency_compile_c_args = _local_compile_c_args
micro_os_plus_iii_devices_sd_posix_dependency_compile_cpp_args = _local_compile_cpp_args

foreach name : _local_include_directories
  message('+ -I ' + name)
endforeach
foreach name : _local_sources + _local_compile_definitions + _local_compile_args + _local_compile_c_args + _local_compile_cpp_args + _local_link_args
  message('+ ' + name)
endforeach
message('> micro_os_plus_iii_devices_sd_posix_dependency')

# -----------------------------------------------------------------------------
# Alias.

micro_os_plus::devices_usb_dependency = declare_dependency(
  include_directories: include_directories(_local_include_directories),
  compile_args: _local_compile_args,
  sources: files(_local_sources),
  dependencies: _local_dependencies,
  link_args: _local_link_args,
  link_with: _local_link_with,
)

# Meson dependencies cannot differentiate between C and C++ compile args;
# they are therefore exposed as separate variables alongside the dependency.
micro_os_plus::devices_usb_dependency_compile_c_args = _local_compile_c_args
micro_os_plus::devices_usb_dependency_compile_cpp_args = _local_compile_cpp_args

foreach name : _local_include_directories
  message('+ -I ' + name)
endforeach
foreach name : _local_sources + _local_compile_definitions + _local_compile_args + _local_compile_c_args + _local_compile_cpp_args + _local_link_args
  message('+ ' + name)
endforeach
message('> micro_os_plus::devices_usb_dependency')

# -----------------------------------------------------------------------------

_local_compile_args = [] # Common C/C++ args.
_local_compile_c_args = [] # C only args.
_local_compile_cpp_args = [] # C++ only args.
_local_include_directories = []
_local_sources = []
_local_compile_definitions = []
_local_dependencies = []
_local_link_args = []
_local_link_with = []

_local_include_directories += [
  'drivers/$<IF:$<STREQUAL:${CMAKE_SYSTEM_PROCESSOR},aarch64>,aarch64,aarch32>/include',
]

_local_sources += [
  'drivers/$<IF:$<STREQUAL:${CMAKE_SYSTEM_PROCESSOR},aarch64>,aarch64,aarch32>/src/sd_sdhost.cpp',
]

_local_compile_definitions += [
  '-DSD_BACKEND_SDHOST',
]

# The dependencies are single objects; enclose them in brackets,
# to append them as elements of the list.
_local_dependencies += [
  micro_os_plus_devices_storage_sd_dependency,
  micro_os_plus_devices_storage_posix_dependency,
]

# The dependencies' C/C++ args are lists; add them without brackets,
# to concatenate their elements rather than nest the lists.
_local_compile_c_args += micro_os_plus_devices_storage_sd_dependency_compile_c_args
_local_compile_cpp_args += micro_os_plus_devices_storage_sd_dependency_compile_cpp_args
_local_compile_c_args += micro_os_plus_devices_storage_posix_dependency_compile_c_args
_local_compile_cpp_args += micro_os_plus_devices_storage_posix_dependency_compile_cpp_args

# https://mesonbuild.com/Reference-manual_functions.html#declare_dependency
micro_os_plus_iii_devices_sdhost_posix_dependency = declare_dependency(
  include_directories: include_directories(_local_include_directories),
  compile_args: _local_compile_args,
  sources: files(_local_sources),
  dependencies: _local_dependencies,
  link_args: _local_link_args,
  link_with: _local_link_with,
)

# Meson dependencies cannot differentiate between C and C++ compile args;
# they are therefore exposed as separate variables alongside the dependency.
micro_os_plus_iii_devices_sdhost_posix_dependency_compile_c_args = _local_compile_c_args
micro_os_plus_iii_devices_sdhost_posix_dependency_compile_cpp_args = _local_compile_cpp_args

foreach name : _local_include_directories
  message('+ -I ' + name)
endforeach
foreach name : _local_sources + _local_compile_definitions + _local_compile_args + _local_compile_c_args + _local_compile_cpp_args + _local_link_args
  message('+ ' + name)
endforeach
message('> micro_os_plus_iii_devices_sdhost_posix_dependency')

# -----------------------------------------------------------------------------
# Alias.

micro_os_plus::devices_usb_dependency = declare_dependency(
  include_directories: include_directories(_local_include_directories),
  compile_args: _local_compile_args,
  sources: files(_local_sources),
  dependencies: _local_dependencies,
  link_args: _local_link_args,
  link_with: _local_link_with,
)

# Meson dependencies cannot differentiate between C and C++ compile args;
# they are therefore exposed as separate variables alongside the dependency.
micro_os_plus::devices_usb_dependency_compile_c_args = _local_compile_c_args
micro_os_plus::devices_usb_dependency_compile_cpp_args = _local_compile_cpp_args

foreach name : _local_include_directories
  message('+ -I ' + name)
endforeach
foreach name : _local_sources + _local_compile_definitions + _local_compile_args + _local_compile_c_args + _local_compile_cpp_args + _local_link_args
  message('+ ' + name)
endforeach
message('> micro_os_plus::devices_usb_dependency')

# -----------------------------------------------------------------------------

_local_compile_args = [] # Common C/C++ args.
_local_compile_c_args = [] # C only args.
_local_compile_cpp_args = [] # C++ only args.
_local_include_directories = []
_local_sources = []
_local_compile_definitions = []
_local_dependencies = []
_local_link_args = []
_local_link_with = []

_local_include_directories += [
  'drivers/$<IF:$<STREQUAL:${CMAKE_SYSTEM_PROCESSOR},aarch64>,aarch64,aarch32>/include',
]

_local_sources += [
  'drivers/$<IF:$<STREQUAL:${CMAKE_SYSTEM_PROCESSOR},aarch64>,aarch64,aarch32>/src/usb_dwc2.cpp',
]

# https://mesonbuild.com/Reference-manual_functions.html#declare_dependency
micro_os_plus_iii_devices_usb_dependency = declare_dependency(
  include_directories: include_directories(_local_include_directories),
  compile_args: _local_compile_args,
  sources: files(_local_sources),
  dependencies: _local_dependencies,
  link_args: _local_link_args,
  link_with: _local_link_with,
)

# Meson dependencies cannot differentiate between C and C++ compile args;
# they are therefore exposed as separate variables alongside the dependency.
micro_os_plus_iii_devices_usb_dependency_compile_c_args = _local_compile_c_args
micro_os_plus_iii_devices_usb_dependency_compile_cpp_args = _local_compile_cpp_args

foreach name : _local_include_directories
  message('+ -I ' + name)
endforeach
foreach name : _local_sources + _local_compile_definitions + _local_compile_args + _local_compile_c_args + _local_compile_cpp_args + _local_link_args
  message('+ ' + name)
endforeach
message('> micro_os_plus_iii_devices_usb_dependency')

# -----------------------------------------------------------------------------
# Alias.

micro_os_plus::devices_usb_dependency = declare_dependency(
  include_directories: include_directories(_local_include_directories),
  compile_args: _local_compile_args,
  sources: files(_local_sources),
  dependencies: _local_dependencies,
  link_args: _local_link_args,
  link_with: _local_link_with,
)

# Meson dependencies cannot differentiate between C and C++ compile args;
# they are therefore exposed as separate variables alongside the dependency.
micro_os_plus::devices_usb_dependency_compile_c_args = _local_compile_c_args
micro_os_plus::devices_usb_dependency_compile_cpp_args = _local_compile_cpp_args

foreach name : _local_include_directories
  message('+ -I ' + name)
endforeach
foreach name : _local_sources + _local_compile_definitions + _local_compile_args + _local_compile_c_args + _local_compile_cpp_args + _local_link_args
  message('+ ' + name)
endforeach
message('> micro_os_plus::devices_usb_dependency')

# -----------------------------------------------------------------------------
