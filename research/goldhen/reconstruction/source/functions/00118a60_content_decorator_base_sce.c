/*
 * GoldHEN 2.4b18.14 reconstruction -- content_decorator_base_sce
 * address:    0x118a60
 * size:       110 bytes, 28 instructions, 3 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('ContentDecoratorBase' is referenced only from this function)
 * evidence:   ContentDecoratorBase | Sce.Vsh.ShellUI.Library | .ctor
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// content_decorator_base_sce @ 00118a60
// undefined content_decorator_base_sce()


void content_decorator_base_sce(void)

{
  undefined8 uVar1;
  
  uVar1 = sub_11c085(0x40);
  overlay_sub_118ea8(uVar1);
  s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3._13_8_ = uVar1;
  overlay_sub_118dec(uVar1,DAT_0018a9c0,s_Sce_Vsh_ShellUI_Library_001854b3,s_ContentDecoratorBase_0018549e
               ,s__ctor_001853f1,1);
  s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3[5] = (undefined1)DAT_0018aa4c;
  s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3[6] = DAT_0018aa4c._1_1_;
  s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3[7] = DAT_0018aa4c._2_1_;
  s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3[8] = DAT_0018aa4c._3_1_;
  if (0 < DAT_0018aa4c) {
    overlay_area_manager_sce_vsh_1189c8();
    return;
  }
  return;
}

