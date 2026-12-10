/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_192944
 * address:    0x192944
 * size:       132 bytes, 38 instructions, 5 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_192944 @ 00192944
// undefined sub_192944()


int sub_192944(undefined8 param_1)

{
  int iVar1;
  undefined1 auStack_118 [256];
  
  sub_1928b4(auStack_118,0x100,0,0x100);
  iVar1 = (*(code *)0xf9803b7439f98038)();
  if ((-1 < iVar1) && (iVar1 = (*(code *)0x43c62f75f3fa800e)(0xe,auStack_118), -1 < iVar1)) {
    (*(code *)0x74f2fa8034eb08ce)(param_1,auStack_118,0x10);
    (*(code *)0xb60fd1894102e9c0)();
    return iVar1;
  }
  return -1;
}

