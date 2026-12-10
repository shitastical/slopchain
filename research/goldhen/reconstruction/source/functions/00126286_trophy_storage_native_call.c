/*
 * GoldHEN 2.4b18.14 reconstruction -- trophy_storage_native_call
 * address:    0x126286
 * size:       248 bytes, 58 instructions, 1 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('TrophyStorageNativeCall' is referenced only from this function)
 * evidence:   TrophyStorageNativeCall | Sce.Vsh.ShellUI.Trophy | GetTrophyQuery
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// trophy_storage_native_call @ 00126286
// undefined trophy_storage_native_call()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void trophy_storage_native_call(void)

{
  undefined8 uVar1;
  undefined8 uVar2;
  
  uVar1 = sub_11c085(0x40);
  uVar2 = overlay_sub_118ea8(uVar1);
  _DAT_001e4d98 = uVar1;
  overlay_sub_118dec(uVar1,DAT_0018a9b8,s_Sce_Vsh_ShellUI_Trophy_001889d4,
               s_TrophyStorageNativeCall_001889bc,s_GetTrophyQuery_001889ad,3,&LAB_0012624a,uVar2);
  uVar1 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar1);
  _DAT_001e4d90 = uVar1;
  overlay_sub_118dec(uVar1,DAT_0018a9b8,s_Sce_Vsh_ShellUI_Trophy_001889d4,
               s_TrophyStorageNativeCall_001889bc,s_GetTitleTrophyListQuery_001889eb,3,&LAB_0012620e
              );
  uVar1 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar1);
  _DAT_001e4d88 = uVar1;
  overlay_sub_118dec(uVar1,DAT_0018a9b8,s_Sce_Vsh_ShellUI_Trophy_001889d4,
               s_TrophyStorageNativeCall_001889bc,s_GetAddonTrophyListQuery_00188a03,4,&LAB_001261c2
              );
  return;
}

