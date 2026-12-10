// FUN_001002eb @ 001002eb
// undefined FUN_001002eb()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_001002eb(undefined8 param_1,undefined8 param_2,undefined4 param_3,undefined8 param_4)

{
  undefined8 uVar1;
  undefined8 *in_GS_OFFSET;
  undefined4 local_4c;
  undefined1 local_48 [24];
  
  uVar1 = *in_GS_OFFSET;
  (*_DAT_0019c968)(&local_4c,0,0x14);
  local_4c = param_3;
  (*_DAT_0019c970)(local_48,param_2,0x10);
  (*_DAT_0019c8d0)(uVar1,_DAT_0019c778,0);
  (*_DAT_0019c870)(param_4,&local_4c,0x14,param_1,0x20);
  (*_DAT_0019c8c8)(uVar1,_DAT_0019c778);
  return;
}

