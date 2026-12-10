/*
 * GoldHEN 2.4b18.14 reconstruction -- install_package_added_queue
 * address:    0x120d42
 * size:       362 bytes, 82 instructions, 27 blocks
 * confidence: high (strings)
 * name grade: proven -- unique string attribution ('Package not found.' is referenced only from this function)
 * evidence:   Package not found. | Package already installed. | Package successfully added in install queue.
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// install_package_added_queue @ 00120d42
// undefined install_package_added_queue()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void install_package_added_queue(int param_1,undefined8 param_2,undefined8 param_3)

{
  char *pcVar1;
  undefined1 local_108 [256];
  
  if (param_1 == -0x7f66ff7a) {
LAB_00120e32:
    (*ram0x0018a668)(local_108,0x100,s_Package_yet_added_in_install_que_0018799f,param_3);
    goto LAB_00120e96;
  }
  if (param_1 < -0x7f66ff79) {
    if (param_1 == -0x7f66ff97) {
LAB_00120e66:
      pcVar1 = s_Invalid_package__00187a6b;
    }
    else if (param_1 < -0x7f66ff96) {
      if (param_1 != -0x7f66ffc7) {
        if (param_1 != -0x7f66ffc6) {
          if (param_1 == -0x7f66ffeb) goto LAB_00120e32;
          goto LAB_00120e7c;
        }
        goto LAB_00120e66;
      }
LAB_00120e4b:
      pcVar1 = s_Not_enough_storage_space_to_save_001879de;
    }
    else {
      pcVar1 = s_Package_not_found__00187a7c;
      if (param_1 != -0x7f66ff96) {
        if (param_1 == -0x7f66ff7b) goto LAB_00120e54;
        goto LAB_00120e7c;
      }
    }
  }
  else if (param_1 == -0x7f66fef8) {
LAB_00120e54:
    pcVar1 = s_Not_enough_storage_space_to_inst_00187a0c;
  }
  else if (param_1 < -0x7f66fef7) {
    pcVar1 = s_Package_already_installed__001879c3;
    if (param_1 != -0x7f66ff78) {
      if (param_1 == -0x7f66fef9) goto LAB_00120e4b;
LAB_00120e7c:
      (*ram0x0018a668)(local_108,0x100,s_Unable_to_install_package___d___00187a8f,param_1,param_3);
      goto LAB_00120e96;
    }
  }
  else {
    if (param_1 != -0x7f5cffda) {
      if (param_1 == 0) {
        (*ram0x0018a668)(local_108,0x100,s_Package_successfully_added_in_in_00187972);
        sub_11b1fb(4,local_108);
        goto LAB_00120e32;
      }
      goto LAB_00120e7c;
    }
    pcVar1 = s_Not_enough_slot_space_to_install_00187a3d;
  }
  (*ram0x0018a668)(local_108,0x100,pcVar1);
LAB_00120e96:
  sub_11b1fb(4,local_108);
  return;
}

