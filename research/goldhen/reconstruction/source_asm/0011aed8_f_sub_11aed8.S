/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11aed8, "ax"
    .globl f_sub_11aed8
f_sub_11aed8:
    .globl a_11aed8
a_11aed8:
    endbr64
a_11aedc:
    push r12
a_11aede:
    push rbp
a_11aedf:
    sub rsp, 0x18
a_11aee3:
    mov rsi, rdi
a_11aee6:
    mov r12, rdi
a_11aee9:
    mov edx, 4
a_11aeee:
    lea rdi, [rip + d_185a37]
a_11aef5:
    call qword ptr [rip + d_18a630]
a_11aefb:
    test eax, eax
a_11aefd:
    .byte 0x75
    .byte (a_11af04 - . - 1) & 0xff
a_11aeff:
    xor r12d, r12d
a_11af02:
    .byte 0xeb
    .byte (a_11af48 - . - 1) & 0xff
a_11af04:
    mov rbp, rsp
a_11af07:
    mov rsi, r12
a_11af0a:
    mov rdi, rbp
a_11af0d:
    call qword ptr [rip + d_18a620]
a_11af13:
    mov rdi, rbp
a_11af16:
    lea rbp, [rsp + 0xa]
a_11af1b:
    call a_11b2dd
a_11af20:
    mov rdi, rbp
a_11af23:
    call qword ptr [rip + d_18a628]
a_11af29:
    test rax, rax
a_11af2c:
    .byte 0x74
    .byte (a_11aeff - . - 1) & 0xff
a_11af2e:
    mov edi, 6
a_11af33:
    call qword ptr [rip + d_18a698]
a_11af39:
    mov rsi, rbp
a_11af3c:
    mov r12, rax
a_11af3f:
    mov rdi, rax
a_11af42:
    call qword ptr [rip + d_18a620]
a_11af48:
    add rsp, 0x18
a_11af4c:
    mov rax, r12
a_11af4f:
    pop rbp
a_11af50:
    pop r12
a_11af52:
    ret
