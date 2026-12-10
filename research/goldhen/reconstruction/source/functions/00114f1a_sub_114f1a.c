/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_114f1a
 * address:    0x114f1a
 * size:       172 bytes, 55 instructions, 15 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_114f1a @ 00114f1a
// undefined sub_114f1a()


bool sub_114f1a(long param_1)

{
  int iVar1;
  int iVar2;
  long lVar3;
  undefined8 *puVar4;
  undefined8 *puVar5;
  undefined4 *puVar6;
  byte bVar7;
  undefined4 auStack_58 [14];
  undefined8 uStack_20;
  
  bVar7 = 0;
  if ((param_1 == 0) ||
     (*(undefined8 **)
       (s__text__ZN4Mono16Get_Static_Field_00189e06 +
       (ulong)(byte)s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] * 0xa0 + 0x22) ==
      (undefined8 *)0x0)) {
    return true;
  }
  puVar4 = (undefined8 *)
           **(undefined8 **)
             (s__text__ZN4Mono16Get_Static_Field_00189e06 +
             (ulong)(byte)s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] * 0xa0 + 0x22);
  while( true ) {
    if (puVar4 == (undefined8 *)0x0) {
      return true;
    }
    uStack_20 = 0x114f69;
    iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)(puVar4[2],param_1);
    if (iVar1 == 0) break;
    puVar4 = (undefined8 *)*puVar4;
  }
  if ((undefined8 *)puVar4[6] == (undefined8 *)0x0) {
    return true;
  }
  iVar1 = 0;
  for (puVar4 = *(undefined8 **)puVar4[6]; (puVar4 != (undefined8 *)0x0 && (puVar4[3] != 0));
      puVar4 = (undefined8 *)*puVar4) {
    puVar5 = puVar4 + 2;
    puVar6 = auStack_58;
    for (lVar3 = 0xe; lVar3 != 0; lVar3 = lVar3 + -1) {
      *puVar6 = *(undefined4 *)puVar5;
      puVar5 = (undefined8 *)((long)puVar5 + (ulong)bVar7 * -8 + 4);
      puVar6 = puVar6 + (ulong)bVar7 * -2 + 1;
    }
    iVar2 = sub_114e9c(param_1);
    iVar1 = (iVar1 + 1) - (uint)(iVar2 == 0);
  }
  return iVar1 == 0;
}

