/*
 * GoldHEN 2.4b18.14 reconstruction -- ftp_port
 * address:    0x18e364
 * size:       670 bytes, 146 instructions, 17 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('FTP Port %u already in use' is referenced only from this function)
 * evidence:   FTP Port %u already in use
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// ftp_port @ 0018e364
// undefined ftp_port()


/* WARNING: Removing unreachable block (ram,0x0018e59c) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 ftp_port(undefined *param_1)

{
  undefined8 uVar1;
  undefined8 uVar2;
  int iVar3;
  int iVar4;
  long lVar5;
  undefined *puVar6;
  undefined4 local_60;
  undefined4 local_5c;
  undefined2 local_58;
  undefined2 local_56;
  undefined4 local_54;
  undefined1 local_48 [24];
  
  puVar6 = &DAT_0019305a;
  if (param_1 != (undefined *)0x0) {
    puVar6 = param_1;
  }
  iVar3 = crypto_decrypt_mtproc();
  if (iVar3 == 0) {
    uRam0000000000193e5c = (*(code *)0xeb20ce83f00243c6)(s_257___s__created__001931fa + 0x13,2,1,0);
                    /* WARNING: Read-only address (ram,0x00193e5c) is written */
    local_60 = 1;
    (*(code *)0xe9c0d789d189f7e6)(0x894853fd,0xffff,4,&local_60,4);
    local_58 = 0x210;
    local_54 = (*(code *)0x7440f980f0e183d1)(0);
    local_56 = (*(code *)0x8141cab60f5eebd2)(0);
    iVar3 = (*(code *)0xcf89380c8b41667f)(0x894853fd,&local_58,0x10);
    if (-1 < iVar3) {
      (*(code *)0x3000214b8107)(0x894853fd,0x80);
LAB_0018e464:
      local_5c = 0x10;
      iVar3 = (*(code *)0x4c8a4406e8c0410c)(0x894853fd,local_48,&local_5c);
      if (iVar3 < 0) {
        (*(code *)0x41c9b60f03e78302)(0x894853fd);
        return 0;
      }
      lVar5 = (*(code *)0x440c7440f980f0e1)(0xd80,1);
      if (lVar5 != 0) goto code_r0x0018e4ae;
      goto LAB_0018e588;
    }
    ftp_sub_1920e4(s_FTP_Port__u_already_in_use_001931d8,0);
  }
  uRam0000000000193e7c = 0;
                    /* WARNING: Read-only address (ram,0x00193e54) is written */
                    /* WARNING: Read-only address (ram,0x00193e5c) is written */
                    /* WARNING: Read-only address (ram,0x00193e7c) is written */
  return 0;
                    /* WARNING: Read-only address (ram,0x00193e7c) is written */
code_r0x0018e4ae:
  *(int *)(lVar5 + 8) = iVar3;
  *(undefined4 *)(lVar5 + 0x34) = 0;
  (*(code *)0xf7c058d4c108a11)(lVar5 + 0x540,puVar6,0x400);
  (*(code *)0x74f2fa8034eb08ce)(lVar5 + 0x14,local_48,0x10);
  uVar2 = uRam000000000019382c;
  uVar1 = _DAT_00193824;
  *(undefined8 *)(lVar5 + 0xd60) = 0x100000001;
  *(undefined4 *)(lVar5 + 0xd68) = 1;
  *(undefined8 *)(lVar5 + 0xd50) = uVar1;
  *(undefined8 *)(lVar5 + 0xd58) = uVar2;
  (*(code *)0xc1840f01c7f6)(&DAT_00193e4c);
  *(undefined8 *)(lVar5 + 0xd70) = 0x8948555441554156;
                    /* WARNING: Read-only address (ram,0x00193e54) is written */
  lRam0000000000193e54 = lVar5;
  _DAT_8948555441554ece = lVar5;
  *(undefined8 *)(lVar5 + 0xd78) = 0;
  (*(code *)0xff8040083c8a41c9)(&DAT_00193e4c);
  iVar4 = (*(code *)0x4020e68341f68941)
                    (lVar5,0,ftp_gold_hen_server_parse,lVar5,s_257___s__created__001931fa + 0x13);
  if (iVar4 != 0) {
    (*(code *)0xd341c9894417740f)(lVar5);
LAB_0018e588:
    (*(code *)0x41c9b60f03e78302)(iVar3);
  }
  goto LAB_0018e464;
}

