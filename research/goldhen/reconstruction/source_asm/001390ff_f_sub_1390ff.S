/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1390ff, "ax"
    .globl f_sub_1390ff
f_sub_1390ff:
    .globl a_1390ff
a_1390ff:
    endbr64
a_139103:
    test rdi, rdi
a_139106:
    .byte 0x74
    .byte (a_139160 - . - 1) & 0xff
a_139108:
    push r12
a_13910a:
    push rbp
a_13910b:
    mov r12, rsi
a_13910e:
    push r8
a_139110:
    mov rsi, rdx
a_139113:
    mov ebp, ecx
a_139115:
    call qword ptr [rip + d_18a4a0]
a_13911b:
    test rax, rax
a_13911e:
    mov rdi, rax
a_139121:
    .byte 0x74
    .byte (a_13915b - . - 1) & 0xff
a_139123:
    call qword ptr [rip + d_18a488]
a_139129:
    test rax, rax
a_13912c:
    mov rsi, rax
a_13912f:
    .byte 0x74
    .byte (a_13915b - . - 1) & 0xff
a_139131:
    mov rdi, qword ptr [rip + d_18a9d0]
a_139138:
    call qword ptr [rip + d_18a4c8]
a_13913e:
    test rax, rax
a_139141:
    .byte 0x74
    .byte (a_13915b - . - 1) & 0xff
a_139143:
    test r12, r12
a_139146:
    .byte 0x74
    .byte (a_139153 - . - 1) & 0xff
a_139148:
    pop rcx
a_139149:
    mov esi, ebp
a_13914b:
    mov rdi, r12
a_13914e:
    pop rbp
a_13914f:
    pop r12
a_139151:
    jmp rax
a_139153:
    pop rdx
a_139154:
    mov edi, ebp
a_139156:
    pop rbp
a_139157:
    pop r12
a_139159:
    jmp rax
a_13915b:
    pop rax
a_13915c:
    pop rbp
a_13915d:
    pop r12
a_13915f:
    ret
a_139160:
    ret
