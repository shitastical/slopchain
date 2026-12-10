# GoldHEN 2.4b18.14 reconstruction symbol map

- source SHA-256: `6326af6018feb034e96ed2f9e3a844ea1983feb7864f56501306b150f7078fa0`
- functions: **894**
- high-confidence inferred names: **45**
- medium-confidence inferred names: **196**
- low-confidence (address/cluster) names: **653**

The original identifiers are not present in the stripped payload.
Every name below is inferred from evidence in the artifact: strings the
function references, the subsystem those strings belong to, the role the
function plays, and for string-less functions the subsystem of their
call-graph neighbours. The evidence for each name is recorded in
`symbols.json` and `symbols.csv`; address-only names are explicitly
marked low confidence and are not presented as original symbols.

## Functions by subsystem

| subsystem | functions |
| --- | ---: |
| `unclassified` | 706 |
| `overlay` | 53 |
| `cheat` | 28 |
| `sysinfo` | 19 |
| `config` | 15 |
| `shellui` | 13 |
| `plugin` | 10 |
| `install` | 10 |
| `binloader` | 8 |
| `mount` | 7 |
| `ftp` | 6 |
| `thread` | 5 |
| `update` | 5 |
| `fps` | 3 |
| `crypto` | 2 |
| `klog` | 2 |
| `shellcore` | 1 |
| `remoteplay` | 1 |

## High-confidence names

| address | inferred name | evidence |
| --- | --- | --- |
| `00100005` | `plugin_sce_sysmodule_preload_libkernel_load` | sceSysmodulePreloadModuleForLibkernel / GoldHENFakeSymbol |
| `00100945` | `install_fake_pkg` | [GoldHEN] FakePKG hooks installed!  |
| `00100f92` | `install_fake_self` | [GoldHEN] FakeSelf hooks installed!  |
| `001025f8` | `goldhen_entry` | ELF e_entry; installs the patch sets and prints the version banner |
| `00102695` | `install_testkit_fake_activation_patches` | [GoldHEN] Testkit fake activation installed!  / [GoldHEN] Kernel patches installed!  |
| `00105ffe` | `goldhen_offsets_dispatch` | writes the 114-entry GoldHEN offset table; verified by native execution |
| `00106524` | `ksdk_offsets_dispatch` | writes the 77-entry KSDK offset table; verified by native execution |
| `001067b7` | `proc_offsets_dispatch` | returns the 4-entry proc offset pair; verified by native execution |
| `001159f2` | `cheat_gold_hen_cheats_json_parse` | /user/data/GoldHEN/cheats/json / %s/%s |
| `00116ec2` | `config_json_gold_hen_cheats_parse` | .json / /user/data/GoldHEN/cheats/json/ |
| `0011908c` | `fps_gold_hen_monitor_thread` | GoldHEN FPS Monitor Thread |
| `00119f32` | `config_gold_hen_patches_settings` | /user/data/GoldHEN/patches/settings/%s.txt |
| `00119fc0` | `config_gold_hen_patches_settings_119fc0` | /user/data/GoldHEN/patches/settings/ / /user/data/GoldHEN/patches/settings/%s.txt |
| `0011c0b7` | `thread_libkernel_sprx_sysctlbyname_sce` | libkernel_sys.sprx / sysctlbyname |
| `0011d8f7` | `plugin_goldhen_game_patch_patches` | id_goldhen_game_patch_plugin_settings_enabled |
| `0011dc64` | `sysinfo_goldhen_cracktro_support_toggle_patches` | id_goldhen_cracktro / id_about_me |
| `0011f170` | `update_accept_vnd_github_json_parse` | Accept: application/vnd.github.v3+json / https://api.github.com/repos/illusion0001/PS4-PS5-Game-Patch/releases/latest |
| `0011f260` | `thread_gold_hen_update_patches` | GoldHEN Update Patches Thread |
| `0011f2c8` | `update_gold_hen_git_patches` | /user/data/GoldHEN/git//patches.sha / https://api.github.com/repos/illusion0001/PS4-PS5-Game-Patch/commits/main |
| `0011f2e0` | `mount_gold_hen_patches_update` | /user/data/GoldHEN / /user/data/GoldHEN/tmp |
| `0011f67e` | `config_gold_hen_payloads_ini_load` | /user/data/GoldHEN/payloads.ini / AutoRun |
| `0011f7c8` | `config_payload_removed_auto_run_load` | Payload removed from AutoRun queue |
| `0011f8ba` | `config_pressed_payloads_autorun_gold_load` | L1 pressed, skipping payloads autorun / /user/data/GoldHEN/payloads.ini |
| `0011fb0c` | `config_gold_hen_payloads_ini_load_11fb0c` | /user/data/GoldHEN/payloads.ini / AutoRun |
| `0011fc0a` | `config_payload_added_auto_run_load` | Payload added to AutoRun queue / Payload already in AutoRun queue |
| `0011ffaa` | `config_payloads_auto_run_queue_load` | No payloads in AutoRun queue / id_goldhen_autorun_empty |
| `0011ffd8` | `binloader_pay_loader_auto_run_load` | PayLoader AutoRun Queue / payloader_autorun#top_label |
| `00120930` | `binloader_pay_loader_launch_pad_load` | PayLoader LaunchPad / payloader_launchpad#top_label |
| `00120d42` | `install_package_added_queue` | Package not found. / Package already installed. |
| `00120fc8` | `install_gold_hen_pkg_thread` | GoldHEN_Pkg_Install_Thread |
| `00121094` | `plugin_gold_hen_update_plugins_thread` | GoldHEN Update Plugins Thread |
| `00121578` | `binloader_gold_hen_bin_loader_load` | GoldHEN_BinLoader_KEF / id_goldhen_toggle_binloader |
| `001216c0` | `sysinfo_gold_hen_config_ini_patches` | /user/data/GoldHEN/config.ini / FTPServer |
| `00121f44` | `sysinfo_gold_hen_config_ini_patches_121f44` | /user/data/GoldHEN/config.ini / BinLoader |
| `00124df8` | `config_key_event_goldhen_cheat_load` | KeyType / KeyEventType |
| `001250cc` | `sysinfo_goldhen_cheat_menu_combo_patches` | id_goldhen_cheat_menu_combo / id_goldhen_toggle_cheat_menu_game_options |
| `00125b10` | `thread_gold_hen_monitor` | GoldHEN System Monitor Thread |
| `00125f50` | `overlay_sce_vsh_shell_top_init` | Sce.Vsh.ShellUI.TopMenu / SystemAreaIconPSPlus |
| `0018fc5c` | `ftp_gold_hen_server_parse` | 220 GoldHEN FTP server v2.2  / 501 Syntax error in arguments.  |
| `00192224` | `thread_libkernel_sprx_sysctlbyname_sce_192224` | libkernel.sprx / sysctlbyname |
| `001959b8` | `plugin_plugins_loader_entry_path_load` | [GoldHEN] <Plugins Loader> Skipping entry (%s)  / Path: "%s" is wrong! Plugin will not load. |
| `00195e08` | `plugin_plugins_loader_initialise_config_load` | [GoldHEN] <Plugins Loader> Failed to initialise  / [GoldHEN] <Plugins Loader> Started successfully  |
| `00196ad4` | `binloader_payloader_jailbroken_target_proc_load` | <payloader> found and jailbroken target process [proc: %s - pid: %d] / <payloader> launching payload... [format: ELF] |
| `00196db4` | `binloader_gold_hen_bin_loader_load_196db4` | GoldHEN_BinLoader / PayLoader failed to get IP. Aborting... |
| `0019941c` | `thread_sce_pthread_mutex_init` | scePthreadMutexInit |
