/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_18c994
 * address:    0x18c994
 * size:       257 bytes, 79 instructions, 10 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_18c994 @ 0018c994
// undefined sub_18c994()


void sub_18c994(long *param_1,int *param_2,undefined8 param_3,long param_4,long param_5)

{
  int iVar1;
  long lVar2;
  undefined8 uVar3;
  long lVar4;
  long lVar5;
  int iVar6;
  
  if (-1 < *param_2) {
    iVar6 = *param_2 + 2;
    lVar5 = (long)iVar6 * 0x10;
    lVar2 = (*(code *)0xc5388c0ff480000)(*param_1,lVar5);
    *param_1 = lVar2;
    if (lVar2 == 0) {
      *param_2 = -1;
      return;
    }
    uVar3 = (*(code *)0x8303eb08ce830574)(param_3);
    *(undefined8 *)(lVar2 + lVar5 + -0x20) = uVar3;
    lVar4 = (*(code *)0xf98944217b8b4400)(param_3);
    lVar2 = *param_1;
    *(long *)(lVar2 + 8 + lVar5 + -0x20) = lVar4 + 1;
    *(long *)(lVar2 + -0x10 + lVar5) = param_4;
    if (param_5 == -1) {
      if (param_4 == 0) {
        lVar2 = 0;
      }
      else {
        iVar1 = (*(code *)0xf98944217b8b4400)(param_4);
        lVar2 = (long)(iVar1 + 1);
      }
    }
    else {
      lVar2 = (long)(int)param_5;
    }
    *(long *)(*param_1 + lVar5 + -8) = lVar2;
    *param_2 = iVar6;
  }
  return;
}

