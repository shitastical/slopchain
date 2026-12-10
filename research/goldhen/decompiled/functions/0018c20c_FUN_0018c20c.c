// FUN_0018c20c @ 0018c20c
// undefined FUN_0018c20c()


bool FUN_0018c20c(undefined8 param_1)

{
  int iVar1;
  int iVar2;
  bool bVar3;
  ushort local_a2;
  int local_a0;
  int local_9c;
  undefined1 local_98 [72];
  long local_50;
  
  bVar3 = false;
  iVar1 = FUN_0018c83c(param_1,0,0);
  if (iVar1 == -1) {
    return false;
  }
  FUN_0018c8c0(param_1,local_98);
  if (3 < local_50) {
    FUN_0018c824(iVar1,&local_a0,4);
    if ((local_a0 == 0x1d3d154f) && (0x19 < local_50)) {
      FUN_0018c8f0(iVar1,0x18,0);
      FUN_0018c824(iVar1,&local_a2,2);
      iVar2 = (local_a2 + 1) * 0x20;
      bVar3 = false;
      if (iVar2 + 4 <= local_50) {
        FUN_0018c8f0(iVar1,iVar2,0);
        FUN_0018c824(iVar1,&local_9c,4);
        bVar3 = local_9c == 0x464c457f;
      }
    }
  }
  FUN_0018c848(iVar1);
  return bVar3;
}

