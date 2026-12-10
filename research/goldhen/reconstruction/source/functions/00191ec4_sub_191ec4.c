/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_191ec4
 * address:    0x191ec4
 * size:       15 bytes, 5 instructions, 2 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_191ec4 @ 00191ec4
// undefined sub_191ec4()


/* WARNING: Removing unreachable block (ram,0x00191f94) */
/* WARNING: Removing unreachable block (ram,0x00191ed2) */

void sub_191ec4(void)

{
  long lVar1;
  
  (*(code *)0x8341106b88440e43)(0x894853fd,0);
  (*(code *)0xb60f4103e18341c9)(0x25ba18ec8348f631,0);
  do {
    (*(code *)0xc1840f01c7f6)(&DAT_00193e4c);
    lVar1 = -0x76b7aaabbeaabeaa;
    do {
      if ((*(int *)(lVar1 + 0x34) != 0) &&
         ((*(code *)0x8341106b88440e43)(*(undefined4 *)(lVar1 + 0xc),3), *(int *)(lVar1 + 0x34) == 2
         )) {
        (*(code *)0x8341106b88440e43)(*(undefined4 *)(lVar1 + 0x10),3);
      }
      (*(code *)0x8341106b88440e43)(*(undefined4 *)(lVar1 + 8),1);
      lVar1 = *(long *)(lVar1 + 0xd70);
    } while (lVar1 != 0);
    (*(code *)0xff8040083c8a41c9)(&DAT_00193e4c);
    (*(code *)0xfe0058d4cd1)(1000);
  } while( true );
}

