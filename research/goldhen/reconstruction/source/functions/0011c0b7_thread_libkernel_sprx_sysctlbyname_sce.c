/*
 * GoldHEN 2.4b18.14 reconstruction -- thread_libkernel_sprx_sysctlbyname_sce
 * address:    0x11c0b7
 * size:       4532 bytes, 816 instructions, 1 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('sceKernelMprotect' is referenced only from this function)
 * evidence:   libkernel_sys.sprx | sysctlbyname | sceKernelLoadStartModule
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// thread_libkernel_sprx_sysctlbyname_sce @ 0011c0b7
// undefined thread_libkernel_sprx_sysctlbyname_sce()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void thread_libkernel_sprx_sysctlbyname_sce(void)

{
  undefined4 local_c [3];
  
  local_c[0] = 0;
  sub_11c01f(s_libkernel_sys_sprx_00185a3c,local_c);
  sub_11c004(local_c[0],s_sysctlbyname_00185a4f,&DAT_0018a910);
  sub_11c004(local_c[0],s_sceKernelLoadStartModule_00185a5c,s__data_rel_ro_local_0018a8f8 + 0x10);
  sub_11c004(local_c[0],s_sceKernelMprotect_00185a75,s__data_rel_ro_local_0018a8f8 + 8);
  sub_11c004(local_c[0],s_sceKernelMmap_00185a87,s__data_rel_ro_local_0018a8f8);
  sub_11c004(local_c[0],s_sceKernelMunmap_00185a95,s__init_array_0018a8ec + 4);
  sub_11c004(local_c[0],s_sceKernelGetFsSandboxRandomWord_00185aa5,s__dynamic_0018a8e3 + 5);
  sub_11c004(local_c[0],s_sceKernelDebugOutText_00185ac5,s__data_0018a8dd + 3);
  sub_11c004(local_c[0],s_sceKernelMkdir_00185adb,s__rela_dyn_0018a8d3 + 5);
  sub_11c004(local_c[0],s_sceKernelChmod_00185aea,s__gnu_hash_0018a8c9 + 7);
  sub_11c004(local_c[0],s_sceKernelLseek_00185af9,s__dynstr_0018a8c1 + 7);
  sub_11c004(local_c[0],s_sceKernelFstat_00185b08,&DAT_0018a8c0);
  sub_11c004(local_c[0],s_sceKernelOpen_00185b17,s__rodata_0018a8b1 + 7);
  sub_11c004(local_c[0],s_sceKernelRead_00185b25,
               s__text__ZN4Mono12Set_PropertyINS__0018a85a + 0x56);
  sub_11c004(local_c[0],s_sceKernelWrite_00185b33,
               s__text__ZN4Mono12Set_PropertyINS__0018a85a + 0x4e);
  sub_11c004(local_c[0],s_sceKernelClose_00185b42,
               s__text__ZN4Mono12Set_PropertyINS__0018a85a + 0x46);
  sub_11c004(local_c[0],s_sceKernelSleep_00185b51,
               s__text__ZN4Mono12Set_PropertyINS__0018a85a + 0x3e);
  sub_11c004(local_c[0],s_sceKernelUsleep_00185b60,
               s__text__ZN4Mono12Set_PropertyINS__0018a85a + 0x36);
  sub_11c004(local_c[0],s_sceKernelUnlink_00185b70,
               s__text__ZN4Mono12Set_PropertyINS__0018a85a + 0x2e);
  sub_11c004(local_c[0],s_fsync_00185b80,s__text__ZN4Mono12Set_PropertyINS__0018a85a + 0x26);
  sub_11c004(local_c[0],s_ftruncate_00185b86,s__text__ZN4Mono12Set_PropertyINS__0018a85a + 0x1e);
  sub_11c004(local_c[0],s_symlink_00185b90,s__text__ZN4Mono12Set_PropertyINS__0018a85a + 0x16);
  sub_11c004(local_c[0],s_getpid_00185b98,s__text__ZN4Mono12Set_PropertyINS__0018a85a + 0xe);
  sub_11c004(local_c[0],s___stack_chk_guard_00185b9f,
               s__text__ZN4Mono12Set_PropertyINS__0018a85a + 6);
  sub_11c004(local_c[0],s___stack_chk_fail_00185bb1,
               s__text__ZN4Mono6InvokeIvJPvEEET_S_0018a815 + 0x43);
  sub_11c004(local_c[0],s___error_00185bc2,s__text__ZN4Mono6InvokeIvJPvEEET_S_0018a815 + 0x3b);
  sub_11c004(local_c[0],s_sceKernelGetUtokenStoreModeForRc_00185bca,
               s__text__ZN4Mono6InvokeIvJPvEEET_S_0018a815 + 0x33);
  sub_11c004(local_c[0],s_sceKernelGetDebugMenuMiniModeFor_00185bee,
               s__text__ZN4Mono6InvokeIvJPvEEET_S_0018a815 + 0x2b);
  sub_11c004(local_c[0],s_sceKernelGetDebugMenuModeForRcmg_00185c14,
               s__text__ZN4Mono6InvokeIvJPvEEET_S_0018a815 + 0x23);
  sub_11c004(local_c[0],s_sceKernelCreateEventFlag_00185c36,
               s__text__ZN4Mono6InvokeIvJPvEEET_S_0018a815 + 0x1b);
  sub_11c004(local_c[0],s_sceKernelOpenEventFlag_00185c4f,
               s__text__ZN4Mono6InvokeIvJPvEEET_S_0018a815 + 0x13);
  sub_11c004(local_c[0],s_sceKernelSetEventFlag_00185c66,
               s__text__ZN4Mono6InvokeIvJPvEEET_S_0018a815 + 0xb);
  sub_11c004(local_c[0],s_sceKernelWaitEventFlag_00185c7c,
               s__text__ZN4Mono6InvokeIvJPvEEET_S_0018a815 + 3);
  sub_11c004(local_c[0],s_get_page_table_stats_00185c93,
               s__text__ZN4Mono6InvokeIvJEEET_PvP_0018a7d3 + 0x3d);
  sub_11c004(local_c[0],s_sceKernelClockGettime_00185ca8,
               s__text__ZN4Mono6InvokeIvJEEET_PvP_0018a7d3 + 0x35);
  sub_11c004(local_c[0],s_sceKernelGetProcessTime_00185cbe,
               s__text__ZN4Mono6InvokeIvJPvS1_iEE_0018a78a + 0x46);
  sub_11c004(local_c[0],s_sceKernelGetCpuUsage_00185cd6,
               s__text__ZN4Mono6InvokeIvJEEET_PvP_0018a7d3 + 0x2d);
  sub_11c004(local_c[0],s_sceKernelGetCpuTemperature_00185ceb,
               s__text__ZN4Mono6InvokeIvJEEET_PvP_0018a7d3 + 0x25);
  sub_11c004(local_c[0],s_sceKernelGetSocSensorTemperature_00185d06,
               s__text__ZN4Mono6InvokeIvJEEET_PvP_0018a7d3 + 0x1d);
  sub_11c004(local_c[0],s_sceKernelGetThreadName_00185d27,
               s__text__ZN4Mono6InvokeIvJEEET_PvP_0018a7d3 + 0x15);
  sub_11c004(local_c[0],s_sceKernelIsNeoMode_00185d3e,
               s__text__ZN4Mono6InvokeIvJEEET_PvP_0018a7d3 + 0xd);
  sub_11c004(local_c[0],s_sceKernelIsTestKit_00185d51,
               s__text__ZN4Mono6InvokeIvJEEET_PvP_0018a7d3 + 5);
  sub_11c004(local_c[0],s_scePthreadAttrInit_00185d64,
               s__text__ZN4Mono6InvokeIvJPvS1_iEE_0018a78a + 0x3e);
  sub_11c004(local_c[0],s_scePthreadAttrSetstacksize_00185d77,
               s__text__ZN4Mono6InvokeIvJPvS1_iEE_0018a78a + 0x36);
  sub_11c004(local_c[0],s_scePthreadCreate_00185d92,
               s__text__ZN4Mono6InvokeIvJPvS1_iEE_0018a78a + 0x2e);
  sub_11c004(local_c[0],s_scePthreadDetach_00185da3,
               s__text__ZN4Mono6InvokeIvJPvS1_iEE_0018a78a + 0x26);
  sub_11c004(local_c[0],s_scePthreadExit_00185db4,
               s__text__ZN4Mono6InvokeIvJPvS1_iEE_0018a78a + 0x1e);
  sub_11c004(local_c[0],s_scePthreadYield_00185dc3,
               s__text__ZN4Mono6InvokeIvJPvS1_iEE_0018a78a + 0x16);
  sub_11c004(local_c[0],s_scePthreadMutexInit_00185dd3,
               s__text__ZN10LinkedListIP14AutoRun_0018a6bf + 0x19);
  sub_11c004(local_c[0],s_scePthreadMutexDestroy_00185de7,
               s__text__ZN10LinkedListIP14AutoRun_0018a6bf + 0x11);
  sub_11c004(local_c[0],s_scePthreadMutexLock_00185dfe,
               s__text__ZN10LinkedListIP14AutoRun_0018a6bf + 9);
  sub_11c004(local_c[0],s_scePthreadMutexUnlock_00185e12,
               s__text__ZN10LinkedListIP14AutoRun_0018a6bf + 1);
  sub_11c004(local_c[0],s_kqueue_00185e28,s__text__ZN10LinkedListIP14AutoRun_0018a692 + 0x26);
  sub_11c004(local_c[0],s_kevent_00185e2f,s__text__ZN10LinkedListIP14AutoRun_0018a692 + 0x1e);
  sub_11c004(local_c[0],s_sceKernelGetAppInfo_00185e36,
               s__text__ZN10LinkedListIP14AutoRun_0018a692 + 0x16);
  sub_11c004(local_c[0],s_access_00185e4a,s__text__ZN10LinkedListIP14AutoRun_0018a692 + 0xe);
  local_c[0] = (*ram0x0018a908)(s_libScePad_sprx_00185e51,0,0);
  sub_11c004(local_c[0],s_scePadInit_00185e60,&DAT_0018a940);
  sub_11c004(local_c[0],s_scePadOpen_00185e6b,&DAT_0018a938);
  sub_11c004(local_c[0],s_scePadClose_00185e76,&DAT_0018a930);
  sub_11c004(local_c[0],s_scePadReadState_00185e82,&DAT_0018a928);
  local_c[0] = (*ram0x0018a908)(s_libSceUserService_sprx_00185e92,0,0);
  sub_11c004(local_c[0],s_sceUserServiceInitialize_00185ea9,&DAT_0018a920);
  sub_11c004(local_c[0],s_sceUserServiceGetForegroundUser_00185ec2,&DAT_0018a918);
  local_c[0] = (*ram0x0018a908)(s_libSceLibcInternal_sprx_00185ee2,0,0);
  sub_11c004(local_c[0],s_fprintf_00185efa,s__text__ZN8Metadata8GetValueIPvEE_0018a66d + 0xb);
  sub_11c004(local_c[0],s_vsprintf_00185f0b + 1,s__text__ZN8Metadata8GetValueIPvEE_0018a66d + 3);
  sub_11c004(local_c[0],s_snprintf_00185f02,s__text__ZN4Mono12Set_PropertyIN5L_0018a612 + 0x56);
  sub_11c004(local_c[0],s_vsprintf_00185f0b,s__text__ZN4Mono12Set_PropertyIN5L_0018a612 + 0x4e);
  sub_11c004(local_c[0],s_memcpy_00185f14,s__text__ZN4Mono12Set_PropertyIN5L_0018a612 + 0x46);
  sub_11c004(local_c[0],s_memset_00185f1b,s__text__ZN4Mono12Set_PropertyIN5L_0018a612 + 0x3e);
  sub_11c004(local_c[0],s_memmove_00185f22,s__text__ZN4Mono12Set_PropertyIN5L_0018a612 + 0x36);
  sub_11c004(local_c[0],s__Getptolower_00185fb1 + 5,
               s__text__ZN4Mono12Set_PropertyIN5L_0018a612 + 0x2e);
  sub_11c004(local_c[0],s_malloc_00185f2a,s__text__ZN10LinkedListIP14AutoRun_0018a692 + 6);
  sub_11c004(local_c[0],s_mono_method_desc_free_00186314 + 0x11,
               s__text__ZN8Metadata8GetValueIPvEE_0018a66d + 0x23);
  sub_11c004(local_c[0],s_calloc_00185f31,s__text__ZN8Metadata8GetValueIPvEE_0018a66d + 0x1b);
  sub_11c004(local_c[0],s_realloc_00185f38,s__text__ZN8Metadata8GetValueIPvEE_0018a66d + 0x13);
  sub_11c004(local_c[0],s_strcmp_00185f40,s__text__ZN4Mono12Set_PropertyIN5L_0018a612 + 0x26);
  sub_11c004(local_c[0],s_strncmp_00185f47,s__text__ZN4Mono12Set_PropertyIN5L_0018a612 + 0x1e);
  sub_11c004(local_c[0],s_strlen_00185f4f,s__text__ZN4Mono12Set_PropertyIN5L_0018a612 + 0x16);
  sub_11c004(local_c[0],s_strcpy_00185f56,s__text__ZN4Mono12Set_PropertyIN5L_0018a612 + 0xe);
  sub_11c004(local_c[0],s_strncpy_00185f5d,s__text__ZN4Mono12Set_PropertyIN5L_0018a612 + 6);
  sub_11c004(local_c[0],s_strchr_00185f65,s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0 + 0x40);
  sub_11c004(local_c[0],s_strcasecmp_00185f6c,s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0 + 0x38);
  sub_11c004(local_c[0],s_strspn_00185f77,s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0 + 0x30);
  sub_11c004(local_c[0],s_strcspn_00185f7e,s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0 + 0x28);
  sub_11c004(local_c[0],s_strcat_00185f86,s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0 + 0x20);
  sub_11c004(local_c[0],s_strdup_00185f8d,s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0 + 0x18);
  sub_11c004(local_c[0],s_strrchr_00185f94,s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0 + 0x10);
  sub_11c004(local_c[0],&DAT_00185f9c,s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0 + 8);
  sub_11c004(local_c[0],&DAT_00185fa1,s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0);
  sub_11c004(local_c[0],s__Getpctype_00185fa6,s__text__ZN4Mono6InvokeIvJiPvS1_EE_0018a587 + 0x41);
  sub_11c004(local_c[0],s__Getptolower_00185fb1,s__text__ZN4Mono6InvokeIvJiPvS1_EE_0018a587 + 0x39
              );
  sub_11c004(local_c[0],s_memchr_00185fbe,s__text__ZN4Mono6InvokeIvJiPvS1_EE_0018a587 + 0x31);
  sub_11c004(local_c[0],s_memcmp_00185fc5,s__text__ZN4Mono6InvokeIvJiPvS1_EE_0018a587 + 0x29);
  sub_11c004(local_c[0],s_strtoull_00185fcc,s__text__ZN4Mono6InvokeIvJiPvS1_EE_0018a587 + 0x21);
  sub_11c004(local_c[0],s_strtoll_00185fd5,s__text__ZN4Mono6InvokeIvJiPvS1_EE_0018a587 + 0x19);
  sub_11c004(local_c[0],s_strtod_00185fdd,s__text__ZN4Mono6InvokeIvJiPvS1_EE_0018a587 + 0x11);
  sub_11c004(local_c[0],s_basename_00185fe4,s__text__ZN4Mono6InvokeIvJiPvS1_EE_0018a587 + 9);
  sub_11c004(local_c[0],s_sscanf_00185fed,s__text__ZN4Mono6InvokeIvJiPvS1_EE_0018a587 + 1);
  sub_11c004(local_c[0],s_fopen_00185ff4,s__text__ZN4Mono6InvokeIP10MonoObj_0018a540 + 0x40);
  sub_11c004(local_c[0],s_freopen_00185ffa,s__text__ZN4Mono6InvokeIP10MonoObj_0018a540 + 0x38);
  sub_11c004(local_c[0],s_fread_00186002,s__text__ZN4Mono6InvokeIP10MonoObj_0018a540 + 0x30);
  sub_11c004(local_c[0],s_fclose_00186008,s__text__ZN4Mono6InvokeIP10MonoObj_0018a540 + 0x28);
  sub_11c004(local_c[0],&DAT_0018600f,s__text__ZN4Mono6InvokeIP10MonoObj_0018a540 + 0x20);
  sub_11c004(local_c[0],s_fgetc_00186014,s__text__ZN4Mono6InvokeIP10MonoObj_0018a540 + 0x18);
  sub_11c004(local_c[0],s_fscanf_0018601a,s__text__ZN4Mono6InvokeIP10MonoObj_0018a540 + 0x10);
  sub_11c004(local_c[0],s_fflush_00186021,s__text__ZN4Mono6InvokeIP10MonoObj_0018a540 + 8);
  sub_11c004(local_c[0],s_fileno_00186028,s__text__ZN4Mono6InvokeIP10MonoObj_0018a540);
  sub_11c004(local_c[0],s_ftello_0018602f,s__text__ZN12Game_Overlay22Update__0018a50d + 0x2b);
  sub_11c004(local_c[0],s_fwrite_00186036,s__text__ZN12Game_Overlay22Update__0018a50d + 0x23);
  sub_11c004(local_c[0],s_fseeko_0018603d,s__text__ZN12Game_Overlay22Update__0018a50d + 0x1b);
  sub_11c004(local_c[0],s_remove_00186044,s__text__ZN12Game_Overlay22Update__0018a50d + 0x13);
  sub_11c004(local_c[0],s_localtime_0018604b,s__text__ZN12Game_Overlay22Update__0018a50d + 0xb);
  sub_11c004(local_c[0],&DAT_00186055,s__text__ZN12Game_Overlay22Update__0018a50d + 3);
  sub_11c004(local_c[0],&DAT_00186057,s__text__ZN12Game_Overlay23Update__0018a4d9 + 0x2f);
  sub_11c004(local_c[0],s_opendir_0018605c,s__text__ZN12Game_Overlay23Update__0018a4d9 + 0x27);
  sub_11c004(local_c[0],s_readdir_00186064,s__text__ZN12Game_Overlay23Update__0018a4d9 + 0x1f);
  sub_11c004(local_c[0],s_closedir_0018606c,s__text__ZN12Game_Overlay23Update__0018a4d9 + 0x17);
  sub_11c004(local_c[0],s_isdigit_00186075,s__text__ZN12Game_Overlay23Update__0018a4d9 + 0xf);
  sub_11c004(local_c[0],s_isspace_0018607d,s__text__ZN12Game_Overlay23Update__0018a4d9 + 7);
  sub_11c004(local_c[0],s_isxdigit_00186085,s__text__ZN12Game_Overlay22Update__0018a4a6 + 0x32);
  sub_11c004(local_c[0],s_strstr_0018608e,s__text__ZN12Game_Overlay22Update__0018a4a6 + 0x2a);
  local_c[0] = (*ram0x0018a908)(s_libmonosgen_2_0_sprx_00186095,0,0);
  sub_11c004(local_c[0],s_mono_aot_get_method_001860aa,
               s__text__ZN12Game_Overlay22Update__0018a4a6 + 0x22);
  sub_11c004(local_c[0],s_mono_compile_method_001860be,
               s__text__ZN12Game_Overlay22Update__0018a4a6 + 0x1a);
  sub_11c004(local_c[0],s_mono_class_get_property_from_nam_001860d2,
               s__text__ZN12Game_Overlay26Update__0018a46f + 0x31);
  sub_11c004(local_c[0],s_mono_class_get_field_from_name_001860f4,
               s__text__ZN12Game_Overlay26Update__0018a46f + 0x29);
  sub_11c004(local_c[0],s_mono_property_get_get_method_00186113,
               s__text__ZN12Game_Overlay26Update__0018a46f + 0x21);
  sub_11c004(local_c[0],s_mono_property_get_set_method_00186130,
               s__text__ZN12Game_Overlay26Update__0018a46f + 0x19);
  sub_11c004(local_c[0],s_mono_runtime_invoke_0018614d,
               s__text__ZN12Game_Overlay26Update__0018a46f + 0x11);
  sub_11c004(local_c[0],s_mono_thread_attach_00186161,
               s__text__ZN12Game_Overlay22Update__0018a4a6 + 0x12);
  sub_11c004(local_c[0],s_mono_thread_detach_00186174,
               s__text__ZN12Game_Overlay22Update__0018a4a6 + 10);
  sub_11c004(local_c[0],s_mono_assembly_get_image_00186187,
               s__text__ZN12Game_Overlay22Update__0018a4a6 + 2);
  sub_11c004(local_c[0],s_mono_object_unbox_0018619f,
               s__text__ZN12Game_Overlay26Update__0018a46f + 9);
  sub_11c004(local_c[0],s_mono_value_box_001861b1,s__text__ZN12Game_Overlay26Update__0018a46f + 1)
  ;
  sub_11c004(local_c[0],s_mono_get_root_domain_001861c0,
               s__text__ZN12Game_Overlay21Update__0018a43d + 0x2b);
  sub_11c004(local_c[0],s_mono_domain_assembly_open_001861d5,
               s__text__ZN12Game_Overlay21Update__0018a43d + 0x23);
  sub_11c004(local_c[0],s_mono_class_from_name_001861ef,
               s__text__ZN12Game_Overlay21Update__0018a43d + 0x1b);
  sub_11c004(local_c[0],s_mono_object_new_00186204,
               s__text__ZN12Game_Overlay21Update__0018a43d + 0x13);
  sub_11c004(local_c[0],s_mono_string_new_00186214,
               s__text__ZN12Game_Overlay21Update__0018a43d + 0xb);
  sub_11c004(local_c[0],s_mono_array_new_00186224,s__text__ZN12Game_Overlay21Update__0018a43d + 3)
  ;
  sub_11c004(local_c[0],s_mono_array_length_00186233,
               s__text__ZN12Game_Overlay21Update__0018a40b + 0x2d);
  sub_11c004(local_c[0],s_mono_class_get_method_from_name_00186245,
               s__text__ZN12Game_Overlay21Update__0018a40b + 0x25);
  sub_11c004(local_c[0],s_mono_array_addr_with_size_00186265,
               s__text__ZN12Game_Overlay21Update__0018a40b + 0x1d);
  sub_11c004(local_c[0],s_mono_runtime_object_init_0018627f,
               s__text__ZN12Game_Overlay21Update__0018a40b + 0x15);
  sub_11c004(local_c[0],s_mono_get_byte_class_00186298,
               s__text__ZN12Game_Overlay21Update__0018a40b + 0xd);
  sub_11c004(local_c[0],s_mono_get_int32_class_001862ac,
               s__text__ZN12Game_Overlay21Update__0018a40b + 5);
  sub_11c004(local_c[0],s_mono_field_get_value_001862c1,
               s__text__ZN12Game_Overlay25Update__0018a3d5 + 0x33);
  sub_11c004(local_c[0],s_mono_field_set_value_001862d6,
               s__text__ZN12Game_Overlay25Update__0018a3d5 + 0x2b);
  sub_11c004(local_c[0],s_mono_string_to_utf8_001862eb,
               s__text__ZN12Game_Overlay25Update__0018a3d5 + 0x23);
  sub_11c004(local_c[0],s_mono_method_desc_new_001862ff,
               s__text__ZN12Game_Overlay25Update__0018a3d5 + 0x1b);
  sub_11c004(local_c[0],s_mono_method_desc_free_00186314,
               s__text__ZN12Game_Overlay25Update__0018a3d5 + 0x13);
  sub_11c004(local_c[0],s_mono_method_desc_search_in_class_0018632a,
               s__text__ZN12Game_Overlay25Update__0018a3d5 + 0xb);
  sub_11c004(local_c[0],s_mono_class_vtable_0018634b,
               s__text__ZN12Game_Overlay25Update__0018a3d5 + 3);
  sub_11c004(local_c[0],s_mono_field_static_get_value_0018635d,
               s__text__ZN12Game_Overlay23Update__0018a3a1 + 0x2f);
  sub_11c004(local_c[0],s_mono_free_00186379,s__text__ZN12Game_Overlay23Update__0018a3a1 + 0x27);
  sub_11c004(local_c[0],s_mono_object_to_string_00186383,
               s__text__ZN12Game_Overlay23Update__0018a3a1 + 0x1f);
  sub_11c004(local_c[0],s_mono_object_get_class_00186399,
               s__text__ZN12Game_Overlay23Update__0018a3a1 + 0x17);
  sub_11c004(local_c[0],s_mono_class_get_type_001863af,
               s__text__ZN12Game_Overlay23Update__0018a3a1 + 0xf);
  sub_11c004(local_c[0],s_mono_type_get_name_001863c3,
               s__text__ZN12Game_Overlay23Update__0018a3a1 + 7);
  local_c[0] = (*ram0x0018a908)(s_libSceBgft_sprx_001863d6,0,0);
  sub_11c004(local_c[0],s_sceBgftServiceIntDownloadRegiste_001863e6,
               s__text__ZN12Game_Overlay16Update__0018a375 + 0x2b);
  sub_11c004(local_c[0],s_sceBgftServiceIntDownloadStartTa_00186417,
               s__text__ZN12Game_Overlay16Update__0018a375 + 0x23);
  sub_11c004(local_c[0],s_sceBgftServiceIntGetNotification_0018643a,
               s__text__ZN12Game_Overlay16Update__0018a375 + 0x1b);
  local_c[0] = (*ram0x0018a908)(s_libSceAppInstUtil_sprx_00186460,0,0);
  sub_11c004(local_c[0],s_sceAppInstUtilGetTitleIdFromPkg_00186477,
               s__text__ZN12Game_Overlay16Update__0018a375 + 0x13);
  sub_11c004(local_c[0],s_sceAppInstUtilGetPrimaryAppSlot_00186497,
               s__text__ZN12Game_Overlay16Update__0018a375 + 0xb);
  sub_11c004(local_c[0],s_sceAppInstUtilGetAppEmptySlot_001864b7,
               s__text__ZN12Game_Overlay16Update__0018a375 + 3);
  local_c[0] = (*ram0x0018a908)(s_libSceNet_sprx_001864d5,0,0);
  sub_11c004(local_c[0],s_sceNetAccept_001864e4,s__text__ZN4Mono6InvokeIvJPvS1_iEE_0018a78a + 0xe)
  ;
  sub_11c004(local_c[0],s_sceNetBind_001864f1,s__text__ZN4Mono6InvokeIvJPvS1_iEE_0018a78a + 6);
  sub_11c004(local_c[0],s_sceNetListen_001864fc,s__text_startup_0018a77c + 0xc);
  sub_11c004(local_c[0],s_sceNetSetsockopt_00186509,s__text_startup_0018a77c + 4);
  sub_11c004(local_c[0],s_sceNetSocket_0018651a,s__text__ZN4Mono6InvokeIvJP10MonoO_0018a734 + 0x44
              );
  sub_11c004(local_c[0],s_sceNetSocketClose_00186527,
               s__text__ZN4Mono6InvokeIvJP10MonoO_0018a734 + 0x3c);
  sub_11c004(local_c[0],s_sceNetRecv_00186539,s__text__ZN4Mono6InvokeIvJP10MonoO_0018a734 + 0x34);
  sub_11c004(local_c[0],s_sceNetRecvfrom_00186544,
               s__text__ZN4Mono6InvokeIvJP10MonoO_0018a734 + 0x2c);
  sub_11c004(local_c[0],s_sceNetHtons_00186553,s__text__ZN4Mono6InvokeIvJP10MonoO_0018a734 + 0x24)
  ;
  sub_11c004(local_c[0],s_sceNetHtonl_0018655f,s__text__ZN4Mono6InvokeIvJP10MonoO_0018a734 + 0x1c)
  ;
  sub_11c004(local_c[0],s_sceNetNtohl_0018656b,s__text__ZN4Mono6InvokeIvJP10MonoO_0018a734 + 0x14)
  ;
  sub_11c004(local_c[0],s_sceNetInetPton_00186577,
               s__text__ZN4Mono6InvokeIvJP10MonoO_0018a734 + 0xc);
  sub_11c004(local_c[0],s_sceNetSendto_00186586,s__text__ZN4Mono6InvokeIvJP10MonoO_0018a734 + 4);
  sub_11c004(local_c[0],s_sceNetResolverCreate_00186593,
               s__text__ZN4Mono6InvokeIP10MonoObj_0018a6f0 + 0x40);
  sub_11c004(local_c[0],s_sceNetResolverStartNtoa_001865a8,
               s__text__ZN4Mono6InvokeIP10MonoObj_0018a6f0 + 0x38);
  sub_11c004(local_c[0],s_sceNetResolverDestroy_001865c0,
               s__text__ZN4Mono6InvokeIP10MonoObj_0018a6f0 + 0x30);
  sub_11c004(local_c[0],s_sceNetPoolCreate_001865d6,
               s__text__ZN4Mono6InvokeIP10MonoObj_0018a6f0 + 0x28);
  sub_11c004(local_c[0],s_sceNetPoolDestroy_001865e7,
               s__text__ZN4Mono6InvokeIP10MonoObj_0018a6f0 + 0x20);
  local_c[0] = (*ram0x0018a908)(s_libSceNetCtl_sprx_001865f9,0,0,0,0,0);
  sub_11c004(local_c[0],s_sceNetCtlInit_0018660b,
               s__text__ZN4Mono6InvokeIP10MonoObj_0018a6f0 + 0x18);
  sub_11c004(local_c[0],s_sceNetCtlTerm_00186619,
               s__text__ZN4Mono6InvokeIP10MonoObj_0018a6f0 + 0x10);
  sub_11c004(local_c[0],s_sceNetCtlGetInfo_00186627,
               s__text__ZN4Mono6InvokeIP10MonoObj_0018a6f0 + 8);
  sub_11c004(local_c[0],s_sceNetCtlRegisterCallback_00186638,
               s__text__ZN4Mono6InvokeIP10MonoObj_0018a6f0);
  sub_11c004(local_c[0],s_sceNetCtlUnregisterCallback_00186652,
               s__text__ZN10LinkedListIP14AutoRun_0018a6bf + 0x29);
  sub_11c004(local_c[0],s_sceNetCtlCheckCallback_0018666e,
               s__text__ZN10LinkedListIP14AutoRun_0018a6bf + 0x21);
  return;
}

