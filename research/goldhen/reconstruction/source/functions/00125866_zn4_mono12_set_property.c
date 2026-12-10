/*
 * GoldHEN 2.4b18.14 reconstruction -- zn4_mono12_set_property
 * address:    0x125866
 * size:       681 bytes, 142 instructions, 30 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   .text._ZN4Mono12Set_PropertyIiEEvP10MonoObjectPKcT_
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// zn4_mono12_set_property @ 00125866
// undefined zn4_mono12_set_property()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 zn4_mono12_set_property(void)

{
  int iVar1;
  int iVar2;
  long lVar3;
  uint uVar4;
  int local_90;
  int local_8c;
  undefined4 local_88 [8];
  undefined1 local_68 [72];
  
  lVar3 = 0x1c6be8;
  local_90 = 0xc00;
  iVar1 = (*(code *)s__text__ZN4Mono6InvokeIvJEEET_PvP_0018a7d3._45_8_)(0x1c6be8,&local_90);
  if ((iVar1 == 0) && (0 < local_90)) {
    local_8c = 0;
    iVar1 = 0;
    do {
      iVar2 = (*(code *)s__text__ZN4Mono6InvokeIvJEEET_PvP_0018a7d3._21_8_)
                        (*(undefined4 *)(lVar3 + 4),local_68);
      if (iVar2 == 0) {
        iVar2 = (*(code *)s__text__ZN4Mono6InvokeIvJiPvS1_EE_0018a587._1_8_)
                          (local_68,s_CSceIdleCpu_d_00188787 + 1,&local_8c);
        if ((iVar2 == 1) && (local_8c < 8)) {
          local_88[local_8c] = *(undefined4 *)(lVar3 + 4);
        }
      }
      iVar1 = iVar1 + 1;
      lVar3 = lVar3 + 0x28;
    } while (iVar1 < local_90);
  }
  uVar4 = 0;
  do {
    if (DAT_001899b0 == '\0') {
      if (_DAT_001e4ce8 != 0) {
        (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a6bf._41_8_)();
      }
      (*(code *)s__text__ZN4Mono6InvokeIvJPvS1_iEE_0018a78a._30_8_)(0);
      return 0;
    }
    if (((s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[4] == '\0') &&
        (s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[3] == '\0')) &&
       (s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[0] == '\0')) goto LAB_00125a02;
    lVar3 = (long)(int)uVar4;
    (&DAT_0018abb8)[lVar3 * 0x7806] = 0xc00;
    iVar1 = (*(code *)s__text__ZN4Mono6InvokeIvJEEET_PvP_0018a7d3._45_8_)
                      (&DAT_0018abc0 + lVar3 * 0x1e018,&DAT_0018abb8 + lVar3 * 0x7806);
    if (iVar1 != 0) goto LAB_00125a02;
    _DAT_001e4d48 = (&DAT_0018abb8)[lVar3 * 0x7806];
    uVar4 = uVar4 ^ 1;
    (*(code *)s__text__ZN4Mono6InvokeIvJEEET_PvP_0018a7d3._53_8_)(4,&DAT_0018aba8 + lVar3 * 0x1e018)
    ;
    if (0 < (int)(&DAT_0018abb8)[(long)(int)uVar4 * 0x7806]) {
      sub_1256d6(local_88,&DAT_0018aba8 + lVar3 * 0x1e018,
                   &DAT_0018aba8 + (long)(int)uVar4 * 0x1e018,&DAT_001e4d28);
      _DAT_001e4d20 =
           (_DAT_001e4d28 + _DAT_001e4d2c + _DAT_001e4d30 + _DAT_001e4d34 + _DAT_001e4d38 +
            _DAT_001e4d3c + _DAT_001e4d40 + _DAT_001e4d44) * _DAT_001887c0;
      _DAT_001e4cec = (*(code *)s__text__ZN4Mono6InvokeIvJEEET_PvP_0018a7d3._13_8_)();
LAB_00125a02:
      if (s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[2] != '\0') {
        (*(code *)s__text__ZN4Mono6InvokeIvJEEET_PvP_0018a7d3._37_8_)(&DAT_001e4d1c);
      }
      if (s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[1] != '\0') {
        (*(code *)s__text__ZN4Mono6InvokeIvJEEET_PvP_0018a7d3._29_8_)(0,&DAT_001e4d18);
      }
      if (s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[6] != '\0') {
        sub_125668(1,1,&DAT_001e4d08);
        _DAT_001e4d14 = ((float)_DAT_001e4d08 / (float)_DAT_001e4d10) * DAT_001887bc;
      }
      if (s__text__ZN4Mono12Set_PropertyIiEE_0018a2e4[5] != '\0') {
        sub_125668(1,2,&DAT_001e4cf8,0x1e4cfc,&DAT_001e4d00);
        _DAT_001e4d04 = ((float)_DAT_001e4cf8 / (float)_DAT_001e4d00) * DAT_001887bc;
      }
      if (DAT_0018974c != '\0') {
        (*(code *)s__text__ZN10LinkedListIP14AutoRun_0018a6bf._33_8_)();
      }
      (*(code *)s__text__ZN4Mono12Set_PropertyINS__0018a85a._62_8_)();
    }
  } while( true );
}

