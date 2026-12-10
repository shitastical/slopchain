/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_100c54, "ax"
    .globl f_sub_100c54
f_sub_100c54:
a_100c54:
    endbr64
a_100c58:
    push rbp
a_100c59:
    mov rbp, rsp
a_100c5c:
    push r13
a_100c5e:
    sub rsp, 0x18
a_100c62:
    mov rax, qword ptr [rbp]
a_100c66:
    mov r13, rdi
a_100c69:
    mov rdi, qword ptr [rax - 8]
a_100c6d:
    test rdi, rdi
a_100c70:
    .byte 0x74
    .byte (a_100c8b - . - 1) & 0xff
a_100c72:
    mov qword ptr [rbp - 0x20], rdx
a_100c76:
    mov qword ptr [rbp - 0x18], rsi
a_100c7a:
    call a_100b26
a_100c7f:
    mov rsi, qword ptr [rbp - 0x18]
a_100c83:
    test eax, eax
a_100c85:
    mov rdx, qword ptr [rbp - 0x20]
a_100c89:
    .byte 0x75
    .byte (a_100c9b - . - 1) & 0xff
a_100c8b:
    add rsp, 0x18
a_100c8f:
    mov rdi, r13
a_100c92:
    pop r13
a_100c94:
    pop rbp
a_100c95:
    jmp qword ptr [rip + 0x9bb65]
a_100c9b:
    mov dword ptr [rdx + 4], 0
a_100ca2:
    add rsp, 0x18
a_100ca6:
    pop r13
a_100ca8:
    xor eax, eax
a_100caa:
    pop rbp
a_100cab:
    ret
