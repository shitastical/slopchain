// FUN_001358e2 @ 001358e2
// undefined FUN_001358e2()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

int FUN_001358e2(long param_1,ulong param_2,undefined8 param_3,undefined4 param_4)

{
  int iVar1;
  int iVar2;
  long lVar3;
  undefined1 local_480 [68];
  int local_43c;
  int local_434;
  
  iVar1 = FUN_00134588(param_1,param_2,local_480);
  if (iVar1 != 0) {
    if ((local_43c == 0) && (local_434 != 0)) {
      lVar3 = (*ram0x0018a580)(param_3,&DAT_00188e92);
      if (lVar3 == 0) {
        if (param_1 != 0) {
          *(undefined4 *)(param_1 + 0x1c) = 0x11;
        }
      }
      else {
        iVar1 = FUN_00135123(param_1,param_2 & 0xffffffff,&LAB_0012badb,lVar3,param_4);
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

