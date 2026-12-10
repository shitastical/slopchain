/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12d58e, "ax"
    .globl f_sub_12d58e
f_sub_12d58e:
    .globl a_12d58e
a_12d58e:
    endbr64
a_12d592:
    mov rax, rdx
a_12d595:
    push rbp
a_12d596:
    mov r11, rdi
a_12d599:
    push rbx
a_12d59a:
    mov r8, rdx
a_12d59d:
    mov ebx, 0x15b0
a_12d5a2:
    xor edx, edx
a_12d5a4:
    shr r11, 0x10
a_12d5a8:
    div rbx
a_12d5ab:
    test rsi, rsi
a_12d5ae:
    mov eax, 1
a_12d5b3:
    .byte 0x0f, 0x84
    .long a_12d668 - . - 4
a_12d5b9:
    mov rcx, rsi
a_12d5bc:
    movzx ebp, di
a_12d5bf:
    mov r9, rdx
a_12d5c2:
    mov r10d, 0xfff1
a_12d5c8:
    test r8, r8
a_12d5cb:
    .byte 0x0f, 0x84
    .long a_12d660 - . - 4
a_12d5d1:
    xor ebx, ebx
a_12d5d3:
    lea eax, [rbx + 7]
a_12d5d6:
    cmp rax, r9
a_12d5d9:
    .byte 0x73
    .byte (a_12d627 - . - 1) & 0xff
a_12d5db:
    movzx esi, byte ptr [rcx]
a_12d5de:
    add ebx, 8
a_12d5e1:
    movzx edx, byte ptr [rcx + 1]
a_12d5e5:
    add rcx, 8
a_12d5e9:
    movzx eax, byte ptr [rcx - 6]
a_12d5ed:
    add esi, ebp
a_12d5ef:
    movzx ebp, byte ptr [rcx - 1]
a_12d5f3:
    add edx, esi
a_12d5f5:
    add eax, edx
a_12d5f7:
    lea edi, [rsi + rdx]
a_12d5fa:
    movzx edx, byte ptr [rcx - 5]
a_12d5fe:
    add edi, r11d
a_12d601:
    add edi, eax
a_12d603:
    add edx, eax
a_12d605:
    movzx eax, byte ptr [rcx - 4]
a_12d609:
    add edi, edx
a_12d60b:
    add eax, edx
a_12d60d:
    movzx edx, byte ptr [rcx - 3]
a_12d611:
    add edi, eax
a_12d613:
    add edx, eax
a_12d615:
    movzx eax, byte ptr [rcx - 2]
a_12d619:
    add edi, edx
a_12d61b:
    add eax, edx
a_12d61d:
    add edi, eax
a_12d61f:
    add ebp, eax
a_12d621:
    lea r11d, [rdi + rbp]
a_12d625:
    .byte 0xeb
    .byte (a_12d5d3 - . - 1) & 0xff
a_12d627:
    sub ebx, ecx
a_12d629:
    lea eax, [rbx + rcx]
a_12d62c:
    cmp rax, r9
a_12d62f:
    .byte 0x73
    .byte (a_12d63e - . - 1) & 0xff
a_12d631:
    movzx eax, byte ptr [rcx]
a_12d634:
    inc rcx
a_12d637:
    add ebp, eax
a_12d639:
    add r11d, ebp
a_12d63c:
    .byte 0xeb
    .byte (a_12d629 - . - 1) & 0xff
a_12d63e:
    mov eax, ebp
a_12d640:
    xor edx, edx
a_12d642:
    div r10d
a_12d645:
    mov eax, r11d
a_12d648:
    sub r8, r9
a_12d64b:
    mov r9d, 0x15b0
a_12d651:
    mov ebp, edx
a_12d653:
    xor edx, edx
a_12d655:
    div r10d
a_12d658:
    mov r11d, edx
a_12d65b:
    .byte 0xe9
    .long a_12d5c8 - . - 4
a_12d660:
    shl r11d, 0x10
a_12d664:
    lea eax, [r11 + rbp]
a_12d668:
    pop rbx
a_12d669:
    pop rbp
a_12d66a:
    ret
