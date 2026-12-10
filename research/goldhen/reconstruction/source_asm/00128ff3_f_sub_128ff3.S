/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_128ff3, "ax"
    .globl f_sub_128ff3
f_sub_128ff3:
    .globl a_128ff3
a_128ff3:
    endbr64
a_128ff7:
    push r15
a_128ff9:
    push r14
a_128ffb:
    push r13
a_128ffd:
    push r12
a_128fff:
    push rbp
a_129000:
    push rbx
a_129001:
    sub rsp, 0x18
a_129005:
    mov rbx, rdi
a_129008:
    mov r13, rsi
a_12900b:
    mov r12, rdx
a_12900e:
    xor ebp, ebp
a_129010:
    mov r14, rsp
a_129013:
    cmp rbp, r12
a_129016:
    lea r15, [r13 + rbp]
a_12901b:
    .byte 0x73
    .byte (a_12906a - . - 1) & 0xff
a_12901d:
    mov edx, 0x10
a_129022:
    mov rsi, r15
a_129025:
    mov rdi, r14
a_129028:
    call qword ptr [rip + d_18a658]
a_12902e:
    mov rdi, r15
a_129031:
    mov rsi, rbx
a_129034:
    call a_128cf8
a_129039:
    lea rdi, [rbx + 0xf0]
a_129040:
    xor eax, eax
a_129042:
    mov dl, byte ptr [rbx + rax + 0xf0]
a_129049:
    xor byte ptr [r15 + rax], dl
a_12904d:
    inc rax
a_129050:
    cmp rax, 0x10
a_129054:
    .byte 0x75
    .byte (a_129042 - . - 1) & 0xff
a_129056:
    mov edx, 0x10
a_12905b:
    mov rsi, r14
a_12905e:
    add rbp, 0x10
a_129062:
    call qword ptr [rip + d_18a658]
a_129068:
    .byte 0xeb
    .byte (a_129013 - . - 1) & 0xff
a_12906a:
    add rsp, 0x18
a_12906e:
    pop rbx
a_12906f:
    pop rbp
a_129070:
    pop r12
a_129072:
    pop r13
a_129074:
    pop r14
a_129076:
    pop r15
a_129078:
    ret
