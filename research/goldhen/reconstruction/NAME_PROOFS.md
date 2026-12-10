# GoldHEN 2.4b18.14 name proofs

- functions: **894**
- proven: **158**
- supported: **83**
- hypothesis: **653**

The original identifiers are absent from the stripped payload, so no
name here is an original symbol. Every function still has a name and
an explicit proof grade; nothing is left anonymous.

## Grading rule

- **proven** -- attribution follows from evidence only this function
  satisfies: native verification of an extracted table, or a string
  referenced from exactly one function.
- **supported** -- several weak observations (strings, keywords,
  subsystem) agree, but none is exclusive to the function.
- **hypothesis** -- address-only or inherited from call-graph
  neighbours; recorded so no function is unnamed, not a claim.

## Proven names

| address | name | proof |
| --- | --- | --- |
| `00100005` | `plugin_sce_sysmodule_preload_libkernel_load` | unique string attribution ('sceSysmodulePreloadModuleForLibkernel' is referenced only from this function) |
| `00100945` | `install_fake_pkg` | unique string attribution ('[GoldHEN] FakePKG hooks installed!\n' is referenced only from this function) |
| `00100f92` | `install_fake_self` | unique string attribution ('[GoldHEN] FakeSelf hooks installed!\n' is referenced only from this function) |
| `001025f8` | `goldhen_entry` | verified by native analysis of the extracted table |
| `00102695` | `install_testkit_fake_activation_patches` | unique string attribution ('[GoldHEN] Testkit fake activation installed!\n' is referenced only from this function) |
| `00102a4d` | `shellcore_sce_shell_core_patches` | unique string attribution ('SceShellCore' is referenced only from this function) |
| `00102eee` | `shellui_sce_shell_exe_sprx` | unique string attribution ('app.exe.sprx' is referenced only from this function) |
| `00103078` | `remoteplay_sce_remote_play_patches` | unique string attribution ('SceRemotePlay' is referenced only from this function) |
| `00103306` | `exec_end` | unique string attribution ('process_exec_end' is referenced only from this function) |
| `00103460` | `title_content_category_ver` | unique string attribution ('TITLE_ID' is referenced only from this function) |
| `00103604` | `sce_party_daemon_png` | unique string attribution ('%s/%s.png' is referenced only from this function) |
| `00104fd1` | `lib` | unique string attribution ('/system/common/lib/' is referenced only from this function) |
| `00105363` | `param_sfo_ver` | unique string attribution ('%s/%s/param.sfo' is referenced only from this function) |
| `00105ffe` | `goldhen_offsets_dispatch` | verified by native analysis of the extracted table |
| `00106524` | `ksdk_offsets_dispatch` | verified by native analysis of the extracted table |
| `001067b7` | `proc_offsets_dispatch` | verified by native analysis of the extracted table |
| `0011410c` | `cheat_gold_hen_git_cheats` | unique string attribution ('/user/data/GoldHEN/git//cheats.sha' is referenced only from this function) |
| `00114124` | `mount_gold_hen_cheats_update` | unique string attribution ('/user/data/GoldHEN/tmp/cheats.zip' is referenced only from this function) |
| `00114452` | `ps2_emu_compiler_self` | unique string attribution ('ps2-emu-compiler.self' is referenced only from this function) |
| `00114598` | `sce_core_elf` | unique string attribution ('SceSysCore.elf' is referenced only from this function) |
| `001147fa` | `eboot_bin` | unique string attribution ('eboot.bin' is referenced only from this function) |
| `00115052` | `cheat_gold_hen_legacy` | unique string attribution ('GoldHEN_Cheat' is referenced only from this function) |
| `00115356` | `cheat_what_how_when` | unique string attribution ('What/how/when is this Cheat: Change me!' is referenced only from this function) |
| `00115594` | `off` | unique string attribution ('[OFF]' is referenced only from this function) |
| `001159f2` | `cheat_gold_hen_cheats_json_parse` | unique string attribution ('credits' is referenced only from this function) |
| `001165e4` | `cheat_gold_hen_cheats_mc4` | unique string attribution ('</Cheat>' is referenced only from this function) |
| `00116ec2` | `config_json_gold_hen_cheats_parse` | unique string attribution ('.json' is referenced only from this function) |
| `001174cc` | `overlay_frame_scene_prev_cheat` | unique string attribution ('Prev Cheat' is referenced only from this function) |
| `001175aa` | `cheat_top_label_goldhen` | unique string attribution ('%s - %s v%s [%s] [ %d / %d ]' is referenced only from this function) |
| `00117f4c` | `zn4_mono6_invoke_ip10_117f4c` | unique string attribution ('[%s]\n' is referenced only from this function) |
| `00118452` | `overlay_icon_image_box_decorator` | unique string attribution ('BackgroundColor' is referenced only from this function) |
| `00118a60` | `content_decorator_base_sce` | unique string attribution ('ContentDecoratorBase' is referenced only from this function) |
| `0011908c` | `fps_gold_hen_monitor_thread` | unique string attribution ('GoldHEN FPS Monitor Thread' is referenced only from this function) |
| `00119a2a` | `goldhen_patch_game_patches` | unique string attribution ('id_goldhen_patch_game_not_found' is referenced only from this function) |
| `00119a4c` | `cheat_top_label_gold` | unique string attribution ('/user/data/GoldHEN/patches/xml/%s.xml' is referenced only from this function) |
| `00119fc0` | `config_gold_hen_patches_settings_119fc0` | unique string attribution ('/user/data/GoldHEN/patches/settings/' is referenced only from this function) |
| `0011a3fa` | `overlay_layer_manager_sce_vsh` | unique string attribution ('Focusable' is referenced only from this function) |
| `0011ab5e` | `recording_monitor_sce_vsh_handler` | unique string attribution ('RecordingMonitor' is referenced only from this function) |
| `0011acc6` | `info_list_panel_content` | unique string attribution ('m_infoListPanel' is referenced only from this function) |
| `0011c0b7` | `thread_libkernel_sprx_sysctlbyname_sce` | unique string attribution ('sceKernelMprotect' is referenced only from this function) |
| `0011d2f6` | `config_shadow_settings` | unique string attribution ('TextShadowSettings' is referenced only from this function) |
| `0011d434` | `vertical_alignment_horizontal` | unique string attribution ('VerticalAlignment' is referenced only from this function) |
| `0011d518` | `fit_width_height_shadow` | unique string attribution ('FitWidthToText' is referenced only from this function) |
| `0011dc64` | `sysinfo_goldhen_cracktro_support_toggle_patches` | unique string attribution ('id_goldhen_cracktro' is referenced only from this function) |
| `0011e31a` | `sce_vsh_orbis_metadata` | unique string attribution ('Sce.Vsh.Orbis.MetadataReaderWriter' is referenced only from this function) |
| `0011e8a0` | `boot_helper_sce_vsh` | unique string attribution ('BootAndAdd' is referenced only from this function) |
| `0011e9a0` | `lib_sce_play_station` | unique string attribution ('/%s/common/lib/Sce.PlayStation.PUI.dll' is referenced only from this function) |
| `0011ebe8` | `monitor_util_info_sce` | unique string attribution ('ApplicationMonitor/Util/AppInfo' is referenced only from this function) |
| `0011ed6a` | `resolver` | unique string attribution ('resolver' is referenced only from this function) |
| `0011f08d` | `gold_hen_update_date` | unique string attribution ('GoldHEN Update Date and Time' is referenced only from this function) |
| `0011f170` | `update_accept_vnd_github_json_parse` | unique string attribution ('Accept: application/vnd.github.v3+json' is referenced only from this function) |
| `0011f260` | `thread_gold_hen_update_patches` | unique string attribution ('GoldHEN Update Patches Thread' is referenced only from this function) |
| `0011f2c8` | `update_gold_hen_git_patches` | unique string attribution ('/user/data/GoldHEN/git//patches.sha' is referenced only from this function) |
| `0011f2e0` | `mount_gold_hen_patches_update` | unique string attribution ('/user/data/GoldHEN/patches' is referenced only from this function) |
| `0011f7c8` | `config_payload_removed_auto_run_load` | unique string attribution ('Payload removed from AutoRun queue' is referenced only from this function) |
| `0011f8ba` | `config_pressed_payloads_autorun_gold_load` | unique string attribution ('L1 pressed, skipping payloads autorun' is referenced only from this function) |
| `0011fc0a` | `config_payload_added_auto_run_load` | unique string attribution ('Payload added to AutoRun queue' is referenced only from this function) |
| `0011fda4` | `overlay_frame_scene_square_remove` | unique string attribution ('Remove' is referenced only from this function) |
| `0011ffaa` | `config_payloads_auto_run_queue_load` | unique string attribution ('No payloads in AutoRun queue' is referenced only from this function) |
| `0011ffd8` | `binloader_pay_loader_auto_run_load` | unique string attribution ('PayLoader AutoRun Queue' is referenced only from this function) |
| `0012014e` | `overlay_sce_vsh_shell_settings` | unique string attribution ('InitialFocusTo' is referenced only from this function) |
| `001205d4` | `sce_party_daemon_conf_load` | unique string attribution ('SecureWebProcess.self' is referenced only from this function) |
| `00120752` | `profile_dat` | unique string attribution ('file://%s.%s' is referenced only from this function) |
| `0012081e` | `overlay_frame_scene_square_add` | unique string attribution ('Add to AutoRun queue' is referenced only from this function) |
| `00120930` | `binloader_pay_loader_launch_pad_load` | unique string attribution ('PayLoader LaunchPad' is referenced only from this function) |
| `00120d42` | `install_package_added_queue` | unique string attribution ('Package not found.' is referenced only from this function) |
| `00120fc8` | `install_gold_hen_pkg_thread` | unique string attribution ('GoldHEN_Pkg_Install_Thread' is referenced only from this function) |
| `00121094` | `plugin_gold_hen_update_plugins_thread` | unique string attribution ('GoldHEN Update Plugins Thread' is referenced only from this function) |
| `0012110a` | `plugin_gold_hen_git_plugins` | unique string attribution ('/user/data/GoldHEN/git//plugins.sha' is referenced only from this function) |
| `0012125e` | `mount_gold_hen_plugins_zip` | unique string attribution ('/user/data/GoldHEN/tmp/plugins.zip' is referenced only from this function) |
| `00121498` | `gold_hen_cache0001_plugins` | unique string attribution ('/user/data/cache0001' is referenced only from this function) |
| `00121578` | `binloader_gold_hen_bin_loader_load` | unique string attribution ('GoldHEN_BinLoader_KEF' is referenced only from this function) |
| `00122dc2` | `plusdestination_pssettings_play_settings` | unique string attribution ('plusdestination:' is referenced only from this function) |
| `00123222` | `cheat_pssettings_play_settings_goldhen` | unique string attribution ('pssettings:play?mode=settings&function=goldhen_cheat_menu' is referenced only from this function) |
| `00123304` | `disc` | unique string attribution ('/disc' is referenced only from this function) |
| `00123510` | `console_info_page_sce` | unique string attribution ('ConsoleInfoPage' is referenced only from this function) |
| `0012483c` | `option_menu_factory_sce_ctor` | unique string attribution ('IsAppRunning' is referenced only from this function) |
| `001249fe` | `config_settings_sce_vsh_shell` | unique string attribution ('function' is referenced only from this function) |
| `00124df8` | `config_key_event_goldhen_cheat_load` | unique string attribution ('KeyType' is referenced only from this function) |
| `001250cc` | `sysinfo_goldhen_cheat_menu_combo_patches` | unique string attribution ('/user/data/GoldHEN/plugins/game_patch.prx' is referenced only from this function) |
| `0012556a` | `title_third` | unique string attribution ('ThirdTitle' is referenced only from this function) |
| `00125b10` | `thread_gold_hen_monitor` | unique string attribution ('GoldHEN System Monitor Thread' is referenced only from this function) |
| `00125d52` | `overlay_top_menu_plugin_sce` | unique string attribution ('file://%s' is referenced only from this function) |
| `00125e10` | `overlay_sce_vsh_shell_top_125e10` | unique string attribution ('m_systemAreaPanel' is referenced only from this function) |
| `00125f50` | `overlay_sce_vsh_shell_top_init` | unique string attribution ('SystemAreaIconPSPlus' is referenced only from this function) |
| `00126286` | `trophy_storage_native_call` | unique string attribution ('TrophyStorageNativeCall' is referenced only from this function) |
| `001263da` | `uifont_ctor` | unique string attribution ('UIFont' is referenced only from this function) |
| `001265e0` | `memory_stream_ctor` | unique string attribution ('MemoryStream' is referenced only from this function) |
| `00126694` | `overlay_uimanager_sce_vsh_shell` | unique string attribution ('GetElement' is referenced only from this function) |
| `00126794` | `monitor_sce_vsh_shell` | unique string attribution ('GetBigAppId' is referenced only from this function) |
| `0012683e` | `shellui_sce_vsh_shell_monitor` | unique string attribution ('GetAppId' is referenced only from this function) |
| `0012690e` | `overlay_uimanager_sce_vsh_shell_12690e` | unique string attribution ('CurrentScene' is referenced only from this function) |
| `00126a8e` | `belize_aeolia_unknown_baikal` | unique string attribution ('Belize B0' is referenced only from this function) |
| `00126b72` | `software_info_sce_vsh` | unique string attribution ('SystemSoftwareVersionInfo' is referenced only from this function) |
| `00126bd0` | `hen_spoof` | unique string attribution ('HEN %x.%02x' is referenced only from this function) |
| `00126c58` | `shellui_sce_vsh_shell_settings` | unique string attribution ('ButtonElementData' is referenced only from this function) |
| `00126d3a` | `shellui_sce_vsh_shell_settings_126d3a` | unique string attribution ('LinkElementData' is referenced only from this function) |
| `00126e42` | `shellui_sce_vsh_shell_settings_126e42` | unique string attribution ('BottomLabelElementData' is referenced only from this function) |
| `00126eec` | `shellui_sce_vsh_shell_settings_126eec` | unique string attribution ('ToggleSwitchElementData' is referenced only from this function) |
| `00126ffe` | `message_element_sce_vsh` | unique string attribution ('MessageElementData' is referenced only from this function) |
| `001270de` | `overlay_uimanager_sce_vsh_shell_1270de` | unique string attribution ('ResetAllPages' is referenced only from this function) |
| `00127130` | `utility_sce_vsh_shell` | unique string attribution ('EjectDisc' is referenced only from this function) |
| `00127172` | `overlay_sce_vsh_shell_top_127172` | unique string attribution ('ContentsList' is referenced only from this function) |
| `001272e0` | `overlay_uimanager_sce_vsh_shell_1272e0` | unique string attribution ('ResetMenuItem' is referenced only from this function) |
| `001274fc` | `shellui_sce_vsh_shell_settings_1274fc` | unique string attribution ('Style' is referenced only from this function) |
| `00127646` | `custom_element_sce_vsh` | unique string attribution ('UserCustomElementData' is referenced only from this function) |
| `001276ce` | `shellui_sce_vsh_shell_settings_1276ce` | unique string attribution ('TopLabelElementData' is referenced only from this function) |
| `0012779d` | `machdep_upd` | unique string attribution ('machdep.upd_version' is referenced only from this function) |
| `001277d3` | `kern_sdk` | unique string attribution ('kern.sdk_version' is referenced only from this function) |
| `00127937` | `bbb_bbbabbb` | unique string attribution ('BBBBBBBBBB@BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB>BBB?456789:;<=BBBABBB' is referenced only from this function) |
| `001281db` | `web_client_ssl_bypass_init` | unique string attribution ('######## [WebClient] SSL Bypass already initialized.\n' is referenced only from this function) |
| `00128357` | `certificate_verify` | unique string attribution ('CERTIFICATE_VERIFY_FAILED' is referenced only from this function) |
| `00128378` | `net_web_client_get` | unique string attribution ('get_Headers' is referenced only from this function) |
| `0012864f` | `update_accept_vnd_github_sha` | unique string attribution ('Accept: application/vnd.github.VERSION.sha' is referenced only from this function) |
| `00128777` | `web_client_net_download` | unique string attribution ('DownloadFile' is referenced only from this function) |
| `00137db3` | `patches_xml` | unique string attribution ('patches/xml/' is referenced only from this function) |
| `001387fa` | `fps` | unique string attribution ('FPS: %.2lf' is referenced only from this function) |
| `001388a8` | `address` | unique string attribution ('IP Address: %s' is referenced only from this function) |
| `00138934` | `zn4_mono12_set_property_thread` | unique string attribution ('Thread Count: %i' is referenced only from this function) |
| `00138a84` | `cpu_usage_average_neo` | unique string attribution ('CPU Usage Average: %2.0f%%  ( Neo Mode )' is referenced only from this function) |
| `00138b06` | `cpu_usage` | unique string attribution ('CPU Usage: %2.0f%%  (%2.0f%% %2.0f%% %2.0f%% %2.0f%% %2.0f%% %2.0f%% %2.0f%% )' is referenced only from this function) |
| `00138bb8` | `vram_usage` | unique string attribution ('VRAM: %2.0f%%  ( %u MB / %u MB )' is referenced only from this function) |
| `00138dee` | `get` | unique string attribution ('GetValue' is referenced only from this function) |
| `0018c194` | `self` | unique string attribution ('.self' is referenced only from this function) |
| `0018caa4` | `fstype_fspath_large_static` | unique string attribution ('fstype' is referenced only from this function) |
| `0018cc14` | `extensions_mdtm_mlst_unique` | unique string attribution ('211-Extensions:\r\n' is referenced only from this function) |
| `0018d05c` | `syntax_resuming_parse` | unique string attribution ('350 Resuming at %lld.\r\n' is referenced only from this function) |
| `0018d304` | `crypto_decrypt_mtproc` | unique string attribution ('DECRYPT' is referenced only from this function) |
| `0018d96c` | `mount_mnt_proc_create` | unique string attribution ('/mnt/proc' is referenced only from this function) |
| `0018db34` | `unique_modify_unix_owner` | unique string attribution ('type;' is referenced only from this function) |
| `0018de24` | `unique_modify_unix_owner_18de24` | unique string attribution ('type=file;' is referenced only from this function) |
| `0018e2cc` | `crypto_self_decryption_enabled_disabled` | unique string attribution ('200 SELF decryption enabled.\r\n' is referenced only from this function) |
| `0018e364` | `ftp_port` | unique string attribution ('FTP Port %u already in use' is referenced only from this function) |
| `0018e8c4` | `action` | unique string attribution ('213 %d%02d%02d%02d%02d%02d\r\n' is referenced only from this function) |
| `0018e9d4` | `action_listing` | unique string attribution ('250-Listing %s\r\n' is referenced only from this function) |
| `0018f564` | `directory_action_ctor` | unique string attribution ('257 "%s" is the current directory.\r\n' is referenced only from this function) |
| `0018f894` | `chmod_command_implemented_parameter` | unique string attribution ('CHMOD' is referenced only from this function) |
| `0018fa6c` | `entering_passive_action` | unique string attribution ('227 Entering Passive Mode (%hhu,%hhu,%hhu,%hhu,%hhu,%hhu).\r\n' is referenced only from this function) |
| `0018fc5c` | `ftp_gold_hen_server_parse` | unique string attribution ('220 GoldHEN FTP server v2.2\r\n' is referenced only from this function) |
| `001903fc` | `action_pending_further_information` | unique string attribution ('350 Requested file action pending further information.\r\n' is referenced only from this function) |
| `00190534` | `action_directory_empty` | unique string attribution ('550 Directory not empty.\r\n' is referenced only from this function) |
| `00190674` | `action_190674` | unique string attribution ('213 %ld\r\n' is referenced only from this function) |
| `00190e74` | `open_connection_closing_action_190e74` | unique string attribution ('452 Requested action not taken. Insufficient storage space in system.\r\n' is referenced only from this function) |
| `00191664` | `action_ftp` | unique string attribution ('/user/temp/ftp_temp_file_%d_%d' is referenced only from this function) |
| `00192224` | `thread_libkernel_sprx_sysctlbyname_sce_192224` | unique string attribution ('scePthreadJoin' is referenced only from this function) |
| `001929d4` | `ftp_listening_port_get` | unique string attribution ('FTP listening on\nIP %s port %i' is referenced only from this function) |
| `00192ae4` | `ftp_shutting` | unique string attribution ('FTP is shutting down...' is referenced only from this function) |
| `00192c4c` | `gold_hen_kef_ftp` | unique string attribution ('GoldHEN_KEF_Thread' is referenced only from this function) |
| `00192cfc` | `update_ps4_pup_net` | unique string attribution ('/update/PS4UPDATE.PUP' is referenced only from this function) |
| `00195631` | `libkernel_sprx_web_sce` | unique string attribution ('sceKernelDlsym' is referenced only from this function) |
| `001959b8` | `plugin_plugins_loader_entry_path_load` | unique string attribution ('[GoldHEN] <Plugins Loader> Skipping entry (%s)\n' is referenced only from this function) |
| `00195e08` | `plugin_plugins_loader_initialise_config_load` | unique string attribution ('[GoldHEN] <Plugins Loader> Failed to initialise\n' is referenced only from this function) |
| `00196ad4` | `binloader_payloader_jailbroken_target_proc_load` | unique string attribution ('<payloader> found and jailbroken target process [proc: %s - pid: %d]' is referenced only from this function) |
| `00196db4` | `binloader_gold_hen_bin_loader_load_196db4` | unique string attribution ('GoldHEN_BinLoader' is referenced only from this function) |
| `00197184` | `bad_request_http_access` | unique string attribution ('Bad Request' is referenced only from this function) |
| `00197384` | `get_post_payload_payloader_load` | unique string attribution ('GET /status ' is referenced only from this function) |
| `001999ec` | `klog_dev` | unique string attribution ('/dev/klog' is referenced only from this function) |
| `00199adc` | `klog_klogsrv_server_port` | unique string attribution ('klogsrv' is referenced only from this function) |
