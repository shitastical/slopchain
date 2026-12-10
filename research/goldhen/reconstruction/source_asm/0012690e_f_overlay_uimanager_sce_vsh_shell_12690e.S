/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12690e, "ax"
    .globl f_overlay_uimanager_sce_vsh_shell_12690e
f_overlay_uimanager_sce_vsh_shell_12690e:
a_12690e:
    endbr64
a_126912:
    push r14
a_126914:
    push r13
a_126916:
    mov r14, rdi
a_126919:
    push r12
a_12691b:
    push rbp
a_12691c:
    push rcx
a_12691d:
    mov rdi, qword ptr [rip + d_18a9c0]
a_126924:
    lea rdx, [rip + d_187768]
a_12692b:
    lea rsi, [rip + d_1876b9]
a_126932:
    call a_11e562
a_126937:
    lea rsi, [rip + d_18703d]
a_12693e:
    mov rdi, rax
a_126941:
    mov r13, rax
a_126944:
    call a_11e84e
a_126949:
    test rax, rax
a_12694c:
    .byte 0x0f, 0x84
    .long a_126a84 - . - 4
a_126952:
    mov rbp, rax
a_126955:
    mov rax, qword ptr [rax]
a_126958:
    test rax, rax
a_12695b:
    .byte 0x0f, 0x84
    .long a_126a84 - . - 4
a_126961:
    mov rdi, qword ptr [rax]
a_126964:
    test rdi, rdi
a_126967:
    .byte 0x0f, 0x84
    .long a_126a84 - . - 4
a_12696d:
    lea rsi, [rip + d_188a88]
a_126974:
    call qword ptr [rip + d_18a4a0]
a_12697a:
    test rax, rax
a_12697d:
    mov rdi, rax
a_126980:
    .byte 0x0f, 0x84
    .long a_126a84 - . - 4
a_126986:
    call qword ptr [rip + d_18a490]
a_12698c:
    test rax, rax
a_12698f:
    mov rsi, rax
a_126992:
    .byte 0x0f, 0x84
    .long a_126a84 - . - 4
a_126998:
    mov rdi, qword ptr [rip + d_18a9d0]
a_12699f:
    call qword ptr [rip + d_18a4c8]
a_1269a5:
    test rax, rax
a_1269a8:
    .byte 0x0f, 0x84
    .long a_126a84 - . - 4
a_1269ae:
    mov rdi, rbp
a_1269b1:
    call rax
a_1269b3:
    test rax, rax
a_1269b6:
    mov r12, rax
a_1269b9:
    .byte 0x0f, 0x84
    .long a_126a84 - . - 4
a_1269bf:
    mov rax, qword ptr [rax]
a_1269c2:
    test rax, rax
a_1269c5:
    .byte 0x0f, 0x84
    .long a_126a84 - . - 4
a_1269cb:
    mov rdi, qword ptr [rax]
a_1269ce:
    test rdi, rdi
a_1269d1:
    .byte 0x0f, 0x84
    .long a_126a84 - . - 4
a_1269d7:
    lea rsi, [rip + d_185d39]
a_1269de:
    call qword ptr [rip + d_18a4a0]
a_1269e4:
    test rax, rax
a_1269e7:
    mov rdi, rax
a_1269ea:
    .byte 0x0f, 0x84
    .long a_126a84 - . - 4
a_1269f0:
    call qword ptr [rip + d_18a490]
a_1269f6:
    test rax, rax
a_1269f9:
    mov rsi, rax
a_1269fc:
    .byte 0x0f, 0x84
    .long a_126a84 - . - 4
a_126a02:
    mov rdi, qword ptr [rip + d_18a9d0]
a_126a09:
    call qword ptr [rip + d_18a4c8]
a_126a0f:
    test rax, rax
a_126a12:
    .byte 0x74
    .byte (a_126a84 - . - 1) & 0xff
a_126a14:
    mov rdi, r12
a_126a17:
    call rax
a_126a19:
    test rax, rax
a_126a1c:
    mov rdi, rax
a_126a1f:
    .byte 0x74
    .byte (a_126a84 - . - 1) & 0xff
a_126a21:
    call qword ptr [rip + d_18a3f8]
a_126a27:
    mov rdi, r14
a_126a2a:
    mov r12, rax
a_126a2d:
    mov rsi, rax
a_126a30:
    call qword ptr [rip + d_18a638]
a_126a36:
    test eax, eax
a_126a38:
    .byte 0x75
    .byte (a_126a73 - . - 1) & 0xff
a_126a3a:
    lea rdi, [rip + d_188e82]
a_126a41:
    call a_11e5a2
a_126a46:
    mov rdi, qword ptr [rip + d_18a9c0]
a_126a4d:
    mov ecx, 2
a_126a52:
    lea rdx, [rip + d_188a95]
a_126a59:
    mov rsi, r13
a_126a5c:
    mov r14, rax
a_126a5f:
    call a_11e7be
a_126a64:
    test rax, rax
a_126a67:
    .byte 0x74
    .byte (a_126a73 - . - 1) & 0xff
a_126a69:
    xor edx, edx
a_126a6b:
    mov rsi, r14
a_126a6e:
    mov rdi, rbp
a_126a71:
    call rax
a_126a73:
    pop rdx
a_126a74:
    mov rdi, r12
a_126a77:
    pop rbp
a_126a78:
    pop r12
a_126a7a:
    pop r13
a_126a7c:
    pop r14
a_126a7e:
    jmp qword ptr [rip + d_18a3c8]
a_126a84:
    pop rax
a_126a85:
    pop rbp
a_126a86:
    pop r12
a_126a88:
    pop r13
a_126a8a:
    pop r14
a_126a8c:
    ret
