/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1298ee
 * address:    0x1298ee
 * size:       176 bytes, 58 instructions, 12 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1298ee @ 001298ee
// undefined sub_1298ee()


undefined1  [16]
sub_1298ee(long *param_1,undefined8 param_2,undefined8 param_3,undefined8 param_4)

{
  long lVar1;
  long lVar2;
  char cVar3;
  long *plVar4;
  long lVar5;
  bool bVar6;
  undefined1 auVar7 [16];
  
  lVar1 = param_1[1];
  lVar5 = 0;
  bVar6 = false;
  while( true ) {
    if ((ulong)param_1[2] <= (ulong)(lVar1 + lVar5)) break;
    cVar3 = '\0';
    if (((ulong)param_1[1] < (ulong)param_1[2]) &&
       (cVar3 = *(char *)(*param_1 + param_1[1]), cVar3 == '\"')) {
      bVar6 = (bool)(bVar6 ^ 1);
    }
    if (bVar6) {
      sub_1297d5();
      lVar5 = lVar5 + 1;
    }
    else {
      if (cVar3 == '>') break;
      (*(code *)s__text__ZN12Game_Overlay23Update__0018a4d9._7_8_)();
      lVar5 = lVar5 + 1;
      sub_1297d5();
    }
  }
  cVar3 = sub_129794(param_1,0);
  plVar4 = (long *)0x0;
  if (cVar3 == '>') {
    sub_1297d5(param_1,1);
    plVar4 = (long *)(*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(0x10);
    lVar2 = *param_1;
    plVar4[1] = lVar5;
    *plVar4 = lVar1 + lVar2;
  }
  auVar7._8_8_ = param_4;
  auVar7._0_8_ = plVar4;
  return auVar7;
}

