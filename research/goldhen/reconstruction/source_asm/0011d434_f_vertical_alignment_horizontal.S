/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11d434, "ax"
    .globl f_vertical_alignment_horizontal
f_vertical_alignment_horizontal:
    .globl a_11d434
a_11d434:
    endbr64
a_11d438:
    push r13
a_11d43a:
    push r12
a_11d43c:
    push rbx
a_11d43d:
    mov dword ptr [rdi + 0x20], esi
a_11d440:
    vmovss xmm0, dword ptr [rdi + 0x18]
a_11d445:
    mov dword ptr [rdi + 0x24], edx
a_11d448:
    vmovss xmm1, dword ptr [rdi + 0x1c]
a_11d44d:
    mov rbx, rdi
a_11d450:
    mov r13d, esi
a_11d453:
    mov r12d, edx
a_11d456:
    call a_11d3b0
a_11d45b:
    mov rsi, qword ptr [rbx]
a_11d45e:
    test rsi, rsi
a_11d461:
    .byte 0x74
    .byte (a_11d482 - . - 1) & 0xff
a_11d463:
    mov rax, qword ptr [rsi]
a_11d466:
    test rax, rax
a_11d469:
    .byte 0x74
    .byte (a_11d482 - . - 1) & 0xff
a_11d46b:
    mov rdi, qword ptr [rax]
a_11d46e:
    test rdi, rdi
a_11d471:
    .byte 0x74
    .byte (a_11d482 - . - 1) & 0xff
a_11d473:
    mov ecx, r13d
a_11d476:
    lea rdx, [rip + d_1866a6]
a_11d47d:
    call a_138d8c
a_11d482:
    mov rsi, qword ptr [rbx]
a_11d485:
    test rsi, rsi
a_11d488:
    .byte 0x74
    .byte (a_11d4ae - . - 1) & 0xff
a_11d48a:
    mov rax, qword ptr [rsi]
a_11d48d:
    test rax, rax
a_11d490:
    .byte 0x74
    .byte (a_11d4ae - . - 1) & 0xff
a_11d492:
    mov rdi, qword ptr [rax]
a_11d495:
    test rdi, rdi
a_11d498:
    .byte 0x74
    .byte (a_11d4ae - . - 1) & 0xff
a_11d49a:
    pop rbx
a_11d49b:
    mov ecx, r12d
a_11d49e:
    pop r12
a_11d4a0:
    lea rdx, [rip + d_185476]
a_11d4a7:
    pop r13
a_11d4a9:
    jmp a_138797
a_11d4ae:
    pop rbx
a_11d4af:
    pop r12
a_11d4b1:
    pop r13
a_11d4b3:
    ret
