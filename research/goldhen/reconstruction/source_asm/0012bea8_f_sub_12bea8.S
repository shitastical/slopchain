/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12bea8, "ax"
    .globl f_sub_12bea8
f_sub_12bea8:
a_12bea8:
    endbr64
a_12beac:
    push r14
a_12beae:
    push r13
a_12beb0:
    push r12
a_12beb2:
    mov r13, rdx
a_12beb5:
    sub rsp, 0x10
a_12beb9:
    mov r12, rdi
a_12bebc:
    mov qword ptr [rsp + 8], rsi
a_12bec1:
    mov r14, rcx
a_12bec4:
    call qword ptr [rip + d_18a538]
a_12beca:
    mov rsi, qword ptr [rsp + 8]
a_12becf:
    test rsi, rsi
a_12bed2:
    .byte 0x78
    .byte (a_12bf06 - . - 1) & 0xff
a_12bed4:
    cmp rsi, rax
a_12bed7:
    .byte 0x75
    .byte (a_12bef7 - . - 1) & 0xff
a_12bed9:
    add rsp, 0x10
a_12bedd:
    mov rcx, r12
a_12bee0:
    mov rdx, r14
a_12bee3:
    pop r12
a_12bee5:
    mov rdi, r13
a_12bee8:
    pop r13
a_12beea:
    pop r14
a_12beec:
    mov esi, 1
a_12bef1:
    jmp qword ptr [rip + d_18a570]
a_12bef7:
    xor edx, edx
a_12bef9:
    mov rdi, r12
a_12befc:
    call qword ptr [rip + d_18a528]
a_12bf02:
    test eax, eax
a_12bf04:
    .byte 0x74
    .byte (a_12bed9 - . - 1) & 0xff
a_12bf06:
    add rsp, 0x10
a_12bf0a:
    xor eax, eax
a_12bf0c:
    pop r12
a_12bf0e:
    pop r13
a_12bf10:
    pop r14
a_12bf12:
    ret
