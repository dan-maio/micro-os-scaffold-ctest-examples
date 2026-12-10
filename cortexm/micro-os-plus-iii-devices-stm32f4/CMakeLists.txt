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
# `add_subdirectory("xpacks/@micro-os-plus/micro-os-plus-iii-devices-stm32f4")`
#
# This creates libraries that can be linked to a target with:
#
# ~~~
# target_link_libraries(your-target PUBLIC micro-os-plus::iii-soc-stm32f4xx-common)
# target_link_libraries(your-target PUBLIC micro-os-plus::iii-soc-stm32f411xe)
# target_link_libraries(your-target PUBLIC micro-os-plus::iii-soc-stm32f412rx)
# ~~~

# -----------------------------------------------------------------------------

# https://cmake.org/cmake/help/v3.20/
cmake_minimum_required (VERSION 3.20)
project (
  micro-os-plus-micro-os-plus-iii-devices-stm32f4
  DESCRIPTION
    "µOS++ III STMicroelectronics STM32F4 devices: CMSIS device headers, system and vectors"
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
add_library (
  micro-os-plus-iii-soc-stm32f4xx-common-interface INTERFACE EXCLUDE_FROM_ALL
)

target_include_directories (
  micro-os-plus-iii-soc-stm32f4xx-common-interface
  INTERFACE "soc/stm32f4xx/include" "soc/stm32f4xx/include/cmsis"
)

target_sources (
  micro-os-plus-iii-soc-stm32f4xx-common-interface
  INTERFACE "soc/stm32f4xx/src/system_stm32f4xx.c"
)

if (COMMAND xpack_display_target_lists)
  xpack_display_target_lists (micro-os-plus-iii-soc-stm32f4xx-common-interface)
endif ()

# -----------------------------------------------------------------------------
# Alias.

# https://cmake.org/cmake/help/v3.20/command/add_library.html#alias-libraries
add_library (
  micro-os-plus::iii-soc-stm32f4xx-common ALIAS
  micro-os-plus-iii-soc-stm32f4xx-common-interface
)
message (
  VERBOSE
  "> micro-os-plus::iii-soc-stm32f4xx-common -> micro-os-plus-iii-soc-stm32f4xx-common-interface"
)

# -----------------------------------------------------------------------------

# https://cmake.org/cmake/help/v3.20/command/add_library.html?highlight=interface#interface-libraries
# Visibility keywords: PRIVATE applies to the target itself; INTERFACE passes
# properties up to targets that link against it; PUBLIC does both.
add_library (
  micro-os-plus-iii-soc-stm32f411xe-interface INTERFACE EXCLUDE_FROM_ALL
)

target_sources (
  micro-os-plus-iii-soc-stm32f411xe-interface
  INTERFACE "soc/stm32f4xx/src/vectors_stm32f411xe.c"
)

target_link_libraries (
  micro-os-plus-iii-soc-stm32f411xe-interface
  INTERFACE "micro-os-plus::iii-soc-stm32f4xx-common"
)

if (COMMAND xpack_display_target_lists)
  xpack_display_target_lists (micro-os-plus-iii-soc-stm32f411xe-interface)
endif ()

# -----------------------------------------------------------------------------
# Alias.

# https://cmake.org/cmake/help/v3.20/command/add_library.html#alias-libraries
add_library (
  micro-os-plus::iii-soc-stm32f411xe ALIAS
  micro-os-plus-iii-soc-stm32f411xe-interface
)
message (
  VERBOSE
  "> micro-os-plus::iii-soc-stm32f411xe -> micro-os-plus-iii-soc-stm32f411xe-interface"
)

add_library (
  micro-os-plus::soc-stm32f411xe ALIAS
  micro-os-plus-iii-soc-stm32f411xe-interface
)
message (
  VERBOSE
  "> micro-os-plus::soc-stm32f411xe -> micro-os-plus-iii-soc-stm32f411xe-interface"
)

# -----------------------------------------------------------------------------

# https://cmake.org/cmake/help/v3.20/command/add_library.html?highlight=interface#interface-libraries
# Visibility keywords: PRIVATE applies to the target itself; INTERFACE passes
# properties up to targets that link against it; PUBLIC does both.
add_library (
  micro-os-plus-iii-soc-stm32f412rx-interface INTERFACE EXCLUDE_FROM_ALL
)

target_sources (
  micro-os-plus-iii-soc-stm32f412rx-interface
  INTERFACE "soc/stm32f4xx/src/vectors_stm32f412rx.c"
)

target_link_libraries (
  micro-os-plus-iii-soc-stm32f412rx-interface
  INTERFACE "micro-os-plus::iii-soc-stm32f4xx-common"
)

if (COMMAND xpack_display_target_lists)
  xpack_display_target_lists (micro-os-plus-iii-soc-stm32f412rx-interface)
endif ()

# -----------------------------------------------------------------------------
# Alias.

# https://cmake.org/cmake/help/v3.20/command/add_library.html#alias-libraries
add_library (
  micro-os-plus::iii-soc-stm32f412rx ALIAS
  micro-os-plus-iii-soc-stm32f412rx-interface
)
message (
  VERBOSE
  "> micro-os-plus::iii-soc-stm32f412rx -> micro-os-plus-iii-soc-stm32f412rx-interface"
)

add_library (
  micro-os-plus::soc-stm32f412rx ALIAS
  micro-os-plus-iii-soc-stm32f412rx-interface
)
message (
  VERBOSE
  "> micro-os-plus::soc-stm32f412rx -> micro-os-plus-iii-soc-stm32f412rx-interface"
)

# -----------------------------------------------------------------------------
