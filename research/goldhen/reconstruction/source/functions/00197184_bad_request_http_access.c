/*
 * GoldHEN 2.4b18.14 reconstruction -- bad_request_http_access
 * address:    0x197184
 * size:       488 bytes, 119 instructions, 23 blocks
 * confidence: medium (strings)
 * name grade: proven -- unique string attribution ('Bad Request' is referenced only from this function)
 * evidence:   Bad Request | HTTP/1.1 %i %s
Access-Control-Allow-Origin: *
X-Powered-By: GoldHEN by SiSTRo
Connection: close
Cache-Control: no-cache
Content-Type: application/json
Content-Length: %li
 | Method Not Allowed
 *
 * Decompiler output with inferred names applied.  This is analysis
 * output, not original source; behavior has not been differentially
 * verified for this function unless stated in VERIFICATION.md.
 */

// bad_request_http_access @ 00197184
// undefined bad_request_http_access()


void bad_request_http_access(undefined4 param_1,int param_2,long param_3)

{
  int iVar1;
  int iVar2;
  undefined8 uVar3;
  char *pcVar4;
  undefined1 auStack_428 [1024];
  
  if (param_3 == 0) {
    if (param_2 == 0x194) {
      uVar3 = 0;
      goto LAB_0019736f;
    }
    if (0x194 < param_2) {
      uVar3 = 0;
      goto LAB_00197295;
    }
    if (param_2 == 200) {
      uVar3 = 0;
      goto LAB_00197317;
    }
    if (param_2 != 400) {
      uVar3 = 0;
      goto LAB_0019735c;
    }
    (*(code *)0xcf8e8000000c8bf)
              (auStack_428,0x400,s_HTTP_1_1__i__s_Access_Control_Al_00198acc,400,
               s_Bad_Request_00198a94,0);
LAB_001972cb:
    iVar2 = (*(code *)0xd7e8c0310000024f)(auStack_428);
    uVar3 = sub_198684((long)(iVar2 + 3));
    (*DAT_001992f4)(uVar3,auStack_428);
    (*DAT_00199364)(uVar3,&DAT_00198b7f);
  }
  else {
    uVar3 = (*(code *)0xd7e8c0310000024f)(param_3);
    if (param_2 == 0x194) {
LAB_0019736f:
      pcVar4 = s_Not_Found_00198aa0;
LAB_001972a9:
      (*(code *)0xcf8e8000000c8bf)
                (auStack_428,0x400,s_HTTP_1_1__i__s_Access_Control_Al_00198acc,param_2,pcVar4,uVar3)
      ;
      if (param_3 == 0) goto LAB_001972cb;
    }
    else {
      if (0x194 < param_2) {
LAB_00197295:
        pcVar4 = s_Method_Not_Allowed_00198aaa;
        if (param_2 != 0x195) {
LAB_0019735c:
          pcVar4 = s__null__00198abd;
        }
        goto LAB_001972a9;
      }
      if (param_2 == 200) {
LAB_00197317:
        pcVar4 = &DAT_00198a91;
        goto LAB_001972a9;
      }
      if (param_2 != 400) goto LAB_0019735c;
      (*(code *)0xcf8e8000000c8bf)
                (auStack_428,0x400,s_HTTP_1_1__i__s_Access_Control_Al_00198acc,400,
                 s_Bad_Request_00198a94);
    }
    iVar1 = (*(code *)0xd7e8c0310000024f)(auStack_428);
    iVar2 = (*(code *)0xd7e8c0310000024f)(param_3);
    iVar2 = iVar2 + iVar1;
    uVar3 = sub_198684((long)(iVar2 + 3));
    (*DAT_001992f4)(uVar3,auStack_428);
    (*DAT_00199364)(uVar3,&DAT_00198b7f);
    (*DAT_00199364)(uVar3,param_3);
  }
  (*DAT_00199374)(param_1,uVar3,(long)(iVar2 + 2),0);
  (*DAT_0019945c)(uVar3);
  return;
}

