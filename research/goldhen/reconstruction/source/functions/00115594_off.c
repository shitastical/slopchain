/*
 * GoldHEN 2.4b18.14 reconstruction -- off
 * address:    0x115594
 * size:       441 bytes, 120 instructions, 22 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('[OFF]' is referenced only from this function)
 * evidence:   [OFF] | %s %s
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// off @ 00115594
// undefined off()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulong off(long param_1,char param_2,undefined4 param_3)

{
  char cVar1;
  int iVar2;
  long lVar3;
  undefined8 *puVar4;
  undefined8 *puVar5;
  undefined4 *puVar6;
  char *pcVar7;
  undefined8 unaff_R12;
  undefined7 uVar9;
  ulong uVar8;
  undefined8 *puVar10;
  byte bVar11;
  undefined4 auStack_198 [14];
  undefined8 uStack_160;
  byte local_14b;
  char local_14a;
  char local_149;
  undefined8 *local_148;
  undefined4 local_140;
  int local_13c;
  undefined1 local_138 [264];
  
  bVar11 = 0;
  uVar9 = (undefined7)((ulong)unaff_R12 >> 8);
  uVar8 = CONCAT71(uVar9,s__text__ZN10LinkedListI9CheatItem_00189d73._21_8_ != 0x400000 ||
                         param_1 == 0);
  if (s__text__ZN10LinkedListI9CheatItem_00189d73._21_8_ == 0x400000 && param_1 != 0) {
    local_14b = s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31];
    if (*(undefined8 **)
         (s__text__ZN4Mono16Get_Static_Field_00189e06 +
         (ulong)(byte)s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] * 0xa0 + 0x22) !=
        (undefined8 *)0x0) {
      puVar10 = (undefined8 *)
                **(undefined8 **)
                  (s__text__ZN4Mono16Get_Static_Field_00189e06 +
                  (ulong)(byte)s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x31] * 0xa0 + 0x22);
      local_14a = '\0';
      local_149 = param_2;
      local_140 = param_3;
LAB_00115607:
      if (puVar10 != (undefined8 *)0x0) {
        uStack_160 = 0x115619;
        iVar2 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)(puVar10[2],param_1);
        if (iVar2 != 0) goto code_r0x00115620;
        puVar5 = (undefined8 *)puVar10[6];
        if (puVar5 != (undefined8 *)0x0) {
          puVar4 = (undefined8 *)puVar5[1];
          if (param_2 != '\0') {
            puVar4 = (undefined8 *)*puVar5;
          }
          iVar2 = 0;
          while ((puVar4 != (undefined8 *)0x0 && (puVar4[3] != 0))) {
            puVar5 = puVar4 + 2;
            puVar6 = auStack_198;
            local_148 = puVar4;
            local_13c = iVar2;
            for (lVar3 = 0xe; lVar3 != 0; lVar3 = lVar3 + -1) {
              *puVar6 = *(undefined4 *)puVar5;
              puVar5 = (undefined8 *)((long)puVar5 + (ulong)bVar11 * -8 + 4);
              puVar6 = puVar6 + (ulong)bVar11 * -2 + 1;
            }
            iVar2 = sub_114cda(param_1,param_2);
            iVar2 = (local_13c + 1) - (uint)(iVar2 == 0);
            puVar4 = (undefined8 *)*local_148;
            if (local_149 == '\0') {
              puVar4 = (undefined8 *)local_148[1];
            }
          }
          if (iVar2 == 0) {
            uStack_160 = 0x1156af;
            sub_114e0a(local_14a,param_2);
            if (param_2 == '\0') {
              if (s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x33] != '\0') {
                cVar1 = -1;
                goto LAB_001156c3;
              }
            }
            else {
              cVar1 = '\x01';
LAB_001156c3:
              s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x33] =
                   s__text__ZN4Mono12Set_PropertyIbEE_0018a26f[0x33] + cVar1;
            }
            pcVar7 = &DAT_00185037;
            if (param_2 == '\0') {
              pcVar7 = s__OFF__0018503c;
            }
            uStack_160 = 0x1156fd;
            (*ram0x0018a668)(local_138,0x100,s__s__s_00185042,puVar10[3],pcVar7);
            uStack_160 = 0x11570a;
            sub_11b1fb(4,local_138);
            if (DAT_0018aa64 == '\x01' && (char)local_140 == '\0') {
              uVar8 = 0;
              uStack_160 = 0x115738;
              cheat_gold_hen_auto_apply(s__text__ZN4Mono12Get_PropertyIPvE_00189d9d + (ulong)local_14b * 0xa0 + 7
                           ,param_1,param_2);
            }
            goto LAB_00115738;
          }
        }
      }
    }
  }
  uVar8 = CONCAT71(uVar9,1);
LAB_00115738:
  return uVar8 & 0xffffffff;
code_r0x00115620:
  puVar10 = (undefined8 *)*puVar10;
  local_14a = local_14a + '\x01';
  goto LAB_00115607;
}

