/*
 * GoldHEN 2.4b18.14 reconstruction -- ftp_shutting
 * address:    0x192ae4
 * size:       79 bytes, 25 instructions, 5 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('FTP is shutting down...' is referenced only from this function)
 * evidence:   FTP is shutting down...
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// ftp_shutting @ 00192ae4
// undefined ftp_shutting()


/* WARNING: Removing unreachable block (ram,0x00192af5) */

undefined8 ftp_shutting(int param_1)

{
                    /* WARNING: Read-only address (ram,0x00193e7c) is written */
  uRam0000000000193e7c = 0;
  if (param_1 == 0) {
    ftp_sub_1920e4(s_FTP_is_shutting_down____00193ca3);
    sub_191ec4();
    return 0;
  }
  sub_191ec4();
  return 0;
}

