/*
 * GoldHEN 2.4b18.14 reconstruction -- ksdk_offsets_dispatch
 * address:    0x106524
 * size:       659 bytes, 181 instructions, 68 blocks
 * confidence: high (verified-analysis)
 * name grade: proven -- verified by native analysis of the extracted table
 * evidence:   writes the 77-entry KSDK offset table; verified by native execution
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// ksdk_offsets_dispatch @ 00106524
// undefined ksdk_offsets_dispatch()


undefined4 * ksdk_offsets_dispatch(undefined4 *param_1,ushort param_2)

{
  long lVar1;
  undefined4 *puVar2;
  
  if ((param_2 & 0xfffd) == 0x1f9) {
    sub_10c6ad();
  }
  else if (param_2 == 0x29f) {
    sub_10ccad();
  }
  else if (param_2 == 0x2a0) {
    sub_10d2cd();
  }
  else if ((ushort)(param_2 - 700) < 3) {
    sub_10d8ed();
  }
  else if (param_2 == 0x2ee) {
    sub_10df14();
  }
  else if (param_2 == 0x2ef) {
    sub_10e558();
  }
  else if (param_2 == 0x2f3) {
    sub_10eb9c();
  }
  else if (param_2 == 800) {
    sub_10f1c3();
  }
  else if (param_2 == 0x321) {
    sub_10f7e4();
  }
  else if (param_2 == 0x323) {
    sub_10fe22();
  }
  else if (param_2 == 0x352) {
    sub_110460();
  }
  else if (param_2 == 0x354) {
    sub_110a9e();
  }
  else if (param_2 == 900) {
    sub_1110dc();
  }
  else if (param_2 == 0x387) {
    sub_1116fd();
  }
  else if (param_2 == 0x388) {
    sub_111d3b();
  }
  else if (param_2 == 0x3b6) {
    sub_112379();
  }
  else if (param_2 == 0x3b7) {
    sub_1129b1();
  }
  else if (param_2 == 0x3c0) {
    sub_112fe9();
  }
  else if (param_2 == 1000) {
    sub_1069ab();
  }
  else if (param_2 == 0x3e9) {
    sub_106fc6();
  }
  else if (param_2 == 0x41a) {
    sub_1075e1();
  }
  else if ((ushort)(param_2 - 0x42e) < 2) {
    sub_107c13();
  }
  else if (param_2 == 0x44c) {
    sub_108245();
  }
  else if (param_2 == 0x44e) {
    sub_10887d();
  }
  else if ((param_2 - 0x47e & 0xfffd) == 0) {
    sub_108eb5();
  }
  else if ((param_2 & 0xfffd) == 0x4b0) {
    sub_1094ed();
  }
  else if ((param_2 - 0x4e2 & 0xfffd) == 0) {
    sub_109b25();
  }
  else if (param_2 == 0x514) {
    sub_10a15d();
  }
  else if ((param_2 - 0x516 & 0xfffd) == 0) {
    sub_10a795();
  }
  else if (param_2 == 0x546) {
    sub_10adcd();
  }
  else if (param_2 == 0x548) {
    sub_10b405();
  }
  else if (param_2 == 0x578) {
    sub_10ba3d();
  }
  else if (param_2 == 0x57a) {
    sub_10c075();
  }
  else {
    puVar2 = param_1;
    for (lVar1 = 0x4d; lVar1 != 0; lVar1 = lVar1 + -1) {
      *puVar2 = 0;
      puVar2 = puVar2 + 1;
    }
  }
  return param_1;
}

