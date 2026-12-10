/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11958c, "ax"
    .globl f_sysinfo_sub_11958c
f_sysinfo_sub_11958c:
    .globl a_11958c
a_11958c:
    endbr64
a_119590:
    push rbp
a_119591:
    sub rsp, 0x10
a_119595:
    lea rbp, [rsp + 0xc]
a_11959a:
    mov dword ptr [rsp + 0xc], 0
a_1195a2:
    mov rdi, rbp
a_1195a5:
    call a_138c3a
a_1195aa:
    mov rdi, rbp
a_1195ad:
    call a_138bb8
a_1195b2:
    mov rdi, rbp
a_1195b5:
    call a_138b06
a_1195ba:
    mov rdi, rbp
a_1195bd:
    call a_138a84
a_1195c2:
    mov rdi, rbp
a_1195c5:
    call a_138a14
a_1195ca:
    mov rdi, rbp
a_1195cd:
    call a_1389a4
a_1195d2:
    mov rdi, rbp
a_1195d5:
    call a_138934
a_1195da:
    mov rdi, rbp
a_1195dd:
    call a_1388a8
a_1195e2:
    call a_1387fa
a_1195e7:
    add rsp, 0x10
a_1195eb:
    pop rbp
a_1195ec:
    ret
