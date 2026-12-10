/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1140a4
 * address:    0x1140a4
 * size:       78 bytes, 16 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1140a4 @ 001140a4
// undefined sub_1140a4()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_1140a4(void)

{
  undefined1 local_10 [16];
  
  if (s__shstrtab_00189d09[7] == '\0') {
    s__shstrtab_00189d09[7] = '\x01';
    _DAT_00189d08 = _DAT_0018aa5c;
    (*(code *)s__text__ZN4Mono6InvokeIvJPvS1_iEE_0018a78a._46_8_)
              (local_10,0,mount_gold_hen_cheats_update,&DAT_00189d08,s__GoldHEN_Update_Cheats_Thread_00184cc7 + 1);
    return;
  }
  return;
}

