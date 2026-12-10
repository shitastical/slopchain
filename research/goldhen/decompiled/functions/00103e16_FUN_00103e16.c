// FUN_00103e16 @ 00103e16
// undefined FUN_00103e16()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 FUN_00103e16(long param_1,long param_2,long param_3)

{
  undefined8 uVar1;
  undefined4 uVar2;
  
  uVar1 = *(undefined8 *)(param_1 + 0x168);
  (*_DAT_0019c8e8)(uVar1);
  uVar2 = (*_DAT_0019c908)(uVar1,param_2,(param_3 + 0x3fffU & 0xffffffffffffc000) + param_2);
  (*_DAT_0019c8e0)(uVar1);
  return uVar2;
}

