/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_113620, "ax"
    .globl f_install_sub_113620
f_install_sub_113620:
    .globl a_113620
a_113620:
    endbr64
a_113624:
    mov r8w, word ptr [rip + 0x890fc]
a_11362c:
    test r8w, r8w
a_113630:
    .byte 0x0f, 0x85
    .long a_1136c6 - . - 4
a_113636:
    sub rsp, 0x10
a_11363a:
    movabs rax, 0x7361656c65722f73
a_113644:
    mov qword ptr [rsp + 6], rax
a_113649:
    xor eax, eax
a_11364b:
    mov word ptr [rsp + 0xe], 0x5f65
a_113652:
    call a_113604
a_113657:
    lea rdx, [rax + 0x1300000]
a_11365e:
    add rax, 0x2200000
a_113664:
    xor ecx, ecx
a_113666:
    mov sil, byte ptr [rcx + rdx]
a_11366a:
    cmp byte ptr [rsp + rcx + 6], sil
a_11366f:
    .byte 0x75
    .byte (a_1136bc - . - 1) & 0xff
a_113671:
    inc rcx
a_113674:
    cmp rcx, 0xa
a_113678:
    .byte 0x75
    .byte (a_113666 - . - 1) & 0xff
a_11367a:
    movzx r8d, byte ptr [rdx + 0xa]
a_11367f:
    movzx eax, byte ptr [rdx + 0xe]
a_113683:
    sub r8d, 0x30
a_113687:
    imul r8w, r8w, 0x3e8
a_11368d:
    lea r8d, [r8 + rax - 0x30]
a_113692:
    movzx eax, byte ptr [rdx + 0xb]
a_113696:
    sub eax, 0x30
a_113699:
    imul eax, eax, 0x64
a_11369c:
    add r8d, eax
a_11369f:
    movzx eax, byte ptr [rdx + 0xd]
a_1136a3:
    sub eax, 0x30
a_1136a6:
    imul eax, eax, 0xa
a_1136a9:
    add r8d, eax
a_1136ac:
    mov word ptr [rip + 0x89074], r8w
a_1136b4:
    mov eax, r8d
a_1136b7:
    add rsp, 0x10
a_1136bb:
    ret
a_1136bc:
    inc rdx
a_1136bf:
    cmp rax, rdx
a_1136c2:
    .byte 0x75
    .byte (a_113664 - . - 1) & 0xff
a_1136c4:
    .byte 0xeb
    .byte (a_1136ac - . - 1) & 0xff
a_1136c6:
    mov eax, r8d
a_1136c9:
    ret
