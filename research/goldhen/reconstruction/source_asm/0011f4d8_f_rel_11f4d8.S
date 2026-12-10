/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11f4d8, "ax"
    .globl f_rel_11f4d8
f_rel_11f4d8:
    .globl a_11f4d8
a_11f4d8:
    endbr64
a_11f4dc:
    push r13
a_11f4de:
    push r12
a_11f4e0:
    push rbp
a_11f4e1:
    mov rbp, rsi
a_11f4e4:
    push rbx
a_11f4e5:
    push r8
a_11f4e7:
    mov qword ptr [rdi], rsi
a_11f4ea:
    mov r12, rcx
a_11f4ed:
    mov qword ptr [rdi + 0x10], rcx
a_11f4f1:
    mov rsi, rcx
a_11f4f4:
    mov rbx, rdi
a_11f4f7:
    mov r13, rdx
a_11f4fa:
    mov rdi, rbp
a_11f4fd:
    mov edx, 7
a_11f502:
    call qword ptr [rip + d_18a900]
a_11f508:
    lea rax, [rbx + 8]
a_11f50c:
    or r8d, 0xffffffff
a_11f510:
    push r9
a_11f512:
    xor edi, edi
a_11f514:
    push rax
a_11f515:
    xor r9d, r9d
a_11f518:
    mov ecx, 0x1002
a_11f51d:
    mov edx, 7
a_11f522:
    mov rsi, r12
a_11f525:
    call qword ptr [rip + d_18a8f8]
a_11f52b:
    pop r10
a_11f52d:
    test eax, eax
a_11f52f:
    pop r11
a_11f531:
    .byte 0x78
    .byte (a_11f559 - . - 1) & 0xff
a_11f533:
    mov rdi, qword ptr [rbx + 8]
a_11f537:
    mov rdx, r12
a_11f53a:
    mov rsi, r13
a_11f53d:
    call qword ptr [rip + d_18a658]
a_11f543:
    pop rcx
a_11f544:
    mov rdx, r12
a_11f547:
    pop rbx
a_11f548:
    mov rsi, r13
a_11f54b:
    mov rdi, rbp
a_11f54e:
    pop rbp
a_11f54f:
    pop r12
a_11f551:
    pop r13
a_11f553:
    jmp qword ptr [rip + d_18a658]
a_11f559:
    pop rax
a_11f55a:
    pop rbx
a_11f55b:
    pop rbp
a_11f55c:
    pop r12
a_11f55e:
    pop r13
a_11f560:
    ret
