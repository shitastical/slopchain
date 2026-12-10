/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12d66b, "ax"
    .globl f_sub_12d66b
f_sub_12d66b:
    .globl a_12d66b
a_12d66b:
    endbr64
a_12d66f:
    mov eax, edi
a_12d671:
    mov rcx, rdx
a_12d674:
    not eax
a_12d676:
    mov rdi, rsi
a_12d679:
    lea r9, [rsi + rdx]
a_12d67d:
    lea r8, [rip + d_1848c8]
a_12d684:
    mov rdx, r9
a_12d687:
    sub rdx, rdi
a_12d68a:
    cmp rdx, 3
a_12d68e:
    .byte 0x76
    .byte (a_12d6d1 - . - 1) & 0xff
a_12d690:
    mov edx, eax
a_12d692:
    xor al, byte ptr [rdi]
a_12d694:
    shr edx, 8
a_12d697:
    add rdi, 4
a_12d69b:
    movzx eax, al
a_12d69e:
    xor edx, dword ptr [r8 + rax*4]
a_12d6a2:
    mov eax, edx
a_12d6a4:
    xor dl, byte ptr [rdi - 3]
a_12d6a7:
    shr eax, 8
a_12d6aa:
    movzx edx, dl
a_12d6ad:
    xor eax, dword ptr [r8 + rdx*4]
a_12d6b1:
    mov edx, eax
a_12d6b3:
    xor al, byte ptr [rdi - 2]
a_12d6b6:
    shr edx, 8
a_12d6b9:
    movzx eax, al
a_12d6bc:
    xor edx, dword ptr [r8 + rax*4]
a_12d6c0:
    mov eax, edx
a_12d6c2:
    xor dl, byte ptr [rdi - 1]
a_12d6c5:
    shr eax, 8
a_12d6c8:
    movzx edx, dl
a_12d6cb:
    xor eax, dword ptr [r8 + rdx*4]
a_12d6cf:
    .byte 0xeb
    .byte (a_12d684 - . - 1) & 0xff
a_12d6d1:
    mov rdx, rcx
a_12d6d4:
    lea rdi, [rip + d_1848c8]
a_12d6db:
    shr rdx, 2
a_12d6df:
    imul rdx, rdx, -4
a_12d6e3:
    add rcx, rdx
a_12d6e6:
    sub rsi, rdx
a_12d6e9:
    xor edx, edx
a_12d6eb:
    cmp rcx, rdx
a_12d6ee:
    .byte 0x74
    .byte (a_12d709 - . - 1) & 0xff
a_12d6f0:
    mov r8d, eax
a_12d6f3:
    xor al, byte ptr [rsi + rdx]
a_12d6f6:
    shr r8d, 8
a_12d6fa:
    inc rdx
a_12d6fd:
    movzx eax, al
a_12d700:
    xor r8d, dword ptr [rdi + rax*4]
a_12d704:
    mov eax, r8d
a_12d707:
    .byte 0xeb
    .byte (a_12d6eb - . - 1) & 0xff
a_12d709:
    not eax
a_12d70b:
    ret
