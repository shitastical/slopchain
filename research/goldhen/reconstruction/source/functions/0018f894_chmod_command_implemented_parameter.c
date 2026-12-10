/*
 * GoldHEN 2.4b18.14 reconstruction -- chmod_command_implemented_parameter
 * address:    0x18f894
 * size:       455 bytes, 132 instructions, 27 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('CHMOD' is referenced only from this function)
 * evidence:   CHMOD | 504 Command not implemented for that parameter.
 | 200 Command okay.

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// chmod_command_implemented_parameter @ 0018f894
// undefined chmod_command_implemented_parameter()


void chmod_command_implemented_parameter(long param_1)

{
  char cVar1;
  int iVar2;
  uint uVar3;
  undefined1 *puVar4;
  undefined8 uVar5;
  ulong uVar6;
  char *pcVar7;
  char *pcVar8;
  int iVar9;
  char *pcVar10;
  undefined4 local_2e;
  undefined2 local_2a;
  
  pcVar10 = *(char **)(param_1 + 0x538);
  puVar4 = (undefined1 *)(*(code *)0x88cd8941c8894108)(pcVar10,0x20);
  if (puVar4 == (undefined1 *)0x0) {
    puVar4 = (undefined1 *)0x0;
  }
  else {
    *puVar4 = 0;
    puVar4 = puVar4 + 1;
  }
  pcVar7 = s_CHMOD_00193246;
  pcVar8 = pcVar10;
  while( true ) {
    iVar2 = (int)*pcVar8;
    if (iVar2 - 0x41U < 0x1a) {
      iVar2 = iVar2 + 0x20;
    }
    cVar1 = *pcVar7;
    iVar9 = (int)cVar1;
    if (iVar9 - 0x41U < 0x1a) {
      iVar9 = iVar9 + 0x20;
    }
    if (iVar9 != iVar2) break;
    pcVar8 = pcVar8 + 1;
    pcVar7 = pcVar7 + 1;
    if (cVar1 == '\0') {
      action_syntax(param_1,puVar4);
      return;
    }
  }
  pcVar8 = &DAT_0019324c;
  do {
    iVar2 = (int)*pcVar10;
    if (iVar2 - 0x41U < 0x1a) {
      iVar2 = iVar2 + 0x20;
    }
    cVar1 = *pcVar8;
    iVar9 = (int)cVar1;
    if (iVar9 - 0x41U < 0x1a) {
      iVar9 = iVar9 + 0x20;
    }
    if (iVar9 != iVar2) {
      uVar5 = (*(code *)0xf98944217b8b4400)(s_504_Command_not_implemented_for_t_0019338c);
      (*(code *)0x44d2844501e28341)
                (*(undefined4 *)(param_1 + 8),s_504_Command_not_implemented_for_t_0019338c,uVar5,
                 0x20000);
      return;
    }
    pcVar10 = pcVar10 + 1;
    pcVar8 = pcVar8 + 1;
  } while (cVar1 != '\0');
  if ((puVar4 != (undefined1 *)0x0) && (uVar6 = (*(code *)0xf98944217b8b4400)(puVar4), uVar6 < 5)) {
    local_2e = 0x30;
    local_2a = 0;
    (*(code *)0x7703f98000000f20)(&local_2e,puVar4,4);
    uVar3 = (*(code *)0xb60f448d75c7394c)(&local_2e,0,8);
    if ((uVar3 < 0x1000) && (uVar3 != 0xffffffff)) {
      pcVar10 = s_200_Command_okay__00192f27;
      *(uint *)(param_1 + 0xd4c) = uVar3;
      uVar5 = (*(code *)0xf98944217b8b4400)(s_200_Command_okay__00192f27);
      goto LAB_0018fa31;
    }
  }
  pcVar10 = s_501_Syntax_error_in_arguments__00193334;
  uVar5 = (*(code *)0xf98944217b8b4400)(s_501_Syntax_error_in_arguments__00193334);
LAB_0018fa31:
  (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),pcVar10,uVar5,0x20000);
  return;
}

