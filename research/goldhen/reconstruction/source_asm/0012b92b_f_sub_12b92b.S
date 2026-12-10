/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12b92b, "ax"
    .globl f_sub_12b92b
f_sub_12b92b:
    .globl a_12b92b
a_12b92b:
    test rdi, rdi
a_12b92e:
    push r12
a_12b930:
    push rbp
a_12b931:
    push rbx
a_12b932:
    .byte 0x0f, 0x84
    .long a_12ba1f - . - 4
a_12b938:
    mov rbp, qword ptr [rdi + 0x68]
a_12b93c:
    mov rbx, rdi
a_12b93f:
    mov r12d, esi
a_12b942:
    test rbp, rbp
a_12b945:
    .byte 0x74
    .byte (a_12b95d - . - 1) & 0xff
a_12b947:
    cmp qword ptr [rdi + 0x28], 0
a_12b94c:
    .byte 0x74
    .byte (a_12b95d - . - 1) & 0xff
a_12b94e:
    mov rax, qword ptr [rdi + 0x30]
a_12b952:
    test rax, rax
a_12b955:
    .byte 0x74
    .byte (a_12b95d - . - 1) & 0xff
a_12b957:
    cmp dword ptr [rdi + 0x14], 1
a_12b95b:
    .byte 0x74
    .byte (a_12b972 - . - 1) & 0xff
a_12b95d:
    test r12d, r12d
a_12b960:
    .byte 0x0f, 0x84
    .long a_12ba22 - . - 4
a_12b966:
    mov dword ptr [rbx + 0x1c], 0x18
a_12b96d:
    .byte 0xe9
    .long a_12ba1f - . - 4
a_12b972:
    mov qword ptr [rdi + 0x68], 0
a_12b97a:
    mov rsi, qword ptr [rbp]
a_12b97e:
    mov rdi, qword ptr [rdi + 0x40]
a_12b982:
    call rax
a_12b984:
    mov edx, 0x20
a_12b989:
    xor esi, esi
a_12b98b:
    mov rdi, rbp
a_12b98e:
    call qword ptr [rip + d_18a650]
a_12b994:
    mov rsi, qword ptr [rbp + 0x20]
a_12b998:
    mov rdi, qword ptr [rbx + 0x40]
a_12b99c:
    call qword ptr [rbx + 0x30]
a_12b99f:
    mov edx, 0x20
a_12b9a4:
    xor esi, esi
a_12b9a6:
    lea rdi, [rbp + 0x20]
a_12b9aa:
    call qword ptr [rip + d_18a650]
a_12b9b0:
    mov rsi, qword ptr [rbp + 0x40]
a_12b9b4:
    mov rdi, qword ptr [rbx + 0x40]
a_12b9b8:
    call qword ptr [rbx + 0x30]
a_12b9bb:
    lea rdi, [rbp + 0x40]
a_12b9bf:
    xor esi, esi
a_12b9c1:
    mov edx, 0x20
a_12b9c6:
    call qword ptr [rip + d_18a650]
a_12b9cc:
    mov rdi, qword ptr [rbp + 0x70]
a_12b9d0:
    test rdi, rdi
a_12b9d3:
    .byte 0x74
    .byte (a_12ba06 - . - 1) & 0xff
a_12b9d5:
    cmp dword ptr [rbx + 0x18], 4
a_12b9d9:
    .byte 0x74
    .byte (a_12b9e3 - . - 1) & 0xff
a_12b9db:
    mov r12d, 1
a_12b9e1:
    .byte 0xeb
    .byte (a_12b9fc - . - 1) & 0xff
a_12b9e3:
    call qword ptr [rip + d_18a568]
a_12b9e9:
    inc eax
a_12b9eb:
    .byte 0x75
    .byte (a_12b9db - . - 1) & 0xff
a_12b9ed:
    test r12d, r12d
a_12b9f0:
    .byte 0x74
    .byte (a_12b9fc - . - 1) & 0xff
a_12b9f2:
    mov dword ptr [rbx + 0x1c], 0x15
a_12b9f9:
    xor r12d, r12d
a_12b9fc:
    mov qword ptr [rbp + 0x70], 0
a_12ba04:
    .byte 0xeb
    .byte (a_12ba0c - . - 1) & 0xff
a_12ba06:
    mov r12d, 1
a_12ba0c:
    mov rdi, qword ptr [rbx + 0x40]
a_12ba10:
    mov rsi, rbp
a_12ba13:
    call qword ptr [rbx + 0x30]
a_12ba16:
    mov dword ptr [rbx + 0x14], 0
a_12ba1d:
    .byte 0xeb
    .byte (a_12ba22 - . - 1) & 0xff
a_12ba1f:
    xor r12d, r12d
a_12ba22:
    pop rbx
a_12ba23:
    mov eax, r12d
a_12ba26:
    pop rbp
a_12ba27:
    pop r12
a_12ba29:
    ret
