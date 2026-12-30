# Change & release log

Releases in reverse chronological order.

Please check
[GitHub](https://github.com/xpack-3rd-party/arm-cmsis-rtos-validator-xpack/issues)
and close existing issues and pull requests.

## 2026-12-17

- f035d68 update the maintainer notes
- 6d33aed keep the change log in CHANGELOG-XPACK.md
- a5ae26e update the maintainer notes and npm-pack
- 649db28 top-templates.json: set the permalink name
- 7664959 regenerate top commons
- a70be8c regenerate top commons

## 2026-12-16

- 1e38649 CHANGELOG: update
- 61bf00e regenerate top commons
- 345ba98 prepare the next release
- cd17602 regenerate top commons
- 1824120 cmake template: put message() on its own line
- bedfe6c package.json: restore the lost metadata
- 6352a4b rename the CMake targets
- 9e69c4a regenerate top commons

## 2026-12-11

- 24ab14d README-MAINTAINER-XPACK.md: remove a contraction
- 39b2d07 reformat with clang-format and cmake-format
- ff6895b update the copyright notices to 2026

## 2026-12-08

- 569527b package.json: use npm pack --dry-run

## 2026-11-27

- d4ab7bd 1.0.0-5
- 8ec4fd5 prepare v1.0.0-5
- 17f042c silence the clang 21 warning

## 2026-11-21

- bcf3278 cmake copyright cosmetics

## 2025-08-19

- 55e1b8c 1.0.0-4
- 7317fcb prepare v1.0.0-4
- 3a12c74 package.json add action xpm link
- 24f4c10 silence clang -Wswitch-default

## 2023-10-12

- 8e8766c 1.0.0-3
- 90d810c prepare v1.0.0-3
- 3294d19 RV_Signal.c: do not break on delays (posix)
- e25e876 move PRINT() & FLUSH() to header
- e704325 RV_Typedefs.h: __FILENAME__ POSIX path

## 2023-10-11

- 4f3ff02 1.0.0-2
- 7d46b32 prepare v1.0.0-2

## 2023-10-10

- 3123bf4 silence warnings

## 2023-07-22

- 0f436c2 README updates

## 2023-07-21

- dc81e7a README updates
- 26ed859 README updates

## 2023-07-18

- 0cc0b0c README update

## 2023-07-14

- 1ce3a78 README update
- 8c28517 README update
- 7ff9195 README updates
- 7296bf7 package.json: minXpm 0.16.2

## 2023-07-13

- 083f174 README update
- 8a3378c READMEs updates
- 7b42029 1.0.0-1
- 0d0312b prepare v1.0.0-1

## 2023-07-12

- d9abe85 1.0.0-1.pre.5
- 44d372b cmsis_rv.c: temporarily disable wait functions

## 2023-06-30

- 40bfc16 package.json: 1.0.0-1.pre.4
- be3e890 cosmetics
- d849013 explicit include os-app-config.h
- 210b757 main.c: add ARM_CMSIS_VALIDATOR_IRQHandler

## 2023-06-26

- 527a184 package.json: 1.0.0-1.pre.3
- 1933feb CMakeLists.txt: Source/
- 3945a59 package.json: 1.0.0-1.pre.2
- 2656ae0 silence warnings
- 62b5a8b READMEs updates
- 13a578f package.json: update contributors
- e8b847d package.json: 1.0.0-1.pre.1
- 57747f2 package.json: 1.0.0-1.pre.1
- c864c2b add CMakeLists.txt
- 01878a9 .npmignore update
- ddb57b5 cleanup unused files
- ce4bc5e silence warnings
- 69f41f6 fix __XXX macros
- a7e4ea8 main.c: comment out NVIC traces
- adb0af1 add #if !defined(OS_SKIP_VALIDATOR_INTERRUPTS)
- ad2a868 add conditional WDT_IRQHandler
- 6fb7993 main.c: comment out redundant TST_IRQHandler
- 3d911d1 silence warnings
- ec86f5a Fix __XXX macros

## 2023-06-22

- 015c20e update copyright notice

## 2023-06-05

- b7fcece add package.json and make the project an xPack

## 2018-03-30

- e314a80 main.c: skip trace_printf()

## 2017-02-11

- ef2b0a9 cmsis-plus/main: silence clang sa_handler warning
- abbc756 cmsis-plus/main: silence sa_handler warning
- 945d44b cmsis-plus/main: silence write() warning

## 2017-02-10

- 378aadc os-app-config.h: define OS_USE_TRACE_POSIX_STDOUT

## 2016-10-12

- 8a1ac46 rename /test/
- 201ca87 add xpacks-helper.sh

## 2016-10-01

- e743b9e RV_MAILQueue.c: fix printf void* warning

## 2016-09-29

- 9b8edd1 rename rename OS_USE_RTOS_PORT_CLOCK_SYSTICK_WAIT_FOR

## 2016-09-14

- 7666f72 os-app-config: add trace for memory resources

## 2016-08-07

- bb021c1 os-app-config.h: defined(TRACE)
- 8b84dd4 RV_Signal: TC_SignalWaitTimeout termination
- 7575a3b RV_Semaphore: TC_SemaphoreWaitTimeout
- baec04d RV_MailQueue: osMailPut() osErrorValue
- e0b3f27 RV_Thread: fix TC_ThreadCreate race

## 2016-07-25

- 3cae377 tests: use of BASEPRI re-enabled

## 2016-07-21

- 0a7bd4b disable BASEPRI in test, for QEMU
- 518f25c RV_Thread.c: thread termination
- 87921f0 RV_Semaphore.c: add missing inits

## 2016-07-10

- d076f46 use OS_INCLUDE_RTOS_THREAD_PUBLIC_FLAGS_CLEAR

## 2016-06-17

- 123f5d6 rtos: move os-app-config.h to cmsis-plus

## 2016-06-14

- 4d5da7f RV_Signal.c: prepare printf for time measurement
- 9256e0b tests/cmsis-plus: enable thread statistics

## 2016-06-09

- 75391ee tests/cmsis-rtos-valid: add FreeRTOS defs
- e556b81 Source/cmsis_rv.c: disable timing tests for FreeRTOS
- f080791 cmsis-plus/src/main.c: remove FreeRTOS hook

## 2016-05-30

- 432f8eb add tests/cmsis-rtos-valid here

## 2016-05-29

- e194535 cmsis-plus/main.c: remove dump_args()

## 2016-05-21

- d0f005d cmsis-plus/main.c: update signal handler to run on linux

## 2016-05-19

- b3e6c01 make it run on linux

## 2016-05-17

- eb081be RV_Framework.c: return 1 or 0

## 2016-05-16

- 41c88ce RV_Semaphore.c: avoid tight timings

## 2016-05-09

- 45900cd mail & msg: on DEBUG reduce to 500 iterations
- ae63e92 main.c: add trace messages for synthetic NVIC

## 2016-05-07

- b333ea7 RV_Signal: remove stack size; relax t_min

## 2016-05-02

- 7916ff1 RV_MailQueue/MsgQueue/Timer: add osDelay(1)
- 1c3584a RV_Signal.c: change timings for duration test
- 61694ad RV_Thread.c: change timings for chained test
- 5f369bf RV_WaitFunc.c: skip timings on synt platf
- 7632ef7 RV_Framework.c: skip _NOP() on synth platf
- 7c08d71 cmsis_rv.c: skip timing on synthetic platforms
- b89b6e8 update guard macro to avoid clang warnings
- 6392387 add cmsis-plus folder

## 2016-04-21

- e9fda2c RV_Thread.c: TC_ThreadChainedCreate

## 2016-04-05

- 0ec8c7e RV_WaitFunc.c: allow for 6/1000 accuracy on debug
- 427b53d RW_WaitFunc.c: tick_time computed

## 2016-03-31

- 73e370a CMSIS++ validation test patches
- 527cb0f add xpack.json and .xcdl.json
- c5f0a4d Merge branch 'originals' into xpack
- 3eb70ef make Eclipse project
- bd45fd6 ARM.CMSIS-RTOS_Validation.1.0.0.pack
- 152f2a5 update master README
- 836697d Initial commit
