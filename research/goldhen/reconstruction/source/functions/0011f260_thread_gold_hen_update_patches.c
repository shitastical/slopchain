/*
 * GoldHEN 2.4b18.14 reconstruction -- thread_gold_hen_update_patches
 * address:    0x11f260
 * size:       78 bytes, 16 instructions, 3 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('GoldHEN Update Patches Thread' is referenced only from this function)
 * evidence:   GoldHEN Update Patches Thread
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// thread_gold_hen_update_patches @ 0011f260
// undefined thread_gold_hen_update_patches()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void thread_gold_hen_update_patches(void)

{
  undefined1 local_10 [16];
  
  if (DAT_0018a9e8 == '\0') {
    DAT_0018a9e8 = 1;
    _DAT_0018a9e0 = _DAT_0018aa84;
    (*(code *)s__text__ZN4Mono6InvokeIvJPvS1_iEE_0018a78a._46_8_)
              (local_10,0,mount_gold_hen_patches_update,&DAT_0018a9e0,s_GoldHEN_Update_Patches_Thread_0018743f);
    return;
  }
  return;
}

