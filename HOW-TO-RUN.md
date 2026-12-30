# The µTest++ test workspaces

This repository is on GitHub, `dan-maio/micro-os-scaffold-ctest-examples`,
with a local bare backup; `WORKING-WITH-REMOTE.md` describes cloning,
pulling and pushing.

This folder holds ten workspaces. The first nine were scaffolded from the restructured source
(kernel and harness in `micro-os-plus-iii/`, ports by architecture) on
2026-11-24, from the local workspace
`/home/dan/Desktop/micro-os-plu-iii-smp-pr-github` (branch
`align/smp-upstream`). The first six are the earlier workspaces,
re-scaffolded; `luckfox-lyra` and the two `*-usb-stdcpp` workspaces were
added later that day. On 2026-11-26 all nine were re-scaffolded from the
published source, `https://github.com/dan-maio/micro-os-plus-iii-smp2.git`
(commit `be5c50da`, ports as submodules; again from `6284b489` after that
day's documentation fixes): the kernel, port and device
sources came out identical, every build passed, and `scaffold.json` now
records that URL. On 2026-12-10 all nine were re-scaffolded from the SMP
suite, `micro-os-plus-iii-suite` (branch `smp`, commit `d409c16`, kernel
`0d4b24ef`), from its local checkout
`/home/dan/Work_SMP/micro-os-plus-iii-suite`: every build passed, and every
QEMU case passed (the boards were not run that day). Their `scaffold.json`
now records that folder. On 2026-12-11 a tenth, `riscv-mangopi-mq-pro`
(the first RISC-V one), was scaffolded from the same suite commit. On
2026-12-30 all ten were re-scaffolded from the suite's branch
`smp-development-8.1` (upstream's 8.1 kernel line with the SMP layer;
suite `41693b8`, kernel `1f9ef2d7`): every build passed, the 35 emulated
cases passed (Pico 2 1/1, Pi 4 B 7/7, Zero 2 W AArch32 5/5 and 9/9,
AArch64 4/4 and 9/9), and the Luckfox Lyra passed on the board (below).
The third-party xPacks now come from the suite's `external/` (the Pico 2's
`arm-cmsis-core` moved from `3rd-party/` to `external/`), and the 8.1
kernel no longer carries its `docs/`, `scripts/` and `inspiration/`
folders. The workspaces keep the layout below, whichever source they come
from:

```text
<workspace>/
  micro-os-plus-iii/            kernel; tests/ is the harness, pruned
    tests/platforms/<platform>/ the board: code, linker script, openocd.cfg, tests/
    tests/mtp/                  µTest++ board support
  <arch>/micro-os-plus-iii-*/   the port and device packages
  external/<vendor>/<name>/     third-party xPacks the build folder links
                                (pico2-smp-stdcpp: arm-cmsis-core)
  third_party/                  micro-test-plus/, stateos-stdc++/
  run.sh                        the one entry point
  scripts/env.sh                tool and library paths (generated)
  scripts/local-tests.txt       the hand-made tests (where there are some)
```

The workspaces:

- `micro-os-scaffold-ctest-examples/` (this folder): WeAct F411CE, Cortex-M4.
  It runs `mos-test1`, `mtp-example` and `mtp-args`, on hardware only.
- `rpi4b-smp/`: Raspberry Pi 4 B, AArch64, 4 cores.
  - `clock-test` and the µTest++ tests `mtp-example`, `mtp-args`, `mtp-smp`,
    `mtp-eth-net` and `mtp-stdcpp`.
  - The local test `smp_test4`: the StateOS stdc++ port described in
    `rpi4b-smp/STDCXX.md`/`.pdf`.
  - Under QEMU: 7/7 passed. `mtp-eth-net` skips under QEMU, by design.
- `pico2-smp-stdcpp/`: Raspberry Pi Pico 2 (RP2350, 2x Cortex-M33).
  - `smp-test4`, the µTest++ tests (hardware only on this board), and the
    local test `smp-stdcpp-test`.
  - `smp-stdcpp-test` runs single-core under QEMU (passed) and on both cores
    on the board.
- `weactf411-spi-stdcpp/`: WeAct F411CE.
  - `spi-pipeline`, the µTest++ tests and the local test `spi-stdcpp-test`:
    the stdc++ package plus the board's SPI NOR flash (JEDEC ID, all
    transports, scratch sector write/restore).
  - Hardware only.
- `rpi-zero-2w-aarch64/`: Raspberry Pi Zero 2 W, AArch64.
  - `smp-mat-test`, `mtp-example`, `mtp-smp` and `mtp-args`; since
    2026-12-30 also the Wi-Fi tests `wifi-net` and `wifi-tcp-server`
    (`--select aarch64-rpi-zero-2w.smp-mat-test,aarch64-rpi-zero-2w.wifi-net,aarch64-rpi-zero-2w.wifi-tcp-server`).
  - Under QEMU: 4/4 passed (the Wi-Fi tests report SKIP there).
  - The Wi-Fi settings and `wifi-tcp-host.py` as for the AArch32 workspace
    below.
- `rpi-zero-2w-aarch32/`: Raspberry Pi Zero 2 W, AArch32 (4x Cortex-A53 in
  32-bit mode).
  - `smp-mat-test`, `mtp-example`, `mtp-args`, `mtp-smp` and `mtp-stdcpp`;
    since 2026-12-30 also the Wi-Fi tests `wifi-net` and `wifi-tcp-server`
    (`--select aarch32-rpi-zero-2w.smp-mat-test,aarch32-rpi-zero-2w.wifi-net,aarch32-rpi-zero-2w.wifi-tcp-server`).
  - Under QEMU: 5/5 passed (the Wi-Fi tests report SKIP there).
  - The Wi-Fi tests need `WIFI_TEST_SSID`, `WIFI_TEST_PASS` (and
    `WIFI_TEST_GATEWAY`) in the build folder's CMake cache, never in a
    committed file: `UOS_CMAKE_ARGS="-D WIFI_TEST_SSID=... -D
    WIFI_TEST_PASS=..." ./run.sh build`, with the values read from a
    git-ignored file inside the same command.
  - `wifi-tcp-server` waits 60 s for the PC: find the board by ping (its
    DHCP lease, or a Raspberry Pi MAC `88:a2:9e` in `ip neigh`), then run
    `.../tests/wifi-tcp-server/wifi-tcp-host.py <address>`. Do not open a
    TCP connection to port 7 to check that it is up: the test serves one
    client, takes that one, and passes on it (1 byte), and the real
    transfer then gets no echo.

- `luckfox-lyra/`: Luckfox Lyra (Rockchip RK3506, 3x Cortex-A7, AArch32),
  WCH-Link probe (SWD), hardware only.
  - The whole platform: the 8 Lyra tests (`smp_test5` to `smp_test7`,
    `smp_test_int` to `smp_test_int5`) and the 13 shared ones.
  - On the board (2026-11-24): 21/21 passed, each run on its own with a
    5-minute cap (16 s to 271 s per test).
  - `smp_test6` and `smp_test7` are USB tests. Their host tool is
    `micro-os-plus-iii/tests/platforms/aarch32-luckfox-lyra/tests/smp_test6/host/`
    (`make`, then `output/usb_test_host --big <file>`). A 1 MiB file sent
    during `smp_test7` echoed back identical for its first 512 KiB, until
    the test ended.
  - µTest++ (`mtp-args`, `mtp-example`, `mtp-smp`) on the board
    (2026-11-24): 10/10, 27/27, and 75/75 with a 2.88x speed-up on
    3 cores. `smp_test0` passes alongside.
  - The fix that makes µTest++ work here is in
    `micro-os-plus-iii/tests/platforms/aarch32-luckfox-lyra/openocd.cfg`.
    It is now in the source repository too (commit `06d365fe` on
    `align/smp-upstream`), so a re-scaffold brings it.
    - With many semihosting calls (µTest++'s console lines and report
      file), OpenOCD's background polling sometimes stopped noticing that
      core 0 had halted at a semihosting trap. The core waited, OpenOCD
      still reported it as running, and the test hung until its timeout.
      Core 0's debug registers confirmed it (halted, by the SVC vector
      catch), and a single poll served the call.
    - A Tcl timer in the config now polls core 0 every 100 ms.
    - Without it, `mtp-args` and a 32 KiB semihosting file test hung;
      with it, they pass.
  - Each semihosting call costs about 0.55 s through the WCH-Link (its
    USB HID transfers), so a µTest++ test takes minutes: `mtp-args` 148 s,
    `mtp-example` 196 s, `mtp-smp` 378 s.
  - The source gives each Lyra hardware case a 1200 s CTest timeout, which
    only matters when a test hangs.
  - Again on 2026-12-10, from the SMP suite (`d409c16`, kernel
    `0d4b24ef`): all 24 hardware cases passed (the 8 Lyra tests, the 13
    shared ones, the 3 µTest++ ones), each after its reset fixture.
    - `mtp-args` 10/10 (148 s), `mtp-example` 27/27 (196 s), `mtp-smp`
      75/75 (378 s), speed-up 2.90x on 3 cores (349 ms on one core,
      120 ms on three).
    - `smp_test6` and `smp_test7` driven from the host: a random 64 KiB
      file with `usb_test_host --big`, echoed back identical for both.
    - In the first full run `mtp-example` hung at its end: the board had
      printed `RESULT: PASS` on the UART (35.8 s), but the semihosting copy
      that CTest waits for never came, the keep-alive poll
      notwithstanding. Alone it then passed; the other 23 did not hang.
  - Again on 2026-12-30, from the suite's `smp-development-8.1`
    (`41693b8`, kernel `1f9ef2d7`), with `./run.sh --hwd-only`: all 24
    hardware cases passed, 48/48 with their reset fixtures (1720 s). The
    platform now also has the shared SD card tests `sd_test` (17.2 s) and
    `smp-mat-sdcard-test` (18.5 s).
    - `mtp-args` 10/10 (150 s), `mtp-example` 27/27 (200 s), `mtp-smp`
      75/75 (379 s), speed-up 2.83x on 3 cores (349 ms on one core,
      123 ms on three).
    - `smp_test6` (75 s) and `smp_test7` (36 s) driven from the host: a
      random 64 KiB file with `usb_test_host --big`, echoed back identical
      for both.
    - A first run that day was spoilt by a run of another workspace: a
      bare `./run.sh` in the WeAct workspaces ran their hardware cases (the
      old fallback) and opened OpenOCD on the Lyra's WCH-Link, the only
      CMSIS-DAP probe attached. The Lyra load failed with "CMSIS-DAP
      command mismatch" and `mtp-example` hung. `run.sh` no longer does
      that ("One command" below); the clean run above had nothing else on
      the probe.
  - Driving the USB tests: build the host tool once (`make` in
    `.../tests/smp_test6/host/`), start the test, wait for the gadget
    (`lsusb -d 2207:0019`, "Lyra USB-SD Logger"), then run
    `output/usb_test_host --big <file>`; the echo is saved as
    `<file>.bak`. `smp_test6` passes once the host configures the gadget
    (Linux does it on enumeration), then gives the tool 60 s, so it passes
    without the tool too; `smp_test7` waits up to 120 s for it.

- `rpi-zero-2w-aarch64-usb-stdcpp/`: Raspberry Pi Zero 2 W, AArch64,
  USB gadget + SD card.
  - `usb_test`, `sd_test`, the µTest++ tests and `mtp-stdcpp` from the
    source.
  - The local test `usb-sd-stdcpp`: `usb_test`'s device, protocol and SD
    storage, with the application written on the stdc++ package:
    - `std::thread` for every thread;
    - mutex/condition-variable channels;
    - `std::promise`/`std::future` for the SD requests;
    - `std::async` for the CRC;
    - `std::chrono` for the timings;
    - `std::atomic` for the core tally.
  - The same host apps drive it (`host_xfer.py`, `send_file.py`, in its
    folder).
  - Under QEMU: 7/7 passed (the USB tests report SKIP, no device mode).
  - On the board (2026-11-24):
    - `host_xfer.py`'s full matrix (0 B to 1 MiB) passed PUT, GET, LIST and
      the CRCs in 7 to 9 s: 19 commands, 4 cores active, `RESULT: PASS`;
    - a random 1 MiB file matched byte for byte.
  - The test prints a short UART dump of each stored file, so replies are
    immediate. `usb_test`'s full dump of a 1 MiB file takes about
    5 minutes, which outlasts the host's 120 s wait.
  - The test found a USB driver bug: a receive buffer sharing its last
    cache line with other data lost the last 48 bytes of each 1 MiB
    transfer. It is fixed in the source's bcm283x device package
    (`027acb3`: the driver receives into its own aligned buffer). The
    test's `README.md` has the details.
  - Again on 2026-12-10, from the SMP suite (`d409c16`, kernel
    `0d4b24ef`): 7/7 on the board, each after its reset fixture.
    - `mtp-args` 10/10, `mtp-example` 27/27, `mtp-smp` 78/78 (3.84x,
      561 ms and 146 ms), `mtp-stdcpp` 75/75, `sd_test` passed.
    - `usb-sd-stdcpp` (local): `host_xfer.py`'s full matrix (0 B to
      1 MiB), every round trip matched, 7.5 s.
    - `usb_test`: `host_xfer.py --sizes 0,1,511,512,513,1024,65536`, every
      round trip matched, 38 s. Without 1 MiB: its console dump of a
      1 MiB file takes about 5 minutes (the suite's `host_xfer.py` waits
      for it).
  - Again on 2026-12-30, from the suite's `smp-development-8.1`
    (`41693b8`, kernel `1f9ef2d7`), the same probe (`PROBE=cmsis-dap`,
    `UOS_HW_ADAPTER_SERIAL=E46268C3571E0D36`): 7/7 on the board, each
    after its reset fixture, in three runs.
    - Without USB (`-R 'mtp-(args|example|smp|stdcpp)-hwd|sd_test-hwd'`):
      10/10 with the fixtures (272 s); `mtp-args` 10/10, `mtp-example`
      27/27, `mtp-smp` 78/78 (3.84x, 561 ms and 146 ms), `mtp-stdcpp`
      75/75, `sd_test` passed.
    - `usb_test`: `host_xfer.py --sizes 0,1,511,512,513,1024,65536`, every
      round trip matched (17.3 s), `RESULT: PASS`; the test 37.6 s.
    - `usb-sd-stdcpp` (local): `host_xfer.py`'s full matrix (0 B to
      1 MiB), every round trip matched (7.3 s), `RESULT: PASS`; the test
      32.4 s.
  - Driving the USB tests: start the test (`./run.sh --no-build -R
    usb_test-hwd`), wait for the gadget (`lsusb -d 1d6b:0104`) to come back
    after the reset, then run `host_xfer.py` from the test's folder.
    `host_xfer.py` ends the test itself (its last PING terminates); a
    `send_file.py --terminate` after it fails, the board having stopped.

- `rpi-zero-2w-aarch32-usb-stdcpp/`: the same as the previous workspace, on
  the Zero 2 W in AArch32 mode.
  - `usb_test`, `sd_test`, µTest++, `mtp-stdcpp`, and the local test
    `usb-sd-stdcpp`. Its code is the same as the AArch64 one, with 16 KiB
    `std::thread` stacks (`STATEOS_STDCPP_THREAD_STACK_BYTES=16384`;
    the stdc++ default is 4 KiB outside AArch64).
  - JTAG at 10000 kHz: the workspace keeps its own `bcm2837-aarch32.cfg`
    (`keep` in `scripts/local-tests.txt`).
  - Under QEMU: 7/7 passed (the USB tests report SKIP).
  - On the board (2026-11-24):
    - `host_xfer.py`'s full matrix (0 B to 1 MiB) passed in 3.5 s:
      19 commands, 4 cores active, `RESULT: PASS`;
    - a random 1 MiB file matched byte for byte, with the board's CRC equal
      to the host's.
  - This confirms the bcm283x USB driver fix (`027acb3`) for the AArch32
    driver too.
  - Again on 2026-12-10, from the SMP suite (`d409c16`, kernel
    `0d4b24ef`): 7/7 on the board at the first run with the board booted
    in 32-bit mode, each after its reset fixture, no JTAG errors.
    - `mtp-args` 10/10, `mtp-example` 27/27, `mtp-smp` 78/78 (3.93x,
      673 ms and 171 ms), `mtp-stdcpp` 75/75, `sd_test` passed.
    - `usb_test`: `host_xfer.py --sizes 0,1,511,512,513,1024,65536`, every
      round trip matched, 34 s; `usb-sd-stdcpp` (local): the full matrix
      to 1 MiB, every round trip matched, 7.3 s. Driven as for the AArch64
      workspace above.
  - Again on 2026-12-30, from the suite's `smp-development-8.1`
    (`41693b8`, kernel `1f9ef2d7`), the board in 32-bit mode, the same
    probe: 7/7 on the board, each after its reset fixture. Without USB:
    10/10 with the fixtures (234 s; `mtp-args` 10/10, `mtp-example` 27/27,
    `mtp-smp` 78/78 at 3.86x, `mtp-stdcpp` 75/75, `sd_test` passed);
    `usb_test` with `host_xfer.py --sizes 0,1,511,512,513,1024,65536`,
    every round trip matched (16.9 s); `usb-sd-stdcpp` (local) with the
    full matrix to 1 MiB, every round trip matched (4.4 s).
  - The AArch32 workspaces need the board booted in 32-bit mode. Booted in
    64-bit mode (after the AArch64 tests), OpenOCD reports the cores
    "halted in AArch64 state ... EL2H" instead of "ARM state ...
    Hypervisor"; it loads the 32-bit image, resumes, and the link fails
    ("error writing USB data", "CMSIS-DAP command CMD_DAP_JTAG_SEQ
    failed"); the next reset fixtures then fail too. Three attempts failed
    this way on 2026-12-10, and a probe reset (`usbreset`) did not help.

- `riscv-mangopi-mq-pro/`: MangoPi MQ-Pro (Allwinner D1, one T-Head C906,
  RV64GC), hardware only; added 2026-12-11.
  - The whole platform: 22 hardware cases (its 12 board tests, the 4
    portable SD card tests `sd_test`, `smp-mat-sdcard-test`, `smp-num-test`
    and `smp-pipeline-test`, and upstream's 6 suites; `semihosting-test` is
    QEMU-only and this platform has no QEMU cases). Re-scaffolded
    2026-12-11 from the suite's `82215b5` (kernel `5a89ddaa`), which added
    the SD card tests: the card is `/dev/sd` through the board's SDC0
    driver, and its FAT partition (MBR or GPT) is mounted at `/sd/`; the
    tests write only in `/sd/tests/`. No µTest++: its board support needs a debugger for
    the command line and the report, and this board has none.
  - The suite's runner, `cmake/xfel-run.cmake`, uses no debugger: it loads
    each image with `xfel` (the Allwinner FEL USB loader, `/usr/bin/xfel`);
    the test writes its verdict to the RTC and resets into FEL, and xfel
    reads it back. The board must be in FEL mode before a run: microSD
    card out, USB-C OTG cable unplugged and plugged back in (`xfel version`
    then answers), or with a card, as below. Every test leaves it in FEL
    for the next. This workspace loads over JTAG by default (below).
  - `wifi-net` and `wifi-ram-disk` need the Wi-Fi network: set
    `WIFI_TEST_SSID` and `WIFI_TEST_PASS` (and `WIFI_TEST_GATEWAY`,
    `WIFI_TEST_PEER`) in the build folder's CMake cache, never in a
    committed file. `wifi-ram-disk` starts its host script itself.
  - Its `tests.cmake` compiles two folders of the VisionFive 2 Lite
    platform (`tests/vf2-wifi-ram-disk/`, `tests/emmc-fs-test/`); the
    workspace keeps just those, under
    `micro-os-plus-iii/tests/platforms/riscv-visionfive2-lite/`.
  - Loaded over JTAG in this workspace (2026-12-11), as the Eclipse
    project `mango-pi-test-h523-mmu`'s launch "Debug (Pico RP2040
    CMSIS-DAP, openocd-riscv-d1-raw)" does:
    - OpenOCD with T-Head HAD (`openocd-riscv-d1-raw`, its `openocd-d1`
      wrapper in `~/Downloads/openocd-riscv-d1-raw/openocd-install/bin/`,
      the cache's `UOS_MQPRO_OPENOCD`) and the RP2040 pico-d1-probe
      (CMSIS-DAP v2, USB `1209:0001`, 31.25 MHz), wired to the microSD
      pins;
    - per test, `cmake/jtag-run.cmake`: `xfel ddr d1` and `xfel jtag`
      (JTAG on the microSD pins), then OpenOCD with
      `jtag/openocd-pico.cfg`: halt, `mango_pi_quiesce`, `load_image`,
      resume at the entry; the verdict and the console log are read back
      over xfel after the test's reset into FEL, as before;
    - no microSD card with JTAG (the probe is on its pins): the 4 SD card
      tests report SKIP there (`jtag-run.cmake`, `-DNEEDS_CARD=1` from
      `artefacts.cmake`); run them with xfel and the card in.
  - Two configurations, chosen when the tests run:
    - JTAG (the default): `./run.sh --hwd-only`; the pico-d1-probe on the
      microSD pins, no card;
    - xfel with the microSD card: `UOS_MQPRO_LOADER=xfel ./run.sh
      --hwd-only` runs the suite's `cmake/xfel-run.cmake` unchanged (no
      probe). With a card the boot ROM boots it after a plain reset, so put
      the board in FEL from the card's own image (the suite's
      `tests/README.md`, "Keeping the microSD card inserted"); each test
      resets back into FEL itself. No xfel reset (`UOS_MQPRO_RESET` unset).
      `wifi-net`'s SD thread then reports the card, and the 4 SD card
      tests run.
    - `-D UOS_MQPRO_LOADER=xfel` at configure time makes xfel the default.
  - `scripts/local-tests.txt` keeps `jtag/`, `cmake/jtag-run.cmake` and
    `cmake/artefacts.cmake` across re-scaffolds.
  - On the board over xfel with the microSD card in (2026-12-11,
    `UOS_MQPRO_LOADER=xfel ./run.sh --no-build --hwd-only`, no probe):
    18/18 passed, the Wi-Fi tests included (`wifi-net` 14.5 s,
    `wifi-ram-disk` 12.4 s). `wifi-net`'s SD thread reported the card:
    "[SD] card present: 124735488 blocks (60906 MiB), 24000000 Hz, block
    addressing".
  - On the board (2026-12-11, over JTAG): 16/16 passed in about 2 minutes
    (1.8 s to 37 s each; images loaded at about 400 KiB/s). Then, with
    the Wi-Fi credentials set in the build folder's CMake cache (gateway
    `192.168.1.1`, the default): `wifi-net` passed (14.4 s) and
    `wifi-ram-disk` passed (12.3 s, its host script started by the test):
    18/18.
  - After the re-scaffold with the SD card tests (2026-12-11): over JTAG,
    22 cases, the 18 passed and the 4 SD card tests skipped. Over xfel the
    18 passed; the 4 SD card tests failed only because no card was in the
    slot at the time ("SD init FAILED"). Then, card in, probe out, over xfel
    (`UOS_MQPRO_LOADER=xfel ./run.sh --no-build -R
    'sd_test|sdcard|num-test|pipeline'`): 4/4 passed (`sd_test` 2.8 s,
    `smp-mat-sdcard-test` 2.9 s, `smp-num-test` 19.1 s, `smp-pipeline-test`
    32.2 s). All 22 hardware cases pass: 18 over JTAG, the 4 SD card tests
    over xfel with the card.
  - Again on 2026-12-30, from the suite's `smp-development-8.1`
    (`41693b8`, kernel `1f9ef2d7`): over JTAG (`UOS_MQPRO_LOADER=jtag
    ./run.sh --hwd-only`), 22/22 in CTest (134 s): the 18 passed, the
    Wi-Fi tests included (`wifi-net` 13.2 s, `wifi-ram-disk` 12.3 s), the 4
    SD card tests skipped. Then, card in, over xfel (`UOS_MQPRO_LOADER=xfel
    ./run.sh --no-build test sd_test smp-mat-sdcard-test smp-num-test
    smp-pipeline-test`): 4/4 (`sd_test` 2.9 s, `smp-mat-sdcard-test` 2.9 s,
    `smp-num-test` 18.5 s, `smp-pipeline-test` 32.1 s). All 22 pass.
    - Do not run `xfel ddr d1` and `xfel jtag` by hand before a JTAG run:
      `jtag-run.cmake` does both before each test. Done by hand first, the
      runner's own `xfel ddr d1` then found the boot ROM no longer
      answering ("usb bulk send error", "xfel ddr failed", then "the board
      is not in FEL"); unplugging and plugging the OTG cable back in
      (fresh FEL) cleared it.

The hand-made tests are **local tests**. `scripts/local-tests.txt` lists
them, and `micro-os-plus-iii/tests/platforms/<p>/tests/tests.local.cmake`
holds their CMake wiring:

- `smp_test4`, `smp-stdcpp-test` and `spi-stdcpp-test` link `stateos-stdc++`
  and µTest++;
- the two `usb-sd-stdcpp` tests link `stateos-stdc++` and the USB device
  library, and add the SD card and their defines.

A re-scaffold keeps both files and the test folders byte for byte, along
with any `keep <path>` (the two AArch32 Zero 2 W workspaces keep their
`bcm2837-aarch32.cfg`). `./run.sh` runs the local tests by default, and
`./run.sh list` marks them `L`.

## Board results

Re-scaffolded workspaces, on the boards (2026-11-24):

- **Pi 4 B** (`rpi4b-smp`, `./run.sh --hwd-only`, JTAG probe on Pico): 7/7
  hardware cases passed, each after its reset fixture.
  - `mtp-args` 10/10, `mtp-example` 27/27, `mtp-eth-net` 25/25.
  - `mtp-smp` 78/78, speed-up 3.85x on 4 cores (717 ms on one core, 186 ms
    on four).
  - `mtp-stdcpp` 75/75, `smp_test4` (local) 75/75, `clock-test` passed.
  - Again on 2026-11-26, from the smp2 source (`6284b489`): 7/7 passed at
    the first run, with the same counts; speed-up 3.86x (718 ms on one
    core, 186 ms on four).
  - Again on 2026-12-10, from the SMP suite (`d409c16`, kernel
    `0d4b24ef`): 7/7 passed at the first run (14/14 with the reset
    fixtures), with the same counts; speed-up 3.85x (717 ms on one core,
    186 ms on four).
  - Again on 2026-12-30, from the suite's `smp-development-8.1`
    (`41693b8`, kernel `1f9ef2d7`), with `UOS_HW_ADAPTER_SERIAL=E661410403809139
    ./run.sh --hwd` (JTAG probe on Pico): 21/21 at the first run (311 s),
    the 7 hardware cases with their reset fixtures and the 7 QEMU cases
    (`mtp-eth-net-qemu` skipped, as before). On the board: `mtp-args`
    10/10, `mtp-example` 27/27, `mtp-eth-net` 25/25, `mtp-smp` 78/78,
    speed-up 3.85x (717 ms on one core, 186 ms on four), `mtp-stdcpp`
    75/75, `smp_test4` (local) and `clock-test` passed.
- **Pico 2** (`pico2-smp-stdcpp`, `UOS_HW_ADAPTER_SERIAL=E6633861A34C2E38
  ./run.sh --hwd-only`, Debug Probe): 6/6 passed.
  - `mtp-args` 10/10, `mtp-example` 27/27.
  - `mtp-smp` 71/71, speed-up 1.99x on 2 cores (450 ms on one core, 226 ms
    on two).
  - `mtp-stdcpp` 75/75, `smp-stdcpp-test` (local) 75/75, `smp-test4`
    passed.
  - Again on 2026-11-26, from the smp2 source (`6284b489`): 6/6 passed
    at the first run, with the same counts and the same speed-up (1.99x,
    450 ms and 226 ms).
  - Again on 2026-12-10, from the SMP suite (`d409c16`, kernel
    `0d4b24ef`): the first full run 5/6. `mtp-stdcpp`, straight after
    `mtp-smp`, passed suites 00 to 03 and stopped at the start of suite 04
    ("std::mutex + lock_guard: no lost increment across threads"); OpenOCD
    ended the run after 18 s (timeout 300 s) with no fault or error
    message, so CTest did not see `RESULT: PASS`. Then `mtp-stdcpp` alone
    passed 3 times in 3, and two more full runs passed 6/6, with the same
    counts and the same speed-up (1.99x, 450 ms and 226 ms). The cause is
    not known yet; the earlier runs of this test had not stopped.
    A loop of 10 more runs of `mtp-smp` then `mtp-stdcpp` passed 10 of 10
    (`mtp-stdcpp` 28.8 s each): 15 of 16 runs that day. A fault would
    have hung until the timeout (the default handlers in `boot.S` loop), so
    the early end points to the test ending through `_Exit ()`
    (semihosting exit), not proven. The runner keeps only the `RESULT:` line, not OpenOCD's exit
    status, which would say what it reported.
  - Again on 2026-12-30, from the suite's `smp-development-8.1`
    (`41693b8`, kernel `1f9ef2d7`), with `UOS_HW_ADAPTER_SERIAL=E6633861A34C2E38
    ./run.sh --hwd`: 7/7 (92 s), the 6 hardware cases and
    `smp-stdcpp-test-qemu`. `mtp-args` 10/10, `mtp-example` 27/27,
    `mtp-smp` 71/71, speed-up 1.98x (450 ms on one core, 227 ms on two),
    `mtp-stdcpp` 75/75, `smp-stdcpp-test` (local) and `smp-test4` passed.
    - Two runs before it failed every hardware case in under a second:
      the board had last booted a RISC-V image, so OpenOCD reached the
      chip (DPIDR `0x4c013477`) but no Arm core (`Failed to read memory
      at 0xe000ed00`, `rp2350.cm0 Examination failed`). Booting it once in
      Arm mode (BOOTSEL and an Arm `.uf2`) cleared it; the suite's
      `HOWTO.md` 8.5 describes the same case.
  - The first run failed `mtp-args` with `argc=0`: the Pico 2's `boot.S`
    calls `main (0, NULL)` and skips the kernel's `startup ()`, which is
    what reads the command line. The µTest++ support now links Cortex-M
    tests with `-Wl,--wrap=main`. A `main ()` entered without arguments
    reads them from the debugger, so `os_main ()` gets them.

- **WeAct F411CE** (WCH-Link):
  - this folder: 3/3 passed (`mos-test1`, `mtp-args` 7/7, `mtp-example` 24/24);
  - `weactf411-spi-stdcpp`: 5/5 passed (`spi-pipeline`, `mtp-args` 7/7,
    `mtp-example` 24/24, `mtp-stdcpp` 72/72, `spi-stdcpp-test` 104/104).
  - `spi-stdcpp-test` is a µTest++ test not named `mtp-*`, so it first got
    no command line and failed its 4 argv checks. Its `tests.local.cmake`
    now opts it in with
    `set_property (GLOBAL APPEND PROPERTY UOS_MTP_APPS spi-stdcpp-test)`.
  - Again on 2026-12-11, from the SMP suite (`d409c16`, kernel
    `0d4b24ef`), at the first run, with the same counts:
    - this folder: 3/3 (`mos-test1`, `mtp-args` 7/7, `mtp-example` 24/24);
    - `weactf411-spi-stdcpp`: 5/5 (`spi-pipeline`, `mtp-args` 7/7,
      `mtp-example` 24/24, `mtp-stdcpp` 72/72, `spi-stdcpp-test` 104/104).
    - Every workspace has now run on its board from the suite.
  - Again on 2026-12-30, from the suite's `smp-development-8.1`
    (`41693b8`, kernel `1f9ef2d7`), the same WCH-Link (`./run.sh
    --hwd-only`; the platform's `openocd.cfg` accepts only `0d28:0204` and
    `1a86:8011`, so the Pico 2's Debug Probe, attached too, was not
    taken), at the first run, with the same counts:
    - this folder: 3/3 (59 s; `mos-test1`, `mtp-args` 7/7, `mtp-example`
      24/24);
    - `weactf411-spi-stdcpp`: 5/5 (236 s; `spi-pipeline`, `mtp-args` 7/7,
      `mtp-example` 24/24, `mtp-stdcpp` 72/72, `spi-stdcpp-test` 104/104).

- **Zero 2 W AArch32** (`rpi-zero-2w-aarch32`, `PROBE=cmsis-dap ./run.sh
  --hwd-only`, JTAG at 10000 kHz): 5/5 passed.
  - `smp-mat-test` passed, `mtp-args` 10/10, `mtp-example` 27/27.
  - `mtp-smp` 78/78, speed-up 3.92x on 4 cores (672 ms on one core, 171 ms
    on four); `mtp-stdcpp` 75/75.
  - Again on 2026-12-10, from the SMP suite (`d409c16`, kernel
    `0d4b24ef`): every test passed, with the same counts and speed-up, but
    not all 5 in one run. Four failures that day, none of them in the code:
    - twice the JTAG link dropped during a test (`mtp-args` after the
      resume, `smp-mat-test` during the load: "Invalid ACK (7)", the
      second time followed by a USB write error to the probe);
    - twice every reset step failed with "JTAG scan chain interrogation
      failed: all zeroes" (nothing answered on JTAG), so the tests were
      not run;
    - once `mtp-smp` measured 3.10x on 4 cores (217 ms on four), below its
      3.20x limit; it then passed 4 times out of 4 at 3.92-3.93x.
  - After the JTAG link was fixed, the three tests that had failed passed
    together, 6/6 with their reset fixtures: `mtp-args` 10/10, `mtp-smp`
    78/78 (3.93x, 673 ms and 171 ms), `smp-mat-test` passed;
    `mtp-example` 27/27 and `mtp-stdcpp` 75/75 had passed earlier that day.
  - Again on 2026-12-30, from the suite's `smp-development-8.1`
    (`41693b8`, kernel `1f9ef2d7`), the board booted in 32-bit mode,
    `PROBE=cmsis-dap UOS_HW_ADAPTER_SERIAL=E46268C3571E0D36 ./run.sh
    --hwd-only` (JTAG probe on Pico, the kept `bcm2837-aarch32.cfg`):
    10/10 at the first run (232 s), the 5 tests and their reset fixtures.
    `mtp-args` 10/10, `mtp-example` 27/27, `mtp-smp` 78/78, speed-up 3.86x
    (673 ms on one core, 174 ms on four), `mtp-stdcpp` 75/75,
    `smp-mat-test` passed.
  - Then, re-scaffolded with the Wi-Fi tests and the Wi-Fi settings in the
    CMake cache: `wifi-net` passed (59.5 s: joined, DHCP lease
    192.168.1.66, gateway ping 4/4 with 0% loss, log on the SD card), and
    `wifi-tcp-server` passed (62.1 s) with `wifi-tcp-host.py
    192.168.1.66`: 262144 bytes, CRC-32 `ff1d2b6f` on both sides, echo
    identical, 11.3 Mbit/s each way, saved as `tests/WIFIRX.BIN` on the SD
    card. A first `wifi-tcp-server` run passed on a 1-byte connection
    that only checked the port (see the workspace entry); it does not
    count.
- **Zero 2 W AArch64** (`rpi-zero-2w-aarch64`, same command): 4/4 passed.
  - `smp-mat-test` passed, `mtp-args` 10/10, `mtp-example` 27/27.
  - `mtp-smp` 78/78, speed-up 3.84x on 4 cores (561 ms on one core, 146 ms
    on four).
  - Again on 2026-11-26, from the smp2 source (`6284b489`), JTAG probe on
    Pico at 4000 kHz: 8/8 passed (the 4 tests and their 4 reset fixtures),
    with the same counts and the same speed-up (3.84x, 561 ms and 146 ms).
    Two earlier runs that day failed in `mtp-smp`, before the board was
    power-cycled: one hung in "try_lock fails while another core holds the
    lock", one stopped with a fatal exception right after a semihosting
    write. Neither came back in 11 later runs. The workspace's code is the
    same as on 2026-11-24 (same functions, same sizes; only the data is
    0x410 bytes lower, from the shorter build path), and the 2026-11-24
    build passed `mtp-smp` 5 of 5 on the board the same day.
  - Again on 2026-12-10, from the SMP suite (`d409c16`, kernel
    `0d4b24ef`), JTAG probe on Pico: 8/8 passed (the 4 tests and their 4
    reset fixtures), the first board run of code built from the suite.
    `mtp-args` 10/10, `mtp-example` 27/27, `mtp-smp` 78/78, speed-up 3.84x
    (561 ms on one core, 146 ms on four), the same as before.
  - Again on 2026-12-30, from the suite's `smp-development-8.1`
    (`41693b8`, kernel `1f9ef2d7`), with `PROBE=cmsis-dap
    UOS_HW_ADAPTER_SERIAL=E46268C3571E0D36 ./run.sh --hwd-only` (JTAG
    probe on Pico): 8/8 at the first run (181 s), the 4 tests and their 4
    reset fixtures. `mtp-args` 10/10, `mtp-example` 27/27, `mtp-smp` 78/78,
    speed-up 3.84x (561 ms on one core, 146 ms on four), `smp-mat-test`
    passed.
  - Then, re-scaffolded with the Wi-Fi tests and the Wi-Fi settings in the
    CMake cache, the board booted in 64-bit mode: `wifi-net` passed
    (60.0 s: joined at the first attempt, DHCP lease 192.168.1.66, gateway
    ping 4/4 with 0% loss, log on the SD card), and `wifi-tcp-server`
    passed (66.6 s) with `wifi-tcp-host.py 192.168.1.66`: 262144 bytes,
    CRC-32 `ff1d2b6f` on both sides, echo identical, 11.1 Mbit/s each way,
    saved as `tests/WIFIRX.BIN` on the SD card.
  - Before that, the JTAG link failed: first the chain read `all ones` in
    9 of 12 scans; after the wiring was fixed, short scans passed every
    time, but the first image load failed ("Invalid ACK" in the DAP
    response, "Failed to write memory") and the next reset fixture failed
    too ("Could not read DSCR register", "error writing USB data"). After a
    power cycle of the board, both tests passed at the first try. Short
    scans passing is not enough: a marginal wire shows only under the
    load's traffic at 4000 kHz.

Every workspace has now passed on its board since the move to the new
layout, and again on 2026-12-30 from the suite's `smp-development-8.1`
(`41693b8`, kernel `1f9ef2d7`): all ten, the network tests included
(MangoPi `wifi-net` and `wifi-ram-disk`, Pi 4 B `mtp-eth-net`, Zero 2 W
AArch32 and AArch64 `wifi-net` and `wifi-tcp-server`). The two `*-usb-stdcpp`
workspaces and `luckfox-lyra` have their own results in their entries
above.

WeAct console wiring: USART1 at 115200 on the WCH-Link's serial port, WeAct
A9 (TX) to the WCH-Link's **RX** and A10 to its TX. With TX and RX swapped
nothing arrives, and USART1's receiver shows noise (RXNE and overrun set)
while the board's registers are all correct.

JTAG clock on the Zero 2 W AArch32: 10000 kHz, in `rpi-zero-2w-aarch32` and
`rpi-zero-2w-aarch32-usb-stdcpp`. The restructured source sets 15000 kHz in
`micro-os-plus-iii/tests/platforms/aarch32-rpi-zero-2w/bcm2837-aarch32.cfg`.
Each of these workspaces says 10000 in its copy of that file, and its
`scripts/local-tests.txt` keeps the file (`keep ...`) across re-scaffolds. The scaffolder warns on every run that
source updates of that file are not applied. `UOS_HW_ADAPTER_KHZ=<kHz>`
overrides the clock for one run.

## One command

In any workspace folder:

```bash
./run.sh list        # build, then list the CTest cases (* = selected, L = local)
./run.sh             # build, then run the selected tests (no hardware cases;
                     # on a hardware-only platform it runs nothing)
./run.sh mtp-example # one test, by folder name (all its cases)
./run.sh --hwd       # the selected tests, hardware cases included
./run.sh --hwd-only  # only the hardware cases (board and probe attached)
./run.sh all         # every registered case
./run.sh build       # configure + build only
./run.sh clean       # remove the build tree
```

- `-c <configuration>` picks another configuration from
  `micro-os-plus-iii/tests/package.json`.
- `-R <regex>` passes a CTest expression.
- `./run.sh --help` lists every option.

Since 2026-12-30 a bare `./run.sh` never runs a hardware case. On a
hardware-only platform (this folder and `weactf411-spi-stdcpp`,
`luckfox-lyra`, `riscv-mangopi-mq-pro`) it prints "Only hardware (-hwd)
cases are selected ...: nothing run" and exits 0. The hardware cases run
with `--hwd`, `--hwd-only` or `all`, or when a test is named on the
command line or matched by `-R`. Before, a bare `./run.sh` ran them when
nothing else matched, and opened OpenOCD on whatever probe was plugged in:
a WeAct run took the Lyra's WCH-Link in the middle of a Lyra load.

The build tree is `micro-os-plus-iii/tests/build/<configuration>/`.
`run.sh` links the workspace's own package copies and the pinned tools
there, then runs the configuration's CMake command. It never runs
`xpm link`, so the machine-wide xpm registrations stay as they are.

Hardware cases: CTest starts OpenOCD with the platform's `openocd.cfg` and
reads the test's `RESULT:` line through semihosting. Two environment
variables select the probe:

- `PROBE=jlink|olimex|cmsis-dap` on the AArch Pi boards;
- `UOS_HW_ADAPTER_SERIAL=<serial>` when several CMSIS-DAP probes are
  attached.

## What the µTest++ tests show

- **A self-registering suite.**
  `micro-os-plus-iii/tests/platforms/<p>/tests/mtp-example/` has `main.cpp`
  (start + run) and one file per suite. Each suite is a namespace-scope
  `mt::static_suite`, and nothing lists the suites.
- **A real command line.** `os_main (argc, argv)` receives `mtp-example
  --output-file <report>`. The registration helpers in
  `micro-os-plus-iii/tests/cmake/uos-tests-run.cmake` add it:
  - `arm semihosting_cmdline` for OpenOCD;
  - `-semihosting-config ...,arg=...` for QEMU.
- **Results in files.** In `micro-os-plus-iii/tests/build/<configuration>/`:
  - `mtp-reports/<ctest name>.tap`: the complete TAP report, written through
    semihosting;
  - `ctest.xml`: the CTest JUnit summary;
  - `ctest.log`: the full CTest output.
- **No board `_open ()` needed.** `-Wl,--wrap=fopen` sends the report to
  semihosting (`micro-os-plus-iii/tests/mtp/mtp_board.cpp`).

## Rebuilding a workspace

From the scaffold project, with the command at the end of the workspace's
`README.md`. For this folder:

```bash
cd /home/dan/Work/micro-os-scaffold
node bin/scaffold.js /home/dan/Work/micro-os-scaffold-ctest-examples \
  --source /home/dan/Work_SMP/micro-os-plus-iii-suite \
  --select cortexm-weactf411.mos-test1 \
  --micro-test-plus https://github.com/micro-os-plus/micro-test-plus-xpack.git \
  --micro-test-plus-ref v6.0.0 \
  --yes
```

A re-scaffold keeps the local tests and their `tests.local.cmake`. It does
not touch the nested workspaces or the hand-written guides (`HOW-TO-RUN.md`,
`STDCXX.md`, `ARCHITECTURE.md`).

The source is the SMP suite, `micro-os-plus-iii-suite` (branch
`smp-development-8.1` since 2026-12-30; before, `smp`), checked out in
`/home/dan/Work_SMP/micro-os-plus-iii-suite`: the kernel and its tests in
`rtos/`, the ports and device packages in `targets/`, the third-party
xPacks in `external/` (lwIP in `3rd-party/`), all as submodules. The scaffolder reads
it from `micro-os-scaffold` 2026-12-10 on. `WORKING-WITH-REMOTE.md` section
6.1 has the commands.
