// FUN_001022d8 @ 001022d8
// undefined FUN_001022d8()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined1  [16] FUN_001022d8(long param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4)

{
  int iVar1;
  long lVar2;
  undefined8 uVar3;
  undefined1 auVar4 [16];
  
  lVar2 = (*_DAT_0019c950)();
  if (lVar2 != 0) {
    lVar2 = (*_DAT_0019c950)(param_1 + 0x20);
    if (lVar2 != 0) {
      lVar2 = FUN_00103965(param_1);
      if (lVar2 != 0) {
        iVar1 = FUN_00104425(lVar2,param_1 + 0x20,0);
        *(long *)(param_1 + 0x84) = (long)iVar1;
        uVar3 = 0;
        goto LAB_0010232b;
      }
    }
  }
  uVar3 = 1;
LAB_0010232b:
  auVar4._8_8_ = param_4;
  auVar4._0_8_ = uVar3;
  return auVar4;
}

