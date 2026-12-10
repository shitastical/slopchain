/*
 * GoldHEN 2.4b18.14 reconstruction -- directory_action_ctor
 * address:    0x18f564
 * size:       385 bytes, 110 instructions, 15 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('257 "%s" is the current directory.\r\n' is referenced only from this function)
 * evidence:   257 "%s" is the current directory.
 | 550 Requested action not taken. File unavailable.

 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// directory_action_ctor @ 0018f564
// undefined directory_action_ctor()


void directory_action_ctor(long param_1)

{
  char cVar1;
  undefined4 uVar2;
  int iVar3;
  undefined1 *puVar4;
  int iVar5;
  int iVar6;
  long lVar7;
  ulong uVar8;
  undefined8 uVar9;
  long lVar10;
  undefined1 *puVar11;
  undefined1 local_538 [1288];
  undefined1 *puVar12;
  
  puVar11 = local_538;
  lVar7 = (*(code *)0xf98944217b8b4400)(param_1 + 0x540);
  iVar3 = (int)(lVar7 * 2);
  uVar8 = lVar7 * 2 + 0x10;
  puVar12 = local_538;
  puVar4 = local_538;
  while (puVar12 != local_538 + -(uVar8 & 0xfffffffffffff000)) {
    puVar11 = puVar4 + -0x1000;
    *(undefined8 *)(puVar4 + -8) = *(undefined8 *)(puVar4 + -8);
    puVar12 = puVar4 + -0x1000;
    puVar4 = puVar4 + -0x1000;
  }
  uVar8 = (ulong)((uint)uVar8 & 0xff0);
  lVar7 = -uVar8;
  if (uVar8 != 0) {
    *(undefined8 *)(puVar11 + -8) = *(undefined8 *)(puVar11 + -8);
  }
  *(undefined8 *)(puVar11 + lVar7 + -8) = 0x18f5e8;
  iVar5 = (*(code *)0xf98944217b8b4400)(param_1 + 0x540);
  if ((iVar5 < 1) || (iVar3 < 1)) {
    iVar6 = 0;
  }
  else {
    iVar6 = 0;
    lVar10 = param_1;
    do {
      cVar1 = *(char *)(lVar10 + 0x540);
      puVar11[iVar6 + lVar7] = cVar1;
      if (cVar1 == '\"') {
        iVar6 = iVar6 + 1;
        puVar11[iVar6 + lVar7] = 0x22;
      }
      iVar6 = iVar6 + 1;
    } while ((lVar10 != (ulong)(iVar5 - 1) + param_1) && (lVar10 = lVar10 + 1, iVar6 < iVar3));
  }
  if (iVar3 + 1 <= iVar6) {
    *(undefined8 *)(puVar11 + lVar7 + -8) = 0x18f6b5;
    uVar9 = (*(code *)0xf98944217b8b4400)(s_550_Requested_action_not_taken__F_001933e4);
    uVar2 = *(undefined4 *)(param_1 + 8);
    *(undefined8 *)(puVar11 + lVar7 + -8) = 0x18f6c6;
    (*(code *)0x44d2844501e28341)(uVar2,s_550_Requested_action_not_taken__F_001933e4,uVar9,0x20000);
    return;
  }
  puVar11[iVar6 + lVar7] = 0;
  *(undefined8 *)(puVar11 + lVar7 + -8) = 0x18f66c;
  (*(code *)0x75d3854de3d349cb)
            (local_538,0x4ff,s_257___s__is_the_current_director_001935c4,(long)puVar11 + lVar7);
  *(undefined8 *)(puVar11 + lVar7 + -8) = 0x18f67d;
  uVar9 = (*(code *)0xf98944217b8b4400)(local_538);
  uVar2 = *(undefined4 *)(param_1 + 8);
  *(undefined8 *)(puVar11 + lVar7 + -8) = 0x18f68e;
  (*(code *)0x44d2844501e28341)(uVar2,local_538,uVar9,0x20000);
  return;
}

