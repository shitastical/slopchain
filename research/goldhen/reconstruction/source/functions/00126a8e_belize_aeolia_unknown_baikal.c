/*
 * GoldHEN 2.4b18.14 reconstruction -- belize_aeolia_unknown_baikal
 * address:    0x126a8e
 * size:       184 bytes, 36 instructions, 14 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('Belize B0' is referenced only from this function)
 * evidence:   Belize B0 | Aeolia A2 | Aeolia A0
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// belize_aeolia_unknown_baikal @ 00126a8e
// undefined belize_aeolia_unknown_baikal()


char * belize_aeolia_unknown_baikal(int param_1)

{
  char *pcVar1;
  char *pcVar2;
  bool bVar3;
  
  pcVar1 = s_Belize_B0_00188ac3;
  if (param_1 != 0x20200) {
    if (param_1 < 0x20201) {
      if (param_1 == 0x10300) {
        return s_Aeolia_A2_00188aaf;
      }
      if (param_1 < 0x10301) {
        if (param_1 == 0x10100) {
          return s_Aeolia_A0_00188a9b;
        }
        bVar3 = param_1 == 0x10200;
        pcVar2 = s_Aeolia_A1_00188aa5;
      }
      else {
        bVar3 = param_1 == 0x20100;
        pcVar2 = s_Belize_A0_00188ab9;
      }
    }
    else {
      if (param_1 == 0x30201) {
        return s_Baikal_B1_00188ae1;
      }
      if (param_1 < 0x30202) {
        if (param_1 == 0x30100) {
          return s_Baikal_A0_00188acd;
        }
        bVar3 = param_1 == 0x30200;
        pcVar2 = s_Baikal_B0_00188ad7;
      }
      else {
        bVar3 = param_1 == 0x40100;
        pcVar2 = s_Belize2_A0_00188aeb;
      }
    }
    pcVar1 = s_Unknown_00188af6;
    if (bVar3) {
      pcVar1 = pcVar2;
    }
  }
  return pcVar1;
}

