/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11bc2a, "ax"
    .globl f_sub_11bc2a
f_sub_11bc2a:
    .globl a_11bc2a
a_11bc2a:
    endbr64
a_11bc2e:
    push rbp
a_11bc2f:
    push rbx
a_11bc30:
    mov rbp, rsi
a_11bc33:
    push rax
a_11bc34:
    mov rbx, rdi
a_11bc37:
    mov rdi, rsi
a_11bc3a:
    call qword ptr [rip + d_18a628]
a_11bc40:
    mov rdi, rbp
a_11bc43:
    mov esi, eax
a_11bc45:
    call a_11bbdf
a_11bc4a:
    movsxd rcx, dword ptr [rbx]
a_11bc4d:
    imul rax, rax, 0x1001
a_11bc54:
    mov rdx, rax
a_11bc57:
    shr rdx, 0x16
a_11bc5b:
    xor rdx, rax
a_11bc5e:
    imul rdx, rdx, 0x11
a_11bc62:
    mov rax, rdx
a_11bc65:
    shr rax, 9
a_11bc69:
    xor rax, rdx
a_11bc6c:
    imul rax, rax, 0x401
a_11bc73:
    mov rdx, rax
a_11bc76:
    shr rdx, 2
a_11bc7a:
    xor rdx, rax
a_11bc7d:
    imul rdx, rdx, 0x81
a_11bc84:
    mov rax, rdx
a_11bc87:
    shr rax, 0xc
a_11bc8b:
    xor rax, rdx
a_11bc8e:
    mov edx, 0x9e3779b1
a_11bc93:
    shr rax, 3
a_11bc97:
    imul rax, rdx
a_11bc9b:
    xor edx, edx
a_11bc9d:
    div rcx
a_11bca0:
    mov eax, edx
a_11bca2:
    pop rdx
a_11bca3:
    pop rbx
a_11bca4:
    pop rbp
a_11bca5:
    ret
