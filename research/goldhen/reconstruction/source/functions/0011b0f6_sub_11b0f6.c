/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_11b0f6
 * address:    0x11b0f6
 * size:       135 bytes, 30 instructions, 3 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_11b0f6 @ 0011b0f6
// undefined sub_11b0f6()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void sub_11b0f6(void)

{
  uint uVar1;
  undefined8 uVar2;
  
  register0x00000000 = sysinfo_sub_11bfa7();
  sub_11afdc();
  uVar1 = machdep_upd();
  s__text__ZN4Mono12Set_PropertyIN5L_0018a318[0x4c] = '\0';
  s__text__ZN4Mono12Set_PropertyIN5L_0018a318[0x4d] = '\0';
  s__text__ZN4Mono12Set_PropertyIN5L_0018a318[0x4e] = '\0';
  s__text__ZN4Mono12Set_PropertyIN5L_0018a318[0x4f] = '\0';
  s__text__ZN4Mono12Set_PropertyIN5L_0018a318._72_4_ =
       (uint)((uVar1 >> 0x10 & 0xfffffffd) != 0x505) * 8 + 0x58;
  if (s__text__ZN12Game_Overlay16Update__0018a375._27_8_ != 0) {
    uVar2 = sub_11c085(0x40);
    sub_118ef4(uVar2,1);
    s__text__ZN4Mono12Set_PropertyIN5L_0018a318._80_8_ = uVar2;
    sub_118dd0(uVar2,s__text__ZN12Game_Overlay16Update__0018a375._27_8_,sub_11b064);
    return;
  }
  return;
}

