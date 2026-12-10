// FUN_00126bd0 @ 00126bd0
// undefined FUN_00126bd0()


void FUN_00126bd0(void)

{
  uint uVar1;
  uint uVar2;
  uint uVar3;
  undefined1 auStack_68 [88];
  
  uVar1 = FUN_001277d3();
  uVar2 = FUN_0012779d();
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
  FUN_00126b72(auStack_68);
  return;
}

