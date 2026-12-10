/*
 * GoldHEN 2.4b18.14 reconstruction -- gold_hen_update_date
 * address:    0x11f08d
 * size:       77 bytes, 20 instructions, 3 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('GoldHEN Update Date and Time' is referenced only from this function)
 * evidence:   GoldHEN Update Date and Time
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// gold_hen_update_date @ 0011f08d
// undefined gold_hen_update_date()


void gold_hen_update_date(undefined1 param_1)

{
  undefined1 *puVar1;
  undefined1 local_10 [8];
  
  if (DAT_0018a9d8 == '\0') {
    DAT_0018a9d8 = 1;
    puVar1 = (undefined1 *)(*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(1);
    *puVar1 = param_1;
    (*(code *)s__text__ZN4Mono6InvokeIvJPvS1_iEE_0018a78a._46_8_)
              (local_10,0,&LAB_0011ef88,puVar1,s_GoldHEN_Update_Date_and_Time_00187392);
    return;
  }
  return;
}

