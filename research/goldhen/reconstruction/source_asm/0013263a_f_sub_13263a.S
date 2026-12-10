/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_13263a, "ax"
    .globl f_sub_13263a
f_sub_13263a:
    .globl a_13263a
a_13263a:
    endbr64
a_13263e:
    push rax
a_13263f:
    push 0
a_132641:
    push 0
a_132643:
    push 0
a_132645:
    push 0
a_132647:
    push 0
a_132649:
    mov eax, dword ptr [rsp + 0x48]
a_13264d:
    movzx r9d, r9w
a_132651:
    push rax
a_132652:
    push qword ptr [rsp + 0x48]
a_132656:
    mov eax, dword ptr [rsp + 0x48]
a_13265a:
    push rax
a_13265b:
    call a_131de4
a_132660:
    add rsp, 0x48
a_132664:
    ret
