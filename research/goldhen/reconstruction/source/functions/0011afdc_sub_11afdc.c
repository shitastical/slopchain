/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11afdc
 * address:    0x11afdc
 * size:       135 bytes, 36 instructions, 7 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11afdc @ 0011afdc
// undefined sub_11afdc()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_11afdc(void)

{
  long lVar1;
  long lVar2;
  long lVar3;
  int local_24;
  long local_20 [2];
  
  local_20[0] = 0;
  local_24 = 0;
  sub_11b318(local_20,&local_24);
  for (lVar3 = 0; (int)lVar3 < local_24; lVar3 = lVar3 + 1) {
    lVar2 = lVar3 * 0x10;
    lVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(local_20[0] + lVar2);
    if (lVar1 != 0) {
      lVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)
                        (local_20[0] + lVar2 + 10);
      if (lVar1 != 0) {
        binloader_sub_11bd1f(ram0x0018a370,local_20[0] + lVar2,local_20[0] + lVar2 + 10);
      }
    }
  }
  return;
}

