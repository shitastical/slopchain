// FUN_00104d4b @ 00104d4b
// undefined FUN_00104d4b()


undefined1  [16] FUN_00104d4b(undefined8 param_1,long param_2,long param_3,ulong param_4)

{
  code *pcVar1;
  undefined1 auVar2 [16];
  long lVar3;
  int iVar4;
  int iVar5;
  
  iVar4 = 0;
  iVar5 = iVar4;
  if ((*(long *)(param_2 + 0x20) == 0) || (iVar5 = 0, *(long *)(param_2 + 0x20) + param_2 == 0)) {
    for (; iVar5 < (int)(uint)*(ushort *)(param_2 + 0x3c); iVar5 = iVar5 + 1) {
      if ((*(long *)(param_2 + 0x28) == 0) ||
         (lVar3 = *(long *)(param_2 + 0x28) + param_2, lVar3 == 0)) goto LAB_00104e3a;
      lVar3 = (int)((uint)*(ushort *)(param_2 + 0x3a) * iVar5) + lVar3;
      if (((*(byte *)(lVar3 + 8) & 2) != 0) && (*(long *)(lVar3 + 0x20) != 0)) {
        FUN_00103d36(param_1,*(long *)(lVar3 + 0x10) + param_3,*(long *)(lVar3 + 0x20),
                     *(long *)(lVar3 + 0x18) + param_2,0);
      }
    }
  }
  else {
    for (; iVar4 < (int)(uint)*(ushort *)(param_2 + 0x38); iVar4 = iVar4 + 1) {
      if ((*(long *)(param_2 + 0x20) == 0) ||
         (lVar3 = *(long *)(param_2 + 0x20) + param_2, lVar3 == 0)) {
LAB_00104e3a:
                    /* WARNING: Does not return */
        pcVar1 = (code *)invalidInstructionException();
        (*pcVar1)();
      }
      lVar3 = (int)((uint)*(ushort *)(param_2 + 0x36) * iVar4) + lVar3;
      if (*(long *)(lVar3 + 0x20) != 0) {
        FUN_00103d36(param_1,*(long *)(lVar3 + 0x18) + param_3,*(long *)(lVar3 + 0x20),
                     *(long *)(lVar3 + 8) + param_2,0);
      }
    }
  }
  auVar2._8_8_ = 0;
  auVar2._0_8_ = param_4;
  return auVar2 << 0x40;
}

