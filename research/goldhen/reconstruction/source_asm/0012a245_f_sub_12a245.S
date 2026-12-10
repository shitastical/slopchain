/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12a245, "ax"
    .globl f_sub_12a245
f_sub_12a245:
a_12a245:
    endbr64
a_12a249:
    push r13
a_12a24b:
    push r12
a_12a24d:
    push rbp
a_12a24e:
    push rbx
a_12a24f:
    sub rsp, 0x18
a_12a253:
    mov r13, rdi
a_12a256:
    mov edi, 1
a_12a25b:
    mov ebx, 1
a_12a260:
    call qword ptr [rip + d_18a698]
a_12a266:
    xor r12d, r12d
a_12a269:
    mov rbp, rax
a_12a26c:
    mov rdi, r13
a_12a26f:
    call qword ptr [rip + d_18a560]
a_12a275:
    test eax, eax
a_12a277:
    .byte 0x75
    .byte (a_12a2af - . - 1) & 0xff
a_12a279:
    cmp r12, rbx
a_12a27c:
    .byte 0x75
    .byte (a_12a292 - . - 1) & 0xff
a_12a27e:
    lea rbx, [r12 + 2]
a_12a283:
    mov rdi, rbp
a_12a286:
    mov rsi, rbx
a_12a289:
    call qword ptr [rip + d_18a680]
a_12a28f:
    mov rbp, rax
a_12a292:
    lea rdi, [rbp + r12]
a_12a297:
    mov rcx, r13
a_12a29a:
    mov edx, 1
a_12a29f:
    mov esi, 1
a_12a2a4:
    call qword ptr [rip + d_18a570]
a_12a2aa:
    add r12, rax
a_12a2ad:
    .byte 0xeb
    .byte (a_12a26c - . - 1) & 0xff
a_12a2af:
    mov rdi, r13
a_12a2b2:
    call qword ptr [rip + d_18a568]
a_12a2b8:
    mov rsi, r12
a_12a2bb:
    mov rdi, rbp
a_12a2be:
    call a_12a19c
a_12a2c3:
    test rax, rax
a_12a2c6:
    .byte 0x75
    .byte (a_12a2db - . - 1) & 0xff
a_12a2c8:
    mov qword ptr [rsp + 8], rax
a_12a2cd:
    mov rdi, rbp
a_12a2d0:
    call qword ptr [rip + d_18a690]
a_12a2d6:
    mov rax, qword ptr [rsp + 8]
a_12a2db:
    add rsp, 0x18
a_12a2df:
    pop rbx
a_12a2e0:
    pop rbp
a_12a2e1:
    pop r12
a_12a2e3:
    pop r13
a_12a2e5:
    ret
