/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1901d4, "ax"
    .globl f_action_1901d4
f_action_1901d4:
a_1901d4:
    endbr64
a_1901d8:
    push r12
a_1901da:
    push rbp
a_1901db:
    push rbx
a_1901dc:
    mov rbx, rdi
a_1901df:
    sub rsp, 0x400
a_1901e6:
    mov r9, qword ptr [rdi + 0x538]
a_1901ed:
    lea rax, [rip + 0x3cb8]
a_1901f4:
    test r9, r9
a_1901f7:
    mov r10, qword ptr [rax]
a_1901fa:
    .byte 0x0f, 0x84
    .long a_1902d4 - . - 4
a_190200:
    cmp byte ptr [r9], 0x2f
a_190204:
    .byte 0x0f, 0x84
    .long a_19029c - . - 4
a_19020a:
    cmp byte ptr [rdi + 0x541], 0
a_190211:
    lea rax, [rip + d_19305a]
a_190218:
    lea r8, [rip + d_19320d]
a_19021f:
    mov rbp, rsp
a_190222:
    lea rcx, [rdi + 0x540]
a_190229:
    lea rdx, [rip + d_1931f3]
a_190230:
    mov esi, 0x400
a_190235:
    cmovne r8, rax
a_190239:
    mov rdi, rbp
a_19023c:
    xor eax, eax
a_19023e:
    call r10
a_190241:
    test eax, eax
a_190243:
    .byte 0x78
    .byte (a_19024e - . - 1) & 0xff
a_190245:
    inc eax
a_190247:
    cmp eax, 0x400
a_19024c:
    .byte 0x77
    .byte (a_1902bc - . - 1) & 0xff
a_19024e:
    mov rdi, rbp
a_190251:
    lea rbp, [rip + d_1933e4]
a_190258:
    call a_18c854
a_19025d:
    test eax, eax
a_19025f:
    lea rax, [rip + 0x3cd6]
a_190266:
    mov r12, qword ptr [rax]
a_190269:
    .byte 0x78
    .byte (a_190272 - . - 1) & 0xff
a_19026b:
    lea rbp, [rip + d_193524]
a_190272:
    lea rax, [rip + 0x3de3]
a_190279:
    mov rdi, rbp
a_19027c:
    call qword ptr [rax]
a_19027e:
    mov edi, dword ptr [rbx + 8]
a_190281:
    mov rsi, rbp
a_190284:
    mov rdx, rax
a_190287:
    mov ecx, 0x20000
a_19028c:
    call r12
a_19028f:
    add rsp, 0x400
a_190296:
    pop rbx
a_190297:
    pop rbp
a_190298:
    pop r12
a_19029a:
    ret
    .byte 0x90
a_19029c:
    mov rbp, rsp
a_19029f:
    mov rcx, r9
a_1902a2:
    lea rdx, [rip + d_193273]
a_1902a9:
    mov esi, 0x400
a_1902ae:
    mov rdi, rbp
a_1902b1:
    xor eax, eax
a_1902b3:
    call r10
a_1902b6:
    .byte 0xeb
    .byte (a_190241 - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x40, 0x00
a_1902bc:
    lea rax, [rip + 0x3c79]
a_1902c3:
    lea rbp, [rip + d_1933e4]
a_1902ca:
    mov r12, qword ptr [rax]
a_1902cd:
    .byte 0xeb
    .byte (a_190272 - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_1902d4:
    lea rcx, [rdi + 0x540]
a_1902db:
    mov rbp, rsp
a_1902de:
    .byte 0xeb
    .byte (a_1902a2 - . - 1) & 0xff
