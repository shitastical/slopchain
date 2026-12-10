/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1288ac
 * address:    0x1288ac
 * size:       49 bytes, 12 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1288ac @ 001288ac
// undefined sub_1288ac()


void sub_1288ac(long param_1)

{
  undefined8 uVar1;
  
  uVar1 = overlay_sub_11e562(DAT_0018a9b0,DAT_0018a958,s_m_baseWidget_00188844 + 6);
  *(undefined8 *)(param_1 + 0x10) = uVar1;
  uVar1 = sysinfo_sub_11bfa7();
  *(undefined8 *)(param_1 + 8) = uVar1;
  return;
}

