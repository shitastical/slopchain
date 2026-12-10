/*
 * GoldHEN 2.4b18.14 reconstruction -- overlay_find_widget_name
 * address:    0x128944
 * size:       144 bytes, 42 instructions, 4 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   FindWidgetByName
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// overlay_find_widget_name @ 00128944
// undefined overlay_find_widget_name()


undefined8 * overlay_find_widget_name(undefined8 *param_1,undefined8 param_2)

{
  char cVar1;
  int iVar2;
  undefined8 *puVar3;
  undefined8 uVar4;
  undefined8 *puVar5;
  undefined8 *local_30 [2];
  
  cVar1 = overlay_sub_1288de();
  puVar5 = (undefined8 *)0x0;
  if (cVar1 != '\0') {
    puVar3 = (undefined8 *)sub_11c085(0x18);
    sub_1288ac(puVar3);
    local_30[0] = puVar3;
    iVar2 = sub_11be38(param_1[1],param_2,local_30);
    if (iVar2 == 0) {
      uVar4 = overlay_sub_11e5a2(param_2);
      puVar5 = local_30[0];
      uVar4 = overlay_sub_138cbb(DAT_0018a9c0,param_1[2],*param_1,s_FindWidgetByName_00185371,uVar4);
      *puVar5 = uVar4;
      puVar5 = local_30[0];
    }
  }
  return puVar5;
}

