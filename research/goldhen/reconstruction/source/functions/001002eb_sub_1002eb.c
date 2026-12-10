/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1002eb
 * address:    0x1002eb
 * size:       153 bytes, 43 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1002eb @ 001002eb
// undefined sub_1002eb()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_1002eb(undefined8 param_1,undefined8 param_2,undefined4 param_3,undefined8 param_4)

{
  undefined8 uVar1;
  undefined8 *in_GS_OFFSET;
  undefined4 local_4c;
  undefined1 local_48 [24];
  
  uVar1 = *in_GS_OFFSET;
  (*_DAT_0019c968)(&local_4c,0,0x14);
  local_4c = param_3;
  (*_DAT_0019c970)(local_48,param_2,0x10);
  (*_DAT_0019c8d0)(uVar1,_DAT_0019c778,0);
  (*_DAT_0019c870)(param_4,&local_4c,0x14,param_1,0x20);
  (*_DAT_0019c8c8)(uVar1,_DAT_0019c778);
  return;
}

