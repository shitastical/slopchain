/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_frame_scene_square_add
 * address:    0x12081e
 * size:       273 bytes, 81 instructions, 12 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('Add to AutoRun queue' is referenced only from this function)
 * evidence:   FrameScene | Square | Add to AutoRun queue
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_frame_scene_square_add @ 0012081e
// undefined overlay_frame_scene_square_add()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void overlay_frame_scene_square_add(long param_1,char param_2)

{
  long lVar1;
  long lVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  code *UNRECOVERED_JUMPTABLE_00;
  undefined8 uVar5;
  undefined8 local_30;
  
  lVar1 = overlay_sub_11e562(DAT_0018a9b0,DAT_0018a958,s_FrameScene_001851b4);
  if (lVar1 != 0) {
    lVar2 = (*(code *)s__text__ZN12Game_Overlay26Update__0018a46f._41_8_)(lVar1,s_Square_0018769f);
    if (lVar2 != 0) {
      lVar1 = (*(code *)s__text__ZN12Game_Overlay25Update__0018a3d5._3_8_)(DAT_0018a9d0,lVar1);
      if (lVar1 != 0) {
        (*ram0x0018a3d0)(lVar1,lVar2,&local_30);
        uVar5 = local_30;
        goto LAB_0012089d;
      }
    }
  }
  uVar5 = 0;
LAB_0012089d:
  uVar4 = 0;
  uVar3 = overlay_sub_11e562(DAT_0018a9b0,DAT_0018a958,s_FrameScene_001851b4 + 5);
  if (param_2 != '\0') {
    uVar4 = overlay_sub_11e5a2(s_Add_to_AutoRun_queue_00187890);
  }
  UNRECOVERED_JUMPTABLE_00 =
       (code *)overlay_sub_11e7be(DAT_0018a9b0,uVar3,s_SetExtendedProperty_001851d0,2);
  if (UNRECOVERED_JUMPTABLE_00 != (code *)0x0) {
    if (param_1 != 0) {
                    /* WARNING: Could not recover jumptable at 0x0012090c. Too many branches */
                    /* WARNING: Treating indirect jump as call */
      (*UNRECOVERED_JUMPTABLE_00)(param_1,uVar5,uVar4);
      return;
    }
                    /* WARNING: Could not recover jumptable at 0x00120920. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (*UNRECOVERED_JUMPTABLE_00)(uVar5,uVar4);
    return;
  }
  return;
}

