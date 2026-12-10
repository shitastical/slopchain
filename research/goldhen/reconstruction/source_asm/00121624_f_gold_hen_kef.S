/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_121624, "ax"
    .globl f_gold_hen_kef
f_gold_hen_kef:
    .globl a_121624
a_121624:
    endbr64
a_121628:
    push r12
a_12162a:
    lea r12, [rip + d_187d0f]
a_121631:
    push rbp
a_121632:
    lea rbp, [rip + d_18aa28]
a_121639:
    xor r8d, r8d
a_12163c:
    mov edx, 0x120
a_121641:
    push rcx
a_121642:
    mov rsi, r12
a_121645:
    xor ecx, ecx
a_121647:
    mov rdi, rbp
a_12164a:
    call qword ptr [rip + d_18a830]
a_121650:
    test eax, eax
a_121652:
    .byte 0x78
    .byte (a_121666 - . - 1) & 0xff
a_121654:
    cmp byte ptr [rip + d_18aa49], 0
a_12165b:
    .byte 0x74
    .byte (a_12167b - . - 1) & 0xff
a_12165d:
    xor edi, edi
a_12165f:
    call a_1214fc
a_121664:
    .byte 0xeb
    .byte (a_12167b - . - 1) & 0xff
a_121666:
    mov rsi, r12
a_121669:
    mov rdi, rbp
a_12166c:
    call qword ptr [rip + d_18a828]
a_121672:
    test eax, eax
a_121674:
    .byte 0x79
    .byte (a_121654 - . - 1) & 0xff
a_121676:
    pop rax
a_121677:
    pop rbp
a_121678:
    pop r12
a_12167a:
    ret
a_12167b:
    cmp byte ptr [rip + d_18aa48], 0
a_121682:
    .byte 0x74
    .byte (a_12168b - . - 1) & 0xff
a_121684:
    xor edi, edi
a_121686:
    call a_121578
a_12168b:
    movzx edi, byte ptr [rip + d_18aa4a]
a_121692:
    call a_11b257
a_121697:
    movzx edi, byte ptr [rip + d_18aaa6]
a_12169e:
    pop rdx
a_12169f:
    pop rbp
a_1216a0:
    pop r12
a_1216a2:
    jmp a_11b3fd
