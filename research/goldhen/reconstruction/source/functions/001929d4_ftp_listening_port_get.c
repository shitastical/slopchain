/*
 * GoldHEN 2.4b18.14 reconstruction -- ftp_listening_port_get
 * address:    0x1929d4
 * size:       250 bytes, 76 instructions, 13 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('FTP listening on\nIP %s port %i' is referenced only from this function)
 * evidence:   FTP listening on
IP %s port %i | FTP failed to get IP.
Aborting...
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// ftp_listening_port_get @ 001929d4
// undefined ftp_listening_port_get()


/* WARNING: Removing unreachable block (ram,0x00192a04) */
/* WARNING: Removing unreachable block (ram,0x00192a20) */
/* WARNING: Removing unreachable block (ram,0x00192a39) */
/* WARNING: Removing unreachable block (ram,0x00192a34) */
/* WARNING: Removing unreachable block (ram,0x00192a94) */
/* WARNING: Removing unreachable block (ram,0x00192a98) */
/* WARNING: Removing unreachable block (ram,0x00192acc) */
/* WARNING: Removing unreachable block (ram,0x00192a9c) */
/* WARNING: Removing unreachable block (ram,0x00192a51) */
/* WARNING: Removing unreachable block (ram,0x00192ab4) */
/* WARNING: Removing unreachable block (ram,0x00192a69) */

undefined8 ftp_listening_port_get(void)

{
  uRam0000000000193e7c = 0xb941f631;
                    /* WARNING: Read-only address (ram,0x00193e7c) is written */
  return 0;
}

