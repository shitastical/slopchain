// FUN_001958cf @ 001958cf
// undefined FUN_001958cf()


bool FUN_001958cf(char *param_1)

{
  int iVar1;
  
  if (param_1 == (char *)0x0) {
    return true;
  }
  if (((*param_1 != '\0') &&
      (iVar1 = (*(code *)0x228ec81485355)(param_1,s_show_load_notification_001968b2 + 0x14,2),
      iVar1 != 0)) && (iVar1 = (*(code *)0x228ec81485355)(param_1,&DAT_001961b9,4), iVar1 != 0)) {
    iVar1 = (*(code *)0x228ec81485355)(param_1,&DAT_001961be,1);
    return iVar1 == 0;
  }
  return true;
}

