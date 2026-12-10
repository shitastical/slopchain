// FUN_0013674b @ 0013674b
// undefined FUN_0013674b()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

long FUN_0013674b(long param_1,uint param_2,char param_3,undefined4 *param_4)

{
  int iVar1;
  long lVar2;
  
  *param_4 = 0;
  if ((param_1 == 0) ||
     (lVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(), lVar2 == 0)) {
    *param_4 = 0xffffffea;
    return 0;
  }
  if ((int)param_2 < 0) {
    param_2 = 6;
  }
  else if (10 < (param_2 & 0xf)) {
    *param_4 = 0xfffffffb;
    return 0;
  }
  lVar2 = (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._27_8_)(1,0x4e078);
  if (lVar2 == 0) {
    *param_4 = 0xffffffeb;
    return 0;
  }
  *(uint *)(lVar2 + 0x70) = param_2;
  *(undefined8 *)(lVar2 + 0x78) = 0xffffffffffffffff;
  if (param_3 == 'r') {
    iVar1 = FUN_00130b22(lVar2,param_1,param_2 | 0x800,0,0);
    if (iVar1 != 0) {
      return lVar2;
    }
LAB_00136831:
    *param_4 = 0xffffffe2;
  }
  else {
    if (param_3 < 's') {
      if ((param_3 == 'a') || (param_3 == 'd')) {
        iVar1 = FUN_00130c60(lVar2,param_1,param_2 | 0x800,0,0);
        if (iVar1 != 0) {
          if ((param_3 != 'a') && (param_3 != 'd')) {
            return lVar2;
          }
          iVar1 = FUN_00131cc0(lVar2,param_1,0);
          if (iVar1 != 0) {
            return lVar2;
          }
          *param_4 = 0xffffffe0;
          FUN_001309f9(lVar2);
          goto LAB_00136888;
        }
        goto LAB_00136831;
      }
    }
    else if (param_3 == 'w') {
      iVar1 = FUN_00133f7a(lVar2,param_1,0,0x4000);
      if (iVar1 != 0) {
        return lVar2;
      }
      *param_4 = 0xffffffe1;
      goto LAB_00136888;
    }
    *param_4 = 0xfffffffc;
  }
LAB_00136888:
  (*ram0x0018a690)(lVar2);
  return 0;
}

