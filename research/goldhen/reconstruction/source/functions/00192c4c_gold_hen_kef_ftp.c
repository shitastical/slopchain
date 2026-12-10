/*
 * GoldHEN 2.4b18.14 reconstruction -- gold_hen_kef_ftp
 * address:    0x192c4c
 * size:       173 bytes, 53 instructions, 7 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('GoldHEN_KEF_Thread' is referenced only from this function)
 * evidence:   GoldHEN_KEF | GoldHEN_FTP_KEF | GoldHEN_KEF_Thread
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// gold_hen_kef_ftp @ 00192c4c
// undefined gold_hen_kef_ftp()


void gold_hen_kef_ftp(void)

{
  int iVar1;
  
  iVar1 = (*(code *)0x4017e0c14101b1c6)(0x1940b4,s_GoldHEN_KEF_00193cbb,0x120,0,0);
  if (((-1 < iVar1) ||
      (iVar1 = (*(code *)0x244c8903f9c10d4b)(0x1940b4,s_GoldHEN_KEF_00193cbb), -1 < iVar1)) &&
     ((iVar1 = (*(code *)0x4017e0c14101b1c6)(0x1940ac,s_GoldHEN_FTP_KEF_00193cc7,0x120,0,0),
      -1 < iVar1 ||
      (iVar1 = (*(code *)0x244c8903f9c10d4b)(0x1940ac,s_GoldHEN_FTP_KEF_00193cc7), -1 < iVar1)))) {
    (*(code *)0x4020e68341f68941)(0x1940bc,0,&LAB_00192b3c,0,s_GoldHEN_KEF_Thread_00193cd7);
    return;
  }
  return;
}

