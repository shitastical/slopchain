/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1970c4, "ax"
    .globl f_sub_1970c4
f_sub_1970c4:
    .globl a_1970c4
a_1970c4:
    endbr64
a_1970c8:
    push r13
a_1970ca:
    push r12
a_1970cc:
    push rbp
a_1970cd:
    push rbx
a_1970ce:
    sub rsp, 8
a_1970d2:
    mov rbx, rdi
a_1970d5:
    mov r12, rsi
a_1970d8:
    mov rdi, rsi
a_1970db:
    call qword ptr [rip + 0x234b]
a_1970e1:
    lea r13, [rip + d_198ac7]
a_1970e8:
    mov rbp, rax
a_1970eb:
    movzx eax, byte ptr [rbx]
a_1970ee:
    test al, al
a_1970f0:
    .byte 0x74
    .byte (a_1970fe - . - 1) & 0xff
a_1970f2:
    .byte 0x66, 0x90
a_1970f4:
    cmp al, 0xd
a_1970f6:
    .byte 0x75
    .byte (a_19710c - . - 1) & 0xff
a_1970f8:
    cmp byte ptr [rbx + 1], 0xa
a_1970fc:
    .byte 0x75
    .byte (a_19710c - . - 1) & 0xff
a_1970fe:
    add rsp, 8
a_197102:
    xor eax, eax
a_197104:
    pop rbx
a_197105:
    pop rbp
a_197106:
    pop r12
a_197108:
    pop r13
a_19710a:
    ret
    .byte 0x90
a_19710c:
    xor eax, eax
a_19710e:
    test rbp, rbp
a_197111:
    .byte 0x74
    .byte (a_197126 - . - 1) & 0xff
a_197113:
    nop
a_197114:
    movzx edx, byte ptr [r12 + rax]
a_197119:
    cmp byte ptr [rbx + rax], dl
a_19711c:
    .byte 0x75
    .byte (a_19712c - . - 1) & 0xff
a_19711e:
    inc rax
a_197121:
    cmp rbp, rax
a_197124:
    .byte 0x75
    .byte (a_197114 - . - 1) & 0xff
a_197126:
    cmp byte ptr [rbx + rbp], 0x3a
a_19712a:
    .byte 0x74
    .byte (a_197158 - . - 1) & 0xff
a_19712c:
    mov rdi, rbx
a_19712f:
    mov rsi, r13
a_197132:
    call qword ptr [rip + d_1993f4]
a_197138:
    add rbx, rax
a_19713b:
    movzx eax, byte ptr [rbx]
a_19713e:
    cmp al, 0xd
a_197140:
    .byte 0x75
    .byte (a_1970ee - . - 1) & 0xff
a_197142:
    xor eax, eax
a_197144:
    cmp byte ptr [rbx + 1], 0xa
a_197148:
    sete al
a_19714b:
    lea rbx, [rbx + rax*2]
a_19714f:
    movzx eax, byte ptr [rbx]
a_197152:
    test al, al
a_197154:
    .byte 0x75
    .byte (a_1970f4 - . - 1) & 0xff
a_197156:
    .byte 0xeb
    .byte (a_1970fe - . - 1) & 0xff
a_197158:
    lea rbx, [rbx + rbp + 1]
a_19715d:
    lea rsi, [rip + d_198ac4]
a_197164:
    mov rdi, rbx
a_197167:
    call qword ptr [rip + 0x22b7]
a_19716d:
    add rsp, 8
a_197171:
    add rax, rbx
a_197174:
    pop rbx
a_197175:
    pop rbp
a_197176:
    pop r12
a_197178:
    pop r13
a_19717a:
    ret
