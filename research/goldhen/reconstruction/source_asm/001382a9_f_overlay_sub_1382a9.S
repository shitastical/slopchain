/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1382a9, "ax"
    .globl f_overlay_sub_1382a9
f_overlay_sub_1382a9:
    .globl a_1382a9
a_1382a9:
    endbr64
a_1382ad:
    test rdi, rdi
a_1382b0:
    .byte 0x74
    .byte (a_138300 - . - 1) & 0xff
a_1382b2:
    push rbp
a_1382b3:
    mov rax, qword ptr [rdi]
a_1382b6:
    mov rbp, rdi
a_1382b9:
    test rax, rax
a_1382bc:
    .byte 0x74
    .byte (a_1382fa - . - 1) & 0xff
a_1382be:
    mov rdi, qword ptr [rax]
a_1382c1:
    test rdi, rdi
a_1382c4:
    .byte 0x74
    .byte (a_1382fa - . - 1) & 0xff
a_1382c6:
    call qword ptr [rip + d_18a4a0]
a_1382cc:
    test rax, rax
a_1382cf:
    mov rdi, rax
a_1382d2:
    .byte 0x74
    .byte (a_1382fa - . - 1) & 0xff
a_1382d4:
    call qword ptr [rip + d_18a490]
a_1382da:
    test rax, rax
a_1382dd:
    mov rsi, rax
a_1382e0:
    .byte 0x74
    .byte (a_1382fa - . - 1) & 0xff
a_1382e2:
    mov rdi, qword ptr [rip + d_18a9d0]
a_1382e9:
    call qword ptr [rip + d_18a4c8]
a_1382ef:
    test rax, rax
a_1382f2:
    .byte 0x74
    .byte (a_1382fa - . - 1) & 0xff
a_1382f4:
    mov rdi, rbp
a_1382f7:
    pop rbp
a_1382f8:
    jmp rax
a_1382fa:
    vxorps xmm0, xmm0, xmm0
a_1382fe:
    pop rbp
a_1382ff:
    ret
a_138300:
    vxorps xmm0, xmm0, xmm0
a_138304:
    ret
