// FUN_00126286 @ 00126286
// undefined FUN_00126286()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_00126286(void)

{
  undefined8 uVar1;
  undefined8 uVar2;
  
  uVar1 = FUN_0011c085(0x40);
  uVar2 = FUN_00118ea8(uVar1);
  _DAT_001e4d98 = uVar1;
  FUN_00118dec(uVar1,DAT_0018a9b8,s_Sce_Vsh_ShellUI_Trophy_001889d4,
               s_TrophyStorageNativeCall_001889bc,s_GetTrophyQuery_001889ad,3,&LAB_0012624a,uVar2);
  uVar1 = FUN_0011c085(0x40);
  FUN_00118ea8(uVar1);
  _DAT_001e4d90 = uVar1;
  FUN_00118dec(uVar1,DAT_0018a9b8,s_Sce_Vsh_ShellUI_Trophy_001889d4,
               s_TrophyStorageNativeCall_001889bc,s_GetTitleTrophyListQuery_001889eb,3,&LAB_0012620e
              );
  uVar1 = FUN_0011c085(0x40);
  FUN_00118ea8(uVar1);
  _DAT_001e4d88 = uVar1;
  FUN_00118dec(uVar1,DAT_0018a9b8,s_Sce_Vsh_ShellUI_Trophy_001889d4,
               s_TrophyStorageNativeCall_001889bc,s_GetAddonTrophyListQuery_00188a03,4,&LAB_001261c2
              );
  return;
}

