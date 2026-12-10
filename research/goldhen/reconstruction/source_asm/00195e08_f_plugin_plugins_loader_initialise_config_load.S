/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_195e08, "ax"
    .globl f_plugin_plugins_loader_initialise_config_load
f_plugin_plugins_loader_initialise_config_load:
a_195e08:
    endbr64
a_195e0c:
    push r15
a_195e0e:
    push r14
a_195e10:
    push r13
a_195e12:
    push r12
a_195e14:
    push rbp
a_195e15:
    push rbx
a_195e16:
    sub rsp, 0x268
a_195e1d:
    xor eax, eax
a_195e1f:
    call a_195631
a_195e24:
    or r12d, 0xffffffff
a_195e28:
    test eax, eax
a_195e2a:
    .byte 0x0f, 0x85
    .long a_196087 - . - 4
a_195e30:
    lea rdi, [rsp + 0x96]
a_195e38:
    call a_19512b
a_195e3d:
    mov rdx, qword ptr [rip + d_196a9c]
a_195e44:
    test eax, eax
a_195e46:
    mov r12d, eax
a_195e49:
    .byte 0x74
    .byte (a_195e58 - . - 1) & 0xff
a_195e4b:
    lea rdi, [rip + d_196752]
a_195e52:
    xor eax, eax
a_195e54:
    call rdx
a_195e56:
    .byte 0xeb
    .byte (a_195e81 - . - 1) & 0xff
a_195e58:
    lea rdi, [rip + d_196783]
a_195e5f:
    xor eax, eax
a_195e61:
    call rdx
a_195e63:
    xor eax, eax
a_195e65:
    call a_195268
a_195e6a:
    test rax, rax
a_195e6d:
    mov r13, rax
a_195e70:
    .byte 0x75
    .byte (a_195e8a - . - 1) & 0xff
a_195e72:
    lea rdi, [rip + d_1967b4]
a_195e79:
    xor eax, eax
a_195e7b:
    call qword ptr [rip + d_196a9c]
a_195e81:
    or r12d, 0xffffffff
a_195e85:
    .byte 0xe9
    .long a_196087 - . - 4
a_195e8a:
    lea rbp, [rip + d_1967f3]
a_195e91:
    mov rdi, rax
a_195e94:
    mov rsi, rbp
a_195e97:
    call a_19533a
a_195e9c:
    test al, al
a_195e9e:
    .byte 0x75
    .byte (a_195eb2 - . - 1) & 0xff
a_195ea0:
    mov rsi, rbp
a_195ea3:
    lea rdi, [rip + d_19680d]
a_195eaa:
    call qword ptr [rip + d_196a9c]
a_195eb0:
    .byte 0xeb
    .byte (a_195e81 - . - 1) & 0xff
a_195eb2:
    mov dword ptr [rsp + 0x10], 0
a_195eba:
    xor r14d, r14d
a_195ebd:
    xor ebx, ebx
a_195ebf:
    cmp dword ptr [r13 + 8], r14d
a_195ec3:
    .byte 0x0f, 0x86
    .long a_195fd6 - . - 4
a_195ec9:
    mov ebp, r14d
a_195ecc:
    imul rbp, rbp, 0x18
a_195ed0:
    add rbp, qword ptr [r13]
a_195ed4:
    .byte 0x0f, 0x84
    .long a_195fce - . - 4
a_195eda:
    mov rdi, qword ptr [rbp]
a_195ede:
    lea rsi, [rip + d_196852]
a_195ee5:
    call qword ptr [rip + 0xc29]
a_195eeb:
    test eax, eax
a_195eed:
    .byte 0x0f, 0x85
    .long a_195f76 - . - 4
a_195ef3:
    mov rsi, qword ptr [rbp]
a_195ef7:
    lea rdi, [rip + d_19685b]
a_195efe:
    call qword ptr [rip + d_196a9c]
a_195f04:
    mov word ptr [rsp + 0xe], 0
a_195f0b:
    movzx eax, word ptr [rsp + 0xe]
a_195f10:
    cmp eax, dword ptr [rbp + 0x10]
a_195f13:
    .byte 0x7d
    .byte (a_195f76 - . - 1) & 0xff
a_195f15:
    movzx ecx, word ptr [rsp + 0xe]
a_195f1a:
    lea rdi, [rip + d_196890]
a_195f21:
    xor eax, eax
a_195f23:
    shl rcx, 4
a_195f27:
    add rcx, qword ptr [rbp + 8]
a_195f2b:
    mov rsi, qword ptr [rcx]
a_195f2e:
    mov r15, rcx
a_195f31:
    mov rdx, qword ptr [rcx + 8]
a_195f35:
    call qword ptr [rip + d_196a9c]
a_195f3b:
    mov rsi, qword ptr [r15]
a_195f3e:
    lea rdi, [rip + d_1968b2]
a_195f45:
    call qword ptr [rip + 0xbc9]
a_195f4b:
    test eax, eax
a_195f4d:
    .byte 0x75
    .byte (a_195f6f - . - 1) & 0xff
a_195f4f:
    mov rdi, qword ptr [r15 + 8]
a_195f53:
    call a_1958cf
a_195f58:
    mov rsi, qword ptr [r15]
a_195f5b:
    lea rdi, [rip + d_1968c9]
a_195f62:
    movzx edx, al
a_195f65:
    mov ebx, edx
a_195f67:
    xor eax, eax
a_195f69:
    call qword ptr [rip + d_196a9c]
a_195f6f:
    inc word ptr [rsp + 0xe]
a_195f74:
    .byte 0xeb
    .byte (a_195f0b - . - 1) & 0xff
a_195f76:
    mov rdi, qword ptr [rbp]
a_195f7a:
    lea rsi, [rip + d_1968eb]
a_195f81:
    call qword ptr [rip + 0xb8d]
a_195f87:
    test eax, eax
a_195f89:
    .byte 0x75
    .byte (a_195f98 - . - 1) & 0xff
a_195f8b:
    mov rsi, qword ptr [rbp]
a_195f8f:
    lea rdi, [rip + d_1968f3]
a_195f96:
    .byte 0xeb
    .byte (a_195fbb - . - 1) & 0xff
a_195f98:
    mov rdi, qword ptr [rbp]
a_195f9c:
    lea r15, [rsp + 0x102]
a_195fa4:
    mov rsi, r15
a_195fa7:
    call qword ptr [rip + 0xb67]
a_195fad:
    test eax, eax
a_195faf:
    .byte 0x75
    .byte (a_195fce - . - 1) & 0xff
a_195fb1:
    mov rsi, r15
a_195fb4:
    lea rdi, [rip + d_19690c]
a_195fbb:
    call qword ptr [rip + d_196a9c]
a_195fc1:
    lea rsi, [rsp + 0x10]
a_195fc6:
    mov rdi, rbp
a_195fc9:
    call a_1959b8
a_195fce:
    inc r14d
a_195fd1:
    .byte 0xe9
    .long a_195ebf - . - 4
a_195fd6:
    mov r14d, dword ptr [rsp + 0x10]
a_195fdb:
    xor eax, eax
a_195fdd:
    lea rdi, [rip + d_196925]
a_195fe4:
    mov esi, r14d
a_195fe7:
    call qword ptr [rip + d_196a9c]
a_195fed:
    test r14d, r14d
a_195ff0:
    .byte 0x0f, 0x84
    .long a_19607f - . - 4
a_195ff6:
    test bl, bl
a_195ff8:
    .byte 0x0f, 0x84
    .long a_19607f - . - 4
a_195ffe:
    xor eax, eax
a_196000:
    lea rdi, [rsp + 0x1e]
a_196005:
    mov ecx, 0x1e
a_19600a:
    lea rbx, [rip + 0xb43]
a_196011:
    .byte 0xf3, 0xab
a_196013:
    mov qword ptr [rsp + 0x16], 0
a_19601c:
    mov rdi, rbx
a_19601f:
    call qword ptr [rip + 0xb1f]
a_196025:
    cmp byte ptr [rbx + rax - 1], 0xa
a_19602a:
    .byte 0x75
    .byte (a_196031 - . - 1) & 0xff
a_19602c:
    mov byte ptr [rbx + rax - 1], 0
a_196031:
    lea r15, [rsp + 0x16]
a_196036:
    lea rbp, [rsp + 0x160]
a_19603e:
    lea r8, [rip + 0xb0f]
a_196045:
    mov ecx, r14d
a_196048:
    lea rdx, [rip + d_196955]
a_19604f:
    mov esi, 0x80
a_196054:
    mov rdi, r15
a_196057:
    xor eax, eax
a_196059:
    call qword ptr [rip + d_196aa4]
a_19605f:
    mov esi, 0x100
a_196064:
    mov rdi, rbp
a_196067:
    mov rdx, r15
a_19606a:
    xor eax, eax
a_19606c:
    call qword ptr [rip + d_196aa4]
a_196072:
    mov rsi, rbp
a_196075:
    mov edi, 4
a_19607a:
    call a_1950f9
a_19607f:
    mov rdi, r13
a_196082:
    call a_195298
a_196087:
    add rsp, 0x268
a_19608e:
    mov eax, r12d
a_196091:
    pop rbx
a_196092:
    pop rbp
a_196093:
    pop r12
a_196095:
    pop r13
a_196097:
    pop r14
a_196099:
    pop r15
a_19609b:
    ret
