/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12a323, "ax"
    .globl f_cheat_sub_12a323
f_cheat_sub_12a323:
    .globl a_12a323
a_12a323:
    endbr64
a_12a327:
    push r15
a_12a329:
    push r14
a_12a32b:
    push r13
a_12a32d:
    push r12
a_12a32f:
    push rbp
a_12a330:
    push rbx
a_12a331:
    push rcx
a_12a332:
    mov rbp, rdi
a_12a335:
    call a_129a94
a_12a33a:
    mov r13, rsi
a_12a33d:
    xor r12d, r12d
a_12a340:
    mov r14, rax
a_12a343:
    cmp r14, r12
a_12a346:
    .byte 0x74
    .byte (a_12a3bb - . - 1) & 0xff
a_12a348:
    mov rsi, r12
a_12a34b:
    mov rdi, rbp
a_12a34e:
    call a_129aab
a_12a353:
    mov rdi, r13
a_12a356:
    mov r15, qword ptr [rax + 8]
a_12a35a:
    mov rbx, rax
a_12a35d:
    call qword ptr [rip + d_18a628]
a_12a363:
    cmp r15, rax
a_12a366:
    .byte 0x75
    .byte (a_12a3b6 - . - 1) & 0xff
a_12a368:
    mov rdx, qword ptr [rbx + 8]
a_12a36c:
    mov rsi, r13
a_12a36f:
    mov rdi, qword ptr [rbx]
a_12a372:
    call qword ptr [rip + d_18a630]
a_12a378:
    test eax, eax
a_12a37a:
    .byte 0x75
    .byte (a_12a3b6 - . - 1) & 0xff
a_12a37c:
    mov rsi, r12
a_12a37f:
    mov rdi, rbp
a_12a382:
    call a_129aca
a_12a387:
    mov rbx, rax
a_12a38a:
    mov rax, qword ptr [rax + 8]
a_12a38e:
    lea rdi, [rax + 1]
a_12a392:
    call qword ptr [rip + d_18a698]
a_12a398:
    mov rdx, qword ptr [rbx + 8]
a_12a39c:
    mov rsi, qword ptr [rbx]
a_12a39f:
    mov r12, rax
a_12a3a2:
    mov rdi, rax
a_12a3a5:
    call qword ptr [rip + d_18a658]
a_12a3ab:
    mov rax, qword ptr [rbx + 8]
a_12a3af:
    mov byte ptr [r12 + rax], 0
a_12a3b4:
    .byte 0xeb
    .byte (a_12a3be - . - 1) & 0xff
a_12a3b6:
    inc r12
a_12a3b9:
    .byte 0xeb
    .byte (a_12a343 - . - 1) & 0xff
a_12a3bb:
    xor r12d, r12d
a_12a3be:
    pop rdx
a_12a3bf:
    mov rax, r12
a_12a3c2:
    pop rbx
a_12a3c3:
    pop rbp
a_12a3c4:
    pop r12
a_12a3c6:
    pop r13
a_12a3c8:
    pop r14
a_12a3ca:
    pop r15
a_12a3cc:
    ret
