// FUN_001280d4 @ 001280d4
// undefined FUN_001280d4()


uint FUN_001280d4(byte param_1,byte param_2)

{
  return (int)(uint)param_1 >> (8 - param_2 & 0x1f) | (uint)param_1 << (param_2 & 0x1f);
}

