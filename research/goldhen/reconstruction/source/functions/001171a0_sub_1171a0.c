/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_1171a0
 * address:    0x1171a0
 * size:       540 bytes, 122 instructions, 26 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_1171a0 @ 001171a0
// undefined sub_1171a0()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong sub_1171a0(undefined1 param_1)

{
  char *pcVar1;
  undefined8 uVar2;
  int iVar3;
  uint uVar4;
  ulong uVar5;
  long in_stack_00000008;
  long in_stack_00000010;
  long in_stack_00000018;
  long in_stack_00000020;
  undefined1 local_39 [9];
  
  uVar2 = s__text__ZN10LinkedListI11CheatCre_00189d19._31_8_;
  if (((in_stack_00000008 != 0 && in_stack_00000010 != 0) && in_stack_00000018 != 0) &&
     (in_stack_00000020 != 0)) {
    if (s__text__ZN10LinkedListI11CheatOff_00189d46._34_4_ != -1) {
      ps2_emu_compiler_self();
      iVar3 = sub_11b1bb((long)(int)s__text__ZN10LinkedListI11CheatOff_00189d46._34_4_,uVar2,
                           local_39,1,0);
      if ((((iVar3 == 0) && (s__text__ZN10LinkedListI11CheatOff_00189d46._2_8_ != 0)) &&
          (s__text__ZN10LinkedListI11CheatOff_00189d46._10_8_ != 0)) &&
         (((s__text__ZN10LinkedListI9CheatItem_00189d73._5_8_ != 0 && (ram0x00189d70 != 0)) &&
          ((iVar3 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                              (s__text__ZN10LinkedListI11CheatOff_00189d46._2_8_,in_stack_00000008),
           iVar3 == 0 &&
           (iVar3 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                              (s__text__ZN10LinkedListI11CheatOff_00189d46._10_8_,in_stack_00000010)
           , iVar3 == 0)))))) {
        uVar5 = CONCAT71(SUB87(uVar2,1),1);
        iVar3 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                          (s__text__ZN10LinkedListI9CheatItem_00189d73._5_8_,ram0x00189d70);
        if (iVar3 == 0) goto LAB_001173aa;
      }
    }
    sub_1148b4();
    if (s__text__ZN10LinkedListI11CheatOff_00189d46._2_8_ != 0) {
      (*ram0x0018a690)();
      s__text__ZN10LinkedListI11CheatOff_00189d46[2] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[3] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[4] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[5] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[6] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[7] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[8] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[9] = '\0';
    }
    if (s__text__ZN10LinkedListI11CheatOff_00189d46._10_8_ != 0) {
      (*ram0x0018a690)();
      s__text__ZN10LinkedListI11CheatOff_00189d46[10] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[0xb] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[0xc] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[0xd] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[0xe] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[0xf] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[0x10] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[0x11] = '\0';
    }
    if (s__text__ZN10LinkedListI11CheatOff_00189d46._18_8_ != 0) {
      (*ram0x0018a690)();
      s__text__ZN10LinkedListI11CheatOff_00189d46[0x12] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[0x13] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[0x14] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[0x15] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[0x16] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[0x17] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[0x18] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[0x19] = '\0';
    }
    if (s__text__ZN10LinkedListI11CheatOff_00189d46._26_8_ != 0) {
      (*ram0x0018a690)();
      s__text__ZN10LinkedListI11CheatOff_00189d46[0x1a] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[0x1b] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[0x1c] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[0x1d] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[0x1e] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[0x1f] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[0x20] = '\0';
      s__text__ZN10LinkedListI11CheatOff_00189d46[0x21] = '\0';
    }
    s__text__ZN10LinkedListI11CheatOff_00189d46._2_8_ =
         (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._24_8_)(in_stack_00000008);
    s__text__ZN10LinkedListI11CheatOff_00189d46._10_8_ =
         (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._24_8_)(in_stack_00000010);
    s__text__ZN10LinkedListI11CheatOff_00189d46._18_8_ =
         (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._24_8_)(in_stack_00000018);
    s__text__ZN10LinkedListI11CheatOff_00189d46._26_8_ =
         (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._24_8_)(in_stack_00000020);
    iVar3 = cheat_gold_hen_legacy();
    if (iVar3 != 0) {
      uVar4 = config_json_gold_hen_cheats_parse(param_1);
      uVar5 = (ulong)uVar4;
      if ((char)uVar4 == '\0') {
        pcVar1 = s__text__ZN4Mono12Get_PropertyIPvE_00189d9d +
                 (ulong)(byte)s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] * 0xa0 + 3;
        pcVar1[0] = '\0';
        pcVar1[1] = '\0';
        pcVar1[2] = '\0';
        pcVar1[3] = '\0';
      }
      else {
        register0x00000000 =
             (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._24_8_)
                       (s__text__ZN10LinkedListI9CheatItem_00189d73._5_8_);
      }
      goto LAB_001173aa;
    }
  }
  uVar5 = 0;
LAB_001173aa:
  return uVar5 & 0xffffffff;
}

