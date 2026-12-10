// FUN_0018c714 @ 0018c714
// undefined FUN_0018c714()


undefined8 FUN_0018c714(undefined8 param_1,undefined8 param_2,int param_3)

{
  int iVar1;
  long lVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  long lVar5;
  undefined4 local_3c [3];
  
  uVar4 = 0;
  iVar1 = FUN_0018c83c(param_1,0,0);
  if (iVar1 != -1) {
    lVar2 = FUN_00192df3(0,0x4000,3,2,iVar1,0);
    if (lVar2 != -1) {
      local_3c[0] = 0;
      lVar5 = (int)((*(ushort *)(lVar2 + 0x18) + 1) * 0x20) + lVar2;
      *(undefined2 *)(lVar5 + 0x3a) = 0;
      *(undefined4 *)(lVar5 + 0x3c) = 0;
      *(undefined8 *)(lVar5 + 0x28) = 0;
      uVar3 = FUN_0018c374(lVar5 + 0x40,*(undefined2 *)(lVar5 + 0x38),local_3c);
      if (param_3 == 0) {
        uVar4 = FUN_0018c474(param_2,iVar1,uVar3,local_3c[0],lVar5);
      }
      else {
        uVar4 = FUN_0018c6b4(uVar3,local_3c[0],lVar5);
      }
      (*(code *)0xd341c9894417740f)(uVar3);
      FUN_00192dff(lVar2,0x4000);
    }
    FUN_0018c848(iVar1);
  }
  return uVar4;
}

