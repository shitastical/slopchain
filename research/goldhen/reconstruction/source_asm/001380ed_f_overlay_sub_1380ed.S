/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1380ed, "ax"
    .globl f_overlay_sub_1380ed
f_overlay_sub_1380ed:
    .globl a_1380ed
a_1380ed:
    endbr64
a_1380f1:
    test rdi, rdi
a_1380f4:
    .byte 0x74
    .byte (a_138142 - . - 1) & 0xff
a_1380f6:
    push rbp
a_1380f7:
    mov rax, qword ptr [rdi]
a_1380fa:
    mov rbp, rdi
a_1380fd:
    test rax, rax
a_138100:
    .byte 0x74
    .byte (a_13813e - . - 1) & 0xff
a_138102:
    mov rdi, qword ptr [rax]
a_138105:
    test rdi, rdi
a_138108:
    .byte 0x74
    .byte (a_13813e - . - 1) & 0xff
a_13810a:
    call qword ptr [rip + d_18a4a0]
a_138110:
    test rax, rax
a_138113:
    mov rdi, rax
a_138116:
    .byte 0x74
    .byte (a_13813e - . - 1) & 0xff
a_138118:
    call qword ptr [rip + d_18a490]
a_13811e:
    test rax, rax
a_138121:
    mov rsi, rax
a_138124:
    .byte 0x74
    .byte (a_13813e - . - 1) & 0xff
a_138126:
    mov rdi, qword ptr [rip + d_18a9d0]
a_13812d:
    call qword ptr [rip + d_18a4c8]
a_138133:
    test rax, rax
a_138136:
    .byte 0x74
    .byte (a_13813e - . - 1) & 0xff
a_138138:
    mov rdi, rbp
a_13813b:
    pop rbp
a_13813c:
    jmp rax
a_13813e:
    xor eax, eax
a_138140:
    pop rbp
a_138141:
    ret
a_138142:
    xor eax, eax
a_138144:
    ret
