/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18eca4, "ax"
    .globl f_sub_18eca4
f_sub_18eca4:
    .globl a_18eca4
a_18eca4:
    push r13
a_18eca6:
    push r12
a_18eca8:
    push rbp
a_18eca9:
    push rbx
a_18ecaa:
    mov rbx, rdi
a_18ecad:
    sub rsp, 0x18
a_18ecb1:
    cmp dword ptr [rbx + 0x34], 1
a_18ecb5:
    mov edi, dword ptr [rdi + 0xc]
a_18ecb8:
    .byte 0x0f, 0x84
    .long a_18ed54 - . - 4
a_18ecbe:
    lea rax, [rip + 0x53b7]
a_18ecc5:
    xor edx, edx
a_18ecc7:
    xor esi, esi
a_18ecc9:
    call qword ptr [rax]
a_18eccb:
    mov dword ptr [rbx + 0x10], eax
a_18ecce:
    mov r12d, eax
a_18ecd1:
    test r12d, r12d
a_18ecd4:
    .byte 0x78
    .byte (a_18ed44 - . - 1) & 0xff
a_18ecd6:
    cmp dword ptr [rbx + 0x34], 1
a_18ecda:
    lea r13, [rsp + 8]
a_18ecdf:
    mov ebp, dword ptr [rbx + 0x10]
a_18ece2:
    mov dword ptr [rsp + 8], 0x80000
a_18ecea:
    cmove ebp, dword ptr [rbx + 0xc]
a_18ecee:
    mov dword ptr [rsp + 0xc], 1
a_18ecf6:
    lea rbx, [rip + 0x52bf]
a_18ecfd:
    mov r8d, 4
a_18ed03:
    mov rcx, r13
a_18ed06:
    mov edx, 0x1001
a_18ed0b:
    mov esi, 0xffff
a_18ed10:
    mov edi, ebp
a_18ed12:
    call qword ptr [rbx]
a_18ed14:
    mov r8d, 4
a_18ed1a:
    mov rcx, r13
a_18ed1d:
    mov edx, 0x1002
a_18ed22:
    mov esi, 0xffff
a_18ed27:
    mov edi, ebp
a_18ed29:
    call qword ptr [rbx]
a_18ed2b:
    lea rcx, [rsp + 0xc]
a_18ed30:
    mov r8d, 4
a_18ed36:
    mov edx, 1
a_18ed3b:
    mov esi, 6
a_18ed40:
    mov edi, ebp
a_18ed42:
    call qword ptr [rbx]
a_18ed44:
    add rsp, 0x18
a_18ed48:
    mov eax, r12d
a_18ed4b:
    pop rbx
a_18ed4c:
    pop rbp
a_18ed4d:
    pop r12
a_18ed4f:
    pop r13
a_18ed51:
    ret
    .byte 0x66, 0x90
a_18ed54:
    lea rax, [rip + 0x52b9]
a_18ed5b:
    lea rsi, [rbx + 0x24]
a_18ed5f:
    mov edx, 0x10
a_18ed64:
    call qword ptr [rax]
a_18ed66:
    mov r12d, eax
a_18ed69:
    .byte 0xe9
    .long a_18ecd1 - . - 4
