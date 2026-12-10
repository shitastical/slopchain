/*
 * GoldHEN 2.4b18.14 reconstruction -- sub_18eea4
 * address:    0x18eea4
 * size:       1646 bytes, 398 instructions, 62 blocks
 * confidence: low (none)
 * name grade: hypothesis -- address only: no behavioral evidence in the artifact
 * evidence:   none
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// sub_18eea4 @ 0018eea4
// undefined sub_18eea4()


void sub_18eea4(long param_1,undefined8 param_2,undefined8 param_3,int param_4)

{
  uint uVar1;
  int iVar2;
  int iVar3;
  undefined8 uVar4;
  int iVar5;
  ushort uVar6;
  undefined4 uVar7;
  undefined1 local_9ee [6];
  undefined1 local_9e8 [4];
  undefined4 local_9e4;
  undefined4 local_9e0;
  undefined4 local_9dc;
  int local_9d8;
  int local_9d4;
  undefined1 local_9b8 [8];
  ushort local_9b0;
  undefined2 local_9ae;
  undefined4 local_9ac;
  undefined4 local_9a8;
  undefined1 local_990 [32];
  undefined8 local_970;
  char local_938 [1024];
  undefined1 local_538 [1288];
  
  iVar2 = sub_18c8c0(param_2,local_9b8);
  if (iVar2 < 0) {
    return;
  }
  local_938[0] = '\0';
  if ((local_9b0 & 0xf000) == 0xa000) {
    iVar2 = sub_18c86c(param_2,local_938,0x400);
    if (0 < (long)iVar2) {
      local_938[iVar2] = '\0';
    }
    if (local_938[0] != '\0') {
      (*(code *)0xe7831079ff8440db)(local_990,local_9e8);
      if (param_4 == local_9d4) {
        (*(code *)0x75d3854de3d349cb)(local_9ee,6,s__02d__02d_0019323c,local_9e0,local_9e4);
      }
      (*(code *)0x75d3854de3d349cb)(local_9ee,6,s__d__d__d__d_00192f59 + 9);
      uVar1 = -(uint)((local_9b0 & 0x200) == 0);
      if ((local_9b0 & 1) == 0) {
        iVar2 = (uVar1 & 0xffffffd9) + 0x54;
      }
      else {
        iVar2 = (uVar1 & 4) + 0x74;
      }
      uVar1 = -(uint)((local_9b0 & 0x400) == 0);
      if ((local_9b0 & 8) == 0) {
        iVar5 = (uVar1 & 0xffffffda) + 0x53;
      }
      else {
        iVar5 = (uVar1 & 5) + 0x73;
      }
      uVar1 = -(uint)((local_9b0 & 0x800) == 0);
      if ((local_9b0 & 0x40) == 0) {
        iVar3 = (uVar1 & 0xffffffda) + 0x53;
      }
      else {
        iVar3 = (uVar1 & 5) + 0x73;
      }
      uVar6 = local_9b0 & 0xf000;
      if (uVar6 == 0x8000) {
        uVar4 = 0x2d;
      }
      else if (uVar6 == 0x4000) {
        uVar4 = 100;
      }
      else if (uVar6 == 0xa000) {
        uVar4 = 0x6c;
      }
      else if (uVar6 == 0x6000) {
        uVar4 = 0x62;
      }
      else if (uVar6 == 0x2000) {
        uVar4 = 99;
      }
      else if (uVar6 == 0x1000) {
        uVar4 = 0x70;
      }
      else {
        uVar4 = 0x73;
        if (uVar6 != 0xc000) {
          uVar4 = 0x3f;
        }
      }
      (*(code *)0x75d3854de3d349cb)
                (local_538,0x4ff,s__c_c_c_c_c_c_c_c_c_c__ld__d__d___00193554,uVar4,
                 (-(uint)((local_9b0 & 0x100) == 0) & 0xffffffbb) + 0x72,
                 (-(uint)((local_9b0 & 0x80) == 0) & 0xffffffb6) + 0x77,iVar3,
                 (-(uint)((local_9b0 & 0x20) == 0) & 0xffffffbb) + 0x72,
                 (-(uint)((local_9b0 & 0x10) == 0) & 0xffffffb6) + 0x77,iVar5,
                 (-(uint)((local_9b0 & 4) == 0) & 0xffffffbb) + 0x72,
                 (-(uint)((local_9b0 & 2) == 0) & 0xffffffb6) + 0x77,iVar2,local_9ae,local_9ac,
                 local_9a8,local_970,&DAT_00192e44 + (long)local_9d8 * 4,local_9dc,local_9ee,param_3
                 ,local_938);
      goto LAB_0018f12d;
    }
  }
  (*(code *)0xe7831079ff8440db)(local_990,local_9e8);
  if (param_4 == local_9d4) {
    (*(code *)0x75d3854de3d349cb)(local_9ee,6,s__02d__02d_0019323c,local_9e0,local_9e4);
  }
  (*(code *)0x75d3854de3d349cb)(local_9ee,6,s__d__d__d__d_00192f59 + 9);
  uVar1 = -(uint)((local_9b0 & 0x200) == 0);
  if ((local_9b0 & 1) == 0) {
    iVar2 = (uVar1 & 0xffffffd9) + 0x54;
  }
  else {
    iVar2 = (uVar1 & 4) + 0x74;
  }
  uVar1 = -(uint)((local_9b0 & 0x400) == 0);
  if ((local_9b0 & 8) == 0) {
    iVar5 = (uVar1 & 0xffffffda) + 0x53;
  }
  else {
    iVar5 = (uVar1 & 5) + 0x73;
  }
  uVar1 = -(uint)((local_9b0 & 0x800) == 0);
  if ((local_9b0 & 0x40) == 0) {
    iVar3 = (uVar1 & 0xffffffda) + 0x53;
  }
  else {
    iVar3 = (uVar1 & 5) + 0x73;
  }
  uVar6 = local_9b0 & 0xf000;
  if (uVar6 == 0x8000) {
    uVar7 = 0x2d;
  }
  else if (uVar6 == 0x4000) {
    uVar7 = 100;
  }
  else if (uVar6 == 0xa000) {
    uVar7 = 0x6c;
  }
  else if (uVar6 == 0x6000) {
    uVar7 = 0x62;
  }
  else if (uVar6 == 0x2000) {
    uVar7 = 99;
  }
  else if (uVar6 == 0x1000) {
    uVar7 = 0x70;
  }
  else {
    uVar7 = 0x73;
    if (uVar6 != 0xc000) {
      uVar7 = 0x3f;
    }
  }
  (*(code *)0x75d3854de3d349cb)
            (local_538,0x4ff,s__c_c_c_c_c_c_c_c_c_c__ld__d__d___0019358c,uVar7,
             (-(uint)((local_9b0 & 0x100) == 0) & 0xffffffbb) + 0x72,
             (-(uint)((local_9b0 & 0x80) == 0) & 0xffffffb6) + 0x77,iVar3,
             (-(uint)((local_9b0 & 0x20) == 0) & 0xffffffbb) + 0x72,
             (-(uint)((local_9b0 & 0x10) == 0) & 0xffffffb6) + 0x77,iVar5,
             (-(uint)((local_9b0 & 4) == 0) & 0xffffffbb) + 0x72,
             (-(uint)((local_9b0 & 2) == 0) & 0xffffffb6) + 0x77,iVar2,local_9ae,local_9ac,local_9a8
             ,local_970,&DAT_00192e44 + (long)local_9d8 * 4,local_9dc,local_9ee,param_3);
LAB_0018f12d:
  if (*(int *)(param_1 + 0x34) == 1) {
    uVar4 = (*(code *)0xf98944217b8b4400)(local_538);
    (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 0xc),local_538,uVar4,0x20000);
  }
  else {
    uVar4 = (*(code *)0xf98944217b8b4400)();
    (*(code *)0x44d2844501e28341)(*(undefined4 *)(param_1 + 0x10),local_538,uVar4,0x20000);
  }
  return;
}

