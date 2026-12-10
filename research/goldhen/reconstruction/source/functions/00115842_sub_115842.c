/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_115842
 * address:    0x115842
 * size:       87 bytes, 26 instructions, 8 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_115842 @ 00115842
// undefined sub_115842()


char sub_115842(void)

{
  char cVar1;
  
  cVar1 = '\0';
  if ((s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x33] == '\0') &&
     (1 < (byte)s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x32])) {
    cVar1 = '\0';
    if ((byte)s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] + 1 <
        (uint)(byte)s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x32]) {
      cVar1 = s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] + '\x01';
    }
    s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] = cVar1;
    sub_114d8a();
    cVar1 = DAT_0018aa64;
    if (DAT_0018aa64 == '\0') {
      cVar1 = '\x01';
    }
    else {
      sub_1157c4();
    }
  }
  return cVar1;
}

