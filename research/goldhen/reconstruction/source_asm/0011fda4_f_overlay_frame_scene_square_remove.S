/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11fda4, "ax"
    .globl f_overlay_frame_scene_square_remove
f_overlay_frame_scene_square_remove:
    .globl a_11fda4
a_11fda4:
    endbr64
a_11fda8:
    push r15
a_11fdaa:
    push r14
a_11fdac:
    push r13
a_11fdae:
    push r12
a_11fdb0:
    push rbp
a_11fdb1:
    push rbx
a_11fdb2:
    sub rsp, 0x28
a_11fdb6:
    mov r13d, esi
a_11fdb9:
    mov r12, rdi
a_11fdbc:
    mov rsi, qword ptr [rip + d_18a958]
a_11fdc3:
    mov rdi, qword ptr [rip + d_18a9b0]
a_11fdca:
    lea rdx, [rip + d_1851b4]
a_11fdd1:
    call a_11e562
a_11fdd6:
    lea rsi, [rip + d_18769f]
a_11fddd:
    mov rdi, rax
a_11fde0:
    mov rbp, rax
a_11fde3:
    call a_138145
a_11fde8:
    mov rdi, rbp
a_11fdeb:
    lea rsi, [rip + d_1851bf]
a_11fdf2:
    mov r14, rax
a_11fdf5:
    call a_138145
a_11fdfa:
    mov rdi, rbp
a_11fdfd:
    lea rsi, [rip + d_1851c2]
a_11fe04:
    mov qword ptr [rsp + 0x10], rax
a_11fe09:
    call a_138145
a_11fe0e:
    mov rsi, qword ptr [rip + d_18a958]
a_11fe15:
    lea rdx, [rip + d_1851b9]
a_11fe1c:
    mov rdi, qword ptr [rip + d_18a9b0]
a_11fe23:
    mov qword ptr [rsp + 0x18], rax
a_11fe28:
    call a_11e562
a_11fe2d:
    xor r9d, r9d
a_11fe30:
    test r13b, r13b
a_11fe33:
    mov rbp, rax
a_11fe36:
    .byte 0x74
    .byte (a_11fe49 - . - 1) & 0xff
a_11fe38:
    lea rdi, [rip + d_1876a6]
a_11fe3f:
    xor eax, eax
a_11fe41:
    call a_11e5a2
a_11fe46:
    mov r9, rax
a_11fe49:
    mov rdi, qword ptr [rip + d_18a9b0]
a_11fe50:
    mov r8, r14
a_11fe53:
    lea r14, [rip + d_1851d0]
a_11fe5a:
    mov rcx, r14
a_11fe5d:
    mov rdx, r12
a_11fe60:
    mov rsi, rbp
a_11fe63:
    call a_1381a0
a_11fe68:
    test r13b, r13b
a_11fe6b:
    .byte 0x75
    .byte (a_11fe77 - . - 1) & 0xff
a_11fe6d:
    xor ebx, ebx
a_11fe6f:
    xor r9d, r9d
a_11fe72:
    .byte 0xe9
    .long a_11ff64 - . - 4
a_11fe77:
    mov rdi, qword ptr [rip + d_18a9c0]
a_11fe7e:
    lea rdx, [rip + d_1876ad]
a_11fe85:
    lea rsi, [rip + d_1876b9]
a_11fe8c:
    call a_11e562
a_11fe91:
    mov rdi, qword ptr [rip + d_18a9c0]
a_11fe98:
    lea rcx, [rip + d_1876d7]
a_11fe9f:
    mov rsi, rax
a_11fea2:
    mov rdx, r12
a_11fea5:
    call a_138f8a
a_11feaa:
    test rax, rax
a_11fead:
    mov rdi, rax
a_11feb0:
    .byte 0x74
    .byte (a_11fe6d - . - 1) & 0xff
a_11feb2:
    lea rsi, [rip + d_187d6e]
a_11feb9:
    mov r13, qword ptr [rip + d_18a3f8]
a_11fec0:
    call a_138095
a_11fec5:
    mov rdi, rax
a_11fec8:
    call r13
a_11fecb:
    test rax, rax
a_11fece:
    mov r13, rax
a_11fed1:
    .byte 0x74
    .byte (a_11fe6d - . - 1) & 0xff
a_11fed3:
    mov rbx, qword ptr [rip + d_18aa08]
a_11feda:
    mov dword ptr [rsp + 8], 0
a_11fee2:
    or r15d, 0xffffffff
a_11fee6:
    test rbx, rbx
a_11fee9:
    .byte 0x74
    .byte (a_11ff0c - . - 1) & 0xff
a_11feeb:
    mov rax, qword ptr [rbx + 0x10]
a_11feef:
    mov rsi, r13
a_11fef2:
    mov rdi, qword ptr [rax]
a_11fef5:
    call qword ptr [rip + d_18a638]
a_11fefb:
    mov rbx, qword ptr [rbx]
a_11fefe:
    test eax, eax
a_11ff00:
    cmove r15d, dword ptr [rsp + 8]
a_11ff06:
    inc dword ptr [rsp + 8]
a_11ff0a:
    .byte 0xeb
    .byte (a_11fee6 - . - 1) & 0xff
a_11ff0c:
    xor r9d, r9d
a_11ff0f:
    cmp r15d, -1
a_11ff13:
    .byte 0x74
    .byte (a_11ff51 - . - 1) & 0xff
a_11ff15:
    test r15d, r15d
a_11ff18:
    .byte 0x74
    .byte (a_11ff2b - . - 1) & 0xff
a_11ff1a:
    lea rdi, [rip + d_1876e6]
a_11ff21:
    xor eax, eax
a_11ff23:
    call a_11e5a2
a_11ff28:
    mov r9, rax
a_11ff2b:
    mov eax, dword ptr [rsp + 8]
a_11ff2f:
    dec eax
a_11ff31:
    cmp eax, r15d
a_11ff34:
    .byte 0x7e
    .byte (a_11ff51 - . - 1) & 0xff
a_11ff36:
    lea rdi, [rip + d_1876ee]
a_11ff3d:
    xor eax, eax
a_11ff3f:
    mov qword ptr [rsp + 8], r9
a_11ff44:
    call a_11e5a2
a_11ff49:
    mov r9, qword ptr [rsp + 8]
a_11ff4e:
    mov rbx, rax
a_11ff51:
    mov qword ptr [rsp + 8], r9
a_11ff56:
    mov rdi, r13
a_11ff59:
    call qword ptr [rip + d_18a3c8]
a_11ff5f:
    mov r9, qword ptr [rsp + 8]
a_11ff64:
    mov r8, qword ptr [rsp + 0x10]
a_11ff69:
    mov rcx, r14
a_11ff6c:
    mov rdi, qword ptr [rip + d_18a9b0]
a_11ff73:
    mov rdx, r12
a_11ff76:
    mov rsi, rbp
a_11ff79:
    call a_1381a0
a_11ff7e:
    mov r8, qword ptr [rsp + 0x18]
a_11ff83:
    mov r9, rbx
a_11ff86:
    mov rdi, qword ptr [rip + d_18a9b0]
a_11ff8d:
    add rsp, 0x28
a_11ff91:
    pop rbx
a_11ff92:
    mov rcx, r14
a_11ff95:
    mov rdx, r12
a_11ff98:
    mov rsi, rbp
a_11ff9b:
    pop rbp
a_11ff9c:
    pop r12
a_11ff9e:
    pop r13
a_11ffa0:
    pop r14
a_11ffa2:
    pop r15
a_11ffa4:
    jmp a_1381a0
