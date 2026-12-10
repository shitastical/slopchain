/*
 * GoldHEN 2.4b18.14 reconstruction -- klog_klogsrv_server_port
 * address:    0x199adc
 * size:       743 bytes, 159 instructions, 17 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('klogsrv' is referenced only from this function)
 * evidence:   klogsrv | Klog server on port %d
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// klog_klogsrv_server_port @ 00199adc
// undefined klog_klogsrv_server_port()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined4 klog_klogsrv_server_port(void)

{
  int iVar1;
  int *piVar2;
  undefined4 *puVar3;
  undefined4 local_15c;
  undefined4 local_150;
  undefined4 local_14c;
  undefined2 local_148;
  undefined2 local_146;
  undefined4 local_144;
  undefined1 local_13e [6];
  undefined1 local_138 [264];
  
  local_150 = 0x10;
  local_148 = 0x210;
  local_144 = 0;
  local_146 = (*DAT_0019a57c)(0xca0);
  (*DAT_0019a564)(local_13e,6);
  DAT_0019a6c4 = (*DAT_0019a55c)(s_klogsrv_0019a35f,2,1,0);
  if (DAT_0019a6c4 < 0) {
    local_15c = 1;
  }
  else {
    local_14c = 1;
    (*DAT_0019a5cc)(DAT_0019a6c4,0xffff,4,&local_14c,4);
    (*DAT_0019a5cc)(DAT_0019a6c4,0xffff,8,&local_14c,4);
    (*DAT_0019a5cc)(DAT_0019a6c4,0xffff,0x800,&local_14c,4);
    iVar1 = (*DAT_0019a5f4)(DAT_0019a6c4,&local_148,0x10);
    if ((iVar1 == 0) && (iVar1 = (*DAT_0019a61c)(DAT_0019a6c4,0x20), iVar1 == 0)) {
      (*DAT_0019a51c)(local_138,0x100,s_Klog_server_on_port__d_0019a367,0xca0);
      sub_1992fc(2,local_138);
      _DAT_0019a6a0 = _DAT_0019a6a0 & 0xffffffff;
      while( true ) {
        (*DAT_0019a58c)();
        puVar3 = (undefined4 *)(*DAT_0019a5ac)();
        iVar1 = DAT_0019a6c4;
        *puVar3 = 0;
        iVar1 = (*DAT_0019a65c)(iVar1,local_138,&local_150);
        if (DAT_0019a6a4 != 0) {
          (*DAT_0019a664)(DAT_0019a68c,3);
          (*DAT_0019a5d4)(DAT_0019a68c);
          while (DAT_0019a6a0 == 0) {
            (*DAT_0019a5fc)(4000);
          }
        }
        if ((iVar1 < 0) || (piVar2 = (int *)(*DAT_0019a5ac)(), *piVar2 != 0)) break;
        (*DAT_0019a5cc)(iVar1,0xffff,4,&local_14c,4);
        (*DAT_0019a5cc)(iVar1,0xffff,8,&local_14c,4);
        (*DAT_0019a5cc)(iVar1,0xffff,0x800,&local_14c,4);
        _DAT_0019a6a0 = 0x100000000;
        DAT_0019a68c = iVar1;
        (*DAT_0019a53c)(&DAT_0019a690,local_138,0x10);
        (*DAT_0019a634)(&DAT_0019a6b4,0,klog_dev,&DAT_0019a68c,s_malloc_0019a25b + 6);
        (*DAT_0019a5fc)(50000);
      }
      (*DAT_0019a5d4)(DAT_0019a6c4);
      local_15c = 0;
    }
    else {
      (*DAT_0019a5d4)(DAT_0019a6c4);
      local_15c = 1;
    }
  }
  return local_15c;
}

