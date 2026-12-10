/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18de24, "ax"
    .globl f_unique_modify_unix_owner_18de24
f_unique_modify_unix_owner_18de24:
    .globl a_18de24
a_18de24:
    push r15
a_18de26:
    push r14
a_18de28:
    push r13
a_18de2a:
    push r12
a_18de2c:
    push rbp
a_18de2d:
    push rbx
a_18de2e:
    sub rsp, 0x668
a_18de35:
    mov rbx, rdi
a_18de38:
    mov rdi, rsi
a_18de3b:
    lea rsi, [rsp + 0xe0]
a_18de43:
    mov qword ptr [rsp], rdx
a_18de47:
    mov dword ptr [rsp + 0xc], ecx
a_18de4b:
    call a_18c8c0
a_18de50:
    test eax, eax
a_18de52:
    .byte 0x0f, 0x88
    .long a_18e25c - . - 4
a_18de58:
    mov r9d, dword ptr [rbx + 0xd58]
a_18de5f:
    lea r13, [rip + d_19320d]
a_18de66:
    test r9d, r9d
a_18de69:
    .byte 0x74
    .byte (a_18de88 - . - 1) & 0xff
a_18de6b:
    movzx eax, word ptr [rsp + 0xe8]
a_18de73:
    lea r13, [rip + d_193150]
a_18de7a:
    and ax, 0xf000
a_18de7e:
    cmp ax, 0x4000
a_18de82:
    .byte 0x0f, 0x84
    .long a_18e1f4 - . - 4
a_18de88:
    mov r8d, dword ptr [rbx + 0xd54]
a_18de8f:
    test r8d, r8d
a_18de92:
    .byte 0x0f, 0x85
    .long a_18e0bc - . - 4
a_18de98:
    mov edi, dword ptr [rbx + 0xd5c]
a_18de9e:
    mov byte ptr [rsp + 0x90], 0
a_18dea6:
    test edi, edi
a_18dea8:
    .byte 0x0f, 0x84
    .long a_18e0f3 - . - 4
a_18deae:
    lea r12, [rip + 0x5ff7]
a_18deb5:
    mov esi, 0x2a
a_18deba:
    mov r8d, dword ptr [rsp + 0xe4]
a_18dec2:
    xor eax, eax
a_18dec4:
    mov ecx, dword ptr [rsp + 0xe0]
a_18decb:
    lea rdi, [rsp + 0xb0]
a_18ded3:
    lea rdx, [rip + d_193185]
a_18deda:
    call qword ptr [r12]
a_18dede:
    mov esi, dword ptr [rbx + 0xd50]
a_18dee4:
    test esi, esi
a_18dee6:
    .byte 0x0f, 0x84
    .long a_18e109 - . - 4
a_18deec:
    lea rax, [rip + 0x6109]
a_18def3:
    lea rbp, [rsp + 0x160]
a_18defb:
    lea rdi, [rsp + 0x108]
a_18df03:
    mov rsi, rbp
a_18df06:
    call qword ptr [rax]
a_18df08:
    test rax, rax
a_18df0b:
    .byte 0x0f, 0x84
    .long a_18e25c - . - 4
a_18df11:
    mov eax, dword ptr [rsp + 0x174]
a_18df18:
    lea r15, [rsp + 0x70]
a_18df1d:
    sub rsp, 8
a_18df21:
    lea r12, [rip + 0x5f84]
a_18df28:
    lea rdx, [rip + d_193444]
a_18df2f:
    mov esi, 0x17
a_18df34:
    mov rdi, r15
a_18df37:
    lea ecx, [rax + 0x76c]
a_18df3d:
    mov eax, dword ptr [rsp + 0x168]
a_18df44:
    push rax
a_18df45:
    mov eax, dword ptr [rsp + 0x174]
a_18df4c:
    push rax
a_18df4d:
    mov eax, dword ptr [rsp + 0x180]
a_18df54:
    push rax
a_18df55:
    mov eax, dword ptr [rsp + 0x190]
a_18df5c:
    mov r9d, dword ptr [rsp + 0x18c]
a_18df64:
    lea r8d, [rax + 1]
a_18df68:
    xor eax, eax
a_18df6a:
    call qword ptr [r12]
a_18df6e:
    mov ecx, dword ptr [rbx + 0xd68]
a_18df74:
    add rsp, 0x20
a_18df78:
    mov r8, qword ptr [r12]
a_18df7c:
    test ecx, ecx
a_18df7e:
    .byte 0x0f, 0x84
    .long a_18e134 - . - 4
a_18df84:
    mov ecx, dword ptr [rsp + 0xec]
a_18df8b:
    lea r14, [rsp + 0x30]
a_18df90:
    lea rdx, [rip + d_193195]
a_18df97:
    xor eax, eax
a_18df99:
    mov esi, 0x14
a_18df9e:
    mov rdi, r14
a_18dfa1:
    call r8
a_18dfa4:
    mov edx, dword ptr [rbx + 0xd60]
a_18dfaa:
    mov r9, qword ptr [r12]
a_18dfae:
    test edx, edx
a_18dfb0:
    .byte 0x0f, 0x84
    .long a_18e150 - . - 4
a_18dfb6:
    lea r8, [rsp + 0x50]
a_18dfbb:
    mov ecx, dword ptr [rsp + 0xf0]
a_18dfc2:
    mov qword ptr [rsp + 0x10], r8
a_18dfc7:
    mov rdi, r8
a_18dfca:
    xor eax, eax
a_18dfcc:
    lea rdx, [rip + d_1931a4]
a_18dfd3:
    mov esi, 0x14
a_18dfd8:
    call r9
a_18dfdb:
    mov eax, dword ptr [rbx + 0xd64]
a_18dfe1:
    mov r8, qword ptr [rsp + 0x10]
a_18dfe6:
    mov r9, qword ptr [r12]
a_18dfea:
    test eax, eax
a_18dfec:
    .byte 0x0f, 0x84
    .long a_18e16c - . - 4
a_18dff2:
    movzx ecx, word ptr [rsp + 0xe8]
a_18dffa:
    lea rdi, [rsp + 0x20]
a_18dfff:
    mov qword ptr [rsp + 0x18], r8
a_18e004:
    mov qword ptr [rsp + 0x10], rdi
a_18e009:
    xor eax, eax
a_18e00b:
    lea rdx, [rip + d_1931b3]
a_18e012:
    mov esi, 0x10
a_18e017:
    and ecx, 0xfff
a_18e01d:
    call r9
a_18e020:
    cmp byte ptr [rsp + 0xc], 0
a_18e025:
    mov rdi, qword ptr [rsp + 0x10]
a_18e02a:
    mov r8, qword ptr [rsp + 0x18]
a_18e02f:
    mov r10, qword ptr [r12]
a_18e033:
    .byte 0x0f, 0x84
    .long a_18e185 - . - 4
a_18e039:
    sub rsp, 8
a_18e03d:
    xor eax, eax
a_18e03f:
    push qword ptr [rsp + 8]
a_18e043:
    push rdi
a_18e044:
    push r8
a_18e046:
    push r14
a_18e048:
    push r15
a_18e04a:
    mov rdi, rbp
a_18e04d:
    lea r9, [rsp + 0xe0]
a_18e055:
    lea r8, [rsp + 0xc0]
a_18e05d:
    mov rcx, r13
a_18e060:
    lea rdx, [rip + d_1931c4]
a_18e067:
    mov esi, 0x4ff
a_18e06c:
    call r10
a_18e06f:
    lea rax, [rip + 0x5ec6]
a_18e076:
    add rsp, 0x30
a_18e07a:
    cmp dword ptr [rbx + 0x34], 1
a_18e07e:
    mov rdi, rbp
a_18e081:
    mov r12, qword ptr [rax]
a_18e084:
    lea rax, [rip + 0x5fd1]
a_18e08b:
    .byte 0x0f, 0x84
    .long a_18e244 - . - 4
a_18e091:
    call qword ptr [rax]
a_18e093:
    mov edi, dword ptr [rbx + 0x10]
a_18e096:
    mov ecx, 0x20000
a_18e09b:
    mov rdx, rax
a_18e09e:
    mov rsi, rbp
a_18e0a1:
    call r12
a_18e0a4:
    xor eax, eax
a_18e0a6:
    add rsp, 0x668
a_18e0ad:
    pop rbx
a_18e0ae:
    pop rbp
a_18e0af:
    pop r12
a_18e0b1:
    pop r13
a_18e0b3:
    pop r14
a_18e0b5:
    pop r15
a_18e0b7:
    ret
    .byte 0x0f, 0x1f, 0x40, 0x00
a_18e0bc:
    lea r12, [rip + 0x5de9]
a_18e0c3:
    lea rdi, [rsp + 0x90]
a_18e0cb:
    mov rcx, qword ptr [rsp + 0x128]
a_18e0d3:
    xor eax, eax
a_18e0d5:
    lea rdx, [rip + d_19317b]
a_18e0dc:
    mov esi, 0x1a
a_18e0e1:
    call qword ptr [r12]
a_18e0e5:
    mov edi, dword ptr [rbx + 0xd5c]
a_18e0eb:
    test edi, edi
a_18e0ed:
    .byte 0x0f, 0x85
    .long a_18deae - . - 4
a_18e0f3:
    mov esi, dword ptr [rbx + 0xd50]
a_18e0f9:
    mov byte ptr [rsp + 0xb0], 0
a_18e101:
    test esi, esi
a_18e103:
    .byte 0x0f, 0x85
    .long a_18deec - . - 4
a_18e109:
    mov ecx, dword ptr [rbx + 0xd68]
a_18e10f:
    mov byte ptr [rsp + 0x70], 0
a_18e114:
    lea r12, [rip + 0x5d91]
a_18e11b:
    lea rbp, [rsp + 0x160]
a_18e123:
    lea r15, [rsp + 0x70]
a_18e128:
    test ecx, ecx
a_18e12a:
    mov r8, qword ptr [r12]
a_18e12e:
    .byte 0x0f, 0x85
    .long a_18df84 - . - 4
a_18e134:
    mov edx, dword ptr [rbx + 0xd60]
a_18e13a:
    mov byte ptr [rsp + 0x30], 0
a_18e13f:
    mov r9, qword ptr [r12]
a_18e143:
    lea r14, [rsp + 0x30]
a_18e148:
    test edx, edx
a_18e14a:
    .byte 0x0f, 0x85
    .long a_18dfb6 - . - 4
a_18e150:
    mov eax, dword ptr [rbx + 0xd64]
a_18e156:
    mov byte ptr [rsp + 0x50], 0
a_18e15b:
    mov r9, qword ptr [r12]
a_18e15f:
    lea r8, [rsp + 0x50]
a_18e164:
    test eax, eax
a_18e166:
    .byte 0x0f, 0x85
    .long a_18dff2 - . - 4
a_18e16c:
    cmp byte ptr [rsp + 0xc], 0
a_18e171:
    mov byte ptr [rsp + 0x20], 0
a_18e176:
    mov r10, qword ptr [r12]
a_18e17a:
    lea rdi, [rsp + 0x20]
a_18e17f:
    .byte 0x0f, 0x85
    .long a_18e039 - . - 4
a_18e185:
    sub rsp, 8
a_18e189:
    mov rcx, r13
a_18e18c:
    push qword ptr [rsp + 8]
a_18e190:
    push rdi
a_18e191:
    push r8
a_18e193:
    push r14
a_18e195:
    push r15
a_18e197:
    lea rdx, [rip + d_1931c3]
a_18e19e:
    lea r9, [rsp + 0xe0]
a_18e1a6:
    lea r8, [rsp + 0xc0]
a_18e1ae:
    mov esi, 0x4ff
a_18e1b3:
    mov rdi, rbp
a_18e1b6:
    xor eax, eax
a_18e1b8:
    call r10
a_18e1bb:
    lea rax, [rip + 0x5d7a]
a_18e1c2:
    add rsp, 0x30
a_18e1c6:
    mov rdi, rbp
a_18e1c9:
    mov r12, qword ptr [rax]
a_18e1cc:
    lea rax, [rip + 0x5e89]
a_18e1d3:
    call qword ptr [rax]
a_18e1d5:
    mov edi, dword ptr [rbx + 8]
a_18e1d8:
    mov ecx, 0x20000
a_18e1dd:
    mov rdx, rax
a_18e1e0:
    mov rsi, rbp
a_18e1e3:
    call r12
a_18e1e6:
    xor eax, eax
a_18e1e8:
    .byte 0xe9
    .long a_18e0a6 - . - 4
    .byte 0x0f, 0x1f, 0x80, 0x00, 0x00, 0x00, 0x00
a_18e1f4:
    mov rax, qword ptr [rsp]
a_18e1f8:
    lea r13, [rip + d_193166]
a_18e1ff:
    cmp byte ptr [rax], 0x2e
a_18e202:
    .byte 0x0f, 0x85
    .long a_18de88 - . - 4
a_18e208:
    movzx eax, byte ptr [rax + 1]
a_18e20c:
    lea r13, [rip + d_193170]
a_18e213:
    test al, al
a_18e215:
    .byte 0x0f, 0x84
    .long a_18de88 - . - 4
a_18e21b:
    cmp al, 0x2e
a_18e21d:
    lea r13, [rip + d_193166]
a_18e224:
    .byte 0x0f, 0x85
    .long a_18de88 - . - 4
a_18e22a:
    mov rax, qword ptr [rsp]
a_18e22e:
    cmp byte ptr [rax + 2], 0
a_18e232:
    lea rax, [rip + d_19315b]
a_18e239:
    cmove r13, rax
a_18e23d:
    .byte 0xe9
    .long a_18de88 - . - 4
    .byte 0x66, 0x90
a_18e244:
    call qword ptr [rax]
a_18e246:
    mov edi, dword ptr [rbx + 0xc]
a_18e249:
    mov ecx, 0x20000
a_18e24e:
    mov rdx, rax
a_18e251:
    mov rsi, rbp
a_18e254:
    call r12
a_18e257:
    .byte 0xe9
    .long a_18e0a4 - . - 4
a_18e25c:
    mov eax, 0xffffffff
a_18e261:
    .byte 0xe9
    .long a_18e0a6 - . - 4
