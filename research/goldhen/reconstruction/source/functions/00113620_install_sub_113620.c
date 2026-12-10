/*
 * GoldHEN 2.4b18.14 reconstruction -- install_sub_113620
 * address:    0x113620
 * size:       170 bytes, 42 instructions, 10 blocks
 * confidence: low (call-graph-cluster)
 * name grade: hypothesis -- inherited from a call-graph neighbour only
 * evidence:   install
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// install_sub_113620 @ 00113620
// undefined install_sub_113620()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong install_sub_113620(void)

{
  long lVar1;
  long lVar2;
  long lVar3;
  int iVar4;
  uint uVar5;
  undefined8 in_R8;
  ulong uVar6;
  char local_a [10];
  
  uVar6 = CONCAT62((int6)((ulong)in_R8 >> 0x10),_DAT_0019c728);
  uVar5 = (uint)uVar6;
  if (_DAT_0019c728 != 0) {
    return uVar6 & 0xffffffff;
  }
  builtin_strncpy(local_a,"s/release_",10);
  lVar1 = install_sub_113604();
  lVar3 = lVar1 + 0x1300000;
  do {
    lVar2 = 0;
    while (local_a[lVar2] == *(char *)(lVar2 + lVar3)) {
      lVar2 = lVar2 + 1;
      if (lVar2 == 10) {
        iVar4 = *(byte *)(lVar3 + 10) - 0x30;
        uVar5 = CONCAT22((short)((uint)iVar4 >> 0x10),(short)iVar4 * 1000) + -0x30 +
                (uint)*(byte *)(lVar3 + 0xe) + (*(byte *)(lVar3 + 0xb) - 0x30) * 100 +
                (*(byte *)(lVar3 + 0xd) - 0x30) * 10;
        goto LAB_001136ac;
      }
    }
    lVar3 = lVar3 + 1;
  } while (lVar1 + 0x2200000 != lVar3);
LAB_001136ac:
  _DAT_0019c728 = (short)uVar5;
  return (ulong)uVar5;
}

