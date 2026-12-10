// FUN_0012d66b @ 0012d66b
// undefined FUN_0012d66b()


uint FUN_0012d66b(uint param_1,byte *param_2,ulong param_3)

{
  uint uVar1;
  long lVar2;
  byte *pbVar3;
  
  param_1 = ~param_1;
  for (pbVar3 = param_2; (byte *)0x3 < param_2 + (param_3 - (long)pbVar3); pbVar3 = pbVar3 + 4) {
    uVar1 = param_1 >> 8 ^ *(uint *)(&DAT_001848c8 + (ulong)(byte)((byte)param_1 ^ *pbVar3) * 4);
    uVar1 = uVar1 >> 8 ^ *(uint *)(&DAT_001848c8 + (ulong)(byte)((byte)uVar1 ^ pbVar3[1]) * 4);
    uVar1 = uVar1 >> 8 ^ *(uint *)(&DAT_001848c8 + (ulong)(byte)((byte)uVar1 ^ pbVar3[2]) * 4);
    param_1 = uVar1 >> 8 ^ *(uint *)(&DAT_001848c8 + (ulong)(byte)((byte)uVar1 ^ pbVar3[3]) * 4);
  }
  for (lVar2 = 0; param_3 + (param_3 >> 2) * -4 != lVar2; lVar2 = lVar2 + 1) {
    param_1 = param_1 >> 8 ^
              *(uint *)(&DAT_001848c8 +
                       (ulong)(byte)((byte)param_1 ^ param_2[lVar2 + (param_3 >> 2) * 4]) * 4);
  }
  return ~param_1;
}

