// FUN_00134588 @ 00134588
// undefined FUN_00134588()


void FUN_00134588(long param_1,uint param_2,undefined8 param_3)

{
  long *plVar1;
  long lVar2;
  
  lVar2 = 0;
  if ((param_1 != 0) && (plVar1 = *(long **)(param_1 + 0x68), lVar2 = 0, plVar1 != (long *)0x0)) {
    if (param_2 < *(uint *)(param_1 + 0x10)) {
      lVar2 = (ulong)*(uint *)(plVar1[4] + (ulong)param_2 * 4) + *plVar1;
    }
    else {
      lVar2 = 0;
    }
  }
  FUN_00130f78(param_1,param_2,lVar2,param_3,0);
  return;
}

