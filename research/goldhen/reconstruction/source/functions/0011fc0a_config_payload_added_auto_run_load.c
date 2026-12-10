/*
 * GoldHEN 2.4b18.14 reconstruction -- config_payload_added_auto_run_load
 * address:    0x11fc0a
 * size:       195 bytes, 49 instructions, 9 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('Payload added to AutoRun queue' is referenced only from this function)
 * evidence:   Payload added to AutoRun queue | Payload already in AutoRun queue
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// config_payload_added_auto_run_load @ 0011fc0a
// undefined config_payload_added_auto_run_load()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void config_payload_added_auto_run_load(long param_1)

{
  int iVar1;
  undefined8 *puVar2;
  undefined8 uVar3;
  char *pcVar4;
  undefined1 auStack_118 [264];
  
  if (param_1 == 0) {
    return;
  }
  puVar2 = DAT_0018aa08;
  do {
    if (puVar2 == (undefined8 *)0x0) {
      puVar2 = (undefined8 *)sub_11c085(0x10);
      *puVar2 = 0;
      *(undefined1 *)(puVar2 + 1) = 0;
      uVar3 = (*(code *)s__text__ZN4Mono6InvokeIfJEEET_PvP_0018a5d0._24_8_)(param_1);
      *(undefined1 *)(puVar2 + 1) = 1;
      *puVar2 = uVar3;
      config_sub_138f0a(&DAT_0018aa08,puVar2);
      DAT_0018aa00 = 1;
      config_gold_hen_payloads_ini_load();
      pcVar4 = s_Payload_added_to_AutoRun_queue_0018765f;
LAB_0011fca4:
      (*ram0x0018a668)(auStack_118,0x100,pcVar4);
      sub_11b1fb(4,auStack_118);
      return;
    }
    iVar1 = (*(code *)s__text__ZN4Mono12Set_PropertyIN5L_0018a612._38_8_)
                      (*(undefined8 *)puVar2[2],param_1);
    if (iVar1 == 0) {
      pcVar4 = s_Payload_already_in_AutoRun_queue_0018767e;
      goto LAB_0011fca4;
    }
    puVar2 = (undefined8 *)*puVar2;
  } while( true );
}

