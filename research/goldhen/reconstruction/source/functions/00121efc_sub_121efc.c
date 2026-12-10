/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_121efc
 * address:    0x121efc
 * size:       71 bytes, 16 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_121efc @ 00121efc
// undefined sub_121efc()


undefined1 sub_121efc(void)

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
  sysinfo_gold_hen_config_ini_patches();
  sub_11b387(DAT_0018aa80);
  sub_11b3c2(DAT_0018aa81);
  sub_11b438(DAT_0018aa8c);
  return 1;
}

