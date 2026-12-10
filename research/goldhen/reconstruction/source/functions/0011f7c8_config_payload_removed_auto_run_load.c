/*
 * GoldHEN 2.4b18.14 reconstruction -- config_payload_removed_auto_run_load
 * address:    0x11f7c8
 * size:       241 bytes, 61 instructions, 18 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('Payload removed from AutoRun queue' is referenced only from this function)
 * evidence:   Payload removed from AutoRun queue
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// config_payload_removed_auto_run_load @ 0011f7c8
// undefined config_payload_removed_auto_run_load()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void config_payload_removed_auto_run_load(long param_1)

{
  undefined8 *puVar1;
  undefined8 *puVar2;
  int iVar3;
  undefined8 *puVar4;
  undefined1 auStack_118 [264];
  
  puVar1 = DAT_0018aa08;
  if (param_1 != 0) {
    do {
      puVar4 = puVar1;
      if (puVar4 == (undefined8 *)0x0) {
        return;
      }
      iVar3 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                        (*(undefined8 *)puVar4[2],param_1);
      puVar1 = (undefined8 *)*puVar4;
    } while (iVar3 != 0);
    puVar1 = (undefined8 *)puVar4[1];
    if (puVar1 != (undefined8 *)0x0) {
      *puVar1 = (undefined8 *)*puVar4;
    }
    puVar2 = (undefined8 *)*puVar4;
    if (puVar2 != (undefined8 *)0x0) {
      puVar2[1] = puVar1;
    }
    if (DAT_0018aa08 == puVar4) {
      DAT_0018aa08 = puVar2;
    }
    if (DAT_0018aa10 == puVar4) {
      DAT_0018aa10 = (undefined8 *)puVar4[1];
    }
    if (*(long *)puVar4[2] != 0) {
      (*ram0x0018a690)();
    }
    if (puVar4[2] != 0) {
      sub_11c095();
    }
    sub_11c095(puVar4);
    DAT_0018aa00 = 1;
    config_gold_hen_payloads_ini_load();
    (*ram0x0018a668)(auStack_118,0x100,s_Payload_removed_from_AutoRun_que_00187601);
    sub_11b1fb(4,auStack_118);
  }
  return;
}

