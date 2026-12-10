/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12e7eb
 * address:    0x12e7eb
 * size:       109 bytes, 37 instructions, 15 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12e7eb @ 0012e7eb
// undefined sub_12e7eb()


uint sub_12e7eb(int param_1,int param_2,int param_3)

{
  uint uVar1;
  int iVar2;
  
  iVar2 = 6;
  if ((-1 < param_1) && (iVar2 = 10, param_1 < 0xb)) {
    iVar2 = param_1;
  }
  uVar1 = (uint)(param_1 < 4) << 0xe | (&DAT_00184008)[iVar2];
  if (0 < param_2) {
    uVar1 = uVar1 | 0x1000;
  }
  if (param_1 == 0) {
    return uVar1 | 0x80000;
  }
  if (param_3 == 1) {
    return uVar1 | 0x20000;
  }
  if (param_3 == 2) {
    return uVar1 & 0xfffff000;
  }
  if (param_3 == 4) {
    return uVar1 | 0x40000;
  }
  if (param_3 == 3) {
    uVar1 = uVar1 | 0x10000;
  }
  return uVar1;
}

