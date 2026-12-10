// FUN_00101e4b @ 00101e4b
// undefined FUN_00101e4b()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

bool FUN_00101e4b(long param_1,int *param_2)

{
  long lVar1;
  
  lVar1 = *(long *)(param_1 + 0x10);
  while( true ) {
    if (lVar1 == 0) {
      return true;
    }
    if (*(int *)(lVar1 + 0x88) == *param_2) break;
    lVar1 = *(long *)(lVar1 + 0x10);
  }
  param_2[1] = (uint)*(ushort *)(lVar1 + 0x380);
  (*_DAT_0019c970)(param_2 + 2,lVar1 + 0x284,0x20);
  return *(int *)(lVar1 + 0x88) != *param_2;
}

