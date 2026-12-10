/*
 * GoldHEN 2.4b18.14 reconstruction -- self
 * address:    0x18c194
 * size:       113 bytes, 33 instructions, 6 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('.self' is referenced only from this function)
 * evidence:   .self
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// self @ 0018c194
// undefined self()


bool self(undefined8 param_1)

{
  int iVar1;
  
  iVar1 = sub_18c934(param_1,s_libkernel_web_sprx_00193843 + 0xd);
  if (iVar1 == 0) {
    iVar1 = sub_18c934(param_1,&DAT_00192e74);
    if (iVar1 == 0) {
      iVar1 = sub_18c934(param_1,s__self_00192e79);
      if (iVar1 == 0) {
        iVar1 = sub_18c934(param_1,&DAT_00192e7f);
        if (iVar1 == 0) {
          iVar1 = sub_18c934(param_1,&DAT_00192e84);
          return iVar1 != 0;
        }
      }
    }
  }
  return true;
}

