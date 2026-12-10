/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11a958
 * address:    0x11a958
 * size:       123 bytes, 27 instructions, 5 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11a958 @ 0011a958
// undefined sub_11a958()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_11a958(undefined8 param_1)

{
  undefined1 auVar1 [16];
  char cVar2;
  int iVar3;
  long lVar4;
  
  cVar2 = sub_11a93a();
  if ((cVar2 != '\0') && (s__text__ZN4Mono12Set_PropertyIN5L_0018a318._32_4_ != 0)) {
    iVar3 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                      (s__text__ZN4Mono12Set_PropertyIN5L_0018a318._40_8_,param_1);
    if (iVar3 == 0) {
      lVar4 = (*ram0x0018a7d0)();
      s__text__ZN4Mono12Set_PropertyIN5L_0018a318[0x20] = '\0';
      s__text__ZN4Mono12Set_PropertyIN5L_0018a318[0x21] = '\0';
      s__text__ZN4Mono12Set_PropertyIN5L_0018a318[0x22] = '\0';
      s__text__ZN4Mono12Set_PropertyIN5L_0018a318[0x23] = '\0';
      auVar1._8_8_ = 0;
      auVar1._0_8_ = lVar4 - s__text__ZN4Mono12Set_PropertyIN5L_0018a318._24_8_;
      s__text__ZN4Mono12Set_PropertyIN5L_0018a318._16_4_ =
           s__text__ZN4Mono12Set_PropertyIN5L_0018a318._16_4_ + SUB164(auVar1 / ZEXT816(1000000),0);
      gold_hen_game_stats_11a870(s__text__ZN4Mono12Set_PropertyIN5L_0018a318 + 0x10);
      (*ram0x0018a690)(s__text__ZN4Mono12Set_PropertyIN5L_0018a318._40_8_);
      s__text__ZN4Mono12Set_PropertyIN5L_0018a318[0x28] = '\0';
      s__text__ZN4Mono12Set_PropertyIN5L_0018a318[0x29] = '\0';
      s__text__ZN4Mono12Set_PropertyIN5L_0018a318[0x2a] = '\0';
      s__text__ZN4Mono12Set_PropertyIN5L_0018a318[0x2b] = '\0';
      s__text__ZN4Mono12Set_PropertyIN5L_0018a318[0x2c] = '\0';
      s__text__ZN4Mono12Set_PropertyIN5L_0018a318[0x2d] = '\0';
      s__text__ZN4Mono12Set_PropertyIN5L_0018a318[0x2e] = '\0';
      s__text__ZN4Mono12Set_PropertyIN5L_0018a318[0x2f] = '\0';
    }
  }
  return;
}

