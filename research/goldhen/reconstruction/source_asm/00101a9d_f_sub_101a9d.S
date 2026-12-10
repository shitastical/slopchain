/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_101a9d, "ax"
    .globl f_sub_101a9d
f_sub_101a9d:
a_101a9d:
    endbr64
a_101aa1:
    push r12
a_101aa3:
    push rbp
a_101aa4:
    push rbx
a_101aa5:
    mov rbx, rsi
a_101aa8:
    sub rsp, 0x10
a_101aac:
    mov rbp, qword ptr [rdi + 0x168]
a_101ab3:
    mov rdi, rbp
a_101ab6:
    call qword ptr [rip + 0x9ae64]
a_101abc:
    cmp qword ptr [rbx], 0
a_101ac0:
    .byte 0x75
    .byte (a_101ad2 - . - 1) & 0xff
a_101ac2:
    movsxd rax, dword ptr [rbp + 0x100]
a_101ac9:
    mov qword ptr [rbx + 8], rax
a_101acd:
    .byte 0xe9
    .long a_101b8d - . - 4
a_101ad2:
    xor esi, esi
a_101ad4:
    lea rdx, [rsp + 8]
a_101ad9:
    mov rdi, rbp
a_101adc:
    call qword ptr [rip + 0x9ae36]
a_101ae2:
    test eax, eax
a_101ae4:
    .byte 0x74
    .byte (a_101af9 - . - 1) & 0xff
a_101ae6:
    mov rdi, rbp
a_101ae9:
    call qword ptr [rip + 0x9ae21]
a_101aef:
    mov eax, 1
a_101af4:
    .byte 0xe9
    .long a_101b98 - . - 4
a_101af9:
    movsxd rsi, dword ptr [rbp + 0x100]
a_101b00:
    cmp qword ptr [rbx + 8], rsi
a_101b04:
    .byte 0x74
    .byte (a_101b21 - . - 1) & 0xff
a_101b06:
    mov rdi, qword ptr [rbx]
a_101b09:
    shl rsi, 4
a_101b0d:
    call qword ptr [rip + 0x9ae6d]
a_101b13:
    mov qword ptr [rbx], rax
a_101b16:
    movsxd rax, dword ptr [rbp + 0x100]
a_101b1d:
    mov qword ptr [rbx + 8], rax
a_101b21:
    xor r12d, r12d
a_101b24:
    cmp dword ptr [rbp + 0x100], r12d
a_101b2b:
    .byte 0x7e
    .byte (a_101b8d - . - 1) & 0xff
a_101b2d:
    mov rsi, qword ptr [rsp + 8]
a_101b32:
    test rsi, rsi
a_101b35:
    .byte 0x74
    .byte (a_101b8d - . - 1) & 0xff
a_101b37:
    imul rdi, r12, 0x3a
a_101b3b:
    mov rax, qword ptr [rsi + 0x20]
a_101b3f:
    mov edx, dword ptr [rsi + 0x5c]
a_101b42:
    add rdi, qword ptr [rbx]
a_101b45:
    add rsi, 0x8d
a_101b4c:
    inc r12
a_101b4f:
    mov qword ptr [rdi + 0x20], rax
a_101b53:
    mov rax, qword ptr [rsi - 0x65]
a_101b57:
    mov qword ptr [rdi + 0x28], rax
a_101b5b:
    mov rax, qword ptr [rsi - 0x3d]
a_101b5f:
    mov qword ptr [rdi + 0x30], rax
a_101b63:
    mov eax, edx
a_101b65:
    shr ax, 8
a_101b69:
    and eax, edx
a_101b6b:
    mov edx, 0x20
a_101b70:
    mov word ptr [rdi + 0x38], ax
a_101b74:
    call qword ptr [rip + 0x9adf6]
a_101b7a:
    mov rax, qword ptr [rsp + 8]
a_101b7f:
    mov rax, qword ptr [rax + 8]
a_101b83:
    test rax, rax
a_101b86:
    mov qword ptr [rsp + 8], rax
a_101b8b:
    .byte 0x75
    .byte (a_101b24 - . - 1) & 0xff
a_101b8d:
    mov rdi, rbp
a_101b90:
    call qword ptr [rip + 0x9ad7a]
a_101b96:
    xor eax, eax
a_101b98:
    add rsp, 0x10
a_101b9c:
    pop rbx
a_101b9d:
    pop rbp
a_101b9e:
    pop r12
a_101ba0:
    ret
