/*
 * GoldHEN 2.4b18.14 reconstruction -- thread_libkernel_sprx_sysctlbyname_sce_192224
 * address:    0x192224
 * size:       1670 bytes, 333 instructions, 4 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('scePthreadJoin' is referenced only from this function)
 * evidence:   libkernel.sprx | sysctlbyname | sceKernelSleep
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// thread_libkernel_sprx_sysctlbyname_sce_192224 @ 00192224
// undefined thread_libkernel_sprx_sysctlbyname_sce_192224()


void thread_libkernel_sprx_sysctlbyname_sce_192224(void)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 local_1c [3];
  
  local_1c[0] = 0;
  iVar1 = sub_1921fc(s_libkernel_sprx_00193834,local_1c);
  if (iVar1 != 0) {
    iVar1 = sub_1921fc(s_libkernel_web_sprx_00193843,local_1c);
    if (iVar1 != 0) {
      sub_1921fc(s_libkernel_sys_sprx_00193856,local_1c);
    }
  }
  sub_1921d4(local_1c[0],s_sysctlbyname_00193869,0x194094);
  sub_1921d4(local_1c[0],s_sceKernelSleep_00193876,0x193ebc);
  sub_1921d4(local_1c[0],s_sceKernelUsleep_00193885,0x19401c);
  sub_1921d4(local_1c[0],s_scePthreadCreate_00193895,0x19404c);
  sub_1921d4(local_1c[0],s_scePthreadExit_001938a6,0x193f44);
  sub_1921d4(local_1c[0],s_scePthreadJoin_001938b5,0x19402c);
  sub_1921d4(local_1c[0],s_scePthreadDetach_001938c4,0x193ea4);
  sub_1921d4(local_1c[0],s_pthread_self_001938d5,0x19403c);
  sub_1921d4(local_1c[0],s_sceKernelCreateEventFlag_001938e2,0x193f04);
  sub_1921d4(local_1c[0],s_sceKernelOpenEventFlag_001938fb,0x194074);
  sub_1921d4(local_1c[0],s_sceKernelSetEventFlag_00193912,0x193f34);
  sub_1921d4(local_1c[0],s_sceKernelWaitEventFlag_00193928,0x193fac);
  sub_1921d4(local_1c[0],s_scePthreadMutexInit_0019393f,0x193f5c);
  sub_1921d4(local_1c[0],s_scePthreadMutexDestroy_00193953,0x193e84);
  sub_1921d4(local_1c[0],s_scePthreadMutexLock_0019396a,0x194054);
  sub_1921d4(local_1c[0],s_scePthreadMutexUnlock_0019397e,0x193fd4);
  sub_1921d4(local_1c[0],s_sceKernelLoadStartModule_00193994,0x193f84);
  sub_1921d4(local_1c[0],s___error_001939ad,0x193f6c);
  uVar2 = (*(code *)0x750b53880ffa805a)(s_libSceNet_sprx_001939b5,0,0,0,0,0);
  sub_1921d4(uVar2,s_sceNetSocket_001939c4,0x193ee4);
  sub_1921d4(uVar2,s_sceNetSocketClose_001939d1,0x193fc4);
  sub_1921d4(uVar2,s_sceNetConnect_001939e3,0x194014);
  sub_1921d4(uVar2,s_sceNetSend_001939f1,0x193f3c);
  sub_1921d4(uVar2,s_sceNetRecv_001939fc,0x193ff4);
  sub_1921d4(uVar2,s_sceNetSetsockopt_00193a07,0x193fbc);
  sub_1921d4(uVar2,s_sceNetListen_00193a18,0x194044);
  sub_1921d4(uVar2,s_sceNetBind_00193a25,0x194004);
  sub_1921d4(uVar2,s_sceNetAccept_00193a30,0x19407c);
  sub_1921d4(uVar2,s_sceNetSocketAbort_00193a3d,0x19408c);
  sub_1921d4(uVar2,s_sceNetGetsockname_00193a4f,0x193f1c);
  sub_1921d4(uVar2,s_sceNetInetNtop_00193a61,0x193edc);
  sub_1921d4(uVar2,s_sceNetInetPton_00193a70,0x193ef4);
  sub_1921d4(uVar2,s_sceNetHtonl_00193a7f,0x193f7c);
  sub_1921d4(uVar2,s_sceNetHtons_00193a8b,0x193f24);
  uVar2 = (*(code *)0x750b53880ffa805a)(s_libSceNetCtl_sprx_00193a97,0,0,0,0,0);
  sub_1921d4(uVar2,s_sceNetCtlInit_00193aa9,0x193eb4);
  sub_1921d4(uVar2,s_sceNetCtlTerm_00193ab7,0x194024);
  sub_1921d4(uVar2,s_sceNetCtlGetInfo_00193ac5,0x193ecc);
  sub_1921d4(uVar2,s_sceNetCtlCheckCallback_00193ad6,0x193f54);
  sub_1921d4(uVar2,s_sceNetCtlRegisterCallback_00193aed,0x194064);
  sub_1921d4(uVar2,s_sceNetCtlUnregisterCallback_00193b07,0x193f64);
  uVar2 = (*(code *)0x750b53880ffa805a)(s_libSceLibcInternal_sprx_00193b23,0,0,0,0,0);
  sub_1921d4(uVar2,s_malloc_00193b3b,0x193ed4);
  sub_1921d4(uVar2,&DAT_00193b42,0x19409c);
  sub_1921d4(uVar2,s_calloc_00193b47,0x193f14);
  sub_1921d4(uVar2,s_realloc_00193b4e,0x193f94);
  sub_1921d4(uVar2,s_memset_00193b56,0x193fcc);
  sub_1921d4(uVar2,s_memcpy_00193b5d,0x193ec4);
  sub_1921d4(uVar2,s_strcpy_00193b64,0x193e8c);
  sub_1921d4(uVar2,s_strncpy_00193b6b,0x193f8c);
  sub_1921d4(uVar2,s_strcat_00193b73,0x193f2c);
  sub_1921d4(uVar2,s_strncat_00193b7a,0x193fa4);
  sub_1921d4(uVar2,s_strlen_00193b82,0x19405c);
  sub_1921d4(uVar2,s_strcmp_00193b89,0x193fec);
  sub_1921d4(uVar2,s_strtol_00193b90,0x193efc);
  sub_1921d4(uVar2,s_strerror_00193b97,0x193e9c);
  sub_1921d4(uVar2,s_vsprintf_00193ba9 + 1,0x19400c);
  sub_1921d4(uVar2,s_snprintf_00193ba0,0x193eac);
  sub_1921d4(uVar2,s_vsprintf_00193ba9,0x193e94);
  sub_1921d4(uVar2,s_sscanf_00193bb2,0x193f9c);
  sub_1921d4(uVar2,s_strchr_00193bb9,0x19406c);
  sub_1921d4(uVar2,s_strrchr_00193bc0,0x193f0c);
  sub_1921d4(uVar2,s_strstr_00193bc8,0x193f4c);
  sub_1921d4(uVar2,&DAT_00193bcf,0x193fdc);
  sub_1921d4(uVar2,s_gmtime_s_00193bd4,0x193ffc);
  sub_1921d4(uVar2,s_strdup_00193bdd,0x193fb4);
  sub_1921d4(uVar2,&DAT_00193be4,0x193f74);
  sub_1921d4(uVar2,s_opendir_00193be9,0x193fe4);
  sub_1921d4(uVar2,s_readdir_00193bf1,0x193eec);
  sub_1921d4(uVar2,s_closedir_00193bf9,0x194084);
  uVar2 = (*(code *)0x750b53880ffa805a)(s_libSceSysmodule_sprx_00193c02,0,0,0,0,0);
  sub_1921d4(uVar2,s_sceSysmoduleLoadModuleInternal_00193c1c,0x194034);
  (*(code *)0xc90144f78941080c)(0x8000001c);
  (*(code *)0xc90144f78941080c)(0x80000009);
  return;
}

