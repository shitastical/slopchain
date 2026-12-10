// FUN_00134b3c @ 00134b3c
// undefined FUN_00134b3c()


long FUN_00134b3c(long param_1,long param_2,undefined8 param_3,undefined8 *param_4,uint param_5,
                 undefined4 *param_6)

{
  int iVar1;
  long lVar2;
  undefined4 local_ac;
  undefined1 local_a8 [28];
  undefined4 local_8c;
  
  if (param_4 != (undefined8 *)0x0) {
    *param_4 = 0;
  }
  if ((param_1 == 0) || (param_2 == 0)) {
    if (param_6 != (undefined4 *)0x0) {
      *param_6 = 0x18;
    }
  }
  else {
    FUN_001309e2(local_a8);
    iVar1 = FUN_00130b22(local_a8,param_1,param_5 | 0x800,0,0);
    if (iVar1 != 0) {
      lVar2 = 0;
      iVar1 = FUN_00131239(local_a8,param_2,param_3,param_5,&local_ac);
      if (iVar1 != 0) {
        lVar2 = FUN_00134a12(local_a8,local_ac,param_4,param_5);
      }
      FUN_0012b92b(local_a8,lVar2 != 0);
      if (param_6 == (undefined4 *)0x0) {
        return lVar2;
      }
      *param_6 = local_8c;
      return lVar2;
    }
    if (param_6 != (undefined4 *)0x0) {
      *param_6 = local_8c;
    }
  }
  return 0;
}

