/*
 * GoldHEN 2.4b18.14 reconstruction -- crypto_self_decryption_enabled_disabled
 * address:    0x18e2cc
 * size:       139 bytes, 40 instructions, 3 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('200 SELF decryption enabled.\r\n' is referenced only from this function)
 * evidence:   200 SELF decryption enabled.
 | 200 SELF decryption disabled.

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// crypto_self_decryption_enabled_disabled @ 0018e2cc
// undefined crypto_self_decryption_enabled_disabled()


void crypto_self_decryption_enabled_disabled(long param_1)

{
  undefined8 uVar1;
  
  if (DAT_00193d58 == 0) {
    uVar1 = (*(code *)0xf98944217b8b4400)(s_200_SELF_decryption_enabled__00193464);
    (*(code *)0x44d2844501e28341)
              (*(undefined4 *)(param_1 + 8),s_200_SELF_decryption_enabled__00193464,uVar1,0x20000);
    DAT_00193d58 = 1;
    return;
  }
  uVar1 = (*(code *)0xf98944217b8b4400)(s_200_SELF_decryption_disabled__00193484);
  (*(code *)0x44d2844501e28341)
            (*(undefined4 *)(param_1 + 8),s_200_SELF_decryption_disabled__00193484,uVar1,0x20000);
  DAT_00193d58 = 0;
  return;
}

