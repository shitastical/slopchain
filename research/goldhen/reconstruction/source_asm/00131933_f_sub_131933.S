/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_131933, "ax"
    .globl f_sub_131933
f_sub_131933:
    .globl a_131933
a_131933:
    endbr64
a_131937:
    xor eax, eax
a_131939:
    test rdi, rdi
a_13193c:
    .byte 0x0f, 0x84
    .long a_131a3e - . - 4
a_131942:
    push rbp
a_131943:
    push rbx
a_131944:
    push rcx
a_131945:
    cmp qword ptr [rdi + 0x68], 0
a_13194a:
    mov rbx, rdi
a_13194d:
    .byte 0x75
    .byte (a_13195c - . - 1) & 0xff
a_13194f:
    cmp qword ptr [rdi + 0x50], 0
a_131954:
    .byte 0x74
    .byte (a_13195c - . - 1) & 0xff
a_131956:
    cmp dword ptr [rdi + 0x14], 0
a_13195a:
    .byte 0x74
    .byte (a_131968 - . - 1) & 0xff
a_13195c:
    mov dword ptr [rbx + 0x1c], 0x18
a_131963:
    .byte 0xe9
    .long a_1319f3 - . - 4
a_131968:
    bt edx, 0xf
a_13196c:
    mov ebp, edx
a_13196e:
    .byte 0x73
    .byte (a_131977 - . - 1) & 0xff
a_131970:
    cmp qword ptr [rdi + 0x48], 0
a_131975:
    .byte 0x74
    .byte (a_13195c - . - 1) & 0xff
a_131977:
    mov rax, qword ptr [rbx + 0x20]
a_13197b:
    test rax, rax
a_13197e:
    .byte 0x74
    .byte (a_131987 - . - 1) & 0xff
a_131980:
    blsr rax, rax
a_131985:
    .byte 0x75
    .byte (a_13195c - . - 1) & 0xff
a_131987:
    cmp qword ptr [rbx + 0x28], 0
a_13198c:
    .byte 0x75
    .byte (a_131999 - . - 1) & 0xff
a_13198e:
    lea rax, [rip - 0x74e7]
a_131995:
    mov qword ptr [rbx + 0x28], rax
a_131999:
    cmp qword ptr [rbx + 0x30], 0
a_13199e:
    .byte 0x75
    .byte (a_1319ab - . - 1) & 0xff
a_1319a0:
    lea rax, [rip + d_12a4bf]
a_1319a7:
    mov qword ptr [rbx + 0x30], rax
a_1319ab:
    cmp qword ptr [rbx + 0x38], 0
a_1319b0:
    .byte 0x75
    .byte (a_1319bd - . - 1) & 0xff
a_1319b2:
    lea rax, [rip + d_12a4cc]
a_1319b9:
    mov qword ptr [rbx + 0x38], rax
a_1319bd:
    mov qword ptr [rbx], rsi
a_1319c0:
    mov rdi, qword ptr [rbx + 0x40]
a_1319c4:
    mov qword ptr [rbx + 8], 0
a_1319cc:
    mov dword ptr [rbx + 0x10], 0
a_1319d3:
    mov edx, 0x98
a_1319d8:
    mov esi, 1
a_1319dd:
    call qword ptr [rbx + 0x28]
a_1319e0:
    test rax, rax
a_1319e3:
    mov qword ptr [rbx + 0x68], rax
a_1319e7:
    mov rdi, rax
a_1319ea:
    .byte 0x75
    .byte (a_1319f7 - . - 1) & 0xff
a_1319ec:
    mov dword ptr [rbx + 0x1c], 0x10
a_1319f3:
    xor eax, eax
a_1319f5:
    .byte 0xeb
    .byte (a_131a3a - . - 1) & 0xff
a_1319f7:
    mov edx, 0x98
a_1319fc:
    xor esi, esi
a_1319fe:
    call qword ptr [rip + d_18a650]
a_131a04:
    mov rax, qword ptr [rbx + 0x68]
a_131a08:
    shr ebp, 0xe
a_131a0b:
    and ebp, 1
a_131a0e:
    mov dword ptr [rax + 0x18], 1
a_131a15:
    mov dword ptr [rax + 0x38], 4
a_131a1c:
    mov dword ptr [rax + 0x58], 4
a_131a23:
    mov dword ptr [rax + 0x64], ebp
a_131a26:
    mov dword ptr [rax + 0x68], ebp
a_131a29:
    mov eax, 0x80000001
a_131a2e:
    add rax, rax
a_131a31:
    mov qword ptr [rbx + 0x14], rax
a_131a35:
    mov eax, 1
a_131a3a:
    pop rdx
a_131a3b:
    pop rbx
a_131a3c:
    pop rbp
a_131a3d:
    ret
a_131a3e:
    ret
