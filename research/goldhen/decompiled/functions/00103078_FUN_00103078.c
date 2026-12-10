// FUN_00103078 @ 00103078
// undefined FUN_00103078()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int FUN_00103078(void)

{
  undefined2 uVar1;
  int iVar2;
  long lVar3;
  long lVar4;
  ulong uVar5;
  long local_208;
  ulong local_200;
  undefined1 local_1f8 [8];
  undefined1 local_1f0 [104];
  uint local_188;
  uint local_184;
  
  uVar1 = FUN_00113620();
  FUN_00105ffe(local_1f0,uVar1);
  local_208 = 0;
  lVar3 = FUN_00103965(s_SceRemotePlay_0019ade0);
  if (lVar3 != 0) {
    iVar2 = FUN_001039ef(lVar3,&local_208,&local_200);
    uVar5 = 0;
    if (iVar2 == 0) {
      for (; uVar5 < local_200; uVar5 = uVar5 + 1) {
        iVar2 = (*_DAT_0019c960)(local_208 + uVar5 * 0x3a,s_executable_0019ad9f,10);
        if ((iVar2 == 0) && (lVar4 = uVar5 * 0x3a + local_208, *(short *)(lVar4 + 0x38) == 5)) {
          lVar4 = *(long *)(lVar4 + 0x20);
          if (lVar4 != 0) {
            iVar2 = FUN_00103d36(lVar3,(ulong)local_188 + lVar4,1,&DAT_0019adee);
            if ((iVar2 == 0) &&
               (iVar2 = FUN_00103d36(lVar3,lVar4 + (ulong)local_184,2,&DAT_0019adf0,local_1f8),
               iVar2 == 0)) {
              (*_DAT_0019c990)(s__GoldHEN__SceRemotePlay_patches_i_0019adf3);
            }
            goto LAB_0010318f;
          }
          break;
        }
      }
    }
  }
  iVar2 = 1;
LAB_0010318f:
  if (local_208 != 0) {
    FUN_00113eb1();
  }
  return iVar2;
}

