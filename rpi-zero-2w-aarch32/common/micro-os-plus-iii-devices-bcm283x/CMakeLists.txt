# -----------------------------------------------------------------------------
# DO NOT EDIT! Automatically generated from template file: xcdl-package.jsonc
#
# This file is part of the µOS++ project (https://micro-os-plus.github.io/).
# Copyright (c) 2021-2026 Liviu Ionescu. All rights reserved.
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
# `add_subdirectory("xpacks/@micro-os-plus/micro-os-plus-iii-devices-bcm283x")`
#
# This creates libraries that can be linked to a target with:
#
# ~~~
# target_link_libraries(your-target PUBLIC micro-os-plus::iii-soc-bcm2837)
# target_link_libraries(your-target PUBLIC micro-os-plus::iii-soc-bcm2711)
# target_link_libraries(your-target PUBLIC micro-os-plus::iii-devices-sd-posix)
# target_link_libraries(your-target PUBLIC micro-os-plus::iii-devices-sdhost-posix)
# target_link_libraries(your-target PUBLIC micro-os-plus::iii-devices-usb)
# ~~~

# -----------------------------------------------------------------------------

# https://cmake.org/cmake/help/v3.20/
cmake_minimum_required (VERSION 3.20)
project (
  micro-os-plus-micro-os-plus-iii-devices-bcm283x
  DESCRIPTION
    "µOS++ III Broadcom BCM283x devices: BCM2837 and BCM2711 SoC support, SD and USB drivers"
  LANGUAGES C CXX ASM
)

# To access the optional functions, include the
# `cmake/micro-os-plus-build-helper.cmake` file from the
# `@micro-os-plus/build-helper` package.

if (COMMAND xpack_get_package_name_and_version)
  xpack_get_package_name_and_version (
    "${CMAKE_CURRENT_SOURCE_DIR}/package.json"
  )
  message (
    VERBOSE
    "Processing xpm package ${PACKAGE_JSON_NAME}@${PACKAGE_JSON_VERSION}..."
  )
endif ()

# -----------------------------------------------------------------------------

# Interface libraries are the main targets, which consumers (like embedded
# applications) link against. It defines the public API and properties of the
# library; sources are propagated to and compiled by each consumer.

# They are aliased using namespaced syntax (Project::Target). This is the
# canonical pattern for consumption via target_link_libraries(), whether the
# dependency is added via add_subdirectory(), FetchContent, or an installed
# package via find_package(). Using "::" lets CMake detect an invalid or
# misspelled target name at configure time, rather than silently passing it
# through to the linker as a plain string or flag. Note: alias targets are
# read-only; properties must be set on the underlying target, not on the alias
# itself.

# https://cmake.org/cmake/help/v3.20/command/add_library.html?highlight=interface#interface-libraries
# Visibility keywords: PRIVATE applies to the target itself; INTERFACE passes
# properties up to targets that link against it; PUBLIC does both.
add_library (micro-os-plus-iii-soc-bcm2837-interface INTERFACE EXCLUDE_FROM_ALL)

target_include_directories (
  micro-os-plus-iii-soc-bcm2837-interface INTERFACE "soc/bcm2837/include"
)

if (COMMAND xpack_display_target_lists)
  xpack_display_target_lists (micro-os-plus-iii-soc-bcm2837-interface)
endif ()

# -----------------------------------------------------------------------------
# Alias.

# https://cmake.org/cmake/help/v3.20/command/add_library.html#alias-libraries
add_library (
  micro-os-plus::iii-soc-bcm2837 ALIAS micro-os-plus-iii-soc-bcm2837-interface
)
message (
  VERBOSE
  "> micro-os-plus::iii-soc-bcm2837 -> micro-os-plus-iii-soc-bcm2837-interface"
)

add_library (
  micro-os-plus::soc-bcm2837 ALIAS micro-os-plus-iii-soc-bcm2837-interface
)
message (
  VERBOSE
  "> micro-os-plus::soc-bcm2837 -> micro-os-plus-iii-soc-bcm2837-interface"
)

# -----------------------------------------------------------------------------

# https://cmake.org/cmake/help/v3.20/command/add_library.html?highlight=interface#interface-libraries
# Visibility keywords: PRIVATE applies to the target itself; INTERFACE passes
# properties up to targets that link against it; PUBLIC does both.
add_library (micro-os-plus-iii-soc-bcm2711-interface INTERFACE EXCLUDE_FROM_ALL)

target_include_directories (
  micro-os-plus-iii-soc-bcm2711-interface INTERFACE "soc/bcm2711/include"
)

if (COMMAND xpack_display_target_lists)
  xpack_display_target_lists (micro-os-plus-iii-soc-bcm2711-interface)
endif ()

# -----------------------------------------------------------------------------
# Alias.

# https://cmake.org/cmake/help/v3.20/command/add_library.html#alias-libraries
add_library (
  micro-os-plus::iii-soc-bcm2711 ALIAS micro-os-plus-iii-soc-bcm2711-interface
)
message (
  VERBOSE
  "> micro-os-plus::iii-soc-bcm2711 -> micro-os-plus-iii-soc-bcm2711-interface"
)

add_library (
  micro-os-plus::soc-bcm2711 ALIAS micro-os-plus-iii-soc-bcm2711-interface
)
message (
  VERBOSE
  "> micro-os-plus::soc-bcm2711 -> micro-os-plus-iii-soc-bcm2711-interface"
)

# -----------------------------------------------------------------------------

# https://cmake.org/cmake/help/v3.20/command/add_library.html?highlight=interface#interface-libraries
# Visibility keywords: PRIVATE applies to the target itself; INTERFACE passes
# properties up to targets that link against it; PUBLIC does both.
add_library (
  micro-os-plus-iii-devices-sd-posix-interface INTERFACE EXCLUDE_FROM_ALL
)

target_include_directories (
  micro-os-plus-iii-devices-sd-posix-interface
  INTERFACE
    "drivers/$<IF:$<STREQUAL:${CMAKE_SYSTEM_PROCESSOR},aarch64>,aarch64,aarch32>/include"
)

target_sources (
  micro-os-plus-iii-devices-sd-posix-interface
  INTERFACE
    "drivers/$<IF:$<STREQUAL:${CMAKE_SYSTEM_PROCESSOR},aarch64>,aarch64,aarch32>/src/sd.cpp"
)

target_link_libraries (
  micro-os-plus-iii-devices-sd-posix-interface
  INTERFACE "micro-os-plus::devices-storage-sd"
            "micro-os-plus::devices-storage-posix"
)

if (COMMAND xpack_display_target_lists)
  xpack_display_target_lists (micro-os-plus-iii-devices-sd-posix-interface)
endif ()

# -----------------------------------------------------------------------------
# Alias.

# https://cmake.org/cmake/help/v3.20/command/add_library.html#alias-libraries
add_library (
  micro-os-plus::iii-devices-sd-posix ALIAS
  micro-os-plus-iii-devices-sd-posix-interface
)
message (
  VERBOSE
  "> micro-os-plus::iii-devices-sd-posix -> micro-os-plus-iii-devices-sd-posix-interface"
)

add_library (
  micro-os-plus::devices-sd-posix ALIAS
  micro-os-plus-iii-devices-sd-posix-interface
)
message (
  VERBOSE
  "> micro-os-plus::devices-sd-posix -> micro-os-plus-iii-devices-sd-posix-interface"
)

# -----------------------------------------------------------------------------

# https://cmake.org/cmake/help/v3.20/command/add_library.html?highlight=interface#interface-libraries
# Visibility keywords: PRIVATE applies to the target itself; INTERFACE passes
# properties up to targets that link against it; PUBLIC does both.
add_library (
  micro-os-plus-iii-devices-sdhost-posix-interface INTERFACE EXCLUDE_FROM_ALL
)

target_include_directories (
  micro-os-plus-iii-devices-sdhost-posix-interface
  INTERFACE
    "drivers/$<IF:$<STREQUAL:${CMAKE_SYSTEM_PROCESSOR},aarch64>,aarch64,aarch32>/include"
)

target_sources (
  micro-os-plus-iii-devices-sdhost-posix-interface
  INTERFACE
    "drivers/$<IF:$<STREQUAL:${CMAKE_SYSTEM_PROCESSOR},aarch64>,aarch64,aarch32>/src/sd_sdhost.cpp"
)

target_compile_definitions (
  micro-os-plus-iii-devices-sdhost-posix-interface
  INTERFACE "SD_BACKEND_SDHOST"
)

target_link_libraries (
  micro-os-plus-iii-devices-sdhost-posix-interface
  INTERFACE "micro-os-plus::devices-storage-sd"
            "micro-os-plus::devices-storage-posix"
)

if (COMMAND xpack_display_target_lists)
  xpack_display_target_lists (micro-os-plus-iii-devices-sdhost-posix-interface)
endif ()

# -----------------------------------------------------------------------------
# Alias.

# https://cmake.org/cmake/help/v3.20/command/add_library.html#alias-libraries
add_library (
  micro-os-plus::iii-devices-sdhost-posix ALIAS
  micro-os-plus-iii-devices-sdhost-posix-interface
)
message (
  VERBOSE
  "> micro-os-plus::iii-devices-sdhost-posix -> micro-os-plus-iii-devices-sdhost-posix-interface"
)

add_library (
  micro-os-plus::devices-sdhost-posix ALIAS
  micro-os-plus-iii-devices-sdhost-posix-interface
)
message (
  VERBOSE
  "> micro-os-plus::devices-sdhost-posix -> micro-os-plus-iii-devices-sdhost-posix-interface"
)

# -----------------------------------------------------------------------------

# https://cmake.org/cmake/help/v3.20/command/add_library.html?highlight=interface#interface-libraries
# Visibility keywords: PRIVATE applies to the target itself; INTERFACE passes
# properties up to targets that link against it; PUBLIC does both.
add_library (micro-os-plus-iii-devices-usb-interface INTERFACE EXCLUDE_FROM_ALL)

target_include_directories (
  micro-os-plus-iii-devices-usb-interface
  INTERFACE
    "drivers/$<IF:$<STREQUAL:${CMAKE_SYSTEM_PROCESSOR},aarch64>,aarch64,aarch32>/include"
)

target_sources (
  micro-os-plus-iii-devices-usb-interface
  INTERFACE
    "drivers/$<IF:$<STREQUAL:${CMAKE_SYSTEM_PROCESSOR},aarch64>,aarch64,aarch32>/src/usb_dwc2.cpp"
)

if (COMMAND xpack_display_target_lists)
  xpack_display_target_lists (micro-os-plus-iii-devices-usb-interface)
endif ()

# -----------------------------------------------------------------------------
# Alias.

# https://cmake.org/cmake/help/v3.20/command/add_library.html#alias-libraries
add_library (
  micro-os-plus::iii-devices-usb ALIAS micro-os-plus-iii-devices-usb-interface
)
message (
  VERBOSE
  "> micro-os-plus::iii-devices-usb -> micro-os-plus-iii-devices-usb-interface"
)

add_library (
  micro-os-plus::devices-usb ALIAS micro-os-plus-iii-devices-usb-interface
)
message (
  VERBOSE
  "> micro-os-plus::devices-usb -> micro-os-plus-iii-devices-usb-interface"
)

# -----------------------------------------------------------------------------
