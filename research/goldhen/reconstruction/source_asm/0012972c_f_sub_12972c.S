/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12972c, "ax"
    .globl f_sub_12972c
f_sub_12972c:
    .globl a_12972c
a_12972c:
    push r12
a_12972e:
    push rbx
a_12972f:
    sub rsp, 0x18
a_129733:
    test rdi, rdi
a_129736:
    mov rbx, rdx
a_129739:
    mov r12, rdi
a_12973c:
    .byte 0x75
    .byte (a_129741 - . - 1) & 0xff
a_12973e:
    mov r12, qword ptr [rdx]
a_129741:
    mov rdi, r12
a_129744:
    mov qword ptr [rsp + 8], rsi
a_129749:
    call qword ptr [rip + d_18a600]
a_12974f:
    add r12, rax
a_129752:
    cmp byte ptr [r12], 0
a_129757:
    .byte 0x74
    .byte (a_12977a - . - 1) & 0xff
a_129759:
    mov rsi, qword ptr [rsp + 8]
a_12975e:
    mov rdi, r12
a_129761:
    call qword ptr [rip + d_18a5f8]
a_129767:
    add rax, r12
a_12976a:
    cmp byte ptr [rax], 0
a_12976d:
    .byte 0x74
    .byte (a_129775 - . - 1) & 0xff
a_12976f:
    mov byte ptr [rax], 0
a_129772:
    inc rax
a_129775:
    mov qword ptr [rbx], rax
a_129778:
    .byte 0xeb
    .byte (a_12977d - . - 1) & 0xff
a_12977a:
    xor r12d, r12d
a_12977d:
    add rsp, 0x18
a_129781:
    mov rax, r12
a_129784:
    pop rbx
a_129785:
    pop r12
a_129787:
    ret
