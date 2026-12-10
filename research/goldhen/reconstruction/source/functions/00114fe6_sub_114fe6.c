/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_114fe6
 * address:    0x114fe6
 * size:       107 bytes, 32 instructions, 7 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_114fe6 @ 00114fe6
// undefined sub_114fe6()


ulong sub_114fe6(void)

{
  int iVar1;
  byte bVar2;
  undefined8 *puVar3;
  char cVar4;
  
  if ((s__text__ZN10LinkedListI9CheatItem_00189d73._21_8_ == 0x400000) &&
     (*(undefined8 **)
       (s__text__ZN4Mono16Get_Static_Field_00189e06 +
       (ulong)(byte)s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] * 0xa0 + 0x22) !=
      (undefined8 *)0x0)) {
    cVar4 = '\0';
    bVar2 = 0;
    for (puVar3 = (undefined8 *)
                  **(undefined8 **)
                    (s__text__ZN4Mono16Get_Static_Field_00189e06 +
                    (ulong)(byte)s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] * 0xa0 + 0x22);
        puVar3 != (undefined8 *)0x0; puVar3 = (undefined8 *)*puVar3) {
      iVar1 = sub_114e4e(cVar4);
      bVar2 = bVar2 + (iVar1 == 0);
      cVar4 = cVar4 + '\x01';
    }
    return (ulong)bVar2;
  }
  return 0xffffffff;
}

