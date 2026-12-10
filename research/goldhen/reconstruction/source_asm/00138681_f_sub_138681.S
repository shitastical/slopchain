/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_138681, "ax"
    .globl f_sub_138681
f_sub_138681:
    .globl a_138681
a_138681:
    endbr64
a_138685:
    test rdi, rdi
a_138688:
    .byte 0x74
    .byte (a_1386df - . - 1) & 0xff
a_13868a:
    push rbp
a_13868b:
    push rbx
a_13868c:
    mov rbp, rsi
a_13868f:
    push r8
a_138691:
    mov rsi, rdx
a_138694:
    mov ebx, ecx
a_138696:
    call qword ptr [rip + d_18a4a0]
a_13869c:
    test rax, rax
a_13869f:
    mov rdi, rax
a_1386a2:
    .byte 0x74
    .byte (a_1386db - . - 1) & 0xff
a_1386a4:
    call qword ptr [rip + d_18a488]
a_1386aa:
    test rax, rax
a_1386ad:
    mov rsi, rax
a_1386b0:
    .byte 0x74
    .byte (a_1386db - . - 1) & 0xff
a_1386b2:
    mov rdi, qword ptr [rip + d_18a9d0]
a_1386b9:
    call qword ptr [rip + d_18a4c8]
a_1386bf:
    test rax, rax
a_1386c2:
    .byte 0x74
    .byte (a_1386db - . - 1) & 0xff
a_1386c4:
    test rbp, rbp
a_1386c7:
    movzx esi, bl
a_1386ca:
    .byte 0x74
    .byte (a_1386d4 - . - 1) & 0xff
a_1386cc:
    pop rcx
a_1386cd:
    mov rdi, rbp
a_1386d0:
    pop rbx
a_1386d1:
    pop rbp
a_1386d2:
    jmp rax
a_1386d4:
    pop rdx
a_1386d5:
    mov edi, esi
a_1386d7:
    pop rbx
a_1386d8:
    pop rbp
a_1386d9:
    jmp rax
a_1386db:
    pop rax
a_1386dc:
    pop rbx
a_1386dd:
    pop rbp
a_1386de:
    ret
a_1386df:
    ret
