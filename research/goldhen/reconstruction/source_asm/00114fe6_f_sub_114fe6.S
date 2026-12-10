/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_114fe6, "ax"
    .globl f_sub_114fe6
f_sub_114fe6:
    .globl a_114fe6
a_114fe6:
    endbr64
a_114fea:
    or eax, 0xffffffff
a_114fed:
    cmp qword ptr [rip + d_189d88], 0x400000
a_114ff8:
    movzx edx, byte ptr [rip + d_18a2a0]
a_114fff:
    .byte 0x75
    .byte (a_115050 - . - 1) & 0xff
a_115001:
    imul rdx, rdx, 0xa0
a_115008:
    lea rax, [rip + d_189d48]
a_11500f:
    mov rdx, qword ptr [rax + rdx + 0xe0]
a_115017:
    or eax, 0xffffffff
a_11501a:
    test rdx, rdx
a_11501d:
    .byte 0x74
    .byte (a_115050 - . - 1) & 0xff
a_11501f:
    push r12
a_115021:
    push rbp
a_115022:
    push rbx
a_115023:
    mov rbp, qword ptr [rdx]
a_115026:
    xor r12d, r12d
a_115029:
    xor ebx, ebx
a_11502b:
    test rbp, rbp
a_11502e:
    .byte 0x74
    .byte (a_115048 - . - 1) & 0xff
a_115030:
    movzx edi, r12b
a_115034:
    call a_114e4e
a_115039:
    mov rbp, qword ptr [rbp]
a_11503d:
    cmp eax, 1
a_115040:
    adc bl, 0
a_115043:
    inc r12d
a_115046:
    .byte 0xeb
    .byte (a_11502b - . - 1) & 0xff
a_115048:
    movzx eax, bl
a_11504b:
    pop rbx
a_11504c:
    pop rbp
a_11504d:
    pop r12
a_11504f:
    ret
a_115050:
    ret
