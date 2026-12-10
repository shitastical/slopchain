/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11bdaf, "ax"
    .globl f_sub_11bdaf
f_sub_11bdaf:
    .globl a_11bdaf
a_11bdaf:
    endbr64
a_11bdb3:
    push r14
a_11bdb5:
    push r13
a_11bdb7:
    push r12
a_11bdb9:
    push rbp
a_11bdba:
    push rbx
a_11bdbb:
    mov eax, dword ptr [rdi]
a_11bdbd:
    mov rbx, rdi
a_11bdc0:
    mov esi, 0x18
a_11bdc5:
    lea edi, [rax + rax]
a_11bdc8:
    movsxd rdi, edi
a_11bdcb:
    call qword ptr [rip + d_18a688]
a_11bdd1:
    mov rdx, rax
a_11bdd4:
    or eax, 0xffffffff
a_11bdd7:
    test rdx, rdx
a_11bdda:
    .byte 0x74
    .byte (a_11be2f - . - 1) & 0xff
a_11bddc:
    mov r14d, dword ptr [rbx]
a_11bddf:
    mov dword ptr [rbx + 4], 0
a_11bde6:
    mov r13, qword ptr [rbx + 8]
a_11bdea:
    mov qword ptr [rbx + 8], rdx
a_11bdee:
    xor r12d, r12d
a_11bdf1:
    lea eax, [r14 + r14]
a_11bdf5:
    mov dword ptr [rbx], eax
a_11bdf7:
    mov rbp, r13
a_11bdfa:
    cmp r12d, r14d
a_11bdfd:
    .byte 0x7d
    .byte (a_11be24 - . - 1) & 0xff
a_11bdff:
    cmp dword ptr [rbp + 8], 0
a_11be03:
    .byte 0x75
    .byte (a_11be0e - . - 1) & 0xff
a_11be05:
    inc r12d
a_11be08:
    add rbp, 0x18
a_11be0c:
    .byte 0xeb
    .byte (a_11bdfa - . - 1) & 0xff
a_11be0e:
    mov rdx, qword ptr [rbp + 0x10]
a_11be12:
    mov rdi, rbx
a_11be15:
    mov rsi, qword ptr [rbp]
a_11be19:
    call a_11bd1f
a_11be1e:
    test eax, eax
a_11be20:
    .byte 0x74
    .byte (a_11be05 - . - 1) & 0xff
a_11be22:
    .byte 0xeb
    .byte (a_11be2f - . - 1) & 0xff
a_11be24:
    mov rdi, r13
a_11be27:
    call qword ptr [rip + d_18a690]
a_11be2d:
    xor eax, eax
a_11be2f:
    pop rbx
a_11be30:
    pop rbp
a_11be31:
    pop r12
a_11be33:
    pop r13
a_11be35:
    pop r14
a_11be37:
    ret
