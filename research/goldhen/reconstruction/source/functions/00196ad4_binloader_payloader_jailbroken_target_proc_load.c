/*
 * GoldHEN 2.4b18.14 reconstruction -- binloader_payloader_jailbroken_target_proc_load
 * address:    0x196ad4
 * size:       538 bytes, 137 instructions, 25 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('<payloader> found and jailbroken target process [proc: %s - pid: %d]' is referenced only from this function)
 * evidence:   <payloader> found and jailbroken target process [proc: %s - pid: %d] | <payloader> launching payload... [format: ELF] | <payloader> payload launched successfully
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// binloader_payloader_jailbroken_target_proc_load @ 00196ad4
// undefined binloader_payloader_jailbroken_target_proc_load()


int binloader_payloader_jailbroken_target_proc_load(undefined8 param_1,undefined8 param_2,int param_3)

{
  code *pcVar1;
  int iVar2;
  long lVar3;
  undefined8 uVar4;
  char *pcVar5;
  long lVar6;
  ulong uVar7;
  ulong local_240;
  undefined1 local_238 [256];
  undefined1 local_138 [264];
  
  sub_197fe4(0,&local_240);
  if ((local_240 == 0) || (lVar3 = sub_198684(local_240 * 0x24), lVar3 == 0)) {
    return 1;
  }
  sub_197fe4(lVar3,&local_240);
  if (local_240 != 0) {
    uVar7 = 0;
    lVar6 = lVar3;
    do {
      pcVar1 = DAT_001993a4;
      uVar4 = (*(code *)0xd7e8c0310000024f)(param_1);
      iVar2 = (*pcVar1)(lVar6,param_1,uVar4);
      if (iVar2 == 0) {
        iVar2 = *(int *)(lVar6 + 0x20);
        (*DAT_0019945c)(lVar3);
        if (iVar2 != 0) {
          sub_198004((long)iVar2,10,0);
          (*(code *)0xcf8e8000000c8bf)
                    (local_138,0x100,s_<payloader>_found_and_jailbroken_001988d4,param_1,iVar2);
          binloader_sub_198034(2,local_138);
          (*DAT_001993dc)(local_238,0,0x100);
          (*DAT_001992f4)(local_238,param_2);
          if (param_3 == 0) {
            pcVar5 = s_<payloader>_launching_payload____0019894c;
          }
          else {
            pcVar5 = s_<payloader>_launching_payload____0019891c;
            if (param_3 != 1) goto LAB_00196c39;
          }
          (*(code *)0xcf8e8000000c8bf)(local_138,0x100,pcVar5);
          binloader_sub_198034(2,local_138);
LAB_00196c39:
          iVar2 = sub_198004((long)iVar2,0xc,local_238);
          if (iVar2 == 0) {
            (*(code *)0xcf8e8000000c8bf)
                      (local_138,0x100,s_<payloader>_payload_launched_suc_0019897c);
            binloader_sub_198034(2,local_138);
            return 0;
          }
          (*(code *)0xcf8e8000000c8bf)
                    (local_138,0x100,s_<payloader>_failed_to_launch_pay_001989ac,iVar2);
          binloader_sub_198034(2,local_138);
          return iVar2;
        }
        goto LAB_00196cb5;
      }
      uVar7 = uVar7 + 1;
      lVar6 = lVar6 + 0x24;
    } while (uVar7 < local_240);
  }
  (*DAT_0019945c)(lVar3);
LAB_00196cb5:
  (*(code *)0xcf8e8000000c8bf)(local_138,0x100,s_<payloader>_target_process_not_f_00198894,param_1);
  binloader_sub_198034(2,local_138);
  return -1;
}

