// FUN_0010497c @ 0010497c
// undefined FUN_0010497c()


bool FUN_0010497c(undefined8 param_1,undefined8 param_2,long param_3,undefined8 param_4,long param_5
                 )

{
  undefined8 uVar1;
  int iVar2;
  ulong uVar3;
  undefined8 local_30;
  
  uVar3 = param_3 + 0x83fffU & 0xffffffffffffc000;
  local_30 = param_4;
  iVar2 = FUN_00103d45(param_1,&local_30,uVar3,0);
  uVar1 = local_30;
  if (iVar2 == 0) {
    if (param_5 != 0) {
      FUN_00103b13(param_1,local_30,uVar3,7);
    }
    iVar2 = FUN_00103d36(param_1,uVar1,param_3,param_2,0);
    if (iVar2 == 0) {
      iVar2 = FUN_00103ee0(param_1,uVar1,0);
      return iVar2 != 0;
    }
  }
  return true;
}

