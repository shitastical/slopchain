/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_127b39, "ax"
    .globl f_cheat_sub_127b39
f_cheat_sub_127b39:
    .globl a_127b39
a_127b39:
    endbr64
a_127b3d:
    push r14
a_127b3f:
    mov r14, rsi
a_127b42:
    push r13
a_127b44:
    xor esi, esi
a_127b46:
    push r12
a_127b48:
    mov r13, rdx
a_127b4b:
    push rbp
a_127b4c:
    mov edx, 0x1ff
a_127b51:
    push rbx
a_127b52:
    mov ebx, ecx
a_127b54:
    call qword ptr [rip + d_18a8b8]
a_127b5a:
    test eax, eax
a_127b5c:
    mov ebp, eax
a_127b5e:
    .byte 0x78
    .byte (a_127bd3 - . - 1) & 0xff
a_127b60:
    xor esi, esi
a_127b62:
    mov edx, 2
a_127b67:
    mov edi, eax
a_127b69:
    call qword ptr [rip + d_18a8c8]
a_127b6f:
    cdqe
a_127b71:
    test rax, rax
a_127b74:
    mov qword ptr [r13], rax
a_127b78:
    .byte 0x74
    .byte (a_127bc9 - . - 1) & 0xff
a_127b7a:
    xor edx, edx
a_127b7c:
    xor esi, esi
a_127b7e:
    mov edi, ebp
a_127b80:
    call qword ptr [rip + d_18a8c8]
a_127b86:
    test eax, eax
a_127b88:
    mov r12d, eax
a_127b8b:
    .byte 0x78
    .byte (a_127bcd - . - 1) & 0xff
a_127b8d:
    movsxd rdi, ebx
a_127b90:
    add rdi, qword ptr [r13]
a_127b94:
    call qword ptr [rip + d_18a698]
a_127b9a:
    test rax, rax
a_127b9d:
    mov qword ptr [r14], rax
a_127ba0:
    mov rsi, rax
a_127ba3:
    .byte 0x74
    .byte (a_127bcd - . - 1) & 0xff
a_127ba5:
    mov rdx, qword ptr [r13]
a_127ba9:
    mov edi, ebp
a_127bab:
    call qword ptr [rip + d_18a8b0]
a_127bb1:
    test eax, eax
a_127bb3:
    mov r12d, eax
a_127bb6:
    .byte 0x78
    .byte (a_127bcd - . - 1) & 0xff
a_127bb8:
    mov edi, ebp
a_127bba:
    call qword ptr [rip + d_18a8a0]
a_127bc0:
    test eax, eax
a_127bc2:
    mov r12d, eax
a_127bc5:
    .byte 0x79
    .byte (a_127bde - . - 1) & 0xff
a_127bc7:
    .byte 0xeb
    .byte (a_127bcd - . - 1) & 0xff
a_127bc9:
    or r12d, 0xffffffff
a_127bcd:
    test ebp, ebp
a_127bcf:
    .byte 0x74
    .byte (a_127bde - . - 1) & 0xff
a_127bd1:
    .byte 0xeb
    .byte (a_127bd6 - . - 1) & 0xff
a_127bd3:
    mov r12d, eax
a_127bd6:
    mov edi, ebp
a_127bd8:
    call qword ptr [rip + d_18a8a0]
a_127bde:
    pop rbx
a_127bdf:
    mov eax, r12d
a_127be2:
    pop rbp
a_127be3:
    pop r12
a_127be5:
    pop r13
a_127be7:
    pop r14
a_127be9:
    ret
