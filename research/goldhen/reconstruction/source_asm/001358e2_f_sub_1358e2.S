/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1358e2, "ax"
    .globl f_sub_1358e2
f_sub_1358e2:
    .globl a_1358e2
a_1358e2:
    endbr64
a_1358e6:
    push r13
a_1358e8:
    push r12
a_1358ea:
    push rbp
a_1358eb:
    push rbx
a_1358ec:
    sub rsp, 0x468
a_1358f3:
    mov rbp, rdx
a_1358f6:
    lea rdx, [rsp + 8]
a_1358fb:
    mov rbx, rdi
a_1358fe:
    mov r12d, esi
a_135901:
    mov r13d, ecx
a_135904:
    call a_134588
a_135909:
    test eax, eax
a_13590b:
    .byte 0x74
    .byte (a_135988 - . - 1) & 0xff
a_13590d:
    cmp dword ptr [rsp + 0x4c], 0
a_135912:
    .byte 0x75
    .byte (a_13591b - . - 1) & 0xff
a_135914:
    cmp dword ptr [rsp + 0x54], 0
a_135919:
    .byte 0x75
    .byte (a_135929 - . - 1) & 0xff
a_13591b:
    test rbx, rbx
a_13591e:
    .byte 0x74
    .byte (a_135988 - . - 1) & 0xff
a_135920:
    mov dword ptr [rbx + 0x1c], 6
a_135927:
    .byte 0xeb
    .byte (a_135988 - . - 1) & 0xff
a_135929:
    mov rdi, rbp
a_13592c:
    lea rsi, [rip + d_188e92]
a_135933:
    call qword ptr [rip + d_18a580]
a_135939:
    test rax, rax
a_13593c:
    mov rbp, rax
a_13593f:
    .byte 0x75
    .byte (a_13594f - . - 1) & 0xff
a_135941:
    test rbx, rbx
a_135944:
    .byte 0x74
    .byte (a_135988 - . - 1) & 0xff
a_135946:
    mov dword ptr [rbx + 0x1c], 0x11
a_13594d:
    .byte 0xeb
    .byte (a_135988 - . - 1) & 0xff
a_13594f:
    mov esi, r12d
a_135952:
    mov r8d, r13d
a_135955:
    mov rcx, rax
a_135958:
    lea rdx, [rip + d_12badb]
a_13595f:
    mov rdi, rbx
a_135962:
    call a_135123
a_135967:
    mov rdi, rbp
a_13596a:
    mov r12d, eax
a_13596d:
    call qword ptr [rip + d_18a568]
a_135973:
    inc eax
a_135975:
    .byte 0x75
    .byte (a_13598b - . - 1) & 0xff
a_135977:
    test r12d, r12d
a_13597a:
    .byte 0x74
    .byte (a_135988 - . - 1) & 0xff
a_13597c:
    test rbx, rbx
a_13597f:
    .byte 0x74
    .byte (a_135988 - . - 1) & 0xff
a_135981:
    mov dword ptr [rbx + 0x1c], 0x15
a_135988:
    xor r12d, r12d
a_13598b:
    add rsp, 0x468
a_135992:
    mov eax, r12d
a_135995:
    pop rbx
a_135996:
    pop rbp
a_135997:
    pop r12
a_135999:
    pop r13
a_13599b:
    ret
