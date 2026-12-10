/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_131cc0
 * address:    0x131cc0
 * size:       281 bytes, 76 instructions, 27 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_131cc0 @ 00131cc0
// undefined sub_131cc0()


undefined4 sub_131cc0(long *param_1,long param_2,uint param_3)

{
  long lVar1;
  long lVar2;
  undefined8 uVar3;
  code *pcVar4;
  
  if (param_1 == (long *)0x0) {
    return 0;
  }
  lVar1 = param_1[0xd];
  if ((lVar1 == 0) || (*(int *)((long)param_1 + 0x14) != 1)) goto LAB_00131ce4;
  if ((param_3 >> 0xe & 1) == 0) {
    if (*(int *)(lVar1 + 100) != 0) goto LAB_00131d00;
    if ((int)param_1[2] == 0xffff) goto LAB_00131d06;
    if (0xffffffff < *param_1 + 0x4cU) {
      *(undefined4 *)((long)param_1 + 0x1c) = 3;
      return 0;
    }
  }
  else {
    if (*(int *)(lVar1 + 100) == 0) goto LAB_00131ce4;
LAB_00131d00:
    if ((int)param_1[2] == -1) {
LAB_00131d06:
      *(undefined4 *)((long)param_1 + 0x1c) = 2;
      return 0;
    }
  }
  if (*(long *)(lVar1 + 0x70) == 0) {
    if (*(long *)(lVar1 + 0x80) == 0) {
      if (param_1[10] == 0) goto LAB_00131ce4;
      goto LAB_00131d9d;
    }
    if ((long *)param_1[0xc] != param_1) {
LAB_00131ce4:
      *(undefined4 *)((long)param_1 + 0x1c) = 0x18;
      return 0;
    }
    *(undefined8 *)(lVar1 + 0x90) = *(undefined8 *)(lVar1 + 0x88);
    pcVar4 = (code *)&LAB_0012baf6;
  }
  else {
    if (((long *)param_1[0xc] != param_1) || (((int)param_1[3] == 4 && (param_2 == 0))))
    goto LAB_00131ce4;
    pcVar4 = sub_12bcfb;
  }
  param_1[10] = (long)pcVar4;
  param_1[0xb] = 0;
LAB_00131d9d:
  lVar2 = param_1[1];
  param_1[1] = 0;
  uVar3 = *(undefined8 *)(lVar1 + 0x40);
  *param_1 = lVar2;
  (*(code *)param_1[6])(param_1[8],uVar3);
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(lVar1 + 0x40,0,0x20);
  *(undefined4 *)((long)param_1 + 0x14) = 2;
  return 1;
}

