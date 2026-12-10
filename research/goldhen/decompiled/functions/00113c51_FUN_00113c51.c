// FUN_00113c51 @ 00113c51
// undefined FUN_00113c51()


/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_00113c51(undefined8 param_1,char *param_2)

{
  undefined4 local_c48 [4];
  undefined4 local_c38;
  undefined4 local_c20;
  undefined1 local_c1c;
  undefined1 local_c1b [1024];
  undefined1 local_81b [2051];
  
  (*_DAT_0019c880)(local_c1b,&DAT_0019af46,param_1);
  local_c48[0] = 0;
  local_c20 = 0;
  local_c1c = 1;
  local_c38 = 0xffffffff;
  if (param_2 == (char *)0x0) {
    param_2 = s_A_user_data_profile_dat_0019afd2 + 2;
  }
  (*_DAT_0019c880)(local_81b,&DAT_0019af46,param_2);
  (*_DAT_0019c878)(0,local_c48,0xc30,0);
  return;
}

