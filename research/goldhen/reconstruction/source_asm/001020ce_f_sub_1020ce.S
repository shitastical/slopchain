/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1020ce, "ax"
    .globl f_sub_1020ce
f_sub_1020ce:
a_1020ce:
    endbr64
a_1020d2:
    push r12
a_1020d4:
    push rbp
a_1020d5:
    push rbx
a_1020d6:
    sub rsp, 0x10
a_1020da:
    test rdi, rdi
a_1020dd:
    mov qword ptr [rsp], 0
a_1020e5:
    mov qword ptr [rsp + 8], 0
a_1020ee:
    .byte 0x74
    .byte (a_102111 - . - 1) & 0xff
a_1020f0:
    mov rbx, rdi
a_1020f3:
    lea rdx, [rsp + 8]
a_1020f8:
    xor edi, edi
a_1020fa:
    mov rsi, rsp
a_1020fd:
    call a_105755
a_102102:
    cmp qword ptr [rbx], 0
a_102106:
    .byte 0x75
    .byte (a_102115 - . - 1) & 0xff
a_102108:
    mov rax, qword ptr [rsp + 8]
a_10210d:
    mov qword ptr [rbx + 8], rax
a_102111:
    xor eax, eax
a_102113:
    .byte 0xeb
    .byte (a_102172 - . - 1) & 0xff
a_102115:
    mov rax, qword ptr [rsp + 8]
a_10211a:
    xor r12d, r12d
a_10211d:
    cmp qword ptr [rbx + 8], rax
a_102121:
    .byte 0x76
    .byte (a_10212a - . - 1) & 0xff
a_102123:
    mov eax, 1
a_102128:
    .byte 0xeb
    .byte (a_102172 - . - 1) & 0xff
a_10212a:
    cmp qword ptr [rsp + 8], r12
a_10212f:
    .byte 0x76
    .byte (a_102111 - . - 1) & 0xff
a_102131:
    mov rsi, qword ptr [rsp]
a_102135:
    mov rbp, r12
a_102138:
    mov rdi, qword ptr [rbx]
a_10213b:
    shl rbp, 4
a_10213f:
    mov edx, 0xa
a_102144:
    inc r12
a_102147:
    add rsi, rbp
a_10214a:
    add rdi, rbp
a_10214d:
    call qword ptr [rip + 0x9a81d]
a_102153:
    mov rsi, qword ptr [rsp]
a_102157:
    mov edx, 6
a_10215c:
    add rsi, rbp
a_10215f:
    add rbp, qword ptr [rbx]
a_102162:
    add rsi, 0xa
a_102166:
    lea rdi, [rbp + 0xa]
a_10216a:
    call qword ptr [rip + 0x9a800]
a_102170:
    .byte 0xeb
    .byte (a_10212a - . - 1) & 0xff
a_102172:
    add rsp, 0x10
a_102176:
    pop rbx
a_102177:
    pop rbp
a_102178:
    pop r12
a_10217a:
    ret
