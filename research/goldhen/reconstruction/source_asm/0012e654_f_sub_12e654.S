/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12e654, "ax"
    .globl f_sub_12e654
f_sub_12e654:
    .globl a_12e654
a_12e654:
    endbr64
a_12e658:
    push r15
a_12e65a:
    push r14
a_12e65c:
    push r13
a_12e65e:
    push r12
a_12e660:
    push rbp
a_12e661:
    push rbx
a_12e662:
    sub rsp, 0x18
a_12e666:
    test rsi, rsi
a_12e669:
    setne bl
a_12e66c:
    test rdi, rdi
a_12e66f:
    sete al
a_12e672:
    and ebx, eax
a_12e674:
    test rdx, rdx
a_12e677:
    sete al
a_12e67a:
    or bl, al
a_12e67c:
    .byte 0x74
    .byte (a_12e683 - . - 1) & 0xff
a_12e67e:
    xor r12d, r12d
a_12e681:
    .byte 0xeb
    .byte (a_12e6e2 - . - 1) & 0xff
a_12e683:
    mov dword ptr [rsp + 0xc], r8d
a_12e688:
    mov r12, rdi
a_12e68b:
    mov r13, rsi
a_12e68e:
    mov r14, rdx
a_12e691:
    mov r15, rcx
a_12e694:
    mov edi, 0x4df78
a_12e699:
    call qword ptr [rip + d_18a698]
a_12e69f:
    test rax, rax
a_12e6a2:
    mov rbp, rax
a_12e6a5:
    .byte 0x74
    .byte (a_12e67e - . - 1) & 0xff
a_12e6a7:
    mov ecx, dword ptr [rsp + 0xc]
a_12e6ab:
    mov rdx, r15
a_12e6ae:
    mov rsi, r14
a_12e6b1:
    mov rdi, rax
a_12e6b4:
    call a_12e478
a_12e6b9:
    test eax, eax
a_12e6bb:
    .byte 0x75
    .byte (a_12e6d5 - . - 1) & 0xff
a_12e6bd:
    mov ecx, 4
a_12e6c2:
    mov rdx, r13
a_12e6c5:
    mov rsi, r12
a_12e6c8:
    mov rdi, rbp
a_12e6cb:
    call a_12e454
a_12e6d0:
    dec eax
a_12e6d2:
    sete bl
a_12e6d5:
    movzx r12d, bl
a_12e6d9:
    mov rdi, rbp
a_12e6dc:
    call qword ptr [rip + d_18a690]
a_12e6e2:
    add rsp, 0x18
a_12e6e6:
    mov eax, r12d
a_12e6e9:
    pop rbx
a_12e6ea:
    pop rbp
a_12e6eb:
    pop r12
a_12e6ed:
    pop r13
a_12e6ef:
    pop r14
a_12e6f1:
    pop r15
a_12e6f3:
    ret
