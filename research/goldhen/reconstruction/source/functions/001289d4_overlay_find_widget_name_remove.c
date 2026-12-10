/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_find_widget_name_remove
 * address:    0x1289d4
 * size:       137 bytes, 45 instructions, 9 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   FindWidgetByName | RemoveFromParent
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_find_widget_name_remove @ 001289d4
// undefined overlay_find_widget_name_remove()


void overlay_find_widget_name_remove(long *param_1,undefined8 param_2)

{
  char cVar1;
  undefined8 uVar2;
  long lVar3;
  code *pcVar4;
  
  if (*param_1 == 0) {
    return;
  }
  cVar1 = overlay_sub_1288de();
  if (cVar1 != '\0') {
    uVar2 = overlay_sub_11e5a2(param_2);
    lVar3 = overlay_sub_138cbb(DAT_0018a9c0,param_1[2],*param_1,s_FindWidgetByName_00185371,uVar2);
    pcVar4 = (code *)overlay_sub_11e7be(DAT_0018a9c0,param_1[2],s_RemoveFromParent_00185382,0);
    if (pcVar4 != (code *)0x0) {
      if (lVar3 == 0) {
        (*pcVar4)();
      }
      else {
        (*pcVar4)(lVar3);
      }
    }
    sub_11bf08(param_1[1],param_2);
    return;
  }
  return;
}

