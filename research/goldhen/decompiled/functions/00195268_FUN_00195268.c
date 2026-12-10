// FUN_00195268 @ 00195268
// undefined FUN_00195268()


undefined8 * FUN_00195268(void)

{
  undefined8 *puVar1;
  undefined8 uVar2;
  
  puVar1 = (undefined8 *)(*DAT_00196ab4)(0x10);
  *(undefined4 *)(puVar1 + 1) = 0;
  uVar2 = (*DAT_00196ab4)(0xf0);
  *puVar1 = uVar2;
  return puVar1;
}

