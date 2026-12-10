/*
 * GoldHEN 2.4b18.14 reconstruction -- entering_passive_action
 * address:    0x18fa6c
 * size:       482 bytes, 128 instructions, 13 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('227 Entering Passive Mode (%hhu,%hhu,%hhu,%hhu,%hhu,%hhu).\r\n' is referenced only from this function)
 * evidence:   227 Entering Passive Mode (%hhu,%hhu,%hhu,%hhu,%hhu,%hhu).
 | 451 Requested action aborted. Local error in processing.

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// entering_passive_action @ 0018fa6c
// undefined entering_passive_action()


void entering_passive_action(long param_1)

{
  undefined2 uVar1;
  int iVar2;
  undefined8 uVar3;
  char *pcVar4;
  undefined4 local_53c;
  undefined1 local_538 [2];
  ushort local_536;
  uint local_534;
  char local_528 [1288];
  
  if (*(int *)(param_1 + 0x34) != 0) {
    (*(code *)0x41c9b60f03e78302)(*(undefined4 *)(param_1 + 0xc));
    if (*(int *)(param_1 + 0x34) == 2) {
      (*(code *)0x41c9b60f03e78302)(*(undefined4 *)(param_1 + 0x10));
    }
    *(undefined4 *)(param_1 + 0x34) = 0;
  }
  iVar2 = (*(code *)0xeb20ce83f00243c6)(s_257___s__created__001931fa + 0x13,2,1,0);
  *(int *)(param_1 + 0xc) = iVar2;
  if (iVar2 < 0) {
    uVar3 = (*(code *)0xf98944217b8b4400)(s_451_Requested_action_aborted__Lo_001934e4);
    (*(code *)0x44d2844501e28341)
              (*(undefined4 *)(param_1 + 8),s_451_Requested_action_aborted__Lo_001934e4,uVar3,
               0x20000);
    return;
  }
  local_53c = 0x10;
  iVar2 = (*(code *)0x3145f88948214389)(*(undefined4 *)(param_1 + 8),param_1 + 0x24,&local_53c);
  if (-1 < iVar2) {
    uVar1 = (*(code *)0x8141cab60f5eebd2)(0);
    *(undefined2 *)(param_1 + 0x26) = uVar1;
    iVar2 = (*(code *)0xcf89380c8b41667f)(*(undefined4 *)(param_1 + 0xc),param_1 + 0x24,0x10);
    if (-1 < iVar2) {
      iVar2 = (*(code *)0x3000214b8107)(*(undefined4 *)(param_1 + 0xc),0x80);
      if (-1 < iVar2) {
        iVar2 = (*(code *)0x3145f88948214389)(*(undefined4 *)(param_1 + 0xc),local_538,&local_53c);
        if (-1 < iVar2) {
          pcVar4 = local_528;
          *(undefined4 *)(param_1 + 0x34) = 2;
          (*(code *)0x75d3854de3d349cb)
                    (pcVar4,0x4ff,s_227_Entering_Passive_Mode___hhu__001935ec,local_534 & 0xff,
                     local_534 >> 8 & 0xff,local_534 >> 0x10 & 0xff,local_534 >> 0x18,
                     (char)local_536,local_536 >> 8);
          goto LAB_0018fbe1;
        }
      }
    }
  }
  pcVar4 = s_451_Requested_action_aborted__Lo_001934e4;
  (*(code *)0x41c9b60f03e78302)(*(undefined4 *)(param_1 + 0xc));
LAB_0018fbe1:
  uVar3 = (*(code *)0xf98944217b8b4400)(pcVar4);
  (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 8),pcVar4,uVar3,0x20000);
  return;
}

