/*
 * GoldHEN 2.4b18.14 reconstruction -- hen_spoof
 * address:    0x126bd0
 * size:       136 bytes, 44 instructions, 5 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('HEN %x.%02x' is referenced only from this function)
 * evidence:   HEN %x.%02x | HEN %x.%02x / Spoof %x.%02x
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// hen_spoof @ 00126bd0
// undefined hen_spoof()


void hen_spoof(void)

{
  uint uVar1;
  uint uVar2;
  uint uVar3;
  undefined1 auStack_68 [88];
  
  uVar1 = kern_sdk();
  uVar2 = machdep_upd();
  uVar3 = uVar1 >> 0x18;
  if ((uVar3 == uVar2 >> 0x18) && ((char)(uVar2 >> 0x10) == (char)(uVar1 >> 0x10))) {
    (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._3_8_)
              (auStack_68,s_HEN__x__02x_00188b30,uVar3,uVar1 >> 0x10 & 0xff);
  }
  else {
    (*(code *)s__text__ZN8Metadata8GetValueIPvEE_0018a66d._3_8_)
              (auStack_68,s_HEN__x__02x___Spoof__x__02x_00188b3c,uVar2 >> 0x18,uVar2 >> 0x10 & 0xff,
               uVar3,uVar1 >> 0x10 & 0xff);
  }
  software_info_sce_vsh(auStack_68);
  return;
}

