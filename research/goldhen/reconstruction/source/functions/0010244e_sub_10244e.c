/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_10244e
 * address:    0x10244e
 * size:       197 bytes, 40 instructions, 1 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_10244e @ 0010244e
// undefined sub_10244e()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined1  [16] sub_10244e(void)

{
  undefined1 auVar1 [16];
  ulong in_RAX;
  
  _DAT_0019c630 = 1;
  sub_102410(0xb,_DAT_0019c760,2);
  sub_102410(0xc5,sub_101765,8);
  sub_102410(0xc6,&LAB_0010182c,8);
  sub_102410(199,&LAB_00101ea9,8);
  sub_102410(200,&LAB_00101956,8);
  sub_102410(0xc9,&LAB_001021f7,8);
  sub_102410(500,&LAB_00102375,8);
  auVar1._8_8_ = 0;
  auVar1._0_8_ = in_RAX;
  return auVar1 << 0x40;
}

