// FUN_001999ec @ 001999ec
// undefined FUN_001999ec()


undefined8 FUN_001999ec(undefined4 *param_1)

{
  int iVar1;
  long lVar2;
  long lVar3;
  undefined8 *puVar4;
  undefined8 local_428;
  undefined8 local_420 [128];
  
  local_428 = 0;
  puVar4 = local_420;
  for (lVar3 = 0x7f; lVar3 != 0; lVar3 = lVar3 + -1) {
    *puVar4 = 0;
    puVar4 = puVar4 + 1;
  }
  iVar1 = (*DAT_0019a574)(s__dev_klog_0019a355,0,0);
  if (iVar1 < 0) {
    (*DAT_0019a5d4)(*param_1);
    return 1;
  }
  do {
    lVar3 = (*DAT_0019a64c)(iVar1,&local_428,0x400);
    if (lVar3 < 0) break;
    lVar2 = (*DAT_0019a56c)(*param_1,&local_428,lVar3,0);
  } while (lVar2 == lVar3);
  (*DAT_0019a5d4)(iVar1);
  *(undefined8 *)(param_1 + 5) = 1;
  return 0;
}

