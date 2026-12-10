/*
 * GoldHEN 2.4b18.14 reconstruction -- active_items_read_only_118924
 * address:    0x118924
 * size:       163 bytes, 43 instructions, 6 blocks
 * confidence: medium (strings)
 * name grade: supported -- shared string evidence: the strings appear elsewhere
 * evidence:   ActiveItems | ReadOnlyCollection`1 | System.Collections.ObjectModel
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// active_items_read_only_118924 @ 00118924
// undefined active_items_read_only_118924()


void active_items_read_only_118924(long param_1)

{
  undefined8 uVar1;
  int iVar2;
  long lVar3;
  int iVar4;
  
  if (param_1 != 0) {
    lVar3 = overlay_sub_1380ed(param_1,s_ActiveItems_001852c9);
    iVar4 = 0;
    if (lVar3 != 0) {
      while( true ) {
        iVar2 = sub_1383dc(lVar3,s_MaxLineCount_00185469 + 7);
        if (iVar2 <= iVar4) break;
        uVar1 = overlay_sub_11e562(DAT_0018a9a0,s_System_Collections_ObjectModel_001852ea,
                             s_ReadOnlyCollection_1_001852d5);
        uVar1 = sub_138434(DAT_0018a9a0,uVar1,lVar3,s_get_Item_00185309,iVar4);
        uVar1 = overlay_sub_1380ed(uVar1,s_ListVisualizer_00185312);
        uVar1 = overlay_sub_13850a(uVar1,s_m_decorator_00185321);
        overlay_icon_image_box_decorator(uVar1);
        iVar4 = iVar4 + 1;
      }
    }
    return;
  }
  return;
}

