/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_101d67
 * address:    0x101d67
 * size:       228 bytes, 62 instructions, 5 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_101d67 @ 00101d67
// undefined sub_101d67()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined1  [16] sub_101d67(long param_1,undefined4 *param_2,undefined8 param_3,ulong param_4)

{
  undefined2 uVar1;
  long lVar2;
  undefined1 auVar3 [16];
  
  uVar1 = install_sub_113620();
  auVar3 = proc_offsets_dispatch(uVar1);
  (*_DAT_0019c968)(param_2,0,0xca);
  *param_2 = *(undefined4 *)(param_1 + 0xb0);
  (*_DAT_0019c970)(param_2 + 1,(auVar3._8_8_ & 0xffffffff) + param_1,0x28);
  (*_DAT_0019c970)(param_2 + 0xb,param_1 + (auVar3._8_8_ >> 0x20),0x40);
  (*_DAT_0019c970)(param_2 + 0x1b,(auVar3._0_8_ & 0xffffffff) + param_1,0x10);
  (*_DAT_0019c970)(param_2 + 0x1f,param_1 + (auVar3._0_8_ >> 0x20),0x40);
  lVar2 = sce_party_daemon_priv(param_1 + 0x390,0);
  if (lVar2 != 0) {
    (*_DAT_0019c970)(param_2 + 0x2f,lVar2,6);
  }
  if (**(long **)(param_1 + 0x340) != 0) {
    *(undefined8 *)((long)param_2 + 0xc2) = *(undefined8 *)(**(long **)(param_1 + 0x340) + 0x30);
  }
  auVar3._8_8_ = 0;
  auVar3._0_8_ = param_4;
  return auVar3 << 0x40;
}

