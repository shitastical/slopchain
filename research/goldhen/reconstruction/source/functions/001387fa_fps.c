/*
 * GoldHEN 2.4b18.14 reconstruction -- fps
 * address:    0x1387fa
 * size:       173 bytes, 36 instructions, 6 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('FPS: %.2lf' is referenced only from this function)
 * evidence:   FPS: %.2lf
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// fps @ 001387fa
// undefined fps()


void fps(void)

{
  char cVar1;
  undefined8 uVar2;
  float fVar3;
  
  if (s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[9] != '\0') {
    s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[8] = false;
    if ((DAT_0018aa65 != '\0') &&
       (s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[8] = false, DAT_0018aa66 != '\0')) {
      s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[8] = 0.0 <= DAT_00189730;
    }
    fVar3 = (float)overlay_sub_1382a9(*(undefined8 *)s__text__ZN4Mono12Set_PropertyIiEE_0018a2a3._53_8_,
                                s_GetTextHeight_00186698 + 7);
    cVar1 = s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[8];
    uVar2 = overlay_sub_11e5a2(DAT_00189730,s_FPS____2lf_001855c8);
    overlay_find_widget_name_color(fVar3 - DAT_001856fc,DAT_00185700,&DAT_00185518,uVar2,cVar1);
    return;
  }
  return;
}

