/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12ea46, "ax"
    .globl f_sub_12ea46
f_sub_12ea46:
a_12ea46:
    endbr64
a_12ea4a:
    push r15
a_12ea4c:
    push r14
a_12ea4e:
    push r13
a_12ea50:
    push r12
a_12ea52:
    push rbp
a_12ea53:
    push rbx
a_12ea54:
    sub rsp, 0x88
a_12ea5b:
    mov rbx, r8
a_12ea5e:
    mov qword ptr [rsp + 8], rdi
a_12ea63:
    mov r13d, edx
a_12ea66:
    mov dword ptr [rsp + 4], esi
a_12ea6a:
    mov r12d, r9d
a_12ea6d:
    mov dword ptr [rsp + 0x18], ecx
a_12ea71:
    mov edi, 0x4df78
a_12ea76:
    call qword ptr [rip + d_18a698]
a_12ea7c:
    mov r15d, dword ptr [rsp + 4]
a_12ea81:
    mov qword ptr [rbx], 0
a_12ea88:
    imul r15d, dword ptr [rsp + 0x18]
a_12ea8e:
    test rax, rax
a_12ea91:
    mov rbp, rax
a_12ea94:
    .byte 0x0f, 0x84
    .long a_12ecd4 - . - 4
a_12ea9a:
    lea r14, [rsp + 0x30]
a_12ea9f:
    xor esi, esi
a_12eaa1:
    mov edx, 0x20
a_12eaa6:
    mov rdi, r14
a_12eaa9:
    call qword ptr [rip + d_18a650]
a_12eaaf:
    lea edi, [r15 + 1]
a_12eab3:
    mov eax, 0x40
a_12eab8:
    imul edi, r13d
a_12eabc:
    mov dword ptr [rsp + 0x48], 1
a_12eac4:
    cmp edi, eax
a_12eac6:
    cmovl edi, eax
a_12eac9:
    add edi, 0x39
a_12eacc:
    movsxd rdi, edi
a_12eacf:
    mov qword ptr [rsp + 0x38], rdi
a_12ead4:
    call qword ptr [rip + d_18a698]
a_12eada:
    mov rdi, rbp
a_12eadd:
    test rax, rax
a_12eae0:
    mov qword ptr [rsp + 0x40], rax
a_12eae5:
    .byte 0x0f, 0x84
    .long a_12ec7d - . - 4
a_12eaeb:
    mov dword ptr [rsp + 0x2c], 0x29
a_12eaf3:
    lea rcx, [rsp + 0x2c]
a_12eaf8:
    mov rdi, rcx
a_12eafb:
    mov rdx, r14
a_12eafe:
    mov esi, 1
a_12eb03:
    mov qword ptr [rsp + 0x10], rcx
a_12eb08:
    call a_12b847
a_12eb0d:
    dec dword ptr [rsp + 0x2c]
a_12eb11:
    mov rcx, qword ptr [rsp + 0x10]
a_12eb16:
    .byte 0x75
    .byte (a_12eaf8 - . - 1) & 0xff
a_12eb18:
    mov eax, 0xa
a_12eb1d:
    mov rdx, r14
a_12eb20:
    cmp r12d, eax
a_12eb23:
    lea rsi, [rip - 0x32e3]
a_12eb2a:
    cmova r12, rax
a_12eb2e:
    lea rax, [rip + d_184008]
a_12eb35:
    mov ecx, dword ptr [rax + r12*4]
a_12eb39:
    mov rdi, rbp
a_12eb3c:
    mov r12d, 1
a_12eb42:
    or ch, 0x10
a_12eb45:
    call a_12e478
a_12eb4a:
    movsxd rax, r15d
a_12eb4d:
    mov qword ptr [rsp + 0x10], rax
a_12eb52:
    lea r8d, [r12 - 1]
a_12eb57:
    cmp r8d, r13d
a_12eb5a:
    .byte 0x7d
    .byte (a_12ebaa - . - 1) & 0xff
a_12eb5c:
    xor ecx, ecx
a_12eb5e:
    lea rsi, [rsp + 0x2c]
a_12eb63:
    mov edx, 1
a_12eb68:
    mov rdi, rbp
a_12eb6b:
    mov dword ptr [rsp + 0x1c], r8d
a_12eb70:
    call a_12e454
a_12eb75:
    cmp dword ptr [rsp + 0xc0], 0
a_12eb7d:
    mov r8d, dword ptr [rsp + 0x1c]
a_12eb82:
    .byte 0x74
    .byte (a_12eb8a - . - 1) & 0xff
a_12eb84:
    mov r8d, r13d
a_12eb87:
    sub r8d, r12d
a_12eb8a:
    imul r8d, r15d
a_12eb8e:
    mov rdx, qword ptr [rsp + 0x10]
a_12eb93:
    xor ecx, ecx
a_12eb95:
    mov rdi, rbp
a_12eb98:
    inc r12d
a_12eb9b:
    movsxd rsi, r8d
a_12eb9e:
    add rsi, qword ptr [rsp + 8]
a_12eba3:
    call a_12e454
a_12eba8:
    .byte 0xeb
    .byte (a_12eb52 - . - 1) & 0xff
a_12ebaa:
    xor edx, edx
a_12ebac:
    xor esi, esi
a_12ebae:
    mov ecx, 4
a_12ebb3:
    mov rdi, rbp
a_12ebb6:
    call a_12e454
a_12ebbb:
    dec eax
a_12ebbd:
    .byte 0x0f, 0x85
    .long a_12ec6f - . - 4
a_12ebc3:
    mov edx, dword ptr [rsp + 4]
a_12ebc7:
    lea rdi, [rsp + 0x57]
a_12ebcc:
    mov rax, qword ptr [rsp + 0x30]
a_12ebd1:
    lea rsi, [rip + d_183ad9]
a_12ebd8:
    mov ecx, 0x29
a_12ebdd:
    .byte 0xf3, 0xa4
a_12ebdf:
    movbe word ptr [rsp + 0x69], dx
a_12ebe6:
    movsxd rdx, dword ptr [rsp + 0x18]
a_12ebeb:
    lea rcx, [rip + d_183fe6]
a_12ebf2:
    sub rax, 0x29
a_12ebf6:
    lea rsi, [rsp + 0x63]
a_12ebfb:
    mov qword ptr [rbx], rax
a_12ebfe:
    xor edi, edi
a_12ec00:
    mov dl, byte ptr [rcx + rdx]
a_12ec03:
    movbe word ptr [rsp + 0x6d], r13w
a_12ec0b:
    movbe dword ptr [rsp + 0x78], eax
a_12ec11:
    mov byte ptr [rsp + 0x70], dl
a_12ec15:
    mov edx, 0x11
a_12ec1a:
    call a_12d66b
a_12ec1f:
    xor edx, edx
a_12ec21:
    lea rcx, [rsp + 0x74]
a_12ec26:
    mov esi, eax
a_12ec28:
    shl eax, 8
a_12ec2b:
    shr esi, 0x18
a_12ec2e:
    mov byte ptr [rcx + rdx], sil
a_12ec32:
    inc rdx
a_12ec35:
    cmp rdx, 4
a_12ec39:
    .byte 0x75
    .byte (a_12ec26 - . - 1) & 0xff
a_12ec3b:
    mov rdi, qword ptr [rsp + 0x40]
a_12ec40:
    mov edx, 0x29
a_12ec45:
    lea rsi, [rsp + 0x57]
a_12ec4a:
    call qword ptr [rip + d_18a658]
a_12ec50:
    mov rdx, r14
a_12ec53:
    mov esi, 0x10
a_12ec58:
    lea rdi, [rip + d_183ac8]
a_12ec5f:
    call a_12b847
a_12ec64:
    test eax, eax
a_12ec66:
    .byte 0x75
    .byte (a_12ec87 - . - 1) & 0xff
a_12ec68:
    mov qword ptr [rbx], 0
a_12ec6f:
    mov rdi, rbp
a_12ec72:
    call qword ptr [rip + d_18a690]
a_12ec78:
    mov rdi, qword ptr [rsp + 0x40]
a_12ec7d:
    call qword ptr [rip + d_18a690]
a_12ec83:
    xor ebp, ebp
a_12ec85:
    .byte 0xeb
    .byte (a_12ecd4 - . - 1) & 0xff
a_12ec87:
    mov rax, qword ptr [rbx]
a_12ec8a:
    xor edi, edi
a_12ec8c:
    lea rdx, [rax + 4]
a_12ec90:
    mov rax, qword ptr [rsp + 0x40]
a_12ec95:
    lea rsi, [rax + 0x25]
a_12ec99:
    call a_12d66b
a_12ec9e:
    xor edx, edx
a_12eca0:
    mov rcx, qword ptr [rsp + 0x40]
a_12eca5:
    mov esi, eax
a_12eca7:
    shr esi, 0x18
a_12ecaa:
    shl eax, 8
a_12ecad:
    add rcx, rdx
a_12ecb0:
    add rcx, qword ptr [rsp + 0x30]
a_12ecb5:
    inc rdx
a_12ecb8:
    cmp rdx, 4
a_12ecbc:
    mov byte ptr [rcx - 0x10], sil
a_12ecc0:
    .byte 0x75
    .byte (a_12eca0 - . - 1) & 0xff
a_12ecc2:
    add qword ptr [rbx], 0x39
a_12ecc6:
    mov rdi, rbp
a_12ecc9:
    call qword ptr [rip + d_18a690]
a_12eccf:
    mov rbp, qword ptr [rsp + 0x40]
a_12ecd4:
    add rsp, 0x88
a_12ecdb:
    pop rbx
a_12ecdc:
    mov rax, rbp
a_12ecdf:
    pop rbp
a_12ece0:
    pop r12
a_12ece2:
    pop r13
a_12ece4:
    pop r14
a_12ece6:
    pop r15
a_12ece8:
    ret
