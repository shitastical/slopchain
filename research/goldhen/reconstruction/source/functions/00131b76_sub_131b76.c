/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_131b76
 * address:    0x131b76
 * size:       330 bytes, 88 instructions, 28 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_131b76 @ 00131b76
// undefined sub_131b76()


undefined4 sub_131b76(long *param_1,long param_2,uint param_3)

{
  long lVar1;
  long lVar2;
  code *pcVar3;
  
  if (param_1 == (long *)0x0) {
    return 0;
  }
  lVar1 = param_1[0xd];
  if ((lVar1 == 0) || (*(int *)((long)param_1 + 0x14) != 1)) goto LAB_00131b9a;
  if ((param_3 >> 0xe & 1) == 0) {
    if (*(int *)(lVar1 + 100) != 0) goto LAB_00131bb9;
    if ((int)param_1[2] == 0xffff) goto LAB_00131bbf;
    if (0xffffffff < *param_1 + 0x4cU) {
      *(undefined4 *)((long)param_1 + 0x1c) = 3;
      return 0;
    }
  }
  else {
    if (*(int *)(lVar1 + 100) == 0) goto LAB_00131b9a;
LAB_00131bb9:
    if ((int)param_1[2] == -1) {
LAB_00131bbf:
      *(undefined4 *)((long)param_1 + 0x1c) = 2;
      return 0;
    }
  }
  if (*(long *)(lVar1 + 0x70) == 0) {
    if (*(long *)(lVar1 + 0x80) == 0) {
      if (param_1[10] == 0) goto LAB_00131b9a;
      goto LAB_00131c81;
    }
    if ((long *)param_1[0xc] != param_1) {
LAB_00131b9a:
      *(undefined4 *)((long)param_1 + 0x1c) = 0x18;
      return 0;
    }
    *(undefined8 *)(lVar1 + 0x90) = *(undefined8 *)(lVar1 + 0x88);
    pcVar3 = (code *)&LAB_0012baf6;
  }
  else {
    if ((long *)param_1[0xc] != param_1) goto LAB_00131b9a;
    if ((int)param_1[3] == 4) {
      if (param_2 == 0) goto LAB_00131b9a;
      lVar2 = (*(code *)s__text__ZN4Mono6InvokeIP10MonoObj_0018a540._56_8_)(param_2,&DAT_00188e8a);
      *(long *)(lVar1 + 0x70) = lVar2;
      if (lVar2 == 0) {
        sub_12b92b(param_1,0);
        *(undefined4 *)((long)param_1 + 0x1c) = 0x11;
        return 0;
      }
    }
    pcVar3 = sub_12bcfb;
  }
  param_1[10] = (long)pcVar3;
  param_1[0xb] = 0;
LAB_00131c81:
  lVar1 = param_1[1];
  param_1[1] = 0;
  lVar2 = param_1[0xd];
  *param_1 = lVar1;
  (*(code *)param_1[6])(param_1[8],*(undefined8 *)(lVar2 + 0x40));
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(lVar2 + 0x40,0,0x20);
  *(undefined4 *)((long)param_1 + 0x14) = 2;
  return 1;
}

