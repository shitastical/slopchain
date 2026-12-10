/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_138145, "ax"
    .globl f_overlay_sub_138145
f_overlay_sub_138145:
    .globl a_138145
a_138145:
    endbr64
a_138149:
    test rdi, rdi
a_13814c:
    .byte 0x74
    .byte (a_13819d - . - 1) & 0xff
a_13814e:
    push r12
a_138150:
    push rbp
a_138151:
    sub rsp, 0x18
a_138155:
    mov rbp, rdi
a_138158:
    call qword ptr [rip + d_18a498]
a_13815e:
    test rax, rax
a_138161:
    mov r12, rax
a_138164:
    .byte 0x75
    .byte (a_13816a - . - 1) & 0xff
a_138166:
    xor eax, eax
a_138168:
    .byte 0xeb
    .byte (a_138195 - . - 1) & 0xff
a_13816a:
    mov rdi, qword ptr [rip + d_18a9d0]
a_138171:
    mov rsi, rbp
a_138174:
    call qword ptr [rip + d_18a3d8]
a_13817a:
    test rax, rax
a_13817d:
    mov rdi, rax
a_138180:
    .byte 0x74
    .byte (a_138166 - . - 1) & 0xff
a_138182:
    lea rdx, [rsp + 8]
a_138187:
    mov rsi, r12
a_13818a:
    call qword ptr [rip + d_18a3d0]
a_138190:
    mov rax, qword ptr [rsp + 8]
a_138195:
    add rsp, 0x18
a_138199:
    pop rbp
a_13819a:
    pop r12
a_13819c:
    ret
a_13819d:
    xor eax, eax
a_13819f:
    ret
