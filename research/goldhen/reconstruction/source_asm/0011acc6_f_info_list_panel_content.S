/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11acc6, "ax"
    .globl f_info_list_panel_content
f_info_list_panel_content:
a_11acc6:
    endbr64
a_11acca:
    push r15
a_11accc:
    push r14
a_11acce:
    push r13
a_11acd0:
    push r12
a_11acd2:
    push rbp
a_11acd3:
    push rbx
a_11acd4:
    sub rsp, 0x28
a_11acd8:
    lea rsi, [rip + d_1859cf]
a_11acdf:
    mov rbp, rdi
a_11ace2:
    call a_13850a
a_11ace7:
    lea rsi, [rip + d_1859df]
a_11acee:
    mov rdi, rbp
a_11acf1:
    mov r13, rax
a_11acf4:
    call a_13850a
a_11acf9:
    test rax, rax
a_11acfc:
    .byte 0x74
    .byte (a_11ad3e - . - 1) & 0xff
a_11acfe:
    mov r12, rax
a_11ad01:
    mov rax, qword ptr [rax]
a_11ad04:
    test rax, rax
a_11ad07:
    .byte 0x74
    .byte (a_11ad3e - . - 1) & 0xff
a_11ad09:
    mov rdi, qword ptr [rax]
a_11ad0c:
    test rdi, rdi
a_11ad0f:
    .byte 0x74
    .byte (a_11ad3e - . - 1) & 0xff
a_11ad11:
    lea rsi, [rip + d_1859c5]
a_11ad18:
    call qword ptr [rip + d_18a498]
a_11ad1e:
    test rax, rax
a_11ad21:
    mov rsi, rax
a_11ad24:
    .byte 0x74
    .byte (a_11ad3e - . - 1) & 0xff
a_11ad26:
    mov r14, rsp
a_11ad29:
    mov rdi, r12
a_11ad2c:
    mov rdx, r14
a_11ad2f:
    call qword ptr [rip + d_18a408]
a_11ad35:
    mov rdi, qword ptr [rsp]
a_11ad39:
    test rdi, rdi
a_11ad3c:
    .byte 0x75
    .byte (a_11ad5c - . - 1) & 0xff
a_11ad3e:
    mov rax, qword ptr [rip + d_18a348]
a_11ad45:
    mov rdi, rbp
a_11ad48:
    mov rax, qword ptr [rax + 8]
a_11ad4c:
    add rsp, 0x28
a_11ad50:
    pop rbx
a_11ad51:
    pop rbp
a_11ad52:
    pop r12
a_11ad54:
    pop r13
a_11ad56:
    pop r14
a_11ad58:
    pop r15
a_11ad5a:
    jmp rax
a_11ad5c:
    call qword ptr [rip + d_18a3f8]
a_11ad62:
    mov rdi, r14
a_11ad65:
    mov ecx, 6
a_11ad6a:
    mov r8, rax
a_11ad6d:
    xor eax, eax
a_11ad6f:
    .byte 0xf3, 0xab
a_11ad71:
    mov rdi, r14
a_11ad74:
    mov qword ptr [rsp + 0x18], r8
a_11ad79:
    call a_11a7dc
a_11ad7e:
    mov edi, dword ptr [rsp]
a_11ad81:
    call a_11ab06
a_11ad86:
    mov r12, rax
a_11ad89:
    mov rdi, rax
a_11ad8c:
    xor eax, eax
a_11ad8e:
    call a_11e5a2
a_11ad93:
    mov rdi, r12
a_11ad96:
    mov r14, rax
a_11ad99:
    call qword ptr [rip + d_18a690]
a_11ad9f:
    mov esi, dword ptr [rsp + 4]
a_11ada3:
    lea rdi, [rip + d_18504e]
a_11adaa:
    xor eax, eax
a_11adac:
    call a_11e5a2
a_11adb1:
    mov rdi, qword ptr [rip + d_18a9c0]
a_11adb8:
    lea r10, [rip + d_1859a2]
a_11adbf:
    mov rsi, r10
a_11adc2:
    lea rdx, [rip + d_1859ed]
a_11adc9:
    mov rbx, rax
a_11adcc:
    call a_11e562
a_11add1:
    mov rdi, rax
a_11add4:
    mov r12, rax
a_11add7:
    call a_11e56c
a_11addc:
    lea rdi, [rip + d_1859fe]
a_11ade3:
    mov r15, rax
a_11ade6:
    xor eax, eax
a_11ade8:
    call a_11e5a2
a_11aded:
    mov rdi, qword ptr [rip + d_18a9c0]
a_11adf4:
    xor r8d, r8d
a_11adf7:
    mov r9, rax
a_11adfa:
    mov rsi, r12
a_11adfd:
    push rax
a_11adfe:
    lea rcx, [rip + d_1853f1]
a_11ae05:
    push r14
a_11ae07:
    mov rdx, r15
a_11ae0a:
    call a_138cfe
a_11ae0f:
    mov rdi, r12
a_11ae12:
    call a_11e56c
a_11ae17:
    lea rdi, [rip + d_185a0a]
a_11ae1e:
    mov r14, rax
a_11ae21:
    xor eax, eax
a_11ae23:
    call a_11e5a2
a_11ae28:
    mov rdi, qword ptr [rip + d_18a9c0]
a_11ae2f:
    xor r8d, r8d
a_11ae32:
    mov r9, rax
a_11ae35:
    lea rcx, [rip + d_1853f1]
a_11ae3c:
    mov rsi, r12
a_11ae3f:
    mov rdx, r14
a_11ae42:
    mov qword ptr [rsp], rbx
a_11ae46:
    call a_138cfe
a_11ae4b:
    mov rdi, qword ptr [rip + d_18a9c0]
a_11ae52:
    lea r10, [rip + d_1859a2]
a_11ae59:
    mov rsi, r10
a_11ae5c:
    lea rdx, [rip + d_185a16]
a_11ae63:
    lea rbx, [rip + d_185a2a]
a_11ae6a:
    call a_11e562
a_11ae6f:
    mov rdi, qword ptr [rip + d_18a9c0]
a_11ae76:
    mov ecx, 2
a_11ae7b:
    mov rdx, rbx
a_11ae7e:
    mov rsi, rax
a_11ae81:
    mov r12, rax
a_11ae84:
    call a_11e7be
a_11ae89:
    pop rdx
a_11ae8a:
    test rax, rax
a_11ae8d:
    pop rcx
a_11ae8e:
    .byte 0x74
    .byte (a_11ae98 - . - 1) & 0xff
a_11ae90:
    mov rsi, r15
a_11ae93:
    mov rdi, r13
a_11ae96:
    call rax
a_11ae98:
    mov rdi, qword ptr [rip + d_18a9c0]
a_11ae9f:
    mov ecx, 2
a_11aea4:
    mov rdx, rbx
a_11aea7:
    mov rsi, r12
a_11aeaa:
    call a_11e7be
a_11aeaf:
    test rax, rax
a_11aeb2:
    .byte 0x74
    .byte (a_11aebc - . - 1) & 0xff
a_11aeb4:
    mov rsi, r14
a_11aeb7:
    mov rdi, r13
a_11aeba:
    call rax
a_11aebc:
    mov rax, qword ptr [rip + d_18a348]
a_11aec3:
    mov rdi, rbp
a_11aec6:
    call qword ptr [rax + 8]
a_11aec9:
    add rsp, 0x28
a_11aecd:
    pop rbx
a_11aece:
    pop rbp
a_11aecf:
    pop r12
a_11aed1:
    pop r13
a_11aed3:
    pop r14
a_11aed5:
    pop r15
a_11aed7:
    ret
