// FUN_0011d434 @ 0011d434
// undefined FUN_0011d434()


void FUN_0011d434(long *param_1,undefined4 param_2,undefined4 param_3)

{
  long *plVar1;
  long lVar2;
  
  *(undefined4 *)(param_1 + 4) = param_2;
  *(undefined4 *)((long)param_1 + 0x24) = param_3;
  FUN_0011d3b0((int)param_1[3],*(undefined4 *)((long)param_1 + 0x1c));
  plVar1 = (long *)*param_1;
  if (((plVar1 != (long *)0x0) && ((long *)*plVar1 != (long *)0x0)) &&
     (lVar2 = *(long *)*plVar1, lVar2 != 0)) {
    FUN_00138d8c(lVar2,plVar1,s_VerticalAlignment_001866a6,param_2);
  }
  param_1 = (long *)*param_1;
  if (((param_1 != (long *)0x0) && ((long *)*param_1 != (long *)0x0)) &&
     (lVar2 = *(long *)*param_1, lVar2 != 0)) {
    FUN_00138797(lVar2,param_1,s_HorizontalAlignment_00185476,param_3);
    return;
  }
  return;
}

