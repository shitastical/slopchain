/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_114c06
 * address:    0x114c06
 * size:       212 bytes, 64 instructions, 12 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_114c06 @ 00114c06
// undefined sub_114c06()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 sub_114c06(undefined8 param_1,undefined8 param_2)

{
  int iVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  long lVar4;
  bool bVar5;
  int in_stack_00000008;
  long in_stack_00000010;
  char in_stack_00000018;
  long in_stack_00000020;
  undefined8 in_stack_00000028;
  long in_stack_00000030;
  undefined8 in_stack_00000038;
  
  uVar3 = in_stack_00000028;
  if (((char)param_2 != '\0') &&
     (bVar5 = in_stack_00000020 == 0, uVar3 = in_stack_00000038,
     in_stack_00000020 = in_stack_00000030, bVar5)) {
    uVar2 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)
                      (in_stack_00000038,param_2,0,in_stack_00000028);
    lVar4 = in_stack_00000010;
    if (in_stack_00000018 == '\0') {
      lVar4 = *(long *)(s__text__ZN10LinkedListI9CheatItem_00189d73._29_8_ +
                       (long)in_stack_00000008 * 8) + in_stack_00000010;
    }
    iVar1 = sub_11b1bb((long)(int)s__text__ZN10LinkedListI11CheatOff_00189d46._34_4_,lVar4,uVar2,
                         in_stack_00000038,0);
    if (iVar1 != 0) {
      (*ram0x0018a690)(uVar2);
      return 1;
    }
  }
  if (in_stack_00000018 == '\0') {
    in_stack_00000010 =
         *(long *)(s__text__ZN10LinkedListI9CheatItem_00189d73._29_8_ + (long)in_stack_00000008 * 8)
         + in_stack_00000010;
  }
  uVar3 = sub_11b1bb((long)(int)s__text__ZN10LinkedListI11CheatOff_00189d46._34_4_,
                       in_stack_00000010,in_stack_00000020,uVar3,1);
  return uVar3;
}

