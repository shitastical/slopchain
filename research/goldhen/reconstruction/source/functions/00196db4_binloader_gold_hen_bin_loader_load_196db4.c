/*
 * GoldHEN 2.4b18.14 reconstruction -- binloader_gold_hen_bin_loader_load_196db4
 * address:    0x196db4
 * size:       426 bytes, 100 instructions, 19 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('GoldHEN_BinLoader' is referenced only from this function)
 * evidence:   GoldHEN_BinLoader | PayLoader failed to get IP.
Aborting... | PayLoader listening on
IP %s port %i
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// binloader_gold_hen_bin_loader_load_196db4 @ 00196db4
// undefined binloader_gold_hen_bin_loader_load_196db4()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 binloader_gold_hen_bin_loader_load_196db4(int param_1)

{
  int iVar1;
  int iVar2;
  undefined8 uVar3;
  undefined1 auStack_138 [16];
  undefined1 local_128 [264];
  
  DAT_001992ec = 1;
  sub_1987e4(local_128,0x100,0,0x100);
  iVar1 = (*(code *)0x90c308c483480000)();
  if ((iVar1 < 0) || (iVar1 = (*(code *)0x3110ec8348c03145)(0xe,local_128), iVar1 < 0)) {
    iVar1 = 5;
    do {
      (*(code *)0xc700000252bf0000)(1);
      sub_1987e4(local_128,0x100,0,0x100);
      iVar2 = (*(code *)0x90c308c483480000)();
      if ((-1 < iVar2) && (iVar2 = (*(code *)0x3110ec8348c03145)(0xe,local_128), -1 < iVar2))
      goto LAB_00196e14;
      iVar1 = iVar1 + -1;
    } while (iVar1 != 0);
    if (param_1 == 0) {
      (*(code *)0xcf8e8000000c8bf)(local_128,0x100,s_PayLoader_failed_to_get_IP__Abor_00198a14);
      binloader_sub_198034(4,local_128);
    }
    DAT_001992ec = 0;
    uVar3 = 0xffffffff;
  }
  else {
LAB_00196e14:
    (*(code *)0x53555441fa1e0ff3)(auStack_138,local_128,0x10);
    (*DAT_00199404)();
    if ((DAT_001994a0 == 0) &&
       (iVar1 = (*p_thread_sce_pthread_mutex_init)(&DAT_00199494,0,&LAB_00197b14,1,s_GoldHEN_BinLoader_00198a61),
       iVar1 == 0)) {
      DAT_001994a0 = 1;
    }
    if (param_1 == 0) {
      (*(code *)0xcf8e8000000c8bf)
                (local_128,0x100,s_PayLoader_listening_on_IP__s_por_00198a3c,auStack_138,0x2382);
      binloader_sub_198034(4,local_128);
    }
    (*DAT_0019936c)(DAT_00199474,0x1000000);
    uVar3 = 0;
  }
  return uVar3;
}

