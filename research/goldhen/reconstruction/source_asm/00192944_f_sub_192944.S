/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_192944, "ax"
    .globl f_sub_192944
f_sub_192944:
    .globl a_192944
a_192944:
    endbr64
a_192948:
    push r13
a_19294a:
    push r12
a_19294c:
    push rbp
a_19294d:
    xor edx, edx
a_19294f:
    sub rsp, 0x100
a_192956:
    mov ecx, 0x100
a_19295b:
    mov rbp, rsp
a_19295e:
    mov esi, 0x100
a_192963:
    mov r13, rdi
a_192966:
    mov rdi, rbp
a_192969:
    call a_1928b4
a_19296e:
    lea rax, [rip + 0x153f]
a_192975:
    call qword ptr [rax]
a_192977:
    test eax, eax
a_192979:
    .byte 0x78
    .byte (a_1929c4 - . - 1) & 0xff
a_19297b:
    lea rax, [rip + 0x154a]
a_192982:
    mov rsi, rbp
a_192985:
    mov edi, 0xe
a_19298a:
    call qword ptr [rax]
a_19298c:
    test eax, eax
a_19298e:
    mov r12d, eax
a_192991:
    .byte 0x78
    .byte (a_1929c4 - . - 1) & 0xff
a_192993:
    lea rax, [rip + 0x152a]
a_19299a:
    mov edx, 0x10
a_19299f:
    mov rsi, rbp
a_1929a2:
    mov rdi, r13
a_1929a5:
    call qword ptr [rax]
a_1929a7:
    lea rax, [rip + 0x1676]
a_1929ae:
    call qword ptr [rax]
a_1929b0:
    add rsp, 0x100
a_1929b7:
    mov eax, r12d
a_1929ba:
    pop rbp
a_1929bb:
    pop r12
a_1929bd:
    pop r13
a_1929bf:
    ret
    .byte 0x0f, 0x1f, 0x40, 0x00
a_1929c4:
    mov r12d, 0xffffffff
a_1929ca:
    .byte 0xeb
    .byte (a_1929b0 - . - 1) & 0xff
