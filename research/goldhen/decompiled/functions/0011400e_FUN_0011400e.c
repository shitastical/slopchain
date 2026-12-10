// FUN_0011400e @ 0011400e
// undefined FUN_0011400e()


/* WARNING: Type propagation algorithm not settling */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

uint FUN_0011400e(undefined8 param_1,undefined8 param_2,char param_3)

{
  uint uVar1;
  long lVar2;
  long lVar3;
  int local_30 [4];
  
  lVar2 = 0;
  local_30[0] = 0;
  if (param_3 != '\0') {
    lVar2 = FUN_00128110(local_30);
  }
  local_30[1] = 2;
  uVar1 = FUN_00137bc3(param_1,param_2,0,local_30 + 1,lVar2,local_30[0]);
  if ((lVar2 != 0) && (lVar3 = 0, param_3 != '\0')) {
    for (; (int)lVar3 < local_30[0]; lVar3 = lVar3 + 1) {
      (*ram0x0018a690)(*(undefined8 *)(lVar2 + lVar3 * 8));
    }
    (*ram0x0018a690)(lVar2);
  }
  return ~uVar1 >> 0x1f;
}

