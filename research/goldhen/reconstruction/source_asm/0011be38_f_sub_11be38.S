/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11be38, "ax"
    .globl f_sub_11be38
f_sub_11be38:
    .globl a_11be38
a_11be38:
    endbr64
a_11be3c:
    push r15
a_11be3e:
    push r14
a_11be40:
    push r13
a_11be42:
    push r12
a_11be44:
    push rbp
a_11be45:
    push rbx
a_11be46:
    push rcx
a_11be47:
    mov rbx, rdi
a_11be4a:
    mov r12, rsi
a_11be4d:
    mov r13, rdx
a_11be50:
    call a_11bc2a
a_11be55:
    mov r15d, 8
a_11be5b:
    mov ebp, eax
a_11be5d:
    movsxd r14, ebp
a_11be60:
    mov rax, qword ptr [rbx + 8]
a_11be64:
    imul r14, r14, 0x18
a_11be68:
    add rax, r14
a_11be6b:
    cmp dword ptr [rax + 8], 1
a_11be6f:
    .byte 0x75
    .byte (a_11be8c - . - 1) & 0xff
a_11be71:
    mov rdi, qword ptr [rax]
a_11be74:
    mov rsi, r12
a_11be77:
    call qword ptr [rip + d_18a638]
a_11be7d:
    test eax, eax
a_11be7f:
    .byte 0x75
    .byte (a_11be8c - . - 1) & 0xff
a_11be81:
    mov rdx, qword ptr [rbx + 8]
a_11be85:
    mov rdx, qword ptr [rdx + r14 + 0x10]
a_11be8a:
    .byte 0xeb
    .byte (a_11bea0 - . - 1) & 0xff
a_11be8c:
    lea eax, [rbp + 1]
a_11be8f:
    cdq
a_11be90:
    idiv dword ptr [rbx]
a_11be92:
    dec r15d
a_11be95:
    mov ebp, edx
a_11be97:
    .byte 0x75
    .byte (a_11be5d - . - 1) & 0xff
a_11be99:
    xor edx, edx
a_11be9b:
    mov eax, 0xfffffffd
a_11bea0:
    mov qword ptr [r13], rdx
a_11bea4:
    pop rdx
a_11bea5:
    pop rbx
a_11bea6:
    pop rbp
a_11bea7:
    pop r12
a_11bea9:
    pop r13
a_11beab:
    pop r14
a_11bead:
    pop r15
a_11beaf:
    ret
