/*
 * GoldHEN 2.4b18.14 reconstruction -- address
 * address:    0x1388a8
 * size:       140 bytes, 31 instructions, 5 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('IP Address: %s' is referenced only from this function)
 * evidence:   IP Address: %s | IP_ADDRESS
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// address @ 001388a8
// undefined address()


void address(void)

{
  long lVar1;
  undefined *puVar2;
  undefined8 uVar3;
  undefined4 uVar4;
  
  if (s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[7] != '\0') {
    DAT_0018974c = 0;
    if (DAT_0018aa67 != '\0') {
      DAT_0018974c = DAT_0018aa6f;
    }
    uVar4 = sysinfo_sub_119118();
    lVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._22_8_)(0x1e4be8);
    puVar2 = &DAT_00188514;
    if (lVar1 != 0) {
      puVar2 = (undefined *)0x1e4be8;
    }
    uVar3 = overlay_sub_11e5a2(s_IP_Address___s_001855d3,puVar2);
    overlay_find_widget_name_color(uVar4,0,s_IP_ADDRESS_0018555e,uVar3,DAT_0018974c);
    return;
  }
  return;
}

