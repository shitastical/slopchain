/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_find_widget_name_color
 * address:    0x119392
 * size:       505 bytes, 123 instructions, 20 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   FindWidgetByName | TextColor | HorizontalAlignment
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_find_widget_name_color @ 00119392
// undefined overlay_find_widget_name_color()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void overlay_find_widget_name_color(undefined4 param_1,float param_2,undefined8 param_3,undefined8 param_4,
                 char param_5)

{
  long lVar1;
  undefined8 uVar2;
  code *pcVar3;
  long *plVar4;
  float fVar5;
  float local_30;
  
  uVar2 = overlay_sub_11e5a2();
  lVar1 = *(long *)s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3._53_8_;
  pcVar3 = (code *)overlay_sub_11e7be(DAT_0018a9c0,s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3._45_8_,
                                s_FindWidgetByName_00185371,1);
  if (pcVar3 != (code *)0x0) {
    if (lVar1 == 0) {
      plVar4 = (long *)(*pcVar3)(uVar2);
    }
    else {
      plVar4 = (long *)(*pcVar3)(lVar1,uVar2);
    }
    if (plVar4 != (long *)0x0) {
      if (param_5 == '\0') {
        uVar2 = uicolor_ctor(_DAT_001854d4,_DAT_001854d4,_DAT_001854d4,0);
        overlay_sub_138305(plVar4,s_TextColor_0018541a,uVar2);
        return;
      }
      uVar2 = uicolor_ctor(DAT_00189738,DAT_0018973c,DAT_00189740,_DAT_001854d4);
      overlay_sub_138305(plVar4,s_TextColor_0018541a,uVar2);
      if (((long *)*plVar4 != (long *)0x0) && (lVar1 = *(long *)*plVar4, lVar1 != 0)) {
        shellui_sub_1381ec(lVar1,plVar4,s_System_Text_00188dbc + 7,param_4);
      }
      if (((long *)*plVar4 != (long *)0x0) && (lVar1 = *(long *)*plVar4, lVar1 != 0)) {
        overlay_sub_138797(lVar1,plVar4,s_HorizontalAlignment_00185476,
                     s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3._61_4_);
      }
      fVar5 = DAT_001856f8;
      if (s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3._61_4_ == 2) {
        fVar5 = (float)overlay_sub_1382a9(*(undefined8 *)
                                     s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3._53_8_,
                                    s_GetTextWidth_00185569 + 7);
        DAT_00189748 = fVar5 - DAT_001856f8;
        local_30 = param_2;
        if (param_2 <= 0.0) {
          pcVar3 = (code *)overlay_sub_11e7be(DAT_0018a9c0,
                                        s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3._37_8_,
                                        s_GetTextWidth_00185569,0);
          local_30 = 0.0;
          if (pcVar3 != (code *)0x0) {
            local_30 = (float)(*pcVar3)(plVar4);
          }
        }
        fVar5 = DAT_00189748 - local_30;
      }
      DAT_00189748 = fVar5;
      overlay_sub_1385c9(plVar4,&DAT_0018591e);
      overlay_sub_1385c9(param_1,plVar4,&DAT_00185576);
      return;
    }
  }
  return;
}

