/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1001dd, "ax"
    .globl f_sub_1001dd
f_sub_1001dd:
    .globl a_1001dd
a_1001dd:
    endbr64
a_1001e1:
    mov rax, cr0
a_1001e4:
    and rax, 0xfffffffffffeffff
a_1001ea:
    mov cr0, rax
a_1001ed:
    mov rax, qword ptr [rip + 0x9c58c]
a_1001f4:
    lea rcx, [rip - 0x1f6]
a_1001fb:
    mov rdx, qword ptr [rax + 0x6ed8]
a_100202:
    mov qword ptr [rax + 0x6ed8], rcx
a_100209:
    mov qword ptr [rip + 0x9c4b0], rdx
a_100210:
    mov rax, cr0
a_100213:
    or rax, 0x10000
a_100219:
    mov cr0, rax
a_10021c:
    xor eax, eax
a_10021e:
    ret
