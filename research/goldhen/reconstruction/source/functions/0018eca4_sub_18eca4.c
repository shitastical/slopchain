/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_18eca4
 * address:    0x18eca4
 * size:       200 bytes, 55 instructions, 6 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_18eca4 @ 0018eca4
// undefined sub_18eca4()


int sub_18eca4(long param_1)

{
  undefined4 uVar1;
  int iVar2;
  undefined4 local_30;
  undefined4 local_2c [3];
  
  if (*(int *)(param_1 + 0x34) == 1) {
    iVar2 = (*(code *)0x893174e484450c63)(*(undefined4 *)(param_1 + 0xc),param_1 + 0x24,0x10);
  }
  else {
    iVar2 = (*(code *)0x4c8a4406e8c0410c)(*(undefined4 *)(param_1 + 0xc),0,0);
    *(int *)(param_1 + 0x10) = iVar2;
  }
  if (-1 < iVar2) {
    local_30 = 0x80000;
    uVar1 = *(undefined4 *)(param_1 + 0x10);
    if (*(int *)(param_1 + 0x34) == 1) {
      uVar1 = *(undefined4 *)(param_1 + 0xc);
    }
    local_2c[0] = 1;
    (*(code *)0xe9c0d789d189f7e6)(uVar1,0xffff,0x1001,&local_30,4);
    (*(code *)0xe9c0d789d189f7e6)(uVar1,0xffff,0x1002,&local_30,4);
    (*(code *)0xe9c0d789d189f7e6)(uVar1,6,1,local_2c,4);
  }
  return iVar2;
}

