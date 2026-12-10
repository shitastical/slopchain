/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_color
 * address:    0x11d29c
 * size:       90 bytes, 27 instructions, 10 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   TextColor
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_color @ 0011d29c
// undefined overlay_color()


void overlay_color(float param_1,float param_2,float param_3,float param_4,undefined8 *param_5)

{
  undefined8 uVar1;
  
  if ((((param_1 == *(float *)(param_5 + 5)) && (param_2 == *(float *)((long)param_5 + 0x2c))) &&
      (param_3 == *(float *)(param_5 + 6))) && (param_4 == *(float *)((long)param_5 + 0x34))) {
    return;
  }
  *(float *)(param_5 + 5) = param_1;
  *(float *)((long)param_5 + 0x2c) = param_2;
  *(float *)(param_5 + 6) = param_3;
  *(float *)((long)param_5 + 0x34) = param_4;
  uVar1 = uicolor_ctor();
  overlay_sub_138305(*param_5,s_TextColor_0018541a,uVar1);
  return;
}

