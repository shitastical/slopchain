// FUN_00102eee @ 00102eee
// undefined FUN_00102eee()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int FUN_00102eee(void)

{
  undefined2 uVar1;
  int iVar2;
  long lVar3;
  long lVar4;
  ulong uVar5;
  undefined1 auStack_208 [8];
  long local_200;
  ulong local_1f8;
  undefined1 local_1f0 [64];
  long local_1b0;
  long local_1a8;
  undefined1 local_1a0 [16];
  undefined1 local_190;
  
  iVar2 = -1;
  uVar1 = FUN_00113620();
  FUN_00105ffe(local_1f0,uVar1);
  local_200 = 0;
  local_1f8 = 0;
  lVar3 = FUN_00103965(s_SceShellUI_0019ad94);
  if (lVar3 != 0) {
    iVar2 = FUN_001039ef(lVar3,&local_200,&local_1f8);
    uVar5 = 0;
    if (iVar2 == 0) {
      for (; uVar5 < local_1f8; uVar5 = uVar5 + 1) {
        iVar2 = (*_DAT_0019c960)(local_200 + uVar5 * 0x3a,s_executable_0019ad9f,10);
        if ((iVar2 == 0) && (lVar4 = uVar5 * 0x3a + local_200, 4 < *(ushort *)(lVar4 + 0x38))) {
          lVar4 = *(long *)(lVar4 + 0x20);
          if (lVar4 != 0) {
            uVar5 = 0;
            iVar2 = FUN_00103d36(lVar3,lVar4 + local_1b0,4,&DAT_0019ad64,auStack_208);
            if (iVar2 == 0) goto LAB_00102fe6;
            goto LAB_00103056;
          }
          break;
        }
      }
LAB_00102fa6:
      iVar2 = 1;
    }
  }
LAB_00103056:
  if (local_200 != 0) {
    FUN_00113eb1();
  }
  return iVar2;
LAB_00102fe6:
  if (local_1f8 <= uVar5) goto LAB_00102fa6;
  iVar2 = (*_DAT_0019c960)(local_200 + uVar5 * 0x3a,s_app_exe_sprx_0019adaa,0xc);
  if ((iVar2 == 0) && (lVar4 = uVar5 * 0x3a + local_200, 4 < *(ushort *)(lVar4 + 0x38))) {
    lVar4 = *(long *)(lVar4 + 0x20);
    if (lVar4 != 0) {
      iVar2 = FUN_00103d36(lVar3,lVar4 + local_1a8,local_190,local_1a0,auStack_208);
      (*_DAT_0019c990)(s__GoldHEN__SceShellUI_patches_ins_0019adb7);
      goto LAB_00103056;
    }
    goto LAB_00102fa6;
  }
  uVar5 = uVar5 + 1;
  goto LAB_00102fe6;
}

