/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_127e37, "ax"
    .globl f_sub_127e37
f_sub_127e37:
    .globl a_127e37
a_127e37:
    endbr64
a_127e3b:
    push r15
a_127e3d:
    push r14
a_127e3f:
    push r13
a_127e41:
    push r12
a_127e43:
    push rbp
a_127e44:
    push rbx
a_127e45:
    push rcx
a_127e46:
    mov bpl, byte ptr [rsi]
a_127e49:
    mov r12, rdi
a_127e4c:
    test bpl, bpl
a_127e4f:
    .byte 0x0f, 0x84
    .long a_127ee9 - . - 4
a_127e55:
    mov r14, rsi
a_127e58:
    movsx esi, bpl
a_127e5c:
    call qword ptr [rip + d_18a610]
a_127e62:
    test rax, rax
a_127e65:
    mov r12, rax
a_127e68:
    .byte 0x75
    .byte (a_127e6f - . - 1) & 0xff
a_127e6a:
    xor r12d, r12d
a_127e6d:
    .byte 0xeb
    .byte (a_127ee9 - . - 1) & 0xff
a_127e6f:
    movsx r15d, byte ptr [rax]
a_127e73:
    lea r13, [rax + 1]
a_127e77:
    lea rbx, [r14 + 1]
a_127e7b:
    mov dl, 1
a_127e7d:
    mov cl, byte ptr [r13]
a_127e81:
    mov al, byte ptr [rbx]
a_127e83:
    test cl, cl
a_127e85:
    .byte 0x74
    .byte (a_127ea5 - . - 1) & 0xff
a_127e87:
    test al, al
a_127e89:
    .byte 0x74
    .byte (a_127ea9 - . - 1) & 0xff
a_127e8b:
    movsx edi, al
a_127e8e:
    movsx esi, cl
a_127e91:
    sub esi, edi
a_127e93:
    inc r13
a_127e96:
    add r15d, esi
a_127e99:
    inc rbx
a_127e9c:
    cmp cl, al
a_127e9e:
    sete al
a_127ea1:
    and edx, eax
a_127ea3:
    .byte 0xeb
    .byte (a_127e7d - . - 1) & 0xff
a_127ea5:
    test al, al
a_127ea7:
    .byte 0x75
    .byte (a_127e6a - . - 1) & 0xff
a_127ea9:
    test dl, dl
a_127eab:
    .byte 0x75
    .byte (a_127ee9 - . - 1) & 0xff
a_127ead:
    sub rbx, r14
a_127eb0:
    dec rbx
a_127eb3:
    movsx eax, byte ptr [r13]
a_127eb8:
    test al, al
a_127eba:
    .byte 0x74
    .byte (a_127e6a - . - 1) & 0xff
a_127ebc:
    movsx edx, byte ptr [r12]
a_127ec1:
    inc r12
a_127ec4:
    sub eax, edx
a_127ec6:
    add r15d, eax
a_127ec9:
    .byte 0x74
    .byte (a_127ed0 - . - 1) & 0xff
a_127ecb:
    inc r13
a_127ece:
    .byte 0xeb
    .byte (a_127eb3 - . - 1) & 0xff
a_127ed0:
    cmp bpl, byte ptr [r12]
a_127ed4:
    .byte 0x75
    .byte (a_127ecb - . - 1) & 0xff
a_127ed6:
    mov rdx, rbx
a_127ed9:
    mov rsi, r14
a_127edc:
    mov rdi, r12
a_127edf:
    call qword ptr [rip + d_18a5b0]
a_127ee5:
    test eax, eax
a_127ee7:
    .byte 0x75
    .byte (a_127ecb - . - 1) & 0xff
a_127ee9:
    pop rdx
a_127eea:
    mov rax, r12
a_127eed:
    pop rbx
a_127eee:
    pop rbp
a_127eef:
    pop r12
a_127ef1:
    pop r13
a_127ef3:
    pop r14
a_127ef5:
    pop r15
a_127ef7:
    ret
