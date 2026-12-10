/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_195298, "ax"
    .globl f_sub_195298
f_sub_195298:
    .globl a_195298
a_195298:
    endbr64
a_19529c:
    push r14
a_19529e:
    push r13
a_1952a0:
    xor r13d, r13d
a_1952a3:
    push r12
a_1952a5:
    push rbp
a_1952a6:
    mov rbp, rdi
a_1952a9:
    push rbx
a_1952aa:
    cmp dword ptr [rbp + 8], r13d
a_1952ae:
    mov rdi, qword ptr [rbp]
a_1952b2:
    .byte 0x7e
    .byte (a_195301 - . - 1) & 0xff
a_1952b4:
    imul rax, r13, 0x18
a_1952b8:
    xor r14d, r14d
a_1952bb:
    lea rbx, [rdi + rax]
a_1952bf:
    cmp dword ptr [rbx + 0x10], r14d
a_1952c3:
    mov rdi, qword ptr [rbx + 8]
a_1952c7:
    mov rax, qword ptr [rip + 0x187e]
a_1952ce:
    .byte 0x7e
    .byte (a_1952f1 - . - 1) & 0xff
a_1952d0:
    mov rdx, r14
a_1952d3:
    inc r14
a_1952d6:
    shl rdx, 4
a_1952da:
    lea r12, [rdi + rdx]
a_1952de:
    mov rdi, qword ptr [r12]
a_1952e2:
    call rax
a_1952e4:
    mov rdi, qword ptr [r12 + 8]
a_1952e9:
    call qword ptr [rip + 0x185d]
a_1952ef:
    .byte 0xeb
    .byte (a_1952bf - . - 1) & 0xff
a_1952f1:
    call rax
a_1952f3:
    mov rdi, qword ptr [rbx]
a_1952f6:
    inc r13
a_1952f9:
    call qword ptr [rip + 0x184d]
a_1952ff:
    .byte 0xeb
    .byte (a_1952aa - . - 1) & 0xff
a_195301:
    call qword ptr [rip + 0x1845]
a_195307:
    pop rbx
a_195308:
    mov rdi, rbp
a_19530b:
    pop rbp
a_19530c:
    pop r12
a_19530e:
    pop r13
a_195310:
    pop r14
a_195312:
    jmp qword ptr [rip + 0x1834]
