/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_100945, "ax"
    .globl f_install_fake_pkg
f_install_fake_pkg:
    .globl a_100945
a_100945:
    endbr64
a_100949:
    push r15
a_10094b:
    push r14
a_10094d:
    push r13
a_10094f:
    push r12
a_100951:
    push rbp
a_100952:
    push rbx
a_100953:
    sub rsp, 0x1f8
a_10095a:
    xor eax, eax
a_10095c:
    call a_113620
a_100961:
    lea rdi, [rsp + 0x28]
a_100966:
    movzx esi, ax
a_100969:
    call a_105ffe
a_10096e:
    mov r8d, dword ptr [rsp + 0x48]
a_100973:
    mov ecx, dword ptr [rsp + 0x4c]
a_100977:
    mov r10d, dword ptr [rsp + 0x50]
a_10097c:
    mov r9d, dword ptr [rsp + 0x54]
a_100981:
    mov edx, dword ptr [rsp + 0x58]
a_100985:
    mov dword ptr [rsp + 0x1c], r8d
a_10098a:
    mov dword ptr [rsp + 0x18], ecx
a_10098e:
    mov dword ptr [rsp + 0x14], r10d
a_100993:
    mov dword ptr [rsp + 0x10], r9d
a_100998:
    mov dword ptr [rsp + 0xc], edx
a_10099c:
    mov rax, cr0
a_10099f:
    and rax, 0xfffffffffffeffff
a_1009a5:
    mov cr0, rax
a_1009a8:
    xor eax, eax
a_1009aa:
    mov ebp, 0xfffffffb
a_1009af:
    call a_113604
a_1009b4:
    lea rsi, [rip + d_1008f4]
a_1009bb:
    mov rbx, rax
a_1009be:
    mov rax, qword ptr [rip + 0x9bdbb]
a_1009c5:
    mov rdi, qword ptr [rax + 0x48c8]
a_1009cc:
    mov r15, qword ptr [rax + 0x48f8]
a_1009d3:
    mov r14, qword ptr [rax + 0x49e8]
a_1009da:
    mov r13, qword ptr [rax + 0x4ce8]
a_1009e1:
    mov r12, qword ptr [rax + 0x4d18]
a_1009e8:
    mov qword ptr [rsp], rdi
a_1009ec:
    call a_105d7a
a_1009f1:
    mov esi, dword ptr [rsp + 0x14]
a_1009f5:
    mov eax, ebp
a_1009f7:
    mov rdi, qword ptr [rsp]
a_1009fb:
    mov r10, rsi
a_1009fe:
    add rsi, rbx
a_100a01:
    sub eax, r10d
a_100a04:
    mov byte ptr [rsi], 0xe8
a_100a07:
    add eax, edi
a_100a09:
    mov rdi, r15
a_100a0c:
    sub eax, ebx
a_100a0e:
    mov dword ptr [rsi + 1], eax
a_100a11:
    lea rsi, [rip - 0x1b5]
a_100a18:
    call a_105d7a
a_100a1d:
    mov esi, dword ptr [rsp + 0x10]
a_100a21:
    mov eax, ebp
a_100a23:
    mov rdi, r14
a_100a26:
    mov r9, rsi
a_100a29:
    add rsi, rbx
a_100a2c:
    sub eax, r9d
a_100a2f:
    mov byte ptr [rsi], 0xe8
a_100a32:
    add eax, r15d
a_100a35:
    sub eax, ebx
a_100a37:
    mov dword ptr [rsi + 1], eax
a_100a3a:
    lea rsi, [rip + d_1006f0]
a_100a41:
    call a_105d7a
a_100a46:
    mov esi, dword ptr [rsp + 0x1c]
a_100a4a:
    mov eax, ebp
a_100a4c:
    mov rdi, r13
a_100a4f:
    mov r8, rsi
a_100a52:
    add rsi, rbx
a_100a55:
    sub eax, r8d
a_100a58:
    mov byte ptr [rsi], 0xe8
a_100a5b:
    add eax, r14d
a_100a5e:
    sub eax, ebx
a_100a60:
    mov dword ptr [rsi + 1], eax
a_100a63:
    lea rsi, [rip + d_100749]
a_100a6a:
    call a_105d7a
a_100a6f:
    mov esi, dword ptr [rsp + 0x18]
a_100a73:
    mov eax, ebp
a_100a75:
    mov rdi, r12
a_100a78:
    mov rcx, rsi
a_100a7b:
    add rsi, rbx
a_100a7e:
    sub eax, ecx
a_100a80:
    mov byte ptr [rsi], 0xe8
a_100a83:
    add eax, r13d
a_100a86:
    sub eax, ebx
a_100a88:
    mov dword ptr [rsi + 1], eax
a_100a8b:
    lea rsi, [rip + d_1003a1]
a_100a92:
    call a_105d7a
a_100a97:
    mov eax, dword ptr [rsp + 0xc]
a_100a9b:
    mov rdx, rax
a_100a9e:
    add rax, rbx
a_100aa1:
    sub ebp, edx
a_100aa3:
    mov byte ptr [rax], 0xe8
a_100aa6:
    add ebp, r12d
a_100aa9:
    sub ebp, ebx
a_100aab:
    mov dword ptr [rax + 1], ebp
a_100aae:
    mov rax, cr0
a_100ab1:
    or rax, 0x10000
a_100ab7:
    mov cr0, rax
a_100aba:
    add rsp, 0x1f8
a_100ac1:
    lea rdi, [rip + d_19ac46]
a_100ac8:
    pop rbx
a_100ac9:
    xor eax, eax
a_100acb:
    pop rbp
a_100acc:
    pop r12
a_100ace:
    pop r13
a_100ad0:
    pop r14
a_100ad2:
    pop r15
a_100ad4:
    jmp qword ptr [rip + 0x9beb6]
