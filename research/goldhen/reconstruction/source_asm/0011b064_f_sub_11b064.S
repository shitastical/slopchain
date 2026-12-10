/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11b064, "ax"
    .globl f_sub_11b064
f_sub_11b064:
a_11b064:
    endbr64
a_11b068:
    push r13
a_11b06a:
    push r12
a_11b06c:
    push rbp
a_11b06d:
    push rbx
a_11b06e:
    sub rsp, 0x18
a_11b072:
    mov rax, qword ptr [rip + d_18a368]
a_11b079:
    mov rbx, rdx
a_11b07c:
    call qword ptr [rax + 8]
a_11b07f:
    test rbx, rbx
a_11b082:
    mov r12d, eax
a_11b085:
    .byte 0x74
    .byte (a_11b0e7 - . - 1) & 0xff
a_11b087:
    movsxd rax, dword ptr [rip + d_18a364]
a_11b08e:
    mov qword ptr [rsp], 0
a_11b096:
    mov qword ptr [rsp + 8], 0
a_11b09f:
    mov r13, rsp
a_11b0a2:
    mov edx, 0x10
a_11b0a7:
    mov rdi, r13
a_11b0aa:
    mov bpl, byte ptr [rbx + rax]
a_11b0ae:
    movsxd rax, dword ptr [rip + d_18a360]
a_11b0b5:
    lea rsi, [rbx + rax]
a_11b0b9:
    call qword ptr [rip + d_18a618]
a_11b0bf:
    cmp bpl, 0x12
a_11b0c3:
    .byte 0x74
    .byte (a_11b0d3 - . - 1) & 0xff
a_11b0c5:
    cmp bpl, 0x16
a_11b0c9:
    .byte 0x74
    .byte (a_11b0da - . - 1) & 0xff
a_11b0cb:
    cmp bpl, 3
a_11b0cf:
    .byte 0x75
    .byte (a_11b0e7 - . - 1) & 0xff
a_11b0d1:
    .byte 0xeb
    .byte (a_11b0da - . - 1) & 0xff
a_11b0d3:
    call a_11afdc
a_11b0d8:
    .byte 0xeb
    .byte (a_11b0e7 - . - 1) & 0xff
a_11b0da:
    mov esi, 1
a_11b0df:
    mov rdi, r13
a_11b0e2:
    call a_11af54
a_11b0e7:
    add rsp, 0x18
a_11b0eb:
    mov eax, r12d
a_11b0ee:
    pop rbx
a_11b0ef:
    pop rbp
a_11b0f0:
    pop r12
a_11b0f2:
    pop r13
a_11b0f4:
    ret
