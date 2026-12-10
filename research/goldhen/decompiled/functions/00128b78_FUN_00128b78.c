// FUN_00128b78 @ 00128b78
// undefined FUN_00128b78()


uint FUN_00128b78(ulong param_1,undefined8 param_2,undefined4 param_3)

{
  return (int)CONCAT71((int7)((param_1 & 0xffffffff) >> 8),(byte)(param_1 & 0xffffffff) >> 7) *
         CONCAT31((int3)((uint)param_3 >> 8),0x1b) ^ (int)param_1 * 2;
}

