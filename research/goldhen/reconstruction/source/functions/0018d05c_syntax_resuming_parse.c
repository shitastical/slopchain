/*
 * GoldHEN 2.4b18.14 reconstruction -- syntax_resuming_parse
 * address:    0x18d05c
 * size:       166 bytes, 42 instructions, 4 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('350 Resuming at %lld.\r\n' is referenced only from this function)
 * evidence:   501 Syntax error in arguments.
 | 350 Resuming at %lld.

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// syntax_resuming_parse @ 0018d05c
// undefined syntax_resuming_parse()


void syntax_resuming_parse(long param_1)

{
  int iVar1;
  undefined8 uVar2;
  char *pcVar3;
  undefined8 local_520;
  char local_518 [1280];
  
  iVar1 = (*(code *)0x58d4c604a8d20eb)(*(undefined8 *)(param_1 + 0x538),&DAT_00192f65,&local_520);
  if (iVar1 == 1) {
    pcVar3 = local_518;
    *(undefined8 *)(param_1 + 0xd40) = local_520;
    (*(code *)0x75d3854de3d349cb)(pcVar3,0x4ff,s_350_Resuming_at__lld__00192f6a);
  }
  else {
    pcVar3 = s_501_Syntax_error_in_arguments__00193334;
  }
  uVar2 = (*(code *)0xf98944217b8b4400)(pcVar3);
  (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),pcVar3,uVar2,0x20000);
  return;
}

