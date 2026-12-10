/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11afdc, "ax"
    .globl f_sub_11afdc
f_sub_11afdc:
    .globl a_11afdc
a_11afdc:
    endbr64
a_11afe0:
    push rbp
a_11afe1:
    push rbx
a_11afe2:
    sub rsp, 0x18
a_11afe6:
    xor ebp, ebp
a_11afe8:
    lea rsi, [rsp + 4]
a_11afed:
    lea rdi, [rsp + 8]
a_11aff2:
    mov qword ptr [rsp + 8], 0
a_11affb:
    mov dword ptr [rsp + 4], 0
a_11b003:
    call a_11b318
a_11b008:
    cmp dword ptr [rsp + 4], ebp
a_11b00c:
    .byte 0x7e
    .byte (a_11b05c - . - 1) & 0xff
a_11b00e:
    mov rdi, qword ptr [rsp + 8]
a_11b013:
    mov rbx, rbp
a_11b016:
    shl rbx, 4
a_11b01a:
    add rdi, rbx
a_11b01d:
    call qword ptr [rip + d_18a628]
a_11b023:
    test rax, rax
a_11b026:
    .byte 0x74
    .byte (a_11b057 - . - 1) & 0xff
a_11b028:
    mov rdi, qword ptr [rsp + 8]
a_11b02d:
    add rdi, rbx
a_11b030:
    add rdi, 0xa
a_11b034:
    call qword ptr [rip + d_18a628]
a_11b03a:
    test rax, rax
a_11b03d:
    .byte 0x74
    .byte (a_11b057 - . - 1) & 0xff
a_11b03f:
    mov rsi, qword ptr [rsp + 8]
a_11b044:
    mov rdi, qword ptr [rip + d_18a370]
a_11b04b:
    add rsi, rbx
a_11b04e:
    lea rdx, [rsi + 0xa]
a_11b052:
    call a_11bd1f
a_11b057:
    inc rbp
a_11b05a:
    .byte 0xeb
    .byte (a_11b008 - . - 1) & 0xff
a_11b05c:
    add rsp, 0x18
a_11b060:
    pop rbx
a_11b061:
    pop rbp
a_11b062:
    ret
