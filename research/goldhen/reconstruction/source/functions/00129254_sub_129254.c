/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_129254
 * address:    0x129254
 * size:       102 bytes, 33 instructions, 12 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_129254 @ 00129254
// undefined sub_129254()


char * sub_129254(long param_1,long param_2,long param_3,undefined4 param_4)

{
  char cVar1;
  long lVar2;
  char *pcVar3;
  char *pcVar4;
  ulong uVar5;
  
  lVar2 = 0;
  while( true ) {
    pcVar4 = (char *)(param_3 + lVar2);
    pcVar3 = (char *)(param_1 + lVar2);
    if (*pcVar4 == '\0') break;
    pcVar3 = (char *)(param_1 + lVar2);
    lVar2 = lVar2 + 1;
    if (*pcVar3 != *pcVar4) {
      return (char *)0x0;
    }
  }
  if (pcVar3 == (char *)0x0) {
    return (char *)0x0;
  }
  uVar5 = (ulong)(uint)(int)*pcVar3;
  pcVar4 = pcVar3;
  if ((*pcVar3 != ',') && (cVar1 = sub_12920b(uVar5), cVar1 == '\0')) {
    return (char *)0x0;
  }
  cVar1 = sub_1291d2(uVar5 & 0xffffffff,&DAT_00188e5b);
  if (cVar1 == '\0') {
    *pcVar4 = '\0';
    pcVar3 = pcVar4 + 1;
  }
  *(undefined4 *)(param_2 + 0x20) = param_4;
  return pcVar3;
}

