/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_134a12, "ax"
    .globl f_sub_134a12
f_sub_134a12:
    .globl a_134a12
a_134a12:
    endbr64
a_134a16:
    push r15
a_134a18:
    push r14
a_134a1a:
    push r13
a_134a1c:
    push r12
a_134a1e:
    push rbp
a_134a1f:
    push rbx
a_134a20:
    sub rsp, 0x478
a_134a27:
    test rdx, rdx
a_134a2a:
    mov rbx, rdi
a_134a2d:
    mov r13d, esi
a_134a30:
    mov rbp, rdx
a_134a33:
    mov r8d, ecx
a_134a36:
    .byte 0x74
    .byte (a_134a3f - . - 1) & 0xff
a_134a38:
    mov qword ptr [rdx], 0
a_134a3f:
    lea r14, [rsp + 0x18]
a_134a44:
    mov esi, r13d
a_134a47:
    mov rdx, r14
a_134a4a:
    mov rdi, rbx
a_134a4d:
    mov dword ptr [rsp + 0xc], r8d
a_134a52:
    xor r12d, r12d
a_134a55:
    call a_134588
a_134a5a:
    test eax, eax
a_134a5c:
    .byte 0x74
    .byte (a_134ad0 - . - 1) & 0xff
a_134a5e:
    mov r8d, dword ptr [rsp + 0xc]
a_134a63:
    mov esi, 1
a_134a68:
    mov r15, qword ptr [rsp + 0x40]
a_134a6d:
    mov rdi, qword ptr [rbx + 0x40]
a_134a71:
    and r8d, 0x400
a_134a78:
    cmovne r15, qword ptr [rsp + 0x38]
a_134a7e:
    mov rdx, r15
a_134a81:
    call qword ptr [rbx + 0x28]
a_134a84:
    mov r8d, dword ptr [rsp + 0xc]
a_134a89:
    test rax, rax
a_134a8c:
    mov r12, rax
a_134a8f:
    .byte 0x75
    .byte (a_134a9a - . - 1) & 0xff
a_134a91:
    mov dword ptr [rbx + 0x1c], 0x10
a_134a98:
    .byte 0xeb
    .byte (a_134ad0 - . - 1) & 0xff
a_134a9a:
    push r14
a_134a9c:
    xor r9d, r9d
a_134a9f:
    push 0
a_134aa1:
    mov rcx, r15
a_134aa4:
    mov rdx, rax
a_134aa7:
    mov esi, r13d
a_134aaa:
    mov rdi, rbx
a_134aad:
    call a_1345c0
a_134ab2:
    pop rdx
a_134ab3:
    test eax, eax
a_134ab5:
    pop rcx
a_134ab6:
    .byte 0x75
    .byte (a_134ac7 - . - 1) & 0xff
a_134ab8:
    mov rdi, qword ptr [rbx + 0x40]
a_134abc:
    mov rsi, r12
a_134abf:
    xor r12d, r12d
a_134ac2:
    call qword ptr [rbx + 0x30]
a_134ac5:
    .byte 0xeb
    .byte (a_134ad0 - . - 1) & 0xff
a_134ac7:
    test rbp, rbp
a_134aca:
    .byte 0x74
    .byte (a_134ad0 - . - 1) & 0xff
a_134acc:
    mov qword ptr [rbp], r15
a_134ad0:
    add rsp, 0x478
a_134ad7:
    mov rax, r12
a_134ada:
    pop rbx
a_134adb:
    pop rbp
a_134adc:
    pop r12
a_134ade:
    pop r13
a_134ae0:
    pop r14
a_134ae2:
    pop r15
a_134ae4:
    ret
