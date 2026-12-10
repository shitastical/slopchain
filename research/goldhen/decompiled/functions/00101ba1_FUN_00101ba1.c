// FUN_00101ba1 @ 00101ba1
// undefined FUN_00101ba1()


undefined8 FUN_00101ba1(undefined8 param_1,long *param_2)

{
  int iVar1;
  undefined8 uVar2;
  long lVar3;
  long local_20;
  
  local_20 = 0;
  lVar3 = (long)(int)(DAT_0018c0f4 + 0x3fffU & 0xffffc000);
  iVar1 = FUN_00103d45(param_1,&local_20,lVar3,0);
  if (((iVar1 == 0) && (iVar1 = FUN_00103d36(param_1,local_20,lVar3,&DAT_0018bf58,0), iVar1 == 0))
     && (uVar2 = FUN_00103ee0(param_1,DAT_0018bf5c + local_20,0), (int)uVar2 == 0)) {
    *param_2 = local_20;
    return uVar2;
  }
  return 1;
}

