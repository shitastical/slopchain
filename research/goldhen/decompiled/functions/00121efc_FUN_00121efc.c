// FUN_00121efc @ 00121efc
// undefined FUN_00121efc()


undefined1 FUN_00121efc(void)

{
  long lVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  
  puVar2 = &DAT_001835c8;
  puVar3 = (undefined4 *)&DAT_0018aa48;
  for (lVar1 = 0x1a; lVar1 != 0; lVar1 = lVar1 + -1) {
    *puVar3 = *puVar2;
    puVar2 = puVar2 + 1;
    puVar3 = puVar3 + 1;
  }
  FUN_001216c0();
  FUN_0011b387(DAT_0018aa80);
  FUN_0011b3c2(DAT_0018aa81);
  FUN_0011b438(DAT_0018aa8c);
  return 1;
}

