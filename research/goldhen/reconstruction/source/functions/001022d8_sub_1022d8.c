/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1022d8
 * address:    0x1022d8
 * size:       87 bytes, 30 instructions, 6 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1022d8 @ 001022d8
// undefined sub_1022d8()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined1  [16] sub_1022d8(long param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4)

{
  int iVar1;
  long lVar2;
  undefined8 uVar3;
  undefined1 auVar4 [16];
  
  lVar2 = (*_DAT_0019c950)();
  if (lVar2 != 0) {
    lVar2 = (*_DAT_0019c950)(param_1 + 0x20);
    if (lVar2 != 0) {
      lVar2 = shellui_sub_103965(param_1);
      if (lVar2 != 0) {
        iVar1 = libkernel_sprx_web_104425(lVar2,param_1 + 0x20,0);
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

