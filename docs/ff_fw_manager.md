# ff.fw: `manager.app`, the process manager

`init.exe` hands over to `/mnt/diska/apps/manager.app` (see [`ff_fw_init.md`](ff_fw_init.md)).
Every other app is started, stopped and switched by sending it messages. It keeps full DWARF
debug info and a symbol table: one source file, `manager_main.c`, with 10 functions, loaded at
`0x60000000`. Labelled listing: `disasm/ff_fw/hidden_disk/apps_manager.app.S`.

How sure each statement is:
- **Confirmed:** read from debug info, symbols, strings or the code.
- **Likely:** a reasonable reading of the code.
- **Unknown:** written as such.

## Start-up

**Confirmed:**
1. **`main`:**
   - sets `PATH=/mnt/remotedisk/:/mnt/diska/apps/:/mnt/sdisk/` (`/mnt/remotedisk` is the
     PC disk of the USB debug mode, see [`ff_fw_boot.md`](ff_fw_boot.md));
   - starts `_manager_msg_loop` as a thread at top priority, then exits its own thread.
2. **`_manager_msg_loop`:**
   - loads `applib.so`;
   - starts `_manager_wait_loop` (the child-exit watcher) as a second thread;
   - registers `_msg_loop_cb` as its message handler;
   - sends itself a request to start **`/mnt/diska/apps/config.app`**;
   - then dispatches messages forever.

## Messages it handles

`_msg_loop_cb` switches on the message type through a 20-entry table at `0x600023E4`. The
names come from the program's own `msg_type` enum (DWARF).

| Number | Name | What happens |
|---|---|---|
| 2001 | `MSG_CREAT_APP` | start an app (`_exec_app`) |
| 2002 | `MSG_CREAT_APP_SYNC` | the same, and reply when done |
| 2003 | `MSG_CREAT_APP_RESUME` | start an app and remember who asked, so the caller comes back when it exits |
| 2004 / 2005 | `MSG_KILL_APP` / `_SYNC` | ask one app to quit (`MSG_APP_QUIT` = 1001) and wait on a semaphore until it has |
| 2006 / 2007 | `MSG_KILL_USER_APPS` / `_SYNC` | quit every user app (`_kill_user_apps`) |
| 2008 | `MSG_KILL_USER_APPS_CREAT_APP` | quit every user app, put the launcher in the background, then start the requested app |
| 2009 | `MSG_KILL_ALL_USER_APPS_SYNC` | quit every user app and reply when done |
| 2017 | `MSG_BOOTUP_FINISH` | read `WATCHDOG_TIME`, `music_mutex_apps` and `radio_mutex_apps` from the settings, then start the watchdog |
| 2019 | `MSG_STOP_HARD_WATCHDG_SYNC` | stop the hardware watchdog (close `/dev/wd`, stop its timer) |
| 2020 | `MSG_RESTART_HARD_WATCHDG_SYNC` | start it again |
| 2010–2016, 2018 | `MSG_ACTIVE`, `MSG_APP_EXITED`, `MSG_SET_APP_FOREGROUND`/`BACKGROUND` (and `_SYNC`), `MSG_BACKGROUND_PIC_CHANGE` | not handled here: the default case |

**Likely:** the foreground/background messages are meant for the apps themselves. The manager
*sends* `MSG_SET_APP_FOREGROUND` (2013) and `MSG_SET_APP_BACKGROUND` (2015); it never receives
them.

## Starting an app (`_exec_app`)

**Confirmed** steps:
1. Split the command line into `argv` (logged as `argv[%d]=%s`).
2. **Music and radio exclusion:** if the new app is in `music_mutex_apps` and the background
   music engine `m_engine.app` is running, the manager asks it to quit and waits. The same
   goes for `radio_mutex_apps` and the FM engine `fmengine.app`. In `config.txt` both lists
   are the radio/music app, the recorder, TV-in, video, emulator, camera, USB, playlist
   builder and Flash apps.
3. Register the app with `applib` and record who started it (`invoke_list`: invoker,
   invokee, resume flag).
4. **Speed up while loading:** raise the clocks (`sys_pm_set_clk_domain`, logged as
   `_scaleup_pm_freq`). Then set a one-shot timer that lowers them again
   (`_scaledown_pm_freq`).
5. `execvp` the program.

## When an app exits (`_manager_wait_loop`)

**Confirmed:** a thread waits in `waitpid(-1)` for any child.
- If someone is waiting for that app to quit, it's woken (`sem_post` on `quit_app_info`).
- The app is unregistered from `applib`.
- **Likely:** if the app was started with "resume" and the caller is still running, the
  caller is sent `MSG_SET_APP_FOREGROUND`. If the caller has gone, it's started again
  through `_exec_app`.

## Watchdogs

**Confirmed:**
- **Hardware:** `_start_watchdog` opens `/dev/wd`, sets it with `ioctl`, and starts a
  repeating timer.
- **Software:** the timer runs `_check_app_softwatchdogs`, which calls `applib`'s
  `check_soft_watchdogs` and then kicks the hardware watchdog with `ioctl`.
- **When it starts:** only after `MSG_BOOTUP_FINISH`. `WATCHDOG_TIME` is 20,000 ms in
  `config.txt`; the comment shows it was 60,000 before.

**Likely:** a hung app that stops kicking its software watchdog stops the hardware watchdog
being fed, which resets the player.

## `config.app`: the first app

`manager.app` starts `config.app` first. It isn't fully annotated yet (160 functions, with
symbols). **Confirmed** from its `main`:
1. **Drivers:** loads most of the drivers with `insmod` and creates their device files:
   - display: `/dev/pm`, `/dev/fb`, `/dev/lcd`;
   - input and power: `/dev/key`, `/dev/charger`, `/dev/rtc`, `/dev/alarm`;
   - fonts: `/dev/fft` (the FreeType font engine, not a Fourier transform);
   - media: `/dev/hantro` (the video decoder), `/dev/fm` (an RDA5807M radio chip),
     `/dev/sound`, `/dev/snd_cfg`, `/dev/video_in`;
   - TV and HDMI: `/dev/tvout`, `/dev/hdmi`;
   - USB: `/dev/udc`, `/dev/uvc`, `/dev/umonitor`, `/dev/msc`;
   - system: `/dev/misc`, `/dev/kerninfo`, `/dev/wd`, `/dev/upgrade`.
2. **Test modes:** looks up `try_test_mode_fbsize` and `try_test_mode_clk` in the kernel.
3. **Settings:** opens the display and sound and restores the saved settings.
4. **Other programs, through `manager.app`:**
   - `msg_serv.app console` (the system message server);
   - `anim_on.app` (the power-on animation);
   - `launcher/launcher.app`.
5. **Disks:** mounts the user disk (`mount_flash_disk`, `/mnt/disk0`).

The full write-up of `config.app` and the message server `msg_serv.app` is in
[`ff_fw_config_msgserv.md`](ff_fw_config_msgserv.md).

## Symbols

All 10 `manager_main.c` functions are named in the program's own symbol table, and the listing
shows them. No extra rows were needed in [`ff_fw_symbols.tsv`](ff_fw_symbols.tsv).
