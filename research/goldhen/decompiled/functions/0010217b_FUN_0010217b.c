// FUN_0010217b @ 0010217b
// undefined FUN_0010217b()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

bool FUN_0010217b(long param_1)

{
  int iVar1;
  long lVar2;
  bool bVar3;
  
  if (((param_1 == 0) || (*(long *)(param_1 + 0x440) == 0)) ||
     (lVar2 = FUN_00113e99(0x114), lVar2 == 0)) {
    bVar3 = true;
  }
  else {
    iVar1 = FUN_00103604(param_1,param_1 + 0x400,lVar2,0);
    bVar3 = iVar1 != 0;
    if (!bVar3) {
      (*_DAT_0019c970)(*(undefined8 *)(param_1 + 0x440),lVar2,0x114);
    }
    FUN_00113eb1(lVar2);
  }
  return bVar3;
}

