// FUN_00105363 @ 00105363
// undefined FUN_00105363()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

long FUN_00105363(undefined8 param_1,undefined8 param_2,long param_3)

{
  undefined8 uVar1;
  int iVar2;
  int iVar3;
  long lVar4;
  ulong uVar5;
  int *piVar6;
  uint *puVar7;
  long lVar8;
  long lVar9;
  ulong local_88;
  undefined1 local_6a [58];
  
  if ((param_3 == 0) || (lVar4 = (*_DAT_0019c950)(param_2), lVar4 != 9)) {
    return 0;
  }
  iVar2 = (*_DAT_0019c880)(local_6a,s__s__s_param_sfo_0019af6e,param_1,param_2);
  if (iVar2 == 0) {
    return 0;
  }
  uVar1 = *(undefined8 *)(param_3 + 0x10);
  FUN_00113dbd(uVar1,0);
  iVar2 = FUN_00105922(local_6a,0,0,uVar1);
  if (iVar2 < 0) {
    return 0;
  }
  uVar5 = FUN_00105c09(iVar2,0,2,uVar1);
  if (uVar5 < 8) {
    lVar4 = 0;
    piVar6 = (int *)0x0;
    if (iVar2 == 0) {
      return 0;
    }
LAB_001054d2:
    FUN_0010597e(iVar2,uVar1);
  }
  else {
    FUN_00105c09(iVar2,0,0,uVar1);
    piVar6 = (int *)FUN_00113e99(uVar5 & 0xffffffff);
    lVar4 = 0;
    iVar3 = FUN_0010586a(iVar2,piVar6,uVar5 & 0xffffffff,uVar1);
    if (-1 < iVar3) {
      if (*piVar6 == 0x46535000) {
        puVar7 = (uint *)(piVar6 + 8);
        lVar9 = 0;
        for (local_88 = 0; local_88 < (uint)piVar6[4]; local_88 = local_88 + 1) {
          lVar8 = (ulong)(uint)piVar6[2] + (ulong)(ushort)puVar7[-3] + (long)piVar6;
          iVar3 = (*_DAT_0019c960)(lVar8,s_APP_VER_0019ae92,7);
          if (iVar3 == 0) {
            lVar4 = (ulong)(uint)piVar6[3] + (ulong)*puVar7 + (long)piVar6;
          }
          else {
            iVar3 = (*_DAT_0019c960)(lVar8,s_VERSION_0019ae9a,7);
            if (iVar3 == 0) {
              lVar9 = (ulong)(uint)piVar6[3] + (ulong)*puVar7 + (long)piVar6;
            }
          }
          puVar7 = puVar7 + 4;
        }
        lVar4 = FUN_001052dc(lVar4,lVar9);
      }
      if (iVar2 == 0) goto LAB_001054e1;
      goto LAB_001054d2;
    }
    if (iVar2 != 0) goto LAB_001054d2;
  }
  if (piVar6 == (int *)0x0) {
    return lVar4;
  }
LAB_001054e1:
  FUN_00113eb1(piVar6);
  return lVar4;
}

