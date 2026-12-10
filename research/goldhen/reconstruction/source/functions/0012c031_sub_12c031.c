/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_12c031
 * address:    0x12c031
 * size:       119 bytes, 36 instructions, 6 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_12c031 @ 0012c031
// undefined sub_12c031()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_12c031(undefined8 param_1)

{
  undefined1 *puVar1;
  undefined1 local_219;
  char local_218 [512];
  
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_219,0,0x201);
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._6_8_)(&local_219,param_1,0x200);
  puVar1 = &local_219;
  while( true ) {
    if (puVar1[1] == '\0') break;
    if (puVar1[1] == '/') {
      puVar1[1] = 0;
      (*ram0x0018a8d0)(&local_219,0x1ff);
      puVar1[1] = 0x2f;
    }
    puVar1 = puVar1 + 1;
  }
  (*ram0x0018a8d0)(&local_219,0x1ff);
  return;
}

