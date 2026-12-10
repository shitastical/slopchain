/*
 * GoldHEN 2.4b18.14 reconstruction -- ftp_gold_hen_kef
 * address:    0x1214fc
 * size:       102 bytes, 26 instructions, 7 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   GoldHEN_FTP_KEF | id_goldhen_toggle_ftp
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// ftp_gold_hen_kef @ 001214fc
// undefined ftp_gold_hen_kef()


void ftp_gold_hen_kef(char param_1)

{
  int iVar1;
  undefined8 uVar2;
  undefined8 local_10;
  
  iVar1 = (*(code *)s__text__ZN4Mono6InvokeIvJPvEEET_S_0018a815._19_8_)
                    (&local_10,s_GoldHEN_FTP_KEF_00187ce9);
  if (iVar1 < 0) {
    DAT_0018aa49 = '\0';
    sysinfo_gold_hen_config_ini_patches_121f44();
    if (param_1 != '\0') {
      overlay_uimanager_sce_vsh_shell_1272e0(s_id_goldhen_toggle_ftp_00186bb4);
    }
  }
  else {
    uVar2 = 1;
    if (DAT_0018aa49 == '\0') {
      uVar2 = 0x10;
    }
    (*(code *)s__text__ZN4Mono6InvokeIvJPvEEET_S_0018a815._11_8_)(local_10,uVar2);
  }
  return;
}

