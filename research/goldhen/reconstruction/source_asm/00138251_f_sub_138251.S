/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_138251, "ax"
    .globl f_sub_138251
f_sub_138251:
    .globl a_138251
a_138251:
    endbr64
a_138255:
    test rdi, rdi
a_138258:
    .byte 0x74
    .byte (a_1382a6 - . - 1) & 0xff
a_13825a:
    push rbp
a_13825b:
    mov rax, qword ptr [rdi]
a_13825e:
    mov rbp, rdi
a_138261:
    test rax, rax
a_138264:
    .byte 0x74
    .byte (a_1382a2 - . - 1) & 0xff
a_138266:
    mov rdi, qword ptr [rax]
a_138269:
    test rdi, rdi
a_13826c:
    .byte 0x74
    .byte (a_1382a2 - . - 1) & 0xff
a_13826e:
    call qword ptr [rip + d_18a4a0]
a_138274:
    test rax, rax
a_138277:
    mov rdi, rax
a_13827a:
    .byte 0x74
    .byte (a_1382a2 - . - 1) & 0xff
a_13827c:
    call qword ptr [rip + d_18a490]
a_138282:
    test rax, rax
a_138285:
    mov rsi, rax
a_138288:
    .byte 0x74
    .byte (a_1382a2 - . - 1) & 0xff
a_13828a:
    mov rdi, qword ptr [rip + d_18a9d0]
a_138291:
    call qword ptr [rip + d_18a4c8]
a_138297:
    test rax, rax
a_13829a:
    .byte 0x74
    .byte (a_1382a2 - . - 1) & 0xff
a_13829c:
    mov rdi, rbp
a_13829f:
    pop rbp
a_1382a0:
    jmp rax
a_1382a2:
    xor eax, eax
a_1382a4:
    pop rbp
a_1382a5:
    ret
a_1382a6:
    xor eax, eax
a_1382a8:
    ret
