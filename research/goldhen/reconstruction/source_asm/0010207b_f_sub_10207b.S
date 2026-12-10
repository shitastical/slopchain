/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_10207b, "ax"
    .globl f_sub_10207b
f_sub_10207b:
a_10207b:
    endbr64
a_10207f:
    test rdi, rdi
a_102082:
    mov eax, 1
a_102087:
    .byte 0x74
    .byte (a_1020cd - . - 1) & 0xff
a_102089:
    push rbx
a_10208a:
    mov rbx, rdi
a_10208d:
    mov rdi, qword ptr [rdi]
a_102090:
    test rdi, rdi
a_102093:
    .byte 0x74
    .byte (a_1020cb - . - 1) & 0xff
a_102095:
    xor esi, esi
a_102097:
    call a_105512
a_10209c:
    mov rdi, qword ptr [rbx]
a_10209f:
    test rax, rax
a_1020a2:
    mov rsi, rax
a_1020a5:
    .byte 0x74
    .byte (a_1020b8 - . - 1) & 0xff
a_1020a7:
    add rdi, 0xa
a_1020ab:
    mov edx, 6
a_1020b0:
    call qword ptr [rip + 0x9a8ba]
a_1020b6:
    .byte 0xeb
    .byte (a_1020c9 - . - 1) & 0xff
a_1020b8:
    add rdi, 0xa
a_1020bc:
    mov edx, 6
a_1020c1:
    xor esi, esi
a_1020c3:
    call qword ptr [rip + 0x9a89f]
a_1020c9:
    xor eax, eax
a_1020cb:
    pop rbx
a_1020cc:
    ret
a_1020cd:
    ret
