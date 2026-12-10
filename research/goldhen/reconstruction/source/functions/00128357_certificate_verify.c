/*
 * GoldHEN 2.4b18.14 reconstruction -- certificate_verify
 * address:    0x128357
 * size:       33 bytes, 12 instructions, 3 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('CERTIFICATE_VERIFY_FAILED' is referenced only from this function)
 * evidence:   CERTIFICATE_VERIFY_FAILED
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// certificate_verify @ 00128357
// undefined certificate_verify()


undefined1  [16] certificate_verify(long param_1,undefined8 param_2,ulong param_3)

{
  undefined1 auVar1 [16];
  undefined8 in_RAX;
  long lVar2;
  undefined1 auVar3 [16];
  
  if (param_1 != 0) {
    lVar2 = sub_127e37(param_1,s_CERTIFICATE_VERIFY_FAILED_00188d78);
    auVar3._1_7_ = (undefined7)((ulong)lVar2 >> 8);
    auVar3[0] = lVar2 != 0;
    auVar3._8_8_ = in_RAX;
    return auVar3;
  }
  auVar1._8_8_ = 0;
  auVar1._0_8_ = param_3;
  return auVar1 << 0x40;
}

