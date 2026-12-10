/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_129079, "ax"
    .globl f_sub_129079
f_sub_129079:
a_129079:
    endbr64
a_12907d:
    push r14
a_12907f:
    push r13
a_129081:
    push r12
a_129083:
    push rbp
a_129084:
    push rbx
a_129085:
    mov rbp, rdi
a_129088:
    sub rsp, 0x10
a_12908c:
    mov rbx, rsi
a_12908f:
    lea r12, [rsi + rdx]
a_129093:
    mov eax, 0x10
a_129098:
    lea r14, [rdi + 0xf0]
a_12909f:
    cmp rbx, r12
a_1290a2:
    .byte 0x74
    .byte (a_129105 - . - 1) & 0xff
a_1290a4:
    cmp eax, 0x10
a_1290a7:
    .byte 0x75
    .byte (a_1290f6 - . - 1) & 0xff
a_1290a9:
    mov r13, rsp
a_1290ac:
    mov edx, 0x10
a_1290b1:
    mov rsi, r14
a_1290b4:
    mov rdi, r13
a_1290b7:
    call qword ptr [rip + d_18a658]
a_1290bd:
    mov rsi, rbp
a_1290c0:
    mov rdi, r13
a_1290c3:
    call a_128b87
a_1290c8:
    mov eax, 0xf
a_1290cd:
    mov dl, byte ptr [rbp + rax + 0xf0]
a_1290d4:
    cmp dl, 0xff
a_1290d7:
    .byte 0x75
    .byte (a_1290e9 - . - 1) & 0xff
a_1290d9:
    mov byte ptr [rbp + rax + 0xf0], 0
a_1290e1:
    sub rax, 1
a_1290e5:
    .byte 0x73
    .byte (a_1290cd - . - 1) & 0xff
a_1290e7:
    .byte 0xeb
    .byte (a_1290f4 - . - 1) & 0xff
a_1290e9:
    cdqe
a_1290eb:
    inc edx
a_1290ed:
    mov byte ptr [rbp + rax + 0xf0], dl
a_1290f4:
    xor eax, eax
a_1290f6:
    movsxd rdx, eax
a_1290f9:
    inc eax
a_1290fb:
    mov dl, byte ptr [rsp + rdx]
a_1290fe:
    xor byte ptr [rbx], dl
a_129100:
    inc rbx
a_129103:
    .byte 0xeb
    .byte (a_12909f - . - 1) & 0xff
a_129105:
    add rsp, 0x10
a_129109:
    pop rbx
a_12910a:
    pop rbp
a_12910b:
    pop r12
a_12910d:
    pop r13
a_12910f:
    pop r14
a_129111:
    ret
