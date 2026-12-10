/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1296b5, "ax"
    .globl f_sub_1296b5
f_sub_1296b5:
    .globl a_1296b5
a_1296b5:
    endbr64
a_1296b9:
    push r14
a_1296bb:
    push r13
a_1296bd:
    push r12
a_1296bf:
    push rbp
a_1296c0:
    push rbx
a_1296c1:
    mov r14, rsi
a_1296c4:
    sub rsp, 0x20
a_1296c8:
    mov rbx, rdi
a_1296cb:
    mov r13d, edx
a_1296ce:
    xor ebp, ebp
a_1296d0:
    mov rdi, rbx
a_1296d3:
    movsxd r12, ebp
a_1296d6:
    call qword ptr [rip + d_18a628]
a_1296dc:
    cmp rax, rbp
a_1296df:
    .byte 0x76
    .byte (a_1296ed - . - 1) & 0xff
a_1296e1:
    inc rbp
a_1296e4:
    cmp byte ptr [rbx + rbp - 1], 0x7b
a_1296e9:
    .byte 0x75
    .byte (a_1296d0 - . - 1) & 0xff
a_1296eb:
    .byte 0xeb
    .byte (a_1296f0 - . - 1) & 0xff
a_1296ed:
    xor r12d, r12d
a_1296f0:
    lea rax, [rip + d_1291a5]
a_1296f7:
    lea rdi, [rbx + r12]
a_1296fb:
    mov qword ptr [rsp + 0x10], rax
a_129700:
    lea rsi, [rsp + 0x10]
a_129705:
    lea rax, [rip + d_1291b5]
a_12970c:
    mov qword ptr [rsp], r14
a_129710:
    mov dword ptr [rsp + 8], r13d
a_129715:
    mov qword ptr [rsp + 0x18], rax
a_12971a:
    call a_129331
a_12971f:
    add rsp, 0x20
a_129723:
    pop rbx
a_129724:
    pop rbp
a_129725:
    pop r12
a_129727:
    pop r13
a_129729:
    pop r14
a_12972b:
    ret
