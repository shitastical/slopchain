/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1970c4
 * address:    0x1970c4
 * size:       182 bytes, 65 instructions, 15 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1970c4 @ 001970c4
// undefined sub_1970c4()


char * sub_1970c4(char *param_1,long param_2)

{
  char cVar1;
  long lVar2;
  long lVar3;
  
  lVar2 = (*(code *)0xd7e8c0310000024f)(param_2);
  cVar1 = *param_1;
  do {
    if ((cVar1 == '\0') || ((cVar1 == '\r' && (param_1[1] == '\n')))) {
      return (char *)0x0;
    }
    lVar3 = 0;
    if (lVar2 != 0) {
      do {
        if (param_1[lVar3] != *(char *)(param_2 + lVar3)) goto LAB_0019712c;
        lVar3 = lVar3 + 1;
      } while (lVar2 != lVar3);
    }
    if (param_1[lVar2] == ':') {
      lVar3 = (*(code *)0xbf00000c97158d48)(param_1 + lVar2 + 1,&DAT_00198ac4);
      return param_1 + lVar2 + 1 + lVar3;
    }
LAB_0019712c:
    lVar3 = (*DAT_001993f4)(param_1,&DAT_00198ac7);
    param_1 = param_1 + lVar3;
    cVar1 = *param_1;
    if (cVar1 == '\r') {
      param_1 = param_1 + (ulong)(param_1[1] == '\n') * 2;
      cVar1 = *param_1;
    }
  } while( true );
}

