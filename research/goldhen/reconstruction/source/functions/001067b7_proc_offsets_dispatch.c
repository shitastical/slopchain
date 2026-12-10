/*
 * GoldHEN 2.4b18.14 reconstruction -- proc_offsets_dispatch
 * address:    0x1067b7
 * size:       500 bytes, 143 instructions, 67 blocks
 * confidence: high (verified-analysis)
 * name grade: proven -- verified by native analysis of the extracted table
 * evidence:   returns the 4-entry proc offset pair; verified by native execution
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// proc_offsets_dispatch @ 001067b7
// undefined proc_offsets_dispatch()


undefined8 proc_offsets_dispatch(ushort param_1)

{
  undefined8 uVar1;
  
  if ((param_1 & 0xfffd) == 0x1f9) {
    uVar1 = sub_10c914();
    return uVar1;
  }
  if (param_1 == 0x29f) {
    uVar1 = sub_10cf14();
    return uVar1;
  }
  if (param_1 == 0x2a0) {
    uVar1 = sub_10d534();
    return uVar1;
  }
  if ((ushort)(param_1 - 700) < 3) {
    uVar1 = sub_10db54();
    return uVar1;
  }
  if (param_1 == 0x2ee) {
    uVar1 = sub_10e17b();
    return uVar1;
  }
  if (param_1 == 0x2ef) {
    uVar1 = sub_10e7bf();
    return uVar1;
  }
  if (param_1 == 0x2f3) {
    uVar1 = sub_10ee03();
    return uVar1;
  }
  if (param_1 == 800) {
    uVar1 = sub_10f42a();
    return uVar1;
  }
  if (param_1 == 0x321) {
    uVar1 = sub_10fa4b();
    return uVar1;
  }
  if (param_1 == 0x323) {
    uVar1 = sub_110089();
    return uVar1;
  }
  if (param_1 == 0x352) {
    uVar1 = sub_1106c7();
    return uVar1;
  }
  if (param_1 == 0x354) {
    uVar1 = sub_110d05();
    return uVar1;
  }
  if (param_1 == 900) {
    uVar1 = sub_111343();
    return uVar1;
  }
  if (param_1 == 0x387) {
    uVar1 = sub_111964();
    return uVar1;
  }
  if (param_1 == 0x388) {
    uVar1 = sub_111fa2();
    return uVar1;
  }
  if (param_1 == 0x3b6) {
    uVar1 = sub_1125e0();
    return uVar1;
  }
  if (param_1 == 0x3b7) {
    uVar1 = sub_112c18();
    return uVar1;
  }
  if (param_1 == 0x3c0) {
    uVar1 = sub_113250();
    return uVar1;
  }
  if (param_1 == 1000) {
    uVar1 = sub_106c12();
    return uVar1;
  }
  if (param_1 == 0x3e9) {
    uVar1 = sub_10722d();
    return uVar1;
  }
  if (param_1 == 0x41a) {
    uVar1 = sub_107848();
    return uVar1;
  }
  if ((ushort)(param_1 - 0x42e) < 2) {
    uVar1 = sub_107e7a();
    return uVar1;
  }
  if (param_1 == 0x44c) {
    uVar1 = sub_1084ac();
    return uVar1;
  }
  if (param_1 == 0x44e) {
    uVar1 = sub_108ae4();
    return uVar1;
  }
  if ((param_1 - 0x47e & 0xfffd) == 0) {
    uVar1 = sub_10911c();
    return uVar1;
  }
  if ((param_1 & 0xfffd) == 0x4b0) {
    uVar1 = sub_109754();
    return uVar1;
  }
  if ((param_1 - 0x4e2 & 0xfffd) == 0) {
    uVar1 = sub_109d8c();
    return uVar1;
  }
  if (param_1 == 0x514) {
    uVar1 = sub_10a3c4();
    return uVar1;
  }
  if ((param_1 - 0x516 & 0xfffd) == 0) {
    uVar1 = sub_10a9fc();
    return uVar1;
  }
  if (param_1 == 0x546) {
    uVar1 = sub_10b034();
    return uVar1;
  }
  if (param_1 == 0x548) {
    uVar1 = sub_10b66c();
    return uVar1;
  }
  if (param_1 == 0x578) {
    uVar1 = sub_10bca4();
    return uVar1;
  }
  if (param_1 == 0x57a) {
    uVar1 = sub_10c2dc();
    return uVar1;
  }
  return 0;
}

