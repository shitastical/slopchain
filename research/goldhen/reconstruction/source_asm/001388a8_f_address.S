/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1388a8, "ax"
    .globl f_address
f_address:
    .globl a_1388a8
a_1388a8:
    endbr64
a_1388ac:
    cmp byte ptr [rip + d_18a2eb], 0
a_1388b3:
    .byte 0x74
    .byte (a_138933 - . - 1) & 0xff
a_1388b5:
    push rbx
a_1388b6:
    sub rsp, 0x10
a_1388ba:
    movzx esi, byte ptr [rip + d_18aa67]
a_1388c1:
    test sil, sil
a_1388c4:
    .byte 0x74
    .byte (a_1388cd - . - 1) & 0xff
a_1388c6:
    movzx esi, byte ptr [rip + d_18aa6f]
a_1388cd:
    mov byte ptr [rip + d_18974c], sil
a_1388d4:
    call a_119118
a_1388d9:
    lea rbx, [rip + 0xac308]
a_1388e0:
    vmovss dword ptr [rsp + 0xc], xmm0
a_1388e6:
    mov rdi, rbx
a_1388e9:
    call qword ptr [rip + d_18a628]
a_1388ef:
    lea rdi, [rip + d_1855d3]
a_1388f6:
    test rax, rax
a_1388f9:
    lea rax, [rip + d_188514]
a_138900:
    cmovne rax, rbx
a_138904:
    mov rsi, rax
a_138907:
    xor eax, eax
a_138909:
    call a_11e5a2
a_13890e:
    vxorps xmm1, xmm1, xmm1
a_138912:
    vmovss xmm0, dword ptr [rsp + 0xc]
a_138918:
    lea rdi, [rip + d_18555e]
a_13891f:
    movzx edx, byte ptr [rip + d_18974c]
a_138926:
    add rsp, 0x10
a_13892a:
    pop rbx
a_13892b:
    mov rsi, rax
a_13892e:
    jmp a_119392
a_138933:
    ret
