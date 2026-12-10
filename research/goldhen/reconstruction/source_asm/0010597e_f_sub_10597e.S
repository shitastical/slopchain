/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10597e, "ax"
    .globl f_sub_10597e
f_sub_10597e:
    .globl a_10597e
a_10597e:
    endbr64
a_105982:
    push rbx
a_105983:
    movsxd rdi, edi
a_105986:
    sub rsp, 0x10
a_10598a:
    test rsi, rsi
a_10598d:
    mov qword ptr [rsp + 8], rdi
a_105992:
    mov rbx, rsi
a_105995:
    .byte 0x75
    .byte (a_1059a0 - . - 1) & 0xff
a_105997:
    mov rbx, qword ptr gs:[0]
a_1059a0:
    mov qword ptr [rbx + 0x398], 0
a_1059ab:
    lea rsi, [rsp + 8]
a_1059b0:
    mov rdi, rbx
a_1059b3:
    call qword ptr [rip + 0x96d17]
a_1059b9:
    test eax, eax
a_1059bb:
    .byte 0x74
    .byte (a_1059c1 - . - 1) & 0xff
a_1059bd:
    neg eax
a_1059bf:
    .byte 0xeb
    .byte (a_1059c7 - . - 1) & 0xff
a_1059c1:
    mov eax, dword ptr [rbx + 0x398]
a_1059c7:
    add rsp, 0x10
a_1059cb:
    pop rbx
a_1059cc:
    ret
