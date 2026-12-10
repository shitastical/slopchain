/*
 * GoldHEN 2.4b18.14 reconstruction -- cheat_gold_hen_legacy
 * address:    0x115052
 * size:       771 bytes, 189 instructions, 43 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('GoldHEN_Cheat' is referenced only from this function)
 * evidence:   GoldHEN_Cheat | Legacy_Cheat
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// cheat_gold_hen_legacy @ 00115052
// undefined cheat_gold_hen_legacy()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

bool cheat_gold_hen_legacy(void)

{
  ushort uVar1;
  bool bVar2;
  int iVar3;
  long lVar4;
  ulong uVar5;
  ulong uVar6;
  ulong uVar7;
  long lVar8;
  ulong uVar9;
  ulong uVar10;
  long lVar11;
  bool bVar12;
  long local_48;
  int local_40;
  undefined4 uStack_3c;
  
  s__text__ZN10LinkedListI11CheatOff_00189d46._34_4_ = ps2_emu_compiler_self();
  if (-1 < (int)s__text__ZN10LinkedListI11CheatOff_00189d46._34_4_) {
    (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)(&local_48,0,0x10);
    iVar3 = sub_11b1df((long)(int)s__text__ZN10LinkedListI11CheatOff_00189d46._34_4_,4,&local_48);
    if ((iVar3 == 0) &&
       (local_48 = (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(local_40 * 0x3a),
       local_48 != 0)) {
      iVar3 = sub_11b1df((long)(int)s__text__ZN10LinkedListI11CheatOff_00189d46._34_4_,4,&local_48
                          );
      if (iVar3 != 0) {
        (*ram0x0018a690)();
        return false;
      }
      bVar12 = *(long *)(local_48 + 0x5a) == 0x4000;
      if (bVar12) {
        s__text__ZN10LinkedListI11CheatCre_00189d19[0x17] = '\0';
        s__text__ZN10LinkedListI11CheatCre_00189d19[0x18] = '@';
        s__text__ZN10LinkedListI11CheatCre_00189d19[0x19] = '\0';
        s__text__ZN10LinkedListI11CheatCre_00189d19[0x1a] = '\0';
        s__text__ZN10LinkedListI11CheatCre_00189d19[0x1b] = '\0';
        s__text__ZN10LinkedListI11CheatCre_00189d19[0x1c] = '\0';
        s__text__ZN10LinkedListI11CheatCre_00189d19[0x1d] = '\0';
        s__text__ZN10LinkedListI11CheatCre_00189d19[0x1e] = '\0';
      }
      for (uVar7 = 0; uVar7 < CONCAT44(uStack_3c,local_40); uVar7 = (ulong)((int)uVar7 + 1)) {
        iVar3 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                          (local_48 + uVar7 * 0x3a,s_GoldHEN_Cheat_00184fd0);
        if ((iVar3 == 0) &&
           (lVar4 = uVar7 * 0x3a + local_48, lVar8 = *(long *)(lVar4 + 0x20),
           *(long *)(lVar4 + 0x28) - lVar8 == 0x10000)) {
          bVar2 = true;
          s__text__ZN10LinkedListI11CheatCre_00189d19._31_8_ = lVar8;
          goto LAB_00115159;
        }
      }
      bVar2 = false;
LAB_00115159:
      uVar7 = 0;
      while (iVar3 = (int)uVar7, uVar7 < CONCAT44(uStack_3c,local_40)) {
        lVar8 = uVar7 * 0x3a;
        if (*(long *)(local_48 + 0x20 + lVar8) == 0x400000) {
          s__text__ZN10LinkedListI9CheatItem_00189d73[0x15] = '\0';
          s__text__ZN10LinkedListI9CheatItem_00189d73[0x16] = '\0';
          s__text__ZN10LinkedListI9CheatItem_00189d73[0x17] = '@';
          s__text__ZN10LinkedListI9CheatItem_00189d73[0x18] = '\0';
          s__text__ZN10LinkedListI9CheatItem_00189d73[0x19] = '\0';
          s__text__ZN10LinkedListI9CheatItem_00189d73[0x1a] = '\0';
          s__text__ZN10LinkedListI9CheatItem_00189d73[0x1b] = '\0';
          s__text__ZN10LinkedListI9CheatItem_00189d73[0x1c] = '\0';
          if (iVar3 == 0) {
            s__text__ZN10LinkedListI9CheatItem_00189d73[0x15] = '\0';
            s__text__ZN10LinkedListI9CheatItem_00189d73[0x16] = '\0';
            s__text__ZN10LinkedListI9CheatItem_00189d73[0x17] = '@';
            s__text__ZN10LinkedListI9CheatItem_00189d73[0x18] = '\0';
            s__text__ZN10LinkedListI9CheatItem_00189d73[0x19] = '\0';
            s__text__ZN10LinkedListI9CheatItem_00189d73[0x1a] = '\0';
            s__text__ZN10LinkedListI9CheatItem_00189d73[0x1b] = '\0';
            s__text__ZN10LinkedListI9CheatItem_00189d73[0x1c] = '\0';
            return false;
          }
          if (s__text__ZN10LinkedListI9CheatItem_00189d73._29_8_ != 0) {
            (*ram0x0018a690)();
          }
          s__text__ZN10LinkedListI9CheatItem_00189d73._29_8_ =
               (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a692._6_8_)(800);
          (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)
                    (s__text__ZN10LinkedListI9CheatItem_00189d73._29_8_,0,800);
          s__text__ZN10LinkedListI9CheatItem_00189d73[0x25] = '\0';
          s__text__ZN10LinkedListI9CheatItem_00189d73[0x26] = '\0';
          s__text__ZN10LinkedListI9CheatItem_00189d73[0x27] = '\0';
          s__text__ZN10LinkedListI9CheatItem_00189d73[0x28] = '\0';
          do {
            if ((uint)(local_40 - iVar3) <= (uint)uVar7) {
              (*ram0x0018a690)();
              if (!bVar12) {
                s__text__ZN10LinkedListI11CheatCre_00189d19._23_8_ =
                     sub_114b9e(0,0x80000,s_Legacy_Cheat_00184fde);
              }
              if (bVar2) {
                s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] = sub_114dca();
                s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x33] = sub_114fe6();
              }
              else {
                s__text__ZN10LinkedListI11CheatCre_00189d19._31_8_ =
                     sub_114b9e(0x100000,0x10000,s_GoldHEN_Cheat_00184fd0);
              }
              return s__text__ZN10LinkedListI9CheatItem_00189d73._21_8_ == 0x400000;
            }
            lVar4 = local_48 + lVar8;
            uVar1 = *(ushort *)(lVar4 + 0x38);
            if ((uVar1 != 7) && ((uVar1 & 1) != 0)) {
              lVar11 = *(long *)(lVar4 + 0x20);
              uVar5 = *(long *)(lVar4 + 0x28) - lVar11;
              uVar10 = 0x8000000;
              if ((uVar1 & 5) == 5) {
                uVar10 = uVar5;
              }
              while (uVar5 != 0) {
                uVar6 = uVar5;
                uVar9 = 0;
                if (uVar10 <= uVar5) {
                  uVar6 = uVar10;
                  uVar9 = uVar5 - uVar10;
                }
                uVar5 = uVar9;
                if ((ulong)(uint)s__text__ZN10LinkedListI9CheatItem_00189d73._37_4_ % 100 == 99) {
                  s__text__ZN10LinkedListI9CheatItem_00189d73._29_8_ =
                       (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._19_8_)
                                 (s__text__ZN10LinkedListI9CheatItem_00189d73._29_8_,
                                  (ulong)(uint)s__text__ZN10LinkedListI9CheatItem_00189d73._37_4_ *
                                  8 + 800);
                  (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._62_8_)
                            (s__text__ZN10LinkedListI9CheatItem_00189d73._29_8_ +
                             (ulong)(uint)s__text__ZN10LinkedListI9CheatItem_00189d73._37_4_ * 8,0,
                             800);
                }
                uVar9 = (ulong)(uint)s__text__ZN10LinkedListI9CheatItem_00189d73._37_4_;
                s__text__ZN10LinkedListI9CheatItem_00189d73._37_4_ =
                     s__text__ZN10LinkedListI9CheatItem_00189d73._37_4_ + 1;
                *(long *)(s__text__ZN10LinkedListI9CheatItem_00189d73._29_8_ + uVar9 * 8) = lVar11;
                if (0x400 < (uint)s__text__ZN10LinkedListI9CheatItem_00189d73._37_4_) break;
                lVar11 = lVar11 + uVar6;
              }
            }
            uVar7 = (ulong)((uint)uVar7 + 1);
            lVar8 = lVar8 + 0x3a;
          } while( true );
        }
        uVar7 = (ulong)(iVar3 + 1);
      }
    }
  }
  return false;
}

