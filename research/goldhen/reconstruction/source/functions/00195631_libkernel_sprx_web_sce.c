/*
 * GoldHEN 2.4b18.14 reconstruction -- libkernel_sprx_web_sce
 * address:    0x195631
 * size:       670 bytes, 151 instructions, 4 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('sceKernelDlsym' is referenced only from this function)
 * evidence:   libkernel.sprx | libkernel_web.sprx | libkernel_sys.sprx
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// libkernel_sprx_web_sce @ 00195631
// undefined libkernel_sprx_web_sce()


int libkernel_sprx_web_sce(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  undefined4 uVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  int iVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  int iVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  int iVar19;
  int iVar20;
  int iVar21;
  int iVar22;
  int iVar23;
  int iVar24;
  int iVar25;
  undefined4 local_1c [3];
  
  local_1c[0] = 0;
  iVar1 = sub_195613(s_libkernel_sprx_001960a7,local_1c);
  if (iVar1 != 0) {
    iVar1 = sub_195613(s_libkernel_web_sprx_001960b6,local_1c);
    if (iVar1 != 0) {
      sub_195613(s_libkernel_sys_sprx_001960c9,local_1c);
    }
  }
  iVar1 = sub_1955f8(local_1c[0],s_sceKernelLoadStartModule_001960dc,0x196ae4);
  iVar2 = sub_1955f8(local_1c[0],s_sceKernelChmod_001960f5,0x196b2c);
  iVar3 = sub_1955f8(local_1c[0],s_fsync_00196104,0x196b24);
  iVar4 = sub_1955f8(local_1c[0],s_sceKernelDlsym_0019610a,0x196ad4);
  uVar5 = (*(code *)0x247c8d4cfc894900)(s_libSceLibcInternal_sprx_00196119,0,0,0,0,0);
  iVar6 = sub_1955f8(uVar5,s_malloc_00196131,&DAT_00196ab4);
  iVar7 = sub_1955f8(uVar5,&DAT_00196138,0x196b4c);
  iVar8 = sub_1955f8(uVar5,s_calloc_0019613d,&DAT_00196ac4);
  iVar9 = sub_1955f8(uVar5,s_realloc_00196144,0x196af4);
  iVar10 = sub_1955f8(uVar5,s_memset_0019614c,0x196b04);
  iVar11 = sub_1955f8(uVar5,s_memcpy_00196153,&DAT_00196aac);
  iVar12 = sub_1955f8(uVar5,s_strcasecmp_0019615a,0x196aec);
  iVar13 = sub_1955f8(uVar5,s_strcmp_00196165,0x196b14);
  iVar14 = sub_1955f8(uVar5,s_strlen_0019616c,0x196b44);
  iVar15 = sub_1955f8(uVar5,s_strcpy_00196173,&DAT_00196a94);
  iVar16 = sub_1955f8(uVar5,&DAT_0019617a,0x196b34);
  iVar17 = sub_1955f8(uVar5,s_fprintf_0019617f + 1,&DAT_00196a9c);
  iVar18 = sub_1955f8(uVar5,s_fprintf_0019617f,&DAT_00196acc);
  iVar19 = sub_1955f8(uVar5,s_fopen_00196187,0x196afc);
  iVar20 = sub_1955f8(uVar5,s_fclose_0019618d,0x196b0c);
  iVar21 = sub_1955f8(uVar5,s_fgetc_00196194,0x196b1c);
  iVar22 = sub_1955f8(uVar5,s_fflush_0019619a,&DAT_00196abc);
  iVar23 = sub_1955f8(uVar5,s_fileno_001961a1,0x196b3c);
  iVar24 = sub_1955f8(uVar5,s_snprintf_001961a8,&DAT_00196aa4);
  iVar25 = sub_1955f8(uVar5,s_strncmp_001961b1,0x196adc);
  return iVar25 + iVar1 + iVar2 + iVar3 + iVar4 + iVar6 + iVar7 + iVar8 + iVar9 + iVar10 + iVar11 +
                  iVar12 + iVar13 + iVar14 + iVar15 + iVar16 + iVar17 + iVar18 + iVar19 + iVar20 +
                  iVar21 + iVar22 + iVar23 + iVar24;
}

