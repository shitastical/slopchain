// FUN_00102410 @ 00102410
// undefined FUN_00102410()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_00102410(ulong param_1,undefined8 param_2,undefined4 param_3)

{
  undefined4 *puVar1;
  
  puVar1 = (undefined4 *)((param_1 & 0xffffffff) * 0x30 + _DAT_0019c780);
  (*_DAT_0019c968)(puVar1,0,0x30);
  *puVar1 = param_3;
  *(undefined8 *)(puVar1 + 2) = param_2;
  puVar1[0xb] = 1;
  return;
}

