/*
 * GoldHEN 2.4b18.14 reconstruction -- vertical_alignment_horizontal
 * address:    0x11d434
 * size:       128 bytes, 43 instructions, 9 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('VerticalAlignment' is referenced only from this function)
 * evidence:   VerticalAlignment | HorizontalAlignment
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// vertical_alignment_horizontal @ 0011d434
// undefined vertical_alignment_horizontal()


void vertical_alignment_horizontal(long *param_1,undefined4 param_2,undefined4 param_3)

{
  long *plVar1;
  long lVar2;
  
  *(undefined4 *)(param_1 + 4) = param_2;
  *(undefined4 *)((long)param_1 + 0x24) = param_3;
  sub_11d3b0((int)param_1[3],*(undefined4 *)((long)param_1 + 0x1c));
  plVar1 = (long *)*param_1;
  if (((plVar1 != (long *)0x0) && ((long *)*plVar1 != (long *)0x0)) &&
     (lVar2 = *(long *)*plVar1, lVar2 != 0)) {
    sub_138d8c(lVar2,plVar1,s_VerticalAlignment_001866a6,param_2);
  }
  param_1 = (long *)*param_1;
  if (((param_1 != (long *)0x0) && ((long *)*param_1 != (long *)0x0)) &&
     (lVar2 = *(long *)*param_1, lVar2 != 0)) {
    overlay_sub_138797(lVar2,param_1,s_HorizontalAlignment_00185476,param_3);
    return;
  }
  return;
}

