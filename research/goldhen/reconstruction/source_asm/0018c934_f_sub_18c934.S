/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18c934, "ax"
    .globl f_sub_18c934
f_sub_18c934:
    .globl a_18c934
a_18c934:
    endbr64
a_18c938:
    push r13
a_18c93a:
    push r12
a_18c93c:
    push rbp
a_18c93d:
    push rbx
a_18c93e:
    sub rsp, 8
a_18c942:
    lea r13, [rip + 0x7713]
a_18c949:
    mov r12, rsi
a_18c94c:
    mov rbx, rdi
a_18c94f:
    call qword ptr [r13]
a_18c953:
    mov rdi, r12
a_18c956:
    mov rbp, rax
a_18c959:
    call qword ptr [r13]
a_18c95d:
    xor r8d, r8d
a_18c960:
    cmp rbp, rax
a_18c963:
    .byte 0x72
    .byte (a_18c981 - . - 1) & 0xff
a_18c965:
    sub rbp, rax
a_18c968:
    lea rax, [rip + 0x767d]
a_18c96f:
    lea rdi, [rbx + rbp]
a_18c973:
    mov rsi, r12
a_18c976:
    call qword ptr [rax]
a_18c978:
    xor r8d, r8d
a_18c97b:
    test eax, eax
a_18c97d:
    sete r8b
a_18c981:
    add rsp, 8
a_18c985:
    mov eax, r8d
a_18c988:
    pop rbx
a_18c989:
    pop rbp
a_18c98a:
    pop r12
a_18c98c:
    pop r13
a_18c98e:
    ret
