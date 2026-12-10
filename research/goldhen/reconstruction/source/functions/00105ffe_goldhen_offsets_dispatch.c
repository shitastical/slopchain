/*
 * GoldHEN 2.4b18.14 reconstruction -- goldhen_offsets_dispatch
 * address:    0x105ffe
 * size:       659 bytes, 181 instructions, 68 blocks
 * confidence: high (verified-analysis)
 * name grade: proven -- verified by native analysis of the extracted table
 * evidence:   writes the 114-entry GoldHEN offset table; verified by native execution
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// goldhen_offsets_dispatch @ 00105ffe
// undefined goldhen_offsets_dispatch()


undefined4 * goldhen_offsets_dispatch(undefined4 *param_1,ushort param_2)

{
  long lVar1;
  undefined4 *puVar2;
  
  if ((param_2 & 0xfffd) == 0x1f9) {
    sub_10c92d();
  }
  else if (param_2 == 0x29f) {
    sub_10cf2d();
  }
  else if (param_2 == 0x2a0) {
    sub_10d54d();
  }
  else if ((ushort)(param_2 - 700) < 3) {
    sub_10db6d();
  }
  else if (param_2 == 0x2ee) {
    sub_10e194();
  }
  else if (param_2 == 0x2ef) {
    sub_10e7d8();
  }
  else if (param_2 == 0x2f3) {
    sub_10ee1c();
  }
  else if (param_2 == 800) {
    sub_10f443();
  }
  else if (param_2 == 0x321) {
    sub_10fa64();
  }
  else if (param_2 == 0x323) {
    sub_1100a2();
  }
  else if (param_2 == 0x352) {
    sub_1106e0();
  }
  else if (param_2 == 0x354) {
    sub_110d1e();
  }
  else if (param_2 == 900) {
    sub_11135c();
  }
  else if (param_2 == 0x387) {
    sub_11197d();
  }
  else if (param_2 == 0x388) {
    sub_111fbb();
  }
  else if (param_2 == 0x3b6) {
    sub_1125f9();
  }
  else if (param_2 == 0x3b7) {
    sub_112c31();
  }
  else if (param_2 == 0x3c0) {
    sub_113269();
  }
  else if (param_2 == 1000) {
    sub_106c2b();
  }
  else if (param_2 == 0x3e9) {
    sub_107246();
  }
  else if (param_2 == 0x41a) {
    sub_107861();
  }
  else if ((ushort)(param_2 - 0x42e) < 2) {
    sub_107e93();
  }
  else if (param_2 == 0x44c) {
    sub_1084c5();
  }
  else if (param_2 == 0x44e) {
    sub_108afd();
  }
  else if ((param_2 - 0x47e & 0xfffd) == 0) {
    sub_109135();
  }
  else if ((param_2 & 0xfffd) == 0x4b0) {
    sub_10976d();
  }
  else if ((param_2 - 0x4e2 & 0xfffd) == 0) {
    sub_109da5();
  }
  else if (param_2 == 0x514) {
    sub_10a3dd();
  }
  else if ((param_2 - 0x516 & 0xfffd) == 0) {
    sub_10aa15();
  }
  else if (param_2 == 0x546) {
    sub_10b04d();
  }
  else if (param_2 == 0x548) {
    sub_10b685();
  }
  else if (param_2 == 0x578) {
    sub_10bcbd();
  }
  else if (param_2 == 0x57a) {
    sub_10c2f5();
  }
  else {
    puVar2 = param_1;
    for (lVar1 = 0x72; lVar1 != 0; lVar1 = lVar1 + -1) {
      *puVar2 = 0;
      puVar2 = puVar2 + 1;
    }
  }
  return param_1;
}

