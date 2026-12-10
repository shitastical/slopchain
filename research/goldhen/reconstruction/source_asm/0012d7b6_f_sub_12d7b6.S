/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12d7b6, "ax"
    .globl f_sub_12d7b6
f_sub_12d7b6:
    .globl a_12d7b6
a_12d7b6:
    endbr64
a_12d7ba:
    test rdi, rdi
a_12d7bd:
    mov r8d, 0xfffffffe
a_12d7c3:
    .byte 0x0f, 0x84
    .long a_12d88e - . - 4
a_12d7c9:
    cmp esi, 0xf
a_12d7cc:
    push rbp
a_12d7cd:
    push rbx
a_12d7ce:
    mov ebp, esi
a_12d7d0:
    push rcx
a_12d7d1:
    mov rbx, rdi
a_12d7d4:
    .byte 0x74
    .byte (a_12d7e5 - . - 1) & 0xff
a_12d7d6:
    cmp esi, -0xf
a_12d7d9:
    mov r8d, 0xffffd8f0
a_12d7df:
    .byte 0x0f, 0x85
    .long a_12d887 - . - 4
a_12d7e5:
    cmp qword ptr [rbx + 0x40], 0
a_12d7ea:
    mov dword ptr [rbx + 0x58], 0
a_12d7f1:
    mov qword ptr [rbx + 0x60], 0
a_12d7f9:
    mov qword ptr [rbx + 0x30], 0
a_12d801:
    mov qword ptr [rbx + 0x10], 0
a_12d809:
    mov qword ptr [rbx + 0x28], 0
a_12d811:
    mov qword ptr [rbx + 0x68], 0
a_12d819:
    .byte 0x75
    .byte (a_12d826 - . - 1) & 0xff
a_12d81b:
    lea rax, [rip - 0x3374]
a_12d822:
    mov qword ptr [rbx + 0x40], rax
a_12d826:
    cmp qword ptr [rbx + 0x48], 0
a_12d82b:
    .byte 0x75
    .byte (a_12d838 - . - 1) & 0xff
a_12d82d:
    lea rax, [rip + d_12a4bf]
a_12d834:
    mov qword ptr [rbx + 0x48], rax
a_12d838:
    mov rdi, qword ptr [rbx + 0x50]
a_12d83c:
    mov edx, 0xa0d0
a_12d841:
    mov esi, 1
a_12d846:
    call qword ptr [rbx + 0x40]
a_12d849:
    mov r8d, 0xfffffffc
a_12d84f:
    test rax, rax
a_12d852:
    .byte 0x74
    .byte (a_12d887 - . - 1) & 0xff
a_12d854:
    mov qword ptr [rbx + 0x38], rax
a_12d858:
    xor r8d, r8d
a_12d85b:
    mov dword ptr [rax], 0
a_12d861:
    mov dword ptr [rax + 0xa0cc], 1
a_12d86b:
    mov qword ptr [rax + 0x20b8], 0
a_12d876:
    mov qword ptr [rax + 0x20c0], 1
a_12d881:
    mov dword ptr [rax + 0x20c8], ebp
a_12d887:
    pop rdx
a_12d888:
    mov eax, r8d
a_12d88b:
    pop rbx
a_12d88c:
    pop rbp
a_12d88d:
    ret
a_12d88e:
    mov eax, r8d
a_12d891:
    ret
