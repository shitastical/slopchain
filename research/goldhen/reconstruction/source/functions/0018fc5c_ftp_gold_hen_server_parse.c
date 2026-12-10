/*
 * GoldHEN 2.4b18.14 reconstruction -- ftp_gold_hen_server_parse
 * address:    0x18fc5c
 * size:       774 bytes, 197 instructions, 37 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('220 GoldHEN FTP server v2.2\r\n' is referenced only from this function)
 * evidence:   220 GoldHEN FTP server v2.2
 | 501 Syntax error in arguments.
 | 502 Command not implemented.

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// ftp_gold_hen_server_parse @ 0018fc5c
// undefined ftp_gold_hen_server_parse()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 ftp_gold_hen_server_parse(long param_1)

{
  long lVar1;
  long *plVar2;
  char *pcVar3;
  long lVar4;
  int iVar5;
  undefined8 uVar6;
  undefined1 *puVar7;
  long lVar8;
  int iVar9;
  long lVar10;
  long *plVar11;
  undefined8 local_48;
  undefined8 local_40;
  
  uVar6 = (*(code *)0x74083c2245c96348)();
  (*(code *)0x894d577739f980d2)(uVar6);
  uVar6 = (*(code *)0xf98944217b8b4400)(s_220_GoldHEN_FTP_server_v2_2_00193252);
  (*(code *)0x44d2844501e28341)
            (*(undefined4 *)(param_1 + 8),s_220_GoldHEN_FTP_server_v2_2_00193252,uVar6,0x20000);
  local_40 = 0;
  local_48 = 300;
  lVar1 = param_1 + 0x38;
  (*(code *)0xe9c0d789d189f7e6)(*(undefined4 *)(param_1 + 8),0xffff,0x1006,&local_48,0x10);
LAB_0018fd04:
  do {
    iVar5 = (*(code *)0x314518ebdb3145c7)(*(undefined4 *)(param_1 + 8),lVar1,0x4fe);
    if ((long)iVar5 < 1) {
LAB_0018fec0:
      (*(code *)0xc1840f01c7f6)(&DAT_00193e4c);
      lVar1 = *(long *)(param_1 + 0xd78);
      if (lVar1 != 0) {
        *(undefined8 *)(lVar1 + 0xd70) = *(undefined8 *)(param_1 + 0xd70);
      }
      lVar10 = *(long *)(param_1 + 0xd70);
      if (lVar10 != 0) {
        *(long *)(lVar10 + 0xd78) = lVar1;
      }
      if (param_1 == ods_dwc_dfnk_193e4d) {
        ods_dwc_dfnk_193e4d = lVar10;
      }
      (*(code *)0xff8040083c8a41c9)(&DAT_00193e4c);
      (*(code *)0x41c9b60f03e78302)(*(undefined4 *)(param_1 + 8));
      if (*(int *)(param_1 + 0x34) != 0) {
        (*(code *)0x41c9b60f03e78302)(*(undefined4 *)(param_1 + 0xc));
        if (*(int *)(param_1 + 0x34) == 2) {
          (*(code *)0x41c9b60f03e78302)(*(undefined4 *)(param_1 + 0x10));
        }
        *(undefined4 *)(param_1 + 0x34) = 0;
      }
      (*(code *)0xd341c9894417740f)(param_1);
      return 0;
    }
    *(undefined1 *)(param_1 + 0x38 + (long)iVar5) = 0;
    puVar7 = (undefined1 *)(*(code *)0x83d189f1440ff684)(lVar1,10);
    if (puVar7 == (undefined1 *)0x0) {
      uVar6 = (*(code *)0xf98944217b8b4400)(s_500_Syntax_error__command_unreco_0019362c);
      (*(code *)0x44d2844501e28341)
                (*(undefined4 *)(param_1 + 8),s_500_Syntax_error__command_unreco_0019362c,uVar6,
                 0x20000);
      goto LAB_0018fec0;
    }
    *puVar7 = 0;
    if (puVar7[-1] == '\r') {
      puVar7[-1] = 0;
    }
    puVar7 = (undefined1 *)(*(code *)0x88cd8941c8894108)(lVar1,0x20);
    *(undefined1 **)(param_1 + 0x538) = puVar7;
    lVar10 = 0;
    if (puVar7 != (undefined1 *)0x0) {
      *puVar7 = 0;
      lVar4 = *(long *)(param_1 + 0x538);
      lVar10 = lVar4 + 1;
      *(long *)(param_1 + 0x538) = lVar10;
      if (*(char *)(lVar4 + 1) == '\0') {
        *(undefined8 *)(param_1 + 0x538) = 0;
        lVar10 = 0;
      }
    }
    lVar4 = *DAT_00193e44;
    plVar11 = DAT_00193e44;
    while (lVar4 != 0) {
      lVar8 = 0;
      while( true ) {
        iVar5 = (int)*(char *)(param_1 + 0x38 + lVar8);
        if (iVar5 - 0x41U < 0x1a) {
          iVar5 = iVar5 + 0x20;
        }
        pcVar3 = (char *)(lVar4 + lVar8);
        iVar9 = (int)*pcVar3;
        if (iVar9 - 0x41U < 0x1a) {
          iVar9 = iVar9 + 0x20;
        }
        if (iVar9 != iVar5) break;
        lVar8 = lVar8 + 1;
        if (*pcVar3 == '\0') {
          if (lVar10 == 0) {
            if ((int)plVar11[2] != 1) goto LAB_0018fe6a;
          }
          else if ((int)plVar11[2] != 0) {
LAB_0018fe6a:
            (*(code *)plVar11[1])(param_1);
            if ((code *)plVar11[1] != syntax_resuming_parse) {
              *(undefined8 *)(param_1 + 0xd40) = 0;
            }
            goto LAB_0018fd04;
          }
          uVar6 = (*(code *)0xf98944217b8b4400)(s_501_Syntax_error_in_arguments__00193334);
          (*(code *)0x44d2844501e28341)
                    (*(undefined4 *)(param_1 + 8),s_501_Syntax_error_in_arguments__00193334,uVar6);
          goto LAB_0018fd04;
        }
      }
      plVar2 = plVar11 + 3;
      plVar11 = plVar11 + 3;
      lVar4 = *plVar2;
    }
    uVar6 = (*(code *)0xf98944217b8b4400)(s_502_Command_not_implemented__0019365c);
    (*(code *)0x44d2844501e28341)
              (*(undefined4 *)(param_1 + 8),s_502_Command_not_implemented__0019365c,uVar6);
  } while( true );
}

