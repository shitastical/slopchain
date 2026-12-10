/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_138797, "ax"
    .globl f_overlay_sub_138797
f_overlay_sub_138797:
    .globl a_138797
a_138797:
    endbr64
a_13879b:
    test rdi, rdi
a_13879e:
    .byte 0x74
    .byte (a_1387f8 - . - 1) & 0xff
a_1387a0:
    push r12
a_1387a2:
    push rbp
a_1387a3:
    mov r12, rsi
a_1387a6:
    push r8
a_1387a8:
    mov rsi, rdx
a_1387ab:
    mov ebp, ecx
a_1387ad:
    call qword ptr [rip + d_18a4a0]
a_1387b3:
    test rax, rax
a_1387b6:
    mov rdi, rax
a_1387b9:
    .byte 0x74
    .byte (a_1387f3 - . - 1) & 0xff
a_1387bb:
    call qword ptr [rip + d_18a488]
a_1387c1:
    test rax, rax
a_1387c4:
    mov rsi, rax
a_1387c7:
    .byte 0x74
    .byte (a_1387f3 - . - 1) & 0xff
a_1387c9:
    mov rdi, qword ptr [rip + d_18a9d0]
a_1387d0:
    call qword ptr [rip + d_18a4c8]
a_1387d6:
    test rax, rax
a_1387d9:
    .byte 0x74
    .byte (a_1387f3 - . - 1) & 0xff
a_1387db:
    test r12, r12
a_1387de:
    .byte 0x74
    .byte (a_1387eb - . - 1) & 0xff
a_1387e0:
    pop rcx
a_1387e1:
    mov esi, ebp
a_1387e3:
    mov rdi, r12
a_1387e6:
    pop rbp
a_1387e7:
    pop r12
a_1387e9:
    jmp rax
a_1387eb:
    pop rdx
a_1387ec:
    mov edi, ebp
a_1387ee:
    pop rbp
a_1387ef:
    pop r12
a_1387f1:
    jmp rax
a_1387f3:
    pop rax
a_1387f4:
    pop rbp
a_1387f5:
    pop r12
a_1387f7:
    ret
a_1387f8:
    ret
