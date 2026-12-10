/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_105c68, "ax"
    .globl f_sub_105c68
f_sub_105c68:
    .globl a_105c68
a_105c68:
    endbr64
a_105c6c:
    push rbx
a_105c6d:
    movsxd rdi, edi
a_105c70:
    sub rsp, 0x20
a_105c74:
    test r8, r8
a_105c77:
    mov qword ptr [rsp], rdi
a_105c7b:
    mov rbx, r8
a_105c7e:
    mov qword ptr [rsp + 8], rsi
a_105c83:
    mov qword ptr [rsp + 0x10], rdx
a_105c88:
    mov qword ptr [rsp + 0x18], rcx
a_105c8d:
    .byte 0x75
    .byte (a_105c98 - . - 1) & 0xff
a_105c8f:
    mov rbx, qword ptr gs:[0]
a_105c98:
    mov qword ptr [rbx + 0x398], 0
a_105ca3:
    mov rsi, rsp
a_105ca6:
    mov rdi, rbx
a_105ca9:
    call qword ptr [rip + 0x96a29]
a_105caf:
    test eax, eax
a_105cb1:
    .byte 0x74
    .byte (a_105cb9 - . - 1) & 0xff
a_105cb3:
    neg eax
a_105cb5:
    cdqe
a_105cb7:
    .byte 0xeb
    .byte (a_105cc0 - . - 1) & 0xff
a_105cb9:
    mov rax, qword ptr [rbx + 0x398]
a_105cc0:
    add rsp, 0x20
a_105cc4:
    pop rbx
a_105cc5:
    ret
