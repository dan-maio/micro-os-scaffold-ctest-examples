# -----------------------------------------------------------------------------
# One MangoPi MQ-Pro hardware test, loaded over JTAG: the image goes in through
# OpenOCD with T-Head HAD (openocd-riscv-d1-raw, the openocd-d1 wrapper) and
# the RP2040 pico-d1-probe, as the Eclipse project mango-pi-test-h523-mmu's
# launch "Debug (Pico RP2040 CMSIS-DAP, openocd-riscv-d1-raw)" does. Added to
# this workspace by hand (scripts/local-tests.txt keeps it); the suite's
# cmake/xfel-run.cmake is the same run, loaded over xfel.
#
#   cmake -DXFEL=<xfel> -DOPENOCD=<openocd-d1> -DOCD_CFG=<jtag/openocd-pico.cfg>
#         -DLOADER=<jtag|xfel> -DOBJCOPY=<objcopy> -DREADELF=<readelf>
#         -DELF=<image> -DWORK=<folder> -DSECS=<seconds> -P jtag-run.cmake
#
# UOS_MQPRO_LOADER=xfel in the environment (or -DLOADER=xfel) runs the suite's
# xfel-run.cmake instead: no JTAG, the microSD card may stay in.
#
# The board starts in FEL mode, as for xfel-run.cmake (USB-C OTG cable
# unplugged, microSD card out, plugged back in; every test leaves it in FEL).
# Per test:
#   1. xfel: the verdict cleared, the DDR set up, JTAG on the microSD pins
#      (xfel ddr d1, xfel jtag: the Eclipse project's scripts/prepare-d1.sh);
#   2. OpenOCD: halt, mango_pi_quiesce (interrupts off, MMU off, every trap to
#      M-mode at the entry), load_image <ELF>, resume at its entry, shutdown;
#   3. the test runs and resets into FEL, leaving its verdict in the RTC and
#      its console log in RAM, which xfel reads back, as in xfel-run.cmake:
#        RTC GP_DATA3 (0x0709010c) = 0x4d515052 ("MQPR")
#        RTC GP_DATA4 (0x07090110) = 0 PASS, 1 FAIL, 2 SKIP
# UART0 (the probe's CDC UART) is left to the user: it is never opened.
# -----------------------------------------------------------------------------

cmake_minimum_required (VERSION 3.20)

# The loader, chosen when the test runs: UOS_MQPRO_LOADER in the environment,
# else the build's (-DLOADER). xfel: the suite's xfel-run.cmake, unchanged (the
# microSD card may stay in).
set (_loader "${LOADER}")
if (NOT "$ENV{UOS_MQPRO_LOADER}" STREQUAL "")
  set (_loader "$ENV{UOS_MQPRO_LOADER}")
endif ()
if (_loader STREQUAL "xfel")
  include ("${CMAKE_CURRENT_LIST_DIR}/xfel-run.cmake")
  return ()
elseif (NOT _loader STREQUAL "jtag" AND NOT _loader STREQUAL "")
  message (FATAL_ERROR "UOS_MQPRO_LOADER=${_loader}: jtag or xfel.")
endif ()

# The SD card tests (-DNEEDS_CARD=1) cannot run over JTAG: the probe is wired
# to the microSD pins, so there is no card. They report SKIP; run them with
# UOS_MQPRO_LOADER=xfel and the card in.
if (NEEDS_CARD)
  message ("RESULT: SKIP (needs the microSD card: UOS_MQPRO_LOADER=xfel, card in)")
  return ()
endif ()

foreach (_v XFEL OPENOCD OCD_CFG READELF ELF WORK SECS)
  if (NOT DEFINED ${_v})
    message (FATAL_ERROR "jtag-run.cmake: ${_v} is not set.")
  endif ()
endforeach ()

set (_result_reg 0x0709010C)
set (_result_code 0x07090110)
set (_magic 1297174610) # 0x4d515052
set (_bb_base 0x58000000)
set (_bb_text 0x58000010)
set (_bb_max 65536)

file (MAKE_DIRECTORY "${WORK}")

# xfel <args...>; rc and output in _x_rc, _x_out.
macro (_xfel)
  execute_process (COMMAND "${XFEL}" ${ARGN}
                   OUTPUT_VARIABLE _x_out ERROR_VARIABLE _x_out
                   RESULT_VARIABLE _x_rc TIMEOUT 5)
endmacro ()

# Wait up to <seconds> for FEL to answer; _fel is TRUE when it did.
function (_wait_fel _seconds)
  string (TIMESTAMP _t0 "%s")
  set (_fel FALSE PARENT_SCOPE)
  while (TRUE)
    execute_process (COMMAND "${XFEL}" version OUTPUT_QUIET ERROR_QUIET
                     RESULT_VARIABLE _rc TIMEOUT 1)
    if (_rc STREQUAL "0")
      set (_fel TRUE PARENT_SCOPE)
      return ()
    endif ()
    string (TIMESTAMP _t "%s")
    math (EXPR _dt "${_t} - ${_t0}")
    if (_dt GREATER_EQUAL _seconds)
      return ()
    endif ()
    execute_process (COMMAND "${CMAKE_COMMAND}" -E sleep 0.5)
  endwhile ()
endfunction ()

# An xfel read32 value (its last word), as a decimal number, in <out>.
function (_read32 _addr _out)
  execute_process (COMMAND "${XFEL}" read32 ${_addr}
                   OUTPUT_VARIABLE _o ERROR_QUIET TIMEOUT 5)
  set (${_out} "" PARENT_SCOPE)
  if (_o MATCHES "(0x[0-9a-fA-F]+)[ \t\r\n]*$")
    math (EXPR _v "${CMAKE_MATCH_1}")
    set (${_out} "${_v}" PARENT_SCOPE)
  endif ()
endfunction ()

# FEL must answer.
_wait_fel (5)
if (NOT _fel)
  message (FATAL_ERROR
    "the board is not in FEL. Unplug the USB-C OTG cable, remove the microSD "
    "card, plug it back into the OTG port, then retry. A test that is still "
    "running never returns to the boot ROM by itself.")
endif ()

# Every test starts from a clean, xfel-reset system.
if ("$ENV{UOS_MQPRO_RESET}" STREQUAL "1")
  _xfel (reset)
  _wait_fel (60)
  if (NOT _fel)
    message (FATAL_ERROR
      "the board did not come back to FEL after xfel reset (is the microSD "
      "card removed? leave UOS_MQPRO_RESET unset: the tests return to FEL).")
  endif ()
endif ()

# Invalidate the verdict before the run.
_xfel (write32 ${_result_reg} 0)
_xfel (write32 ${_result_code} 0)

execute_process (COMMAND "${READELF}" -h "${ELF}" OUTPUT_VARIABLE _hdr)
if (NOT _hdr MATCHES "Entry point address: *(0x[0-9a-fA-F]+)")
  message (FATAL_ERROR "no entry point in ${ELF}.")
endif ()
set (_entry "${CMAKE_MATCH_1}")

message ("== MangoPi MQ-Pro over JTAG: ${ELF} (entry ${_entry}; UART untouched) ==")
_xfel (ddr d1)
if (NOT _x_rc STREQUAL "0")
  message (FATAL_ERROR "xfel ddr failed:\n${_x_out}")
endif ()
_xfel (jtag)
if (NOT _x_rc STREQUAL "0")
  message (FATAL_ERROR "xfel jtag failed:\n${_x_out}")
endif ()
# OpenOCD returns once the image is resumed; the test then runs on its own.
execute_process (
  COMMAND "${OPENOCD}" -f "${OCD_CFG}" -c init -c halt
          -c "mango_pi_quiesce ${_entry}" -c "load_image {${ELF}}"
          -c "resume ${_entry}" -c shutdown
  OUTPUT_VARIABLE _o_out ERROR_VARIABLE _o_out RESULT_VARIABLE _o_rc
  TIMEOUT 120)
file (WRITE "${WORK}/openocd.log" "${_o_out}")
if (NOT _o_rc STREQUAL "0" OR NOT _o_out MATCHES "downloaded [0-9]+ bytes")
  message (FATAL_ERROR
    "OpenOCD did not load the image (rc ${_o_rc}; is the pico-d1-probe "
    "plugged in, wired to the microSD pins?):\n${_o_out}")
endif ()
if (_o_out MATCHES "(downloaded [^\n]*)")
  message ("${CMAKE_MATCH_1}")
endif ()

# The test resets into FEL itself. Wait for it.
_wait_fel (${SECS})
if (NOT _fel)
  message (FATAL_ERROR
    "TIMEOUT after ${SECS} s: the test did not reset. Power-cycle the board "
    "(microSD card out) and retry.")
endif ()

_read32 (${_result_reg} _m)
_read32 (${_result_code} _c)

# The console log the test kept in RAM: magic 'BBLG', then the text,
# NUL-terminated. The test's reset took the DDR controller down: set it up
# again first.
set (_log "")
_xfel (ddr d1)
if (_x_rc STREQUAL "0")
  _read32 (${_bb_base} _bb)
  if (_bb STREQUAL "1111641159") # 0x42424C47
    set (_bb_file "${WORK}/blackbox.bin")
    execute_process (COMMAND "${XFEL}" read ${_bb_text} ${_bb_max} "${_bb_file}"
                     OUTPUT_QUIET ERROR_QUIET RESULT_VARIABLE _rc TIMEOUT 30)
    if (_rc STREQUAL "0")
      # CMake reads up to the first NUL: the end of the text.
      file (READ "${_bb_file}" _log)
      string (REPLACE "\r" "" _log "${_log}")
    endif ()
    if (_log STREQUAL "")
      set (_log "[blackbox: empty]")
    endif ()
  else ()
    set (_log "[blackbox: no log (the DDR did not keep it, or the image did not write one)]")
  endif ()
endif ()

# Leave a clean FEL for the next test.
if ("$ENV{UOS_MQPRO_RESET}" STREQUAL "1")
  _xfel (reset)
  _wait_fel (60)
endif ()

if (_log)
  message ("---- console log (from RAM, read over xfel) ----\n${_log}\n---- end of log ----")
endif ()

if (_m STREQUAL "" OR _c STREQUAL "")
  message (FATAL_ERROR "the test reset, but there is no RTC verdict.")
elseif (NOT _m EQUAL _magic)
  message (FATAL_ERROR "the test reset, but the RTC verdict is invalid (magic ${_m}).")
elseif (_c EQUAL 0)
  message ("\nRESULT: PASS (RTC)")
elseif (_c EQUAL 2)
  message ("\nRESULT: SKIP (RTC)")
else ()
  message ("\nRESULT: FAIL (RTC code ${_c})")
endif ()
