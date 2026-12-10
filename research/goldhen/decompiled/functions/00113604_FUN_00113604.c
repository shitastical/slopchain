// FUN_00113604 @ 00113604
// undefined FUN_00113604()


long FUN_00113604(void)

{
  long lVar1;
  
  lVar1 = rdmsr(0xc0000082);
  return lVar1 + -0x1c0;
}

