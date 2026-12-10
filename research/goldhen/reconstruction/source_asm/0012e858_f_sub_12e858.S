/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12e858, "ax"
    .globl f_sub_12e858
f_sub_12e858:
    .globl a_12e858
a_12e858:
    endbr64
a_12e85c:
    push r12
a_12e85e:
    push rbp
a_12e85f:
    mov rbp, rdi
a_12e862:
    push rbx
a_12e863:
    mov edi, esi
a_12e865:
    mov ebx, edx
a_12e867:
    mov esi, ecx
a_12e869:
    mov edx, r9d
a_12e86c:
    mov r10d, ecx
a_12e86f:
    mov r11d, r8d
a_12e872:
    call a_12e7eb
a_12e877:
    or ah, 0x20
a_12e87a:
    test rbp, rbp
a_12e87d:
    mov r12d, eax
a_12e880:
    mov eax, 0xfffffffe
a_12e885:
    .byte 0x0f, 0x84
    .long a_12e948 - . - 4
a_12e88b:
    cmp ebx, 8
a_12e88e:
    mov eax, 0xffffd8f0
a_12e893:
    .byte 0x0f, 0x85
    .long a_12e948 - . - 4
a_12e899:
    dec r11d
a_12e89c:
    cmp r11d, 8
a_12e8a0:
    .byte 0x0f, 0x87
    .long a_12e948 - . - 4
a_12e8a6:
    cmp r10d, 0xf
a_12e8aa:
    .byte 0x74
    .byte (a_12e8b6 - . - 1) & 0xff
a_12e8ac:
    cmp r10d, -0xf
a_12e8b0:
    .byte 0x0f, 0x85
    .long a_12e948 - . - 4
a_12e8b6:
    cmp qword ptr [rbp + 0x40], 0
a_12e8bb:
    mov dword ptr [rbp + 0x58], 0
a_12e8c2:
    mov qword ptr [rbp + 0x60], 1
a_12e8ca:
    mov qword ptr [rbp + 0x30], 0
a_12e8d2:
    mov qword ptr [rbp + 0x68], 0
a_12e8da:
    mov qword ptr [rbp + 0x10], 0
a_12e8e2:
    mov qword ptr [rbp + 0x28], 0
a_12e8ea:
    .byte 0x75
    .byte (a_12e8f7 - . - 1) & 0xff
a_12e8ec:
    lea rax, [rip - 0x4445]
a_12e8f3:
    mov qword ptr [rbp + 0x40], rax
a_12e8f7:
    cmp qword ptr [rbp + 0x48], 0
a_12e8fc:
    .byte 0x75
    .byte (a_12e909 - . - 1) & 0xff
a_12e8fe:
    lea rax, [rip + d_12a4bf]
a_12e905:
    mov qword ptr [rbp + 0x48], rax
a_12e909:
    mov rdi, qword ptr [rbp + 0x50]
a_12e90d:
    mov edx, 0x4df78
a_12e912:
    mov esi, 1
a_12e917:
    call qword ptr [rbp + 0x40]
a_12e91a:
    mov rdi, rax
a_12e91d:
    mov eax, 0xfffffffc
a_12e922:
    test rdi, rdi
a_12e925:
    .byte 0x74
    .byte (a_12e948 - . - 1) & 0xff
a_12e927:
    mov qword ptr [rbp + 0x38], rdi
a_12e92b:
    xor edx, edx
a_12e92d:
    xor esi, esi
a_12e92f:
    mov ecx, r12d
a_12e932:
    call a_12e478
a_12e937:
    test eax, eax
a_12e939:
    .byte 0x74
    .byte (a_12e948 - . - 1) & 0xff
a_12e93b:
    mov rdi, rbp
a_12e93e:
    call a_12d740
a_12e943:
    mov eax, 0xffffd8f0
a_12e948:
    pop rbx
a_12e949:
    pop rbp
a_12e94a:
    pop r12
a_12e94c:
    ret
