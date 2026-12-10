// FUN_00128b41 @ 00128b41
// undefined FUN_00128b41()


void FUN_00128b41(uint param_1,long param_2,long param_3)

{
  byte *pbVar1;
  long lVar2;
  long lVar3;
  byte *pbVar4;
  
  lVar2 = 0;
  do {
    pbVar4 = (byte *)(param_2 + lVar2);
    lVar3 = 0;
    do {
      pbVar1 = (byte *)(lVar2 + param_3 + (ulong)((param_1 & 0xff) << 4) + lVar3);
      lVar3 = lVar3 + 1;
      *pbVar4 = *pbVar4 ^ *pbVar1;
      pbVar4 = pbVar4 + 1;
    } while (lVar3 != 4);
    lVar2 = lVar2 + 4;
  } while (lVar2 != 0x10);
  return;
}

