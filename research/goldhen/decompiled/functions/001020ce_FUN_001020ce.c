// FUN_001020ce @ 001020ce
// undefined FUN_001020ce()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 FUN_001020ce(long *param_1)

{
  long lVar1;
  ulong uVar2;
  long local_28;
  ulong local_20;
  
  local_28 = 0;
  local_20 = 0;
  if (param_1 != (long *)0x0) {
    FUN_00105755(0,&local_28,&local_20);
    if (*param_1 == 0) {
      param_1[1] = local_20;
    }
    else {
      uVar2 = 0;
      if (local_20 < (ulong)param_1[1]) {
        return 1;
      }
      for (; uVar2 < local_20; uVar2 = uVar2 + 1) {
        lVar1 = uVar2 * 0x10;
        (*_DAT_0019c970)(*param_1 + lVar1,local_28 + lVar1,10);
        (*_DAT_0019c970)(lVar1 + *param_1 + 10,local_28 + lVar1 + 10,6);
      }
    }
  }
  return 0;
}

