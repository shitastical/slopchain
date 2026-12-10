/*
 * GoldHEN 2.4b18.14 reconstruction -- eboot_bin
 * address:    0x1147fa
 * size:       107 bytes, 24 instructions, 3 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('eboot.bin' is referenced only from this function)
 * evidence:   eboot.bin | %s_%s_%s
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// eboot_bin @ 001147fa
// undefined eboot_bin()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void eboot_bin(undefined8 param_1)

{
  int iVar1;
  
  iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                    (s__text__ZN10LinkedListI9CheatItem_00189d73._5_8_,s_eboot_bin_00184fb3);
  if (iVar1 == 0) {
                    /* WARNING: Could not recover jumptable at 0x0011483f. Too many branches */
                    /* WARNING: Treating indirect jump as call */
    (*ram0x0018a668)(param_1,0x100,s__s__s__s_00184fbd + 3,
                     s__text__ZN10LinkedListI11CheatOff_00189d46._2_8_,
                     s__text__ZN10LinkedListI11CheatOff_00189d46._10_8_);
    return;
  }
                    /* WARNING: Could not recover jumptable at 0x00114862. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*ram0x0018a668)(param_1,0x100,s__s__s__s_00184fbd,
                   s__text__ZN10LinkedListI11CheatOff_00189d46._2_8_,
                   s__text__ZN10LinkedListI11CheatOff_00189d46._10_8_,
                   s__text__ZN10LinkedListI9CheatItem_00189d73._5_8_);
  return;
}

