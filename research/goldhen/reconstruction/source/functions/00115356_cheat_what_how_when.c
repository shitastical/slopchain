/*
 * GoldHEN 2.4b18.14 reconstruction -- cheat_what_how_when
 * address:    0x115356
 * size:       50 bytes, 16 instructions, 6 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('What/how/when is this Cheat: Change me!' is referenced only from this function)
 * evidence:   What/how/when is this Cheat: Change me!
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// cheat_what_how_when @ 00115356
// undefined cheat_what_how_when()


void cheat_what_how_when(long param_1)

{
  int iVar1;
  
  if (param_1 != 0) {
    if (*(long *)(param_1 + 0x10) != 0) {
      iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                        (*(long *)(param_1 + 0x10),s_What_how_when_is_this_Cheat__Cha_00184feb);
      if (iVar1 == 0) {
        *(undefined8 *)(param_1 + 0x10) = 0;
      }
    }
    return;
  }
  return;
}

