/*
 * GoldHEN 2.4b18.14 reconstruction -- memory_stream_ctor
 * address:    0x1265e0
 * size:       179 bytes, 53 instructions, 5 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('MemoryStream' is referenced only from this function)
 * evidence:   MemoryStream | System.IO | .ctor
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// memory_stream_ctor @ 001265e0
// undefined memory_stream_ctor()


undefined1  [16] memory_stream_ctor(undefined8 param_1,int param_2,undefined8 param_3,undefined8 param_4)

{
  undefined8 uVar1;
  undefined8 uVar2;
  code *pcVar3;
  undefined1 auVar4 [16];
  
  uVar1 = (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._13_8_)();
  uVar1 = sub_11e7a6(uVar1,param_2);
  uVar2 = (*(code *)s__text__ZN12Game_Overlay21Update__0018a40b._29_8_)(uVar1,1,0);
  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._70_8_)(uVar2,param_1,(long)param_2);
  uVar2 = overlay_sub_11e562(DAT_0018a9a0,s_System_IO_00188a37,s_MemoryStream_00188a2a);
  auVar4._0_8_ = shellui_sub_11e56c(uVar2);
  pcVar3 = (code *)overlay_sub_11e7be(DAT_0018a9a0,uVar2,s__ctor_001853f1,2);
  if (pcVar3 != (code *)0x0) {
    if (auVar4._0_8_ == 0) {
      (*pcVar3)(uVar1,1);
    }
    else {
      (*pcVar3)(auVar4._0_8_,uVar1,1);
    }
  }
  auVar4._8_8_ = param_4;
  return auVar4;
}

