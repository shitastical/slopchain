/*
 * GoldHEN 2.4b18.14 reconstruction -- bbb_bbbabbb
 * address:    0x127937
 * size:       204 bytes, 63 instructions, 19 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('BBBBBBBBBB@BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB>BBB?456789:;<=BBBABBB' is referenced only from this function)
 * evidence:   BBBBBBBBBB@BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB>BBB?456789:;<=BBBABBB
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// bbb_bbbabbb @ 00127937
// undefined bbb_bbbabbb()


undefined4 bbb_bbbabbb(char *param_1,long param_2,undefined1 *param_3,ulong *param_4)

{
  char *pcVar1;
  undefined2 uVar2;
  byte bVar3;
  uint uVar4;
  uint uVar5;
  ulong uVar6;
  char *pcVar7;
  char cVar8;
  
  uVar6 = 0;
  uVar5 = 0;
  cVar8 = '\0';
  pcVar7 = param_1;
  while( true ) {
    do {
      if (param_1 + param_2 <= pcVar7) {
        if (cVar8 == '\x03') {
          uVar6 = uVar6 + 2;
          if (*param_4 < uVar6) {
            return 1;
          }
          param_3[1] = (char)(uVar5 >> 2);
          *param_3 = (char)(uVar5 >> 10);
        }
        else if (cVar8 == '\x02') {
          uVar6 = uVar6 + 1;
          if (*param_4 < uVar6) {
            return 1;
          }
          *param_3 = (char)(uVar5 >> 4);
        }
        *param_4 = uVar6;
        return 0;
      }
      pcVar1 = pcVar7 + 1;
      bVar3 = s_BBBBBBBBBB_BBBBBBBBBBBBBBBBBBBBB_00183748[*pcVar7];
      pcVar7 = param_1 + param_2;
    } while (bVar3 == 0x41);
    if (bVar3 == 0x42) break;
    pcVar7 = pcVar1;
    if (bVar3 != 0x40) {
      uVar4 = uVar5 << 6;
      cVar8 = cVar8 + '\x01';
      uVar5 = uVar4 | bVar3;
      if (cVar8 == '\x04') {
        uVar6 = uVar6 + 3;
        if (*param_4 < uVar6) {
          return 1;
        }
        uVar2 = swap_bytes((short)uVar5);
        *(undefined2 *)(param_3 + 1) = uVar2;
        *param_3 = (char)(uVar4 >> 0x10);
        uVar5 = 0;
        cVar8 = '\0';
        param_3 = param_3 + 3;
      }
    }
  }
  return 1;
}

