/*
 * GoldHEN 2.4b18.14 reconstruction -- gold_hen_kef
 * address:    0x121624
 * size:       131 bytes, 39 instructions, 8 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   GoldHEN_KEF
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// gold_hen_kef @ 00121624
// undefined gold_hen_kef()


undefined8 gold_hen_kef(void)

{
  int iVar1;
  undefined8 uVar2;
  undefined8 in_RCX;
  
  iVar1 = (*(code *)s__text__ZN4Mono6InvokeIvJPvEEET_S_0018a815._27_8_)
                    (&DAT_0018aa28,s_GoldHEN_KEF_00187d0f,0x120,0,0);
  if (iVar1 < 0) {
    iVar1 = (*(code *)s__text__ZN4Mono6InvokeIvJPvEEET_S_0018a815._19_8_)
                      (&DAT_0018aa28,s_GoldHEN_KEF_00187d0f);
    if (iVar1 < 0) {
      return in_RCX;
    }
  }
  if (DAT_0018aa49 != '\0') {
    ftp_gold_hen_kef(0);
  }
  if (DAT_0018aa48 != '\0') {
    binloader_gold_hen_bin_loader_load(0);
  }
  sub_11b257(DAT_0018aa4a);
  uVar2 = sub_11b3fd(DAT_0018aaa6);
  return uVar2;
}

