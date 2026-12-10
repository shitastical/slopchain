// FUN_00126a8e @ 00126a8e
// undefined FUN_00126a8e()


char * FUN_00126a8e(int param_1)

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

