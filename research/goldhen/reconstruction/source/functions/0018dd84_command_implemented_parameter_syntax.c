/*
 * GoldHEN 2.4b18.14 reconstruction -- command_implemented_parameter_syntax
 * address:    0x18dd84
 * size:       151 bytes, 42 instructions, 6 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   504 Command not implemented for that parameter.
 | 501 Syntax error in arguments.

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// command_implemented_parameter_syntax @ 0018dd84
// undefined command_implemented_parameter_syntax()


void command_implemented_parameter_syntax(long param_1)

{
  long lVar1;
  undefined8 uVar2;
  char *pcVar3;
  
  if (*(long *)(param_1 + 0x538) == 0) {
    pcVar3 = s_501_Syntax_error_in_arguments__00193334;
  }
  else {
    lVar1 = (*(code *)0xb8f88041f8e08341)(*(long *)(param_1 + 0x538),&DAT_00192fc5);
    if (lVar1 == *(long *)(param_1 + 0x538)) {
      uVar2 = (*(code *)0x88cd8941c8894108)(lVar1,0x20);
      unique_modify_unix_owner(param_1,uVar2);
      return;
    }
    pcVar3 = s_504_Command_not_implemented_for_t_0019338c;
  }
  uVar2 = (*(code *)0xf98944217b8b4400)(pcVar3);
  (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),pcVar3,uVar2,0x20000);
  return;
}

