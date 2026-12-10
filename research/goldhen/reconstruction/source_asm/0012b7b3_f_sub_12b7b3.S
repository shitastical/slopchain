/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12b7b3, "ax"
    .globl f_sub_12b7b3
f_sub_12b7b3:
    .globl a_12b7b3
a_12b7b3:
    push rbp
a_12b7b4:
    push rbx
a_12b7b5:
    push rcx
a_12b7b6:
    mov rdx, qword ptr [rdi + 0x98]
a_12b7bd:
    mov rbx, rdi
a_12b7c0:
    test rdx, rdx
a_12b7c3:
    .byte 0x74
    .byte (a_12b7d6 - . - 1) & 0xff
a_12b7c5:
    mov rax, qword ptr [rdi + 0xb0]
a_12b7cc:
    sub rax, qword ptr [rdi + 0x88]
a_12b7d3:
    mov qword ptr [rdx], rax
a_12b7d6:
    mov rax, qword ptr [rbx + 0xa0]
a_12b7dd:
    test rax, rax
a_12b7e0:
    .byte 0x74
    .byte (a_12b832 - . - 1) & 0xff
a_12b7e2:
    mov rdi, qword ptr [rbx + 0xc0]
a_12b7e9:
    mov rbp, qword ptr [rax]
a_12b7ec:
    mov eax, dword ptr [rbx + 0x74]
a_12b7ef:
    sub rbp, rdi
a_12b7f2:
    cmp rbp, rax
a_12b7f5:
    cmova rbp, rax
a_12b7f9:
    mov eax, dword ptr [rbx + 0x70]
a_12b7fc:
    add rdi, qword ptr [rbx + 0x90]
a_12b803:
    mov rdx, rbp
a_12b806:
    lea rsi, [rbx + rax + 0x392aa]
a_12b80e:
    call qword ptr [rip + d_18a658]
a_12b814:
    add dword ptr [rbx + 0x70], ebp
a_12b817:
    sub dword ptr [rbx + 0x74], ebp
a_12b81a:
    mov rax, qword ptr [rbx + 0xa0]
a_12b821:
    add rbp, qword ptr [rbx + 0xc0]
a_12b828:
    mov qword ptr [rbx + 0xc0], rbp
a_12b82f:
    mov qword ptr [rax], rbp
a_12b832:
    xor eax, eax
a_12b834:
    cmp dword ptr [rbx + 0x78], 0
a_12b838:
    .byte 0x74
    .byte (a_12b843 - . - 1) & 0xff
a_12b83a:
    xor eax, eax
a_12b83c:
    cmp dword ptr [rbx + 0x74], 0
a_12b840:
    sete al
a_12b843:
    pop rdx
a_12b844:
    pop rbx
a_12b845:
    pop rbp
a_12b846:
    ret
