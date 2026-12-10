/*
 * GoldHEN 2.4b18.14 reconstruction -- remoteplay_sce_remote_play_patches
 * address:    0x103078
 * size:       311 bytes, 81 instructions, 15 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('SceRemotePlay' is referenced only from this function)
 * evidence:   SceRemotePlay | executable | [GoldHEN] SceRemotePlay patches installed!

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// remoteplay_sce_remote_play_patches @ 00103078
// undefined remoteplay_sce_remote_play_patches()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int remoteplay_sce_remote_play_patches(void)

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
  
  uVar1 = install_sub_113620();
  goldhen_offsets_dispatch(local_1f0,uVar1);
  local_208 = 0;
  lVar3 = shellui_sub_103965(s_SceRemotePlay_0019ade0);
  if (lVar3 != 0) {
    iVar2 = sub_1039ef(lVar3,&local_208,&local_200);
    uVar5 = 0;
    if (iVar2 == 0) {
      for (; uVar5 < local_200; uVar5 = uVar5 + 1) {
        iVar2 = (*_DAT_0019c960)(local_208 + uVar5 * 0x3a,s_executable_0019ad9f,10);
        if ((iVar2 == 0) && (lVar4 = uVar5 * 0x3a + local_208, *(short *)(lVar4 + 0x38) == 5)) {
          lVar4 = *(long *)(lVar4 + 0x20);
          if (lVar4 != 0) {
            iVar2 = sub_103d36(lVar3,(ulong)local_188 + lVar4,1,&DAT_0019adee);
            if ((iVar2 == 0) &&
               (iVar2 = sub_103d36(lVar3,lVar4 + (ulong)local_184,2,&DAT_0019adf0,local_1f8),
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
    sub_113eb1();
  }
  return iVar2;
}

