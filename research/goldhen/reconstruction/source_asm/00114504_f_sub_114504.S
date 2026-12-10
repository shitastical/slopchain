/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_114504, "ax"
    .globl f_sub_114504
f_sub_114504:
    .globl a_114504
a_114504:
    endbr64
a_114508:
    push r14
a_11450a:
    push r13
a_11450c:
    push r12
a_11450e:
    push rbp
a_11450f:
    push rbx
a_114510:
    mov r13, rdi
a_114513:
    sub rsp, 0x10
a_114517:
    xor edi, edi
a_114519:
    lea r14, [rsp + 8]
a_11451e:
    or r12d, 0xffffffff
a_114522:
    mov rsi, r14
a_114525:
    call a_11b22d
a_11452a:
    mov rdi, qword ptr [rsp + 8]
a_11452f:
    test rdi, rdi
a_114532:
    .byte 0x74
    .byte (a_114588 - . - 1) & 0xff
a_114534:
    imul rdi, rdi, 0x34
a_114538:
    xor r12d, r12d
a_11453b:
    call qword ptr [rip + d_18a698]
a_114541:
    mov rsi, r14
a_114544:
    mov rdi, rax
a_114547:
    mov rbp, rax
a_11454a:
    call a_11b22d
a_11454f:
    mov rbx, rbp
a_114552:
    cmp qword ptr [rsp + 8], r12
a_114557:
    .byte 0x76
    .byte (a_11457b - . - 1) & 0xff
a_114559:
    mov rdi, rbx
a_11455c:
    mov rsi, r13
a_11455f:
    call qword ptr [rip + d_18a638]
a_114565:
    mov r14, rbx
a_114568:
    add rbx, 0x34
a_11456c:
    test eax, eax
a_11456e:
    .byte 0x75
    .byte (a_114576 - . - 1) & 0xff
a_114570:
    mov r12d, dword ptr [r14 + 0x20]
a_114574:
    .byte 0xeb
    .byte (a_11457f - . - 1) & 0xff
a_114576:
    inc r12
a_114579:
    .byte 0xeb
    .byte (a_114552 - . - 1) & 0xff
a_11457b:
    or r12d, 0xffffffff
a_11457f:
    mov rdi, rbp
a_114582:
    call qword ptr [rip + d_18a690]
a_114588:
    add rsp, 0x10
a_11458c:
    mov eax, r12d
a_11458f:
    pop rbx
a_114590:
    pop rbp
a_114591:
    pop r12
a_114593:
    pop r13
a_114595:
    pop r14
a_114597:
    ret
