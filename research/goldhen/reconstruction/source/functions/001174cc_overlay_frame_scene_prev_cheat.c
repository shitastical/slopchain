/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_frame_scene_prev_cheat
 * address:    0x1174cc
 * size:       222 bytes, 58 instructions, 5 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('Prev Cheat' is referenced only from this function)
 * evidence:   FrameScene | Prev Cheat | SetExtendedProperty
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_frame_scene_prev_cheat @ 001174cc
// undefined overlay_frame_scene_prev_cheat()


void overlay_frame_scene_prev_cheat(undefined8 param_1,char param_2)

{
  undefined8 uVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  
  uVar1 = overlay_sub_11e562(DAT_0018a9b0,DAT_0018a958,s_FrameScene_001851b4);
  uVar2 = overlay_sub_138145(uVar1,&DAT_001851bf);
  uVar1 = overlay_sub_138145(uVar1,&DAT_001851c2);
  uVar3 = overlay_sub_11e562(DAT_0018a9b0,DAT_0018a958,s_FrameScene_001851b4 + 5);
  uVar4 = 0;
  if (param_2 != '\0') {
    uVar4 = overlay_sub_11e5a2(s_Prev_Cheat_001851c5);
  }
  overlay_sub_1381a0(DAT_0018a9b0,uVar3,param_1,s_SetExtendedProperty_001851d0,uVar2,uVar4);
  uVar2 = 0;
  if (param_2 != '\0') {
    uVar2 = overlay_sub_11e5a2(s_Next_Cheat_001851e4);
  }
  overlay_sub_1381a0(DAT_0018a9b0,uVar3,param_1,s_SetExtendedProperty_001851d0,uVar1,uVar2);
  return;
}

