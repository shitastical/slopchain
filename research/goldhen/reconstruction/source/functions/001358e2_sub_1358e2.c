/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1358e2
 * address:    0x1358e2
 * size:       186 bytes, 56 instructions, 14 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1358e2 @ 001358e2
// undefined sub_1358e2()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int sub_1358e2(long param_1,ulong param_2,undefined8 param_3,undefined4 param_4)

{
  int iVar1;
  int iVar2;
  long lVar3;
  undefined1 local_480 [68];
  int local_43c;
  int local_434;
  
  iVar1 = sub_134588(param_1,param_2,local_480);
  if (iVar1 != 0) {
    if ((local_43c == 0) && (local_434 != 0)) {
      lVar3 = (*ram0x0018a580)(param_3,&DAT_00188e92);
      if (lVar3 == 0) {
        if (param_1 != 0) {
          *(undefined4 *)(param_1 + 0x1c) = 0x11;
        }
      }
      else {
        iVar1 = sub_135123(param_1,param_2 & 0xffffffff,&LAB_0012badb,lVar3,param_4);
        iVar2 = (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._40_8_)(lVar3);
        if (iVar2 != -1) {
          return iVar1;
        }
        if ((iVar1 != 0) && (param_1 != 0)) {
          *(undefined4 *)(param_1 + 0x1c) = 0x15;
        }
      }
    }
    else if (param_1 != 0) {
      *(undefined4 *)(param_1 + 0x1c) = 6;
    }
  }
  return 0;
}

