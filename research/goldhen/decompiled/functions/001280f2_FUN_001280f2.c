// FUN_001280f2 @ 001280f2
// undefined FUN_001280f2()


uint FUN_001280f2(byte param_1,byte param_2)

{
  return (uint)param_1 << (8 - param_2 & 0x1f) | (int)(uint)param_1 >> (param_2 & 0x1f);
}

