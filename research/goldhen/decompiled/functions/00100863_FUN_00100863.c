// FUN_00100863 @ 00100863
// undefined FUN_00100863()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int FUN_00100863(long param_1)

{
  int iVar1;
  int iVar2;
  long lVar3;
  long lVar4;
  
  lVar4 = 0;
  lVar3 = FUN_00100384(*(undefined8 *)(param_1 + 8));
  if (lVar3 != 0) {
    lVar4 = *(long *)(lVar3 + 0x10);
  }
  iVar1 = (*_DAT_0019c838)(param_1);
  if ((((iVar1 != 0) || (*(int *)(param_1 + 4) != 0)) && (lVar4 != 0)) &&
     (*(short *)(lVar4 + 0x50) == 2)) {
    iVar2 = FUN_001007f0(lVar4 + 0x260);
    if (iVar2 == 0) {
      iVar1 = 0;
      (*_DAT_0019c970)(lVar4,lVar4 + 0x260,0xa0);
      (*_DAT_0019c968)(lVar4 + 0xa0,0,0x360);
      *(undefined4 *)(param_1 + 4) = 0;
    }
  }
  return iVar1;
}

