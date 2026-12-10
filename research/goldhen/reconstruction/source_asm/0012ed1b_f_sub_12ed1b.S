/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12ed1b, "ax"
    .globl f_sub_12ed1b
f_sub_12ed1b:
    .globl a_12ed1b
a_12ed1b:
    endbr64
a_12ed1f:
    push r15
a_12ed21:
    push r14
a_12ed23:
    push r13
a_12ed25:
    push r12
a_12ed27:
    push rbp
a_12ed28:
    push rbx
a_12ed29:
    sub rsp, 0x168
a_12ed30:
    mov rax, qword ptr [rdx]
a_12ed33:
    mov qword ptr [rsp + 0x40], rdx
a_12ed38:
    mov qword ptr [rsp + 0x28], rcx
a_12ed3d:
    mov r12, rdi
a_12ed40:
    mov qword ptr [rsp + 0x30], r9
a_12ed45:
    mov r11, rsi
a_12ed48:
    add rax, rsi
a_12ed4b:
    test r8, r8
a_12ed4e:
    mov qword ptr [rsp], rax
a_12ed52:
    mov qword ptr [rsp + 0x10], 0
a_12ed5b:
    .byte 0x74
    .byte (a_12ed68 - . - 1) & 0xff
a_12ed5d:
    mov rax, qword ptr [r9]
a_12ed60:
    add rax, r8
a_12ed63:
    mov qword ptr [rsp + 0x10], rax
a_12ed68:
    mov eax, dword ptr [rsp + 0x1a0]
a_12ed6f:
    mov qword ptr [rsp + 0x20], 0xffffffffffffffff
a_12ed78:
    and eax, 4
a_12ed7b:
    mov dword ptr [rsp + 0x98], eax
a_12ed82:
    .byte 0x75
    .byte (a_12ed9e - . - 1) & 0xff
a_12ed84:
    mov rax, qword ptr [rsp + 0x30]
a_12ed89:
    mov rdx, qword ptr [rax]
a_12ed8c:
    mov rax, r8
a_12ed8f:
    sub rax, qword ptr [rsp + 0x28]
a_12ed94:
    lea rax, [rdx + rax - 1]
a_12ed99:
    mov qword ptr [rsp + 0x20], rax
a_12ed9e:
    mov rax, qword ptr [rsp + 0x20]
a_12eda3:
    lea rsi, [rax + 1]
a_12eda7:
    test rax, rsi
a_12edaa:
    .byte 0x75
    .byte (a_12edb3 - . - 1) & 0xff
a_12edac:
    cmp r8, qword ptr [rsp + 0x28]
a_12edb1:
    .byte 0x73
    .byte (a_12edd6 - . - 1) & 0xff
a_12edb3:
    mov rax, qword ptr [rsp + 0x30]
a_12edb8:
    mov r10d, 0xfffffffd
a_12edbe:
    mov qword ptr [rax], 0
a_12edc5:
    mov rax, qword ptr [rsp + 0x40]
a_12edca:
    mov qword ptr [rax], 0
a_12edd1:
    .byte 0xe9
    .long a_1302ce - . - 4
a_12edd6:
    lea rax, [r12 + 0x1848]
a_12edde:
    mov ebx, dword ptr [r12 + 4]
a_12ede3:
    mov qword ptr [rsp + 0x68], rax
a_12ede8:
    mov r13, qword ptr [r12 + 0x38]
a_12eded:
    mov qword ptr [rsp + 0xa8], rax
a_12edf5:
    mov r14d, dword ptr [r12 + 0x24]
a_12edfa:
    lea rax, [r12 + 0x1cc8]
a_12ee02:
    mov qword ptr [rsp + 0x70], rax
a_12ee07:
    mov qword ptr [rsp + 0xb0], rax
a_12ee0f:
    lea rax, [r12 + 0x1d48]
a_12ee17:
    mov qword ptr [rsp + 0x78], rax
a_12ee1c:
    mov qword ptr [rsp + 0xb8], rax
a_12ee24:
    lea rax, [r12 + 0x1d94]
a_12ee2c:
    mov qword ptr [rsp + 0x80], rax
a_12ee34:
    mov qword ptr [rsp + 0xc0], rax
a_12ee3c:
    lea rax, [r12 + 0x1eb4]
a_12ee44:
    mov qword ptr [rsp + 0x48], rax
a_12ee49:
    mov qword ptr [rsp + 0xc8], rax
a_12ee51:
    lea rax, [r12 + 0x1ed4]
a_12ee59:
    mov qword ptr [rsp + 0x88], rax
a_12ee61:
    mov qword ptr [rsp + 0xd0], rax
a_12ee69:
    mov eax, dword ptr [r12 + 0x20]
a_12ee6e:
    mov dword ptr [rsp + 0xc], eax
a_12ee72:
    mov eax, dword ptr [r12 + 0x28]
a_12ee77:
    mov dword ptr [rsp + 8], eax
a_12ee7b:
    mov rax, qword ptr [r12 + 0x40]
a_12ee80:
    mov qword ptr [rsp + 0x18], rax
a_12ee85:
    mov eax, dword ptr [r12]
a_12ee89:
    cmp eax, 0x35
a_12ee8c:
    .byte 0x0f, 0x87
    .long a_130157 - . - 4
a_12ee92:
    lea rcx, [rip + d_183b04]
a_12ee99:
    mov edx, eax
a_12ee9b:
    movsxd rdx, dword ptr [rcx + rdx*4]
a_12ee9f:
    add rdx, rcx
a_12eea2:
    notrack jmp rdx
a_12eea5:
    mov ebx, dword ptr [rsp + 0x1a0]
a_12eeac:
    mov dword ptr [r12 + 0x1c], 1
a_12eeb5:
    mov qword ptr [r12 + 8], 0
a_12eebe:
    mov dword ptr [r12 + 0x10], 1
a_12eec7:
    and ebx, 1
a_12eeca:
    .byte 0x75
    .byte (a_12eeed - . - 1) & 0xff
a_12eecc:
    mov dword ptr [rsp + 8], 0
a_12eed4:
    mov r15, r8
a_12eed7:
    mov dword ptr [rsp + 0xc], 0
a_12eedf:
    mov rbp, r11
a_12eee2:
    xor r14d, r14d
a_12eee5:
    xor r13d, r13d
a_12eee8:
    .byte 0xe9
    .long a_12f001 - . - 4
a_12eeed:
    mov dword ptr [rsp + 8], eax
a_12eef1:
    mov r14d, eax
a_12eef4:
    mov dword ptr [rsp + 0xc], eax
a_12eef8:
    mov ebx, eax
a_12eefa:
    xor r13d, r13d
a_12eefd:
    cmp r11, qword ptr [rsp]
a_12ef01:
    .byte 0x72
    .byte (a_12ef2d - . - 1) & 0xff
a_12ef03:
    mov eax, dword ptr [rsp + 0x1a0]
a_12ef0a:
    mov dword ptr [r12], 1
a_12ef12:
    mov r15, r8
a_12ef15:
    mov rbp, r11
a_12ef18:
    and eax, 2
a_12ef1b:
    cmp eax, 1
a_12ef1e:
    sbb r10d, r10d
a_12ef21:
    and r10d, 0xfffffffb
a_12ef25:
    inc r10d
a_12ef28:
    .byte 0xe9
    .long a_130161 - . - 4
a_12ef2d:
    movzx edx, byte ptr [r11]
a_12ef31:
    lea rax, [r11 + 1]
a_12ef35:
    mov dword ptr [r12 + 8], edx
a_12ef3a:
    .byte 0xeb
    .byte (a_12ef3f - . - 1) & 0xff
a_12ef3c:
    mov rax, r11
a_12ef3f:
    cmp rax, qword ptr [rsp]
a_12ef43:
    .byte 0x72
    .byte (a_12ef6f - . - 1) & 0xff
a_12ef45:
    mov edx, dword ptr [rsp + 0x1a0]
a_12ef4c:
    mov dword ptr [r12], 2
a_12ef54:
    mov r15, r8
a_12ef57:
    mov rbp, rax
a_12ef5a:
    and edx, 2
a_12ef5d:
    cmp edx, 1
a_12ef60:
    sbb r10d, r10d
a_12ef63:
    and r10d, 0xfffffffb
a_12ef67:
    inc r10d
a_12ef6a:
    .byte 0xe9
    .long a_130161 - . - 4
a_12ef6f:
    mov ecx, dword ptr [r12 + 8]
a_12ef74:
    lea rbp, [rax + 1]
a_12ef78:
    movzx edx, byte ptr [rax]
a_12ef7b:
    mov edi, 0x1f
a_12ef80:
    mov r14b, 1
a_12ef83:
    mov eax, ecx
a_12ef85:
    shl eax, 8
a_12ef88:
    mov dword ptr [r12 + 0xc], edx
a_12ef8d:
    add eax, edx
a_12ef8f:
    xor edx, edx
a_12ef91:
    div edi
a_12ef93:
    test edx, edx
a_12ef95:
    .byte 0x75
    .byte (a_12efae - . - 1) & 0xff
a_12ef97:
    movabs rax, 0x200000000f
a_12efa1:
    and rax, qword ptr [r12 + 8]
a_12efa6:
    cmp rax, 8
a_12efaa:
    setne r14b
a_12efae:
    cmp dword ptr [rsp + 0x98], 0
a_12efb6:
    .byte 0x75
    .byte (a_12efda - . - 1) & 0xff
a_12efb8:
    shr ecx, 4
a_12efbb:
    mov eax, 1
a_12efc0:
    add ecx, 8
a_12efc3:
    mov dl, 1
a_12efc5:
    shl eax, cl
a_12efc7:
    cmp eax, 0x8000
a_12efcc:
    .byte 0x77
    .byte (a_12efd7 - . - 1) & 0xff
a_12efce:
    shr rsi, cl
a_12efd1:
    test rsi, rsi
a_12efd4:
    sete dl
a_12efd7:
    or r14d, edx
a_12efda:
    movzx r14d, r14b
a_12efde:
    mov r15, r8
a_12efe1:
    test r14d, r14d
a_12efe4:
    .byte 0x74
    .byte (a_12f03d - . - 1) & 0xff
a_12efe6:
    .byte 0xeb
    .byte (a_12efeb - . - 1) & 0xff
a_12efe8:
    mov rbp, r11
a_12efeb:
    mov dword ptr [r12], 0x24
a_12eff3:
    mov r15, r8
a_12eff6:
    .byte 0xe9
    .long a_13015d - . - 4
a_12effb:
    mov r15, r8
a_12effe:
    mov rbp, r11
a_12f001:
    cmp rbp, qword ptr [rsp]
a_12f005:
    .byte 0x72
    .byte (a_12f02b - . - 1) & 0xff
a_12f007:
    mov eax, dword ptr [rsp + 0x1a0]
a_12f00e:
    mov dword ptr [r12], 3
a_12f016:
    and eax, 2
a_12f019:
    cmp eax, 1
a_12f01c:
    sbb r10d, r10d
a_12f01f:
    and r10d, 0xfffffffb
a_12f023:
    inc r10d
a_12f026:
    .byte 0xe9
    .long a_130161 - . - 4
a_12f02b:
    movzx eax, byte ptr [rbp]
a_12f02f:
    mov ecx, ebx
a_12f031:
    inc rbp
a_12f034:
    add ebx, 8
a_12f037:
    shl rax, cl
a_12f03a:
    or r13, rax
a_12f03d:
    cmp ebx, 2
a_12f040:
    .byte 0x76
    .byte (a_12f001 - . - 1) & 0xff
a_12f042:
    mov eax, r13d
a_12f045:
    sub ebx, 3
a_12f048:
    and eax, 7
a_12f04b:
    shr r13, 3
a_12f04f:
    mov dword ptr [r12 + 0x14], eax
a_12f054:
    shr eax, 1
a_12f056:
    mov dword ptr [r12 + 0x18], eax
a_12f05b:
    .byte 0x0f, 0x85
    .long a_12f2de - . - 4
a_12f061:
    .byte 0xeb
    .byte (a_12f0a5 - . - 1) & 0xff
a_12f063:
    mov r15, r8
a_12f066:
    mov rbp, r11
a_12f069:
    cmp rbp, qword ptr [rsp]
a_12f06d:
    .byte 0x72
    .byte (a_12f093 - . - 1) & 0xff
a_12f06f:
    mov eax, dword ptr [rsp + 0x1a0]
a_12f076:
    mov dword ptr [r12], 5
a_12f07e:
    and eax, 2
a_12f081:
    cmp eax, 1
a_12f084:
    sbb r10d, r10d
a_12f087:
    and r10d, 0xfffffffb
a_12f08b:
    inc r10d
a_12f08e:
    .byte 0xe9
    .long a_130161 - . - 4
a_12f093:
    movzx eax, byte ptr [rbp]
a_12f097:
    mov ecx, ebx
a_12f099:
    inc rbp
a_12f09c:
    add ebx, 8
a_12f09f:
    shl rax, cl
a_12f0a2:
    or r13, rax
a_12f0a5:
    mov eax, ebx
a_12f0a7:
    and eax, 7
a_12f0aa:
    cmp eax, ebx
a_12f0ac:
    .byte 0x77
    .byte (a_12f069 - . - 1) & 0xff
a_12f0ae:
    mov ecx, ebx
a_12f0b0:
    xor r14d, r14d
a_12f0b3:
    and ecx, 7
a_12f0b6:
    and ebx, 0xfffffff8
a_12f0b9:
    shr r13, cl
a_12f0bc:
    test ebx, ebx
a_12f0be:
    .byte 0x74
    .byte (a_12f123 - . - 1) & 0xff
a_12f0c0:
    .byte 0xeb
    .byte (a_12f104 - . - 1) & 0xff
a_12f0c2:
    mov r15, r8
a_12f0c5:
    mov rbp, r11
a_12f0c8:
    cmp rbp, qword ptr [rsp]
a_12f0cc:
    .byte 0x72
    .byte (a_12f0f2 - . - 1) & 0xff
a_12f0ce:
    mov eax, dword ptr [rsp + 0x1a0]
a_12f0d5:
    mov dword ptr [r12], 6
a_12f0dd:
    and eax, 2
a_12f0e0:
    cmp eax, 1
a_12f0e3:
    sbb r10d, r10d
a_12f0e6:
    and r10d, 0xfffffffb
a_12f0ea:
    inc r10d
a_12f0ed:
    .byte 0xe9
    .long a_130161 - . - 4
a_12f0f2:
    movzx eax, byte ptr [rbp]
a_12f0f6:
    mov ecx, ebx
a_12f0f8:
    inc rbp
a_12f0fb:
    add ebx, 8
a_12f0fe:
    shl rax, cl
a_12f101:
    or r13, rax
a_12f104:
    cmp ebx, 7
a_12f107:
    .byte 0x76
    .byte (a_12f0c8 - . - 1) & 0xff
a_12f109:
    mov eax, r14d
a_12f10c:
    sub ebx, 8
a_12f10f:
    mov byte ptr [r12 + rax + 0x1ee7], r13b
a_12f117:
    shr r13, 8
a_12f11b:
    .byte 0xeb
    .byte (a_12f15e - . - 1) & 0xff
a_12f11d:
    mov r15, r8
a_12f120:
    mov rbp, r11
a_12f123:
    cmp rbp, qword ptr [rsp]
a_12f127:
    .byte 0x72
    .byte (a_12f14d - . - 1) & 0xff
a_12f129:
    mov eax, dword ptr [rsp + 0x1a0]
a_12f130:
    mov dword ptr [r12], 7
a_12f138:
    and eax, 2
a_12f13b:
    cmp eax, 1
a_12f13e:
    sbb r10d, r10d
a_12f141:
    and r10d, 0xfffffffb
a_12f145:
    inc r10d
a_12f148:
    .byte 0xe9
    .long a_130161 - . - 4
a_12f14d:
    mov dl, byte ptr [rbp]
a_12f150:
    mov eax, r14d
a_12f153:
    inc rbp
a_12f156:
    mov byte ptr [r12 + rax + 0x1ee7], dl
a_12f15e:
    inc r14d
a_12f161:
    cmp r14d, 3
a_12f165:
    .byte 0x0f, 0x86
    .long a_12f0bc - . - 4
a_12f16b:
    mov ax, word ptr [r12 + 0x1ee9]
a_12f174:
    movzx r14d, word ptr [r12 + 0x1ee7]
a_12f17d:
    not eax
a_12f17f:
    cmp r14w, ax
a_12f183:
    .byte 0x0f, 0x84
    .long a_12f21b - . - 4
a_12f189:
    .byte 0xeb
    .byte (a_12f191 - . - 1) & 0xff
a_12f18b:
    mov r15, r8
a_12f18e:
    mov rbp, r11
a_12f191:
    mov dword ptr [r12], 0x27
a_12f199:
    .byte 0xe9
    .long a_13015d - . - 4
a_12f19e:
    mov r15, r8
a_12f1a1:
    mov rbp, r11
a_12f1a4:
    cmp rbp, qword ptr [rsp]
a_12f1a8:
    .byte 0x72
    .byte (a_12f1ce - . - 1) & 0xff
a_12f1aa:
    mov eax, dword ptr [rsp + 0x1a0]
a_12f1b1:
    mov dword ptr [r12], 0x33
a_12f1b9:
    and eax, 2
a_12f1bc:
    cmp eax, 1
a_12f1bf:
    sbb r10d, r10d
a_12f1c2:
    and r10d, 0xfffffffb
a_12f1c6:
    inc r10d
a_12f1c9:
    .byte 0xe9
    .long a_130161 - . - 4
a_12f1ce:
    movzx eax, byte ptr [rbp]
a_12f1d2:
    mov ecx, ebx
a_12f1d4:
    inc rbp
a_12f1d7:
    add ebx, 8
a_12f1da:
    shl rax, cl
a_12f1dd:
    or r13, rax
a_12f1e0:
    cmp ebx, 7
a_12f1e3:
    .byte 0x76
    .byte (a_12f1a4 - . - 1) & 0xff
a_12f1e5:
    movzx eax, r13b
a_12f1e9:
    sub ebx, 8
a_12f1ec:
    mov dword ptr [rsp + 0xc], eax
a_12f1f0:
    shr r13, 8
a_12f1f4:
    .byte 0xeb
    .byte (a_12f1fc - . - 1) & 0xff
a_12f1f6:
    mov r15, r8
a_12f1f9:
    mov rbp, r11
a_12f1fc:
    cmp r15, qword ptr [rsp + 0x10]
a_12f201:
    .byte 0x72
    .byte (a_12f20d - . - 1) & 0xff
a_12f203:
    mov dword ptr [r12], 0x34
a_12f20b:
    .byte 0xeb
    .byte (a_12f242 - . - 1) & 0xff
a_12f20d:
    mov al, byte ptr [rsp + 0xc]
a_12f211:
    dec r14d
a_12f214:
    inc r15
a_12f217:
    mov byte ptr [r15 - 1], al
a_12f21b:
    test r14d, r14d
a_12f21e:
    .byte 0x0f, 0x84
    .long a_130004 - . - 4
a_12f224:
    test ebx, ebx
a_12f226:
    .byte 0x75
    .byte (a_12f1e0 - . - 1) & 0xff
a_12f228:
    .byte 0xe9
    .long a_12f2d0 - . - 4
a_12f22d:
    mov r15, r8
a_12f230:
    mov rbp, r11
a_12f233:
    cmp r15, qword ptr [rsp + 0x10]
a_12f238:
    .byte 0x72
    .byte (a_12f253 - . - 1) & 0xff
a_12f23a:
    mov dword ptr [r12], 9
a_12f242:
    mov r10d, 2
a_12f248:
    .byte 0xe9
    .long a_130161 - . - 4
a_12f24d:
    mov r15, r8
a_12f250:
    mov rbp, r11
a_12f253:
    cmp rbp, qword ptr [rsp]
a_12f257:
    .byte 0x72
    .byte (a_12f27d - . - 1) & 0xff
a_12f259:
    mov eax, dword ptr [rsp + 0x1a0]
a_12f260:
    mov dword ptr [r12], 0x26
a_12f268:
    and eax, 2
a_12f26b:
    cmp eax, 1
a_12f26e:
    sbb r10d, r10d
a_12f271:
    and r10d, 0xfffffffb
a_12f275:
    inc r10d
a_12f278:
    .byte 0xe9
    .long a_130161 - . - 4
a_12f27d:
    mov rdx, qword ptr [rsp]
a_12f281:
    mov qword ptr [rsp + 0x58], r8
a_12f286:
    mov rax, qword ptr [rsp + 0x10]
a_12f28b:
    mov qword ptr [rsp + 0x50], r11
a_12f290:
    mov rsi, rbp
a_12f293:
    mov rdi, r15
a_12f296:
    sub rdx, rbp
a_12f299:
    sub rax, r15
a_12f29c:
    cmp rdx, rax
a_12f29f:
    cmova rdx, rax
a_12f2a3:
    mov eax, r14d
a_12f2a6:
    cmp rdx, rax
a_12f2a9:
    cmova rdx, rax
a_12f2ad:
    mov qword ptr [rsp + 0x38], rdx
a_12f2b2:
    call qword ptr [rip + d_18a658]
a_12f2b8:
    mov rdx, qword ptr [rsp + 0x38]
a_12f2bd:
    mov r8, qword ptr [rsp + 0x58]
a_12f2c2:
    mov r11, qword ptr [rsp + 0x50]
a_12f2c7:
    add rbp, rdx
a_12f2ca:
    add r15, rdx
a_12f2cd:
    sub r14d, edx
a_12f2d0:
    test r14d, r14d
a_12f2d3:
    .byte 0x0f, 0x85
    .long a_12f233 - . - 4
a_12f2d9:
    .byte 0xe9
    .long a_130004 - . - 4
a_12f2de:
    cmp eax, 3
a_12f2e1:
    .byte 0x75
    .byte (a_12f2f8 - . - 1) & 0xff
a_12f2e3:
    .byte 0xeb
    .byte (a_12f2eb - . - 1) & 0xff
a_12f2e5:
    mov r15, r8
a_12f2e8:
    mov rbp, r11
a_12f2eb:
    mov dword ptr [r12], 0xa
a_12f2f3:
    .byte 0xe9
    .long a_13015d - . - 4
a_12f2f8:
    dec eax
a_12f2fa:
    .byte 0x0f, 0x85
    .long a_12f38f - . - 4
a_12f300:
    movabs rax, 0x2000000120
a_12f30a:
    mov rdi, qword ptr [rsp + 0x48]
a_12f30f:
    mov qword ptr [r12 + 0x2c], rax
a_12f314:
    mov qword ptr [rsp + 0x50], r8
a_12f319:
    mov edx, 0x20
a_12f31e:
    mov qword ptr [rsp + 0x38], r11
a_12f323:
    mov esi, 5
a_12f328:
    call qword ptr [rip + d_18a650]
a_12f32e:
    mov r8, qword ptr [rsp + 0x50]
a_12f333:
    xor eax, eax
a_12f335:
    mov r11, qword ptr [rsp + 0x38]
a_12f33a:
    mov byte ptr [r12 + rax + 0x1d94], 8
a_12f343:
    inc rax
a_12f346:
    cmp rax, 0x90
a_12f34c:
    .byte 0x75
    .byte (a_12f33a - . - 1) & 0xff
a_12f34e:
    xor eax, eax
a_12f350:
    mov byte ptr [r12 + rax + 0x1e24], 9
a_12f359:
    inc rax
a_12f35c:
    cmp rax, 0x70
a_12f360:
    .byte 0x75
    .byte (a_12f350 - . - 1) & 0xff
a_12f362:
    xor eax, eax
a_12f364:
    mov byte ptr [r12 + rax + 0x1e94], 7
a_12f36d:
    inc rax
a_12f370:
    cmp rax, 0x18
a_12f374:
    .byte 0x75
    .byte (a_12f364 - . - 1) & 0xff
a_12f376:
    xor eax, eax
a_12f378:
    mov byte ptr [r12 + rax + 0x1eac], 8
a_12f381:
    inc rax
a_12f384:
    cmp rax, 8
a_12f388:
    .byte 0x75
    .byte (a_12f378 - . - 1) & 0xff
a_12f38a:
    .byte 0xe9
    .long a_12f7df - . - 4
a_12f38f:
    xor r14d, r14d
a_12f392:
    mov eax, r14d
a_12f395:
    lea rdx, [rip + d_188e7f]
a_12f39c:
    movsx eax, byte ptr [rdx + rax]
a_12f3a0:
    cmp eax, ebx
a_12f3a2:
    .byte 0x77
    .byte (a_12f3ac - . - 1) & 0xff
a_12f3a4:
    .byte 0xeb
    .byte (a_12f3fa - . - 1) & 0xff
a_12f3a6:
    mov r15, r8
a_12f3a9:
    mov rbp, r11
a_12f3ac:
    lea rsi, [rip + d_188e7f]
a_12f3b3:
    mov edx, r14d
a_12f3b6:
    cmp rbp, qword ptr [rsp]
a_12f3ba:
    .byte 0x72
    .byte (a_12f3e0 - . - 1) & 0xff
a_12f3bc:
    mov eax, dword ptr [rsp + 0x1a0]
a_12f3c3:
    mov dword ptr [r12], 0xb
a_12f3cb:
    and eax, 2
a_12f3ce:
    cmp eax, 1
a_12f3d1:
    sbb r10d, r10d
a_12f3d4:
    and r10d, 0xfffffffb
a_12f3d8:
    inc r10d
a_12f3db:
    .byte 0xe9
    .long a_130161 - . - 4
a_12f3e0:
    movzx eax, byte ptr [rbp]
a_12f3e4:
    mov ecx, ebx
a_12f3e6:
    add ebx, 8
a_12f3e9:
    inc rbp
a_12f3ec:
    shl rax, cl
a_12f3ef:
    or r13, rax
a_12f3f2:
    movsx eax, byte ptr [rsi + rdx]
a_12f3f6:
    cmp eax, ebx
a_12f3f8:
    .byte 0x77
    .byte (a_12f3b6 - . - 1) & 0xff
a_12f3fa:
    mov edx, r14d
a_12f3fd:
    lea rax, [rip + d_188e7f]
a_12f404:
    movsx esi, byte ptr [rax + rdx]
a_12f408:
    mov eax, 1
a_12f40d:
    inc r14d
a_12f410:
    mov ecx, esi
a_12f412:
    sub ebx, esi
a_12f414:
    shl eax, cl
a_12f416:
    dec eax
a_12f418:
    and eax, r13d
a_12f41b:
    shr r13, cl
a_12f41e:
    lea rcx, [rip + d_183f1e]
a_12f425:
    movzx ecx, word ptr [rcx + rdx*2]
a_12f429:
    add eax, ecx
a_12f42b:
    cmp r14d, 2
a_12f42f:
    mov dword ptr [r12 + rdx*4 + 0x2c], eax
a_12f434:
    .byte 0x0f, 0x86
    .long a_12f392 - . - 4
a_12f43a:
    mov rdi, qword ptr [rsp + 0x88]
a_12f442:
    mov qword ptr [rsp + 0x50], r8
a_12f447:
    mov qword ptr [rsp + 0x38], r11
a_12f44c:
    mov edx, 0x13
a_12f451:
    xor esi, esi
a_12f453:
    xor r14d, r14d
a_12f456:
    call qword ptr [rip + d_18a650]
a_12f45c:
    mov r11, qword ptr [rsp + 0x38]
a_12f461:
    mov r8, qword ptr [rsp + 0x50]
a_12f466:
    .byte 0xeb
    .byte (a_12f4d5 - . - 1) & 0xff
a_12f468:
    mov r15, r8
a_12f46b:
    mov rbp, r11
a_12f46e:
    cmp rbp, qword ptr [rsp]
a_12f472:
    .byte 0x72
    .byte (a_12f498 - . - 1) & 0xff
a_12f474:
    mov eax, dword ptr [rsp + 0x1a0]
a_12f47b:
    mov dword ptr [r12], 0xe
a_12f483:
    and eax, 2
a_12f486:
    cmp eax, 1
a_12f489:
    sbb r10d, r10d
a_12f48c:
    and r10d, 0xfffffffb
a_12f490:
    inc r10d
a_12f493:
    .byte 0xe9
    .long a_130161 - . - 4
a_12f498:
    movzx eax, byte ptr [rbp]
a_12f49c:
    mov ecx, ebx
a_12f49e:
    inc rbp
a_12f4a1:
    add ebx, 8
a_12f4a4:
    shl rax, cl
a_12f4a7:
    or r13, rax
a_12f4aa:
    cmp ebx, 2
a_12f4ad:
    .byte 0x76
    .byte (a_12f46e - . - 1) & 0xff
a_12f4af:
    mov eax, r14d
a_12f4b2:
    lea rcx, [rip + d_184098]
a_12f4b9:
    movzx eax, byte ptr [rcx + rax]
a_12f4bd:
    mov edx, r13d
a_12f4c0:
    and edx, 7
a_12f4c3:
    shr r13, 3
a_12f4c7:
    sub ebx, 3
a_12f4ca:
    inc r14d
a_12f4cd:
    mov byte ptr [r12 + rax + 0x1ed4], dl
a_12f4d5:
    cmp dword ptr [r12 + 0x34], r14d
a_12f4da:
    .byte 0x77
    .byte (a_12f4aa - . - 1) & 0xff
a_12f4dc:
    mov dword ptr [r12 + 0x34], 0x13
a_12f4e5:
    .byte 0xe9
    .long a_12f7df - . - 4
a_12f4ea:
    mov r15, r8
a_12f4ed:
    mov rbp, r11
a_12f4f0:
    mov eax, 0x23
a_12f4f5:
    .byte 0xe9
    .long a_12f659 - . - 4
a_12f4fa:
    mov r15, r8
a_12f4fd:
    mov rbp, r11
a_12f500:
    cmp rbp, qword ptr [rsp]
a_12f504:
    .byte 0x72
    .byte (a_12f527 - . - 1) & 0xff
a_12f506:
    mov eax, dword ptr [rsp + 0x1a0]
a_12f50d:
    and eax, 2
a_12f510:
    cmp eax, 1
a_12f513:
    mov eax, 0x10
a_12f518:
    sbb r10d, r10d
a_12f51b:
    and r10d, 0xfffffffb
a_12f51f:
    inc r10d
a_12f522:
    .byte 0xe9
    .long a_12f7d6 - . - 4
a_12f527:
    movzx eax, byte ptr [rbp]
a_12f52b:
    mov ecx, ebx
a_12f52d:
    add ebx, 8
a_12f530:
    lea rdx, [rbp + 1]
a_12f534:
    mov rbp, rdx
a_12f537:
    shl rax, cl
a_12f53a:
    or r13, rax
a_12f53d:
    cmp ebx, 0xe
a_12f540:
    .byte 0x0f, 0x87
    .long a_12f60f - . - 4
a_12f546:
    mov rax, r13
a_12f549:
    and eax, 0x3ff
a_12f54e:
    movsx eax, word ptr [r12 + rax*2 + 0x1048]
a_12f557:
    test eax, eax
a_12f559:
    .byte 0x78
    .byte (a_12f56a - . - 1) & 0xff
a_12f55b:
    sar eax, 9
a_12f55e:
    dec eax
a_12f560:
    cmp ebx, eax
a_12f562:
    .byte 0x0f, 0x87
    .long a_12f60f - . - 4
a_12f568:
    .byte 0xeb
    .byte (a_12f500 - . - 1) & 0xff
a_12f56a:
    cmp ebx, 0xa
a_12f56d:
    .byte 0x76
    .byte (a_12f500 - . - 1) & 0xff
a_12f56f:
    mov edx, 0xa
a_12f574:
    mov ecx, edx
a_12f576:
    mov rsi, r13
a_12f579:
    shr rsi, cl
a_12f57c:
    not eax
a_12f57e:
    and esi, 1
a_12f581:
    cdqe
a_12f583:
    lea rax, [rsi + rax + 0xea0]
a_12f58b:
    inc edx
a_12f58d:
    movsx eax, word ptr [r12 + rax*2 + 8]
a_12f593:
    test eax, eax
a_12f595:
    .byte 0x79
    .byte (a_12f60f - . - 1) & 0xff
a_12f597:
    add ecx, 2
a_12f59a:
    cmp ebx, ecx
a_12f59c:
    .byte 0x73
    .byte (a_12f574 - . - 1) & 0xff
a_12f59e:
    .byte 0xe9
    .long a_12f500 - . - 4
a_12f5a3:
    mov edx, 0xa
a_12f5a8:
    mov ecx, edx
a_12f5aa:
    mov rdi, r13
a_12f5ad:
    shr rdi, cl
a_12f5b0:
    not eax
a_12f5b2:
    mov rcx, rdi
a_12f5b5:
    cdqe
a_12f5b7:
    and ecx, 1
a_12f5ba:
    inc edx
a_12f5bc:
    lea rax, [rcx + rax + 0xea0]
a_12f5c4:
    movsx eax, word ptr [r12 + rax*2 + 8]
a_12f5ca:
    test eax, eax
a_12f5cc:
    .byte 0x78
    .byte (a_12f5a8 - . - 1) & 0xff
a_12f5ce:
    mov ecx, edx
a_12f5d0:
    sub ebx, edx
a_12f5d2:
    shr r13, cl
a_12f5d5:
    cmp eax, 0xf
a_12f5d8:
    mov dword ptr [rsp + 0xc], eax
a_12f5dc:
    .byte 0x7f
    .byte (a_12f638 - . - 1) & 0xff
a_12f5de:
    mov dil, byte ptr [rsp + 0xc]
a_12f5e3:
    mov eax, r14d
a_12f5e6:
    inc r14d
a_12f5e9:
    mov byte ptr [r12 + rax + 0x1eeb], dil
a_12f5f1:
    mov edx, dword ptr [r12 + 0x2c]
a_12f5f6:
    mov eax, dword ptr [r12 + 0x30]
a_12f5fb:
    add eax, edx
a_12f5fd:
    cmp eax, r14d
a_12f600:
    .byte 0x0f, 0x86
    .long a_12f76b - . - 4
a_12f606:
    cmp ebx, 0xe
a_12f609:
    .byte 0x0f, 0x86
    .long a_12f736 - . - 4
a_12f60f:
    mov rax, r13
a_12f612:
    and eax, 0x3ff
a_12f617:
    movsx eax, word ptr [r12 + rax*2 + 0x1048]
a_12f620:
    test eax, eax
a_12f622:
    mov ecx, eax
a_12f624:
    .byte 0x0f, 0x88
    .long a_12f5a3 - . - 4
a_12f62a:
    sar eax, 9
a_12f62d:
    mov edx, eax
a_12f62f:
    mov eax, ecx
a_12f631:
    and eax, 0x1ff
a_12f636:
    .byte 0xeb
    .byte (a_12f5ce - . - 1) & 0xff
a_12f638:
    cmp dword ptr [rsp + 0xc], 0x10
a_12f63d:
    .byte 0x75
    .byte (a_12f662 - . - 1) & 0xff
a_12f63f:
    test r14d, r14d
a_12f642:
    .byte 0x75
    .byte (a_12f662 - . - 1) & 0xff
a_12f644:
    mov dword ptr [rsp + 0xc], 0x10
a_12f64c:
    .byte 0xeb
    .byte (a_12f654 - . - 1) & 0xff
a_12f64e:
    mov r15, r8
a_12f651:
    mov rbp, r11
a_12f654:
    mov eax, 0x11
a_12f659:
    or r10d, 0xffffffff
a_12f65d:
    .byte 0xe9
    .long a_12f7d6 - . - 4
a_12f662:
    sub eax, 0x10
a_12f665:
    lea rdx, [rip + d_188e74]
a_12f66c:
    movsx eax, byte ptr [rdx + rax]
a_12f670:
    mov dword ptr [rsp + 8], eax
a_12f674:
    cmp ebx, eax
a_12f676:
    .byte 0xeb
    .byte (a_12f6bb - . - 1) & 0xff
a_12f678:
    mov r15, r8
a_12f67b:
    mov rbp, r11
a_12f67e:
    cmp rbp, qword ptr [rsp]
a_12f682:
    .byte 0x72
    .byte (a_12f6a5 - . - 1) & 0xff
a_12f684:
    mov eax, dword ptr [rsp + 0x1a0]
a_12f68b:
    and eax, 2
a_12f68e:
    cmp eax, 1
a_12f691:
    mov eax, 0x12
a_12f696:
    sbb r10d, r10d
a_12f699:
    and r10d, 0xfffffffb
a_12f69d:
    inc r10d
a_12f6a0:
    .byte 0xe9
    .long a_12f7d6 - . - 4
a_12f6a5:
    movzx eax, byte ptr [rbp]
a_12f6a9:
    mov ecx, ebx
a_12f6ab:
    inc rbp
a_12f6ae:
    add ebx, 8
a_12f6b1:
    shl rax, cl
a_12f6b4:
    or r13, rax
a_12f6b7:
    cmp ebx, dword ptr [rsp + 8]
a_12f6bb:
    .byte 0x72
    .byte (a_12f67e - . - 1) & 0xff
a_12f6bd:
    mov cl, byte ptr [rsp + 8]
a_12f6c1:
    mov eax, 1
a_12f6c6:
    mov edi, dword ptr [rsp + 0xc]
a_12f6ca:
    xor esi, esi
a_12f6cc:
    sub ebx, dword ptr [rsp + 8]
a_12f6d0:
    shl eax, cl
a_12f6d2:
    dec eax
a_12f6d4:
    lea edx, [rdi - 0x10]
a_12f6d7:
    and eax, r13d
a_12f6da:
    shr r13, cl
a_12f6dd:
    lea rcx, [rip + d_188e83]
a_12f6e4:
    movsx edx, byte ptr [rcx + rdx]
a_12f6e8:
    add eax, edx
a_12f6ea:
    cmp edi, 0x10
a_12f6ed:
    mov dword ptr [rsp + 0x38], eax
a_12f6f1:
    mov rax, qword ptr [rip + d_18a650]
a_12f6f8:
    mov edx, dword ptr [rsp + 0x38]
a_12f6fc:
    .byte 0x75
    .byte (a_12f70b - . - 1) & 0xff
a_12f6fe:
    lea ecx, [r14 - 1]
a_12f702:
    movzx esi, byte ptr [r12 + rcx + 0x1eeb]
a_12f70b:
    mov ecx, r14d
a_12f70e:
    mov qword ptr [rsp + 0x58], r8
a_12f713:
    lea rdi, [r12 + rcx + 0x1eeb]
a_12f71b:
    mov qword ptr [rsp + 0x50], r11
a_12f720:
    call rax
a_12f722:
    add r14d, dword ptr [rsp + 0x38]
a_12f727:
    mov r11, qword ptr [rsp + 0x50]
a_12f72c:
    mov r8, qword ptr [rsp + 0x58]
a_12f731:
    .byte 0xe9
    .long a_12f5f1 - . - 4
a_12f736:
    mov rax, qword ptr [rsp]
a_12f73a:
    sub rax, rbp
a_12f73d:
    dec rax
a_12f740:
    .byte 0x0f, 0x8e
    .long a_12f546 - . - 4
a_12f746:
    movzx eax, byte ptr [rbp + 1]
a_12f74a:
    lea ecx, [rbx + 8]
a_12f74d:
    movzx edx, byte ptr [rbp]
a_12f751:
    add rbp, 2
a_12f755:
    shl rax, cl
a_12f758:
    mov ecx, ebx
a_12f75a:
    shl rdx, cl
a_12f75d:
    add ebx, 0x10
a_12f760:
    or rax, rdx
a_12f763:
    or r13, rax
a_12f766:
    .byte 0xe9
    .long a_12f60f - . - 4
a_12f76b:
    .byte 0x74
    .byte (a_12f77f - . - 1) & 0xff
a_12f76d:
    .byte 0xeb
    .byte (a_12f775 - . - 1) & 0xff
a_12f76f:
    mov r15, r8
a_12f772:
    mov rbp, r11
a_12f775:
    mov eax, 0x15
a_12f77a:
    .byte 0xe9
    .long a_12f659 - . - 4
a_12f77f:
    lea rcx, [r12 + 0x1eeb]
a_12f787:
    mov rdi, qword ptr [rsp + 0x80]
a_12f78f:
    mov qword ptr [rsp + 0x58], r8
a_12f794:
    mov qword ptr [rsp + 0x50], r11
a_12f799:
    mov rsi, rcx
a_12f79c:
    mov qword ptr [rsp + 0x38], rcx
a_12f7a1:
    call qword ptr [rip + d_18a658]
a_12f7a7:
    mov eax, dword ptr [r12 + 0x2c]
a_12f7ac:
    mov rcx, qword ptr [rsp + 0x38]
a_12f7b1:
    mov edx, dword ptr [r12 + 0x30]
a_12f7b6:
    mov rdi, qword ptr [rsp + 0x48]
a_12f7bb:
    lea rsi, [rcx + rax]
a_12f7bf:
    call qword ptr [rip + d_18a658]
a_12f7c5:
    mov r8, qword ptr [rsp + 0x58]
a_12f7ca:
    mov r11, qword ptr [rsp + 0x50]
a_12f7cf:
    dec dword ptr [r12 + 0x18]
a_12f7d4:
    .byte 0xeb
    .byte (a_12f7df - . - 1) & 0xff
a_12f7d6:
    mov dword ptr [r12], eax
a_12f7da:
    .byte 0xe9
    .long a_130161 - . - 4
a_12f7df:
    mov eax, dword ptr [r12 + 0x18]
a_12f7e4:
    test eax, eax
a_12f7e6:
    .byte 0x0f, 0x88
    .long a_12fa31 - . - 4
a_12f7ec:
    mov rdx, rax
a_12f7ef:
    mov qword ptr [rsp + 0x58], r8
a_12f7f4:
    shl rdx, 0xb
a_12f7f8:
    mov qword ptr [rsp + 0x50], r11
a_12f7fd:
    lea rdi, [r12 + rdx + 0x48]
a_12f802:
    xor esi, esi
a_12f804:
    mov qword ptr [rsp + 0x38], rdi
a_12f809:
    mov rdi, qword ptr [rsp + rax*8 + 0xa8]
a_12f811:
    mov rax, qword ptr [rsp + rax*8 + 0xc0]
a_12f819:
    mov edx, 0x40
a_12f81e:
    mov qword ptr [rsp + 0x90], rdi
a_12f826:
    lea rdi, [rsp + 0xdc]
a_12f82e:
    mov qword ptr [rsp + 0x60], rax
a_12f833:
    call qword ptr [rip + d_18a650]
a_12f839:
    mov rdi, qword ptr [rsp + 0x38]
a_12f83e:
    mov edx, 0x800
a_12f843:
    xor esi, esi
a_12f845:
    call qword ptr [rip + d_18a650]
a_12f84b:
    mov edx, dword ptr [r12 + 0x18]
a_12f850:
    mov rax, qword ptr [rip + d_18a650]
a_12f857:
    mov r11, qword ptr [rsp + 0x50]
a_12f85c:
    mov r8, qword ptr [rsp + 0x58]
a_12f861:
    test edx, edx
a_12f863:
    .byte 0x75
    .byte (a_12f873 - . - 1) & 0xff
a_12f865:
    mov rdi, qword ptr [rsp + 0x68]
a_12f86a:
    mov edx, 0x480
a_12f86f:
    xor esi, esi
a_12f871:
    .byte 0xeb
    .byte (a_12f89b - . - 1) & 0xff
a_12f873:
    dec edx
a_12f875:
    mov qword ptr [rsp + 0x58], r8
a_12f87a:
    mov qword ptr [rsp + 0x50], r11
a_12f87f:
    .byte 0x75
    .byte (a_12f88f - . - 1) & 0xff
a_12f881:
    mov rdi, qword ptr [rsp + 0x70]
a_12f886:
    mov edx, 0x80
a_12f88b:
    xor esi, esi
a_12f88d:
    .byte 0xeb
    .byte (a_12f89b - . - 1) & 0xff
a_12f88f:
    mov rdi, qword ptr [rsp + 0x78]
a_12f894:
    mov edx, 0x4c
a_12f899:
    xor esi, esi
a_12f89b:
    call rax
a_12f89d:
    mov eax, dword ptr [r12 + 0x18]
a_12f8a2:
    mov r11, qword ptr [rsp + 0x50]
a_12f8a7:
    mov r8, qword ptr [rsp + 0x58]
a_12f8ac:
    mov dword ptr [rsp + 0x50], eax
a_12f8b0:
    mov eax, dword ptr [r12 + rax*4 + 0x2c]
a_12f8b5:
    mov dword ptr [rsp + 0x58], eax
a_12f8b9:
    xor eax, eax
a_12f8bb:
    cmp dword ptr [rsp + 0x58], eax
a_12f8bf:
    .byte 0x76
    .byte (a_12f8d6 - . - 1) & 0xff
a_12f8c1:
    mov rdi, qword ptr [rsp + 0x60]
a_12f8c6:
    movzx edx, byte ptr [rdi + rax]
a_12f8ca:
    inc rax
a_12f8cd:
    inc dword ptr [rsp + rdx*4 + 0xdc]
a_12f8d4:
    .byte 0xeb
    .byte (a_12f8bb - . - 1) & 0xff
a_12f8d6:
    mov qword ptr [rsp + 0x11c], 0
a_12f8e2:
    xor eax, eax
a_12f8e4:
    xor edx, edx
a_12f8e6:
    xor esi, esi
a_12f8e8:
    lea r10, [rsp + 0xe0]
a_12f8f0:
    lea rdi, [rsp + 0x124]
a_12f8f8:
    mov ecx, dword ptr [r10 + rax]
a_12f8fc:
    add esi, ecx
a_12f8fe:
    add ecx, edx
a_12f900:
    lea edx, [rcx + rcx]
a_12f903:
    mov dword ptr [rdi + rax], edx
a_12f906:
    add rax, 4
a_12f90a:
    cmp rax, 0x3c
a_12f90e:
    .byte 0x75
    .byte (a_12f8f8 - . - 1) & 0xff
a_12f910:
    cmp edx, 0x10000
a_12f916:
    .byte 0x74
    .byte (a_12f921 - . - 1) & 0xff
a_12f918:
    cmp esi, 1
a_12f91b:
    .byte 0x0f, 0x87
    .long a_12f4f0 - . - 4
a_12f921:
    xor edi, edi
a_12f923:
    or edx, 0xffffffff
a_12f926:
    cmp dword ptr [rsp + 0x58], edi
a_12f92a:
    .byte 0x0f, 0x86
    .long a_12fa18 - . - 4
a_12f930:
    mov rax, qword ptr [rsp + 0x60]
a_12f935:
    movzx esi, byte ptr [rax + rdi]
a_12f939:
    test esi, esi
a_12f93b:
    mov ecx, esi
a_12f93d:
    .byte 0x0f, 0x84
    .long a_12fa10 - . - 4
a_12f943:
    mov eax, esi
a_12f945:
    mov dword ptr [rsp + 0x9c], esi
a_12f94c:
    mov r10d, dword ptr [rsp + rax*4 + 0x11c]
a_12f954:
    lea r9d, [r10 + 1]
a_12f958:
    mov dword ptr [rsp + rax*4 + 0x11c], r9d
a_12f960:
    xor eax, eax
a_12f962:
    mov r9d, r10d
a_12f965:
    add eax, eax
a_12f967:
    and r9d, 1
a_12f96b:
    shr r10d, 1
a_12f96e:
    or eax, r9d
a_12f971:
    dec dword ptr [rsp + 0x9c]
a_12f978:
    .byte 0x75
    .byte (a_12f962 - . - 1) & 0xff
a_12f97a:
    cmp esi, 0xa
a_12f97d:
    .byte 0x77
    .byte (a_12f9aa - . - 1) & 0xff
a_12f97f:
    mov esi, ecx
a_12f981:
    mov r9d, 1
a_12f987:
    shl esi, 9
a_12f98a:
    shl r9d, cl
a_12f98d:
    or esi, edi
a_12f98f:
    mov ecx, r9d
a_12f992:
    cmp eax, 0x3ff
a_12f997:
    .byte 0x77
    .byte (a_12fa10 - . - 1) & 0xff
a_12f999:
    mov r9, qword ptr [rsp + 0x38]
a_12f99e:
    mov r10d, eax
a_12f9a1:
    add eax, ecx
a_12f9a3:
    mov word ptr [r9 + r10*2], si
a_12f9a8:
    .byte 0xeb
    .byte (a_12f992 - . - 1) & 0xff
a_12f9aa:
    mov r10d, eax
a_12f9ad:
    and r10d, 0x3ff
a_12f9b4:
    add r10, r10
a_12f9b7:
    add r10, qword ptr [rsp + 0x38]
a_12f9bc:
    movsx ecx, word ptr [r10]
a_12f9c0:
    test ecx, ecx
a_12f9c2:
    .byte 0x75
    .byte (a_12f9cd - . - 1) & 0xff
a_12f9c4:
    mov word ptr [r10], dx
a_12f9c8:
    mov ecx, edx
a_12f9ca:
    sub edx, 2
a_12f9cd:
    shr eax, 9
a_12f9d0:
    shr eax, 1
a_12f9d2:
    mov r10d, eax
a_12f9d5:
    and r10d, 1
a_12f9d9:
    sub r10d, ecx
a_12f9dc:
    mov rcx, qword ptr [rsp + 0x90]
a_12f9e4:
    movsxd r10, r10d
a_12f9e7:
    add r10, r10
a_12f9ea:
    cmp esi, 0xb
a_12f9ed:
    lea r10, [rcx + r10 - 2]
a_12f9f2:
    .byte 0x74
    .byte (a_12fa0c - . - 1) & 0xff
a_12f9f4:
    cmp word ptr [r10], 0
a_12f9f9:
    movsx ecx, word ptr [r10]
a_12f9fd:
    .byte 0x75
    .byte (a_12fa08 - . - 1) & 0xff
a_12f9ff:
    mov word ptr [r10], dx
a_12fa03:
    mov ecx, edx
a_12fa05:
    sub edx, 2
a_12fa08:
    dec esi
a_12fa0a:
    .byte 0xeb
    .byte (a_12f9d0 - . - 1) & 0xff
a_12fa0c:
    mov word ptr [r10], di
a_12fa10:
    inc rdi
a_12fa13:
    .byte 0xe9
    .long a_12f926 - . - 4
a_12fa18:
    cmp dword ptr [rsp + 0x50], 2
a_12fa1d:
    .byte 0x0f, 0x85
    .long a_12f7cf - . - 4
a_12fa23:
    xor r14d, r14d
a_12fa26:
    .byte 0xe9
    .long a_12f5f1 - . - 4
a_12fa2b:
    mov byte ptr [r15], r14b
a_12fa2e:
    inc r15
a_12fa31:
    mov rax, qword ptr [rsp]
a_12fa35:
    sub rax, rbp
a_12fa38:
    cmp rax, 3
a_12fa3c:
    .byte 0x7e
    .byte (a_12fa54 - . - 1) & 0xff
a_12fa3e:
    mov rax, qword ptr [rsp + 0x10]
a_12fa43:
    sub rax, r15
a_12fa46:
    dec rax
a_12fa49:
    .byte 0x0f, 0x8f
    .long a_12fbb4 - . - 4
a_12fa4f:
    .byte 0xe9
    .long a_12fb0e - . - 4
a_12fa54:
    cmp ebx, 0xe
a_12fa57:
    .byte 0x0f, 0x87
    .long a_12fb33 - . - 4
a_12fa5d:
    dec rax
a_12fa60:
    .byte 0x0f, 0x8f
    .long a_12fb13 - . - 4
a_12fa66:
    mov rax, r13
a_12fa69:
    and eax, 0x3ff
a_12fa6e:
    movsx eax, word ptr [r12 + rax*2 + 0x48]
a_12fa74:
    test eax, eax
a_12fa76:
    .byte 0x78
    .byte (a_12fa87 - . - 1) & 0xff
a_12fa78:
    sar eax, 9
a_12fa7b:
    dec eax
a_12fa7d:
    cmp ebx, eax
a_12fa7f:
    .byte 0x0f, 0x87
    .long a_12fb33 - . - 4
a_12fa85:
    .byte 0xeb
    .byte (a_12fac3 - . - 1) & 0xff
a_12fa87:
    cmp ebx, 0xa
a_12fa8a:
    .byte 0x76
    .byte (a_12fac3 - . - 1) & 0xff
a_12fa8c:
    mov edx, 0xa
a_12fa91:
    mov ecx, edx
a_12fa93:
    mov rsi, r13
a_12fa96:
    shr rsi, cl
a_12fa99:
    not eax
a_12fa9b:
    and esi, 1
a_12fa9e:
    cdqe
a_12faa0:
    lea rax, [rsi + rax + 0xc20]
a_12faa8:
    inc edx
a_12faaa:
    movsx eax, word ptr [r12 + rax*2 + 8]
a_12fab0:
    test eax, eax
a_12fab2:
    .byte 0x79
    .byte (a_12fb33 - . - 1) & 0xff
a_12fab4:
    add ecx, 2
a_12fab7:
    cmp ebx, ecx
a_12fab9:
    .byte 0x73
    .byte (a_12fa91 - . - 1) & 0xff
a_12fabb:
    .byte 0xeb
    .byte (a_12fac3 - . - 1) & 0xff
a_12fabd:
    mov r15, r8
a_12fac0:
    mov rbp, r11
a_12fac3:
    cmp rbp, qword ptr [rsp]
a_12fac7:
    .byte 0x72
    .byte (a_12faed - . - 1) & 0xff
a_12fac9:
    mov eax, dword ptr [rsp + 0x1a0]
a_12fad0:
    mov dword ptr [r12], 0x17
a_12fad8:
    and eax, 2
a_12fadb:
    cmp eax, 1
a_12fade:
    sbb r10d, r10d
a_12fae1:
    and r10d, 0xfffffffb
a_12fae5:
    inc r10d
a_12fae8:
    .byte 0xe9
    .long a_130161 - . - 4
a_12faed:
    movzx eax, byte ptr [rbp]
a_12faf1:
    mov ecx, ebx
a_12faf3:
    add ebx, 8
a_12faf6:
    lea rdx, [rbp + 1]
a_12fafa:
    mov rbp, rdx
a_12fafd:
    shl rax, cl
a_12fb00:
    or r13, rax
a_12fb03:
    cmp ebx, 0xe
a_12fb06:
    .byte 0x0f, 0x86
    .long a_12fa66 - . - 4
a_12fb0c:
    .byte 0xeb
    .byte (a_12fb33 - . - 1) & 0xff
a_12fb0e:
    cmp ebx, 0xe
a_12fb11:
    .byte 0x77
    .byte (a_12fb33 - . - 1) & 0xff
a_12fb13:
    movzx eax, byte ptr [rbp + 1]
a_12fb17:
    lea ecx, [rbx + 8]
a_12fb1a:
    movzx edx, byte ptr [rbp]
a_12fb1e:
    add rbp, 2
a_12fb22:
    shl rax, cl
a_12fb25:
    mov ecx, ebx
a_12fb27:
    shl rdx, cl
a_12fb2a:
    add ebx, 0x10
a_12fb2d:
    or rax, rdx
a_12fb30:
    or r13, rax
a_12fb33:
    mov rax, r13
a_12fb36:
    and eax, 0x3ff
a_12fb3b:
    movsx r14d, word ptr [r12 + rax*2 + 0x48]
a_12fb41:
    test r14d, r14d
a_12fb44:
    .byte 0x78
    .byte (a_12fb55 - . - 1) & 0xff
a_12fb46:
    mov eax, r14d
a_12fb49:
    and r14d, 0x1ff
a_12fb50:
    sar eax, 9
a_12fb53:
    .byte 0xeb
    .byte (a_12fb80 - . - 1) & 0xff
a_12fb55:
    mov eax, 0xa
a_12fb5a:
    mov ecx, eax
a_12fb5c:
    mov rdx, r13
a_12fb5f:
    shr rdx, cl
a_12fb62:
    not r14d
a_12fb65:
    and edx, 1
a_12fb68:
    movsxd r14, r14d
a_12fb6b:
    lea rdx, [rdx + r14 + 0xc20]
a_12fb73:
    inc eax
a_12fb75:
    movsx r14d, word ptr [r12 + rdx*2 + 8]
a_12fb7b:
    test r14d, r14d
a_12fb7e:
    .byte 0x78
    .byte (a_12fb5a - . - 1) & 0xff
a_12fb80:
    mov ecx, eax
a_12fb82:
    sub ebx, eax
a_12fb84:
    shr r13, cl
a_12fb87:
    cmp r14d, 0xff
a_12fb8e:
    .byte 0x0f, 0x8f
    .long a_12fc89 - . - 4
a_12fb94:
    .byte 0xeb
    .byte (a_12fb9c - . - 1) & 0xff
a_12fb96:
    mov r15, r8
a_12fb99:
    mov rbp, r11
a_12fb9c:
    cmp r15, qword ptr [rsp + 0x10]
a_12fba1:
    .byte 0x0f, 0x82
    .long a_12fa2b - . - 4
a_12fba7:
    mov dword ptr [r12], 0x18
a_12fbaf:
    .byte 0xe9
    .long a_12f242 - . - 4
a_12fbb4:
    cmp ebx, 0x1d
a_12fbb7:
    .byte 0x77
    .byte (a_12fbcb - . - 1) & 0xff
a_12fbb9:
    mov eax, dword ptr [rbp]
a_12fbbc:
    mov ecx, ebx
a_12fbbe:
    add rbp, 4
a_12fbc2:
    add ebx, 0x20
a_12fbc5:
    shl rax, cl
a_12fbc8:
    or r13, rax
a_12fbcb:
    mov rax, r13
a_12fbce:
    and eax, 0x3ff
a_12fbd3:
    movsx edx, word ptr [r12 + rax*2 + 0x48]
a_12fbd9:
    test edx, edx
a_12fbdb:
    .byte 0x78
    .byte (a_12fbe4 - . - 1) & 0xff
a_12fbdd:
    mov eax, edx
a_12fbdf:
    sar eax, 9
a_12fbe2:
    .byte 0xeb
    .byte (a_12fc10 - . - 1) & 0xff
a_12fbe4:
    mov eax, 0xa
a_12fbe9:
    mov ecx, eax
a_12fbeb:
    mov rdi, r13
a_12fbee:
    shr rdi, cl
a_12fbf1:
    not edx
a_12fbf3:
    mov rcx, rdi
a_12fbf6:
    movsxd rdx, edx
a_12fbf9:
    and ecx, 1
a_12fbfc:
    inc eax
a_12fbfe:
    lea rdx, [rcx + rdx + 0xc20]
a_12fc06:
    movsx edx, word ptr [r12 + rdx*2 + 8]
a_12fc0c:
    test edx, edx
a_12fc0e:
    .byte 0x78
    .byte (a_12fbe9 - . - 1) & 0xff
a_12fc10:
    mov ecx, eax
a_12fc12:
    sub ebx, eax
a_12fc14:
    shr r13, cl
a_12fc17:
    bt edx, 8
a_12fc1b:
    mov r14d, edx
a_12fc1e:
    .byte 0x72
    .byte (a_12fc89 - . - 1) & 0xff
a_12fc20:
    mov rax, r13
a_12fc23:
    and eax, 0x3ff
a_12fc28:
    movsx eax, word ptr [r12 + rax*2 + 0x48]
a_12fc2e:
    test eax, eax
a_12fc30:
    .byte 0x78
    .byte (a_12fc39 - . - 1) & 0xff
a_12fc32:
    mov esi, eax
a_12fc34:
    sar esi, 9
a_12fc37:
    .byte 0xeb
    .byte (a_12fc64 - . - 1) & 0xff
a_12fc39:
    mov esi, 0xa
a_12fc3e:
    mov ecx, esi
a_12fc40:
    mov rdi, r13
a_12fc43:
    shr rdi, cl
a_12fc46:
    not eax
a_12fc48:
    mov rcx, rdi
a_12fc4b:
    cdqe
a_12fc4d:
    and ecx, 1
a_12fc50:
    inc esi
a_12fc52:
    lea rax, [rcx + rax + 0xc20]
a_12fc5a:
    movsx eax, word ptr [r12 + rax*2 + 8]
a_12fc60:
    test eax, eax
a_12fc62:
    .byte 0x78
    .byte (a_12fc3e - . - 1) & 0xff
a_12fc64:
    mov ecx, esi
a_12fc66:
    sub ebx, esi
a_12fc68:
    shr r13, cl
a_12fc6b:
    bt eax, 8
a_12fc6f:
    mov byte ptr [r15], dl
a_12fc72:
    .byte 0x73
    .byte (a_12fc7c - . - 1) & 0xff
a_12fc74:
    inc r15
a_12fc77:
    mov r14d, eax
a_12fc7a:
    .byte 0xeb
    .byte (a_12fc89 - . - 1) & 0xff
a_12fc7c:
    mov byte ptr [r15 + 1], al
a_12fc80:
    add r15, 2
a_12fc84:
    .byte 0xe9
    .long a_12fa31 - . - 4
a_12fc89:
    and r14d, 0x1ff
a_12fc90:
    cmp r14d, 0x100
a_12fc97:
    .byte 0x0f, 0x84
    .long a_130004 - . - 4
a_12fc9d:
    lea eax, [r14 - 0x101]
a_12fca4:
    lea rdx, [rip + d_183f88]
a_12fcab:
    movzx edi, byte ptr [rdx + rax]
a_12fcaf:
    lea rdx, [rip + d_183fa8]
a_12fcb6:
    movzx r14d, word ptr [rdx + rax*2]
a_12fcbb:
    test edi, edi
a_12fcbd:
    mov dword ptr [rsp + 8], edi
a_12fcc1:
    .byte 0x74
    .byte (a_12fd29 - . - 1) & 0xff
a_12fcc3:
    cmp ebx, edi
a_12fcc5:
    .byte 0xeb
    .byte (a_12fd0d - . - 1) & 0xff
a_12fcc7:
    mov r15, r8
a_12fcca:
    mov rbp, r11
a_12fccd:
    cmp rbp, qword ptr [rsp]
a_12fcd1:
    .byte 0x72
    .byte (a_12fcf7 - . - 1) & 0xff
a_12fcd3:
    mov eax, dword ptr [rsp + 0x1a0]
a_12fcda:
    mov dword ptr [r12], 0x19
a_12fce2:
    and eax, 2
a_12fce5:
    cmp eax, 1
a_12fce8:
    sbb r10d, r10d
a_12fceb:
    and r10d, 0xfffffffb
a_12fcef:
    inc r10d
a_12fcf2:
    .byte 0xe9
    .long a_130161 - . - 4
a_12fcf7:
    movzx eax, byte ptr [rbp]
a_12fcfb:
    mov ecx, ebx
a_12fcfd:
    inc rbp
a_12fd00:
    add ebx, 8
a_12fd03:
    shl rax, cl
a_12fd06:
    or r13, rax
a_12fd09:
    cmp ebx, dword ptr [rsp + 8]
a_12fd0d:
    .byte 0x72
    .byte (a_12fccd - . - 1) & 0xff
a_12fd0f:
    mov cl, byte ptr [rsp + 8]
a_12fd13:
    mov eax, 1
a_12fd18:
    sub ebx, dword ptr [rsp + 8]
a_12fd1c:
    shl eax, cl
a_12fd1e:
    dec eax
a_12fd20:
    and eax, r13d
a_12fd23:
    shr r13, cl
a_12fd26:
    add r14d, eax
a_12fd29:
    cmp ebx, 0xe
a_12fd2c:
    .byte 0x0f, 0x87
    .long a_12fe0d - . - 4
a_12fd32:
    mov rax, qword ptr [rsp]
a_12fd36:
    sub rax, rbp
a_12fd39:
    dec rax
a_12fd3c:
    .byte 0x0f, 0x8f
    .long a_12fded - . - 4
a_12fd42:
    mov rax, r13
a_12fd45:
    and eax, 0x3ff
a_12fd4a:
    movsx eax, word ptr [r12 + rax*2 + 0x848]
a_12fd53:
    test eax, eax
a_12fd55:
    .byte 0x78
    .byte (a_12fd66 - . - 1) & 0xff
a_12fd57:
    sar eax, 9
a_12fd5a:
    dec eax
a_12fd5c:
    cmp ebx, eax
a_12fd5e:
    .byte 0x0f, 0x87
    .long a_12fe0d - . - 4
a_12fd64:
    .byte 0xeb
    .byte (a_12fda2 - . - 1) & 0xff
a_12fd66:
    cmp ebx, 0xa
a_12fd69:
    .byte 0x76
    .byte (a_12fda2 - . - 1) & 0xff
a_12fd6b:
    mov edx, 0xa
a_12fd70:
    mov ecx, edx
a_12fd72:
    mov rsi, r13
a_12fd75:
    shr rsi, cl
a_12fd78:
    not eax
a_12fd7a:
    and esi, 1
a_12fd7d:
    cdqe
a_12fd7f:
    lea rax, [rsi + rax + 0xe60]
a_12fd87:
    inc edx
a_12fd89:
    movsx eax, word ptr [r12 + rax*2 + 8]
a_12fd8f:
    test eax, eax
a_12fd91:
    .byte 0x79
    .byte (a_12fe0d - . - 1) & 0xff
a_12fd93:
    add ecx, 2
a_12fd96:
    cmp ebx, ecx
a_12fd98:
    .byte 0x73
    .byte (a_12fd70 - . - 1) & 0xff
a_12fd9a:
    .byte 0xeb
    .byte (a_12fda2 - . - 1) & 0xff
a_12fd9c:
    mov r15, r8
a_12fd9f:
    mov rbp, r11
a_12fda2:
    cmp rbp, qword ptr [rsp]
a_12fda6:
    .byte 0x72
    .byte (a_12fdcc - . - 1) & 0xff
a_12fda8:
    mov eax, dword ptr [rsp + 0x1a0]
a_12fdaf:
    mov dword ptr [r12], 0x1a
a_12fdb7:
    and eax, 2
a_12fdba:
    cmp eax, 1
a_12fdbd:
    sbb r10d, r10d
a_12fdc0:
    and r10d, 0xfffffffb
a_12fdc4:
    inc r10d
a_12fdc7:
    .byte 0xe9
    .long a_130161 - . - 4
a_12fdcc:
    movzx eax, byte ptr [rbp]
a_12fdd0:
    mov ecx, ebx
a_12fdd2:
    add ebx, 8
a_12fdd5:
    lea rdx, [rbp + 1]
a_12fdd9:
    mov rbp, rdx
a_12fddc:
    shl rax, cl
a_12fddf:
    or r13, rax
a_12fde2:
    cmp ebx, 0xe
a_12fde5:
    .byte 0x0f, 0x86
    .long a_12fd42 - . - 4
a_12fdeb:
    .byte 0xeb
    .byte (a_12fe0d - . - 1) & 0xff
a_12fded:
    movzx eax, byte ptr [rbp + 1]
a_12fdf1:
    lea ecx, [rbx + 8]
a_12fdf4:
    movzx edx, byte ptr [rbp]
a_12fdf8:
    add rbp, 2
a_12fdfc:
    shl rax, cl
a_12fdff:
    mov ecx, ebx
a_12fe01:
    shl rdx, cl
a_12fe04:
    add ebx, 0x10
a_12fe07:
    or rax, rdx
a_12fe0a:
    or r13, rax
a_12fe0d:
    mov rax, r13
a_12fe10:
    and eax, 0x3ff
a_12fe15:
    movsx eax, word ptr [r12 + rax*2 + 0x848]
a_12fe1e:
    test eax, eax
a_12fe20:
    mov ecx, eax
a_12fe22:
    .byte 0x78
    .byte (a_12fe32 - . - 1) & 0xff
a_12fe24:
    sar eax, 9
a_12fe27:
    mov edx, eax
a_12fe29:
    mov eax, ecx
a_12fe2b:
    and eax, 0x1ff
a_12fe30:
    .byte 0xeb
    .byte (a_12fe5d - . - 1) & 0xff
a_12fe32:
    mov edx, 0xa
a_12fe37:
    mov ecx, edx
a_12fe39:
    mov rdi, r13
a_12fe3c:
    shr rdi, cl
a_12fe3f:
    not eax
a_12fe41:
    mov rcx, rdi
a_12fe44:
    cdqe
a_12fe46:
    and ecx, 1
a_12fe49:
    inc edx
a_12fe4b:
    lea rax, [rcx + rax + 0xe60]
a_12fe53:
    movsx eax, word ptr [r12 + rax*2 + 8]
a_12fe59:
    test eax, eax
a_12fe5b:
    .byte 0x78
    .byte (a_12fe37 - . - 1) & 0xff
a_12fe5d:
    mov ecx, edx
a_12fe5f:
    sub ebx, edx
a_12fe61:
    lea rdx, [rip + d_183f28]
a_12fe68:
    shr r13, cl
a_12fe6b:
    movzx edi, byte ptr [rdx + rax]
a_12fe6f:
    lea rdx, [rip + d_183f48]
a_12fe76:
    movzx eax, word ptr [rdx + rax*2]
a_12fe7a:
    test edi, edi
a_12fe7c:
    mov dword ptr [rsp + 8], edi
a_12fe80:
    mov dword ptr [rsp + 0xc], eax
a_12fe84:
    .byte 0x74
    .byte (a_12feed - . - 1) & 0xff
a_12fe86:
    cmp ebx, edi
a_12fe88:
    .byte 0xeb
    .byte (a_12fed0 - . - 1) & 0xff
a_12fe8a:
    mov r15, r8
a_12fe8d:
    mov rbp, r11
a_12fe90:
    cmp rbp, qword ptr [rsp]
a_12fe94:
    .byte 0x72
    .byte (a_12feba - . - 1) & 0xff
a_12fe96:
    mov eax, dword ptr [rsp + 0x1a0]
a_12fe9d:
    mov dword ptr [r12], 0x1b
a_12fea5:
    and eax, 2
a_12fea8:
    cmp eax, 1
a_12feab:
    sbb r10d, r10d
a_12feae:
    and r10d, 0xfffffffb
a_12feb2:
    inc r10d
a_12feb5:
    .byte 0xe9
    .long a_130161 - . - 4
a_12feba:
    movzx eax, byte ptr [rbp]
a_12febe:
    mov ecx, ebx
a_12fec0:
    inc rbp
a_12fec3:
    add ebx, 8
a_12fec6:
    shl rax, cl
a_12fec9:
    or r13, rax
a_12fecc:
    cmp ebx, dword ptr [rsp + 8]
a_12fed0:
    .byte 0x72
    .byte (a_12fe90 - . - 1) & 0xff
a_12fed2:
    mov cl, byte ptr [rsp + 8]
a_12fed6:
    mov eax, 1
a_12fedb:
    sub ebx, dword ptr [rsp + 8]
a_12fedf:
    shl eax, cl
a_12fee1:
    dec eax
a_12fee3:
    and eax, r13d
a_12fee6:
    add dword ptr [rsp + 0xc], eax
a_12feea:
    shr r13, cl
a_12feed:
    mov rax, r15
a_12fef0:
    sub rax, qword ptr [rsp + 0x28]
a_12fef5:
    cmp dword ptr [rsp + 0xc], 0
a_12fefa:
    mov qword ptr [rsp + 0x18], rax
a_12feff:
    .byte 0x74
    .byte (a_12ff0c - . - 1) & 0xff
a_12ff01:
    mov eax, dword ptr [rsp + 0xc]
a_12ff05:
    cmp rax, qword ptr [rsp + 0x18]
a_12ff0a:
    .byte 0x76
    .byte (a_12ff2b - . - 1) & 0xff
a_12ff0c:
    cmp dword ptr [rsp + 0x98], 0
a_12ff14:
    .byte 0x74
    .byte (a_12ff2b - . - 1) & 0xff
a_12ff16:
    .byte 0xeb
    .byte (a_12ff1e - . - 1) & 0xff
a_12ff18:
    mov r15, r8
a_12ff1b:
    mov rbp, r11
a_12ff1e:
    mov dword ptr [r12], 0x25
a_12ff26:
    .byte 0xe9
    .long a_13015d - . - 4
a_12ff2b:
    mov edx, dword ptr [rsp + 0xc]
a_12ff2f:
    mov ecx, r14d
a_12ff32:
    mov rax, qword ptr [rsp + 0x18]
a_12ff37:
    sub rax, rdx
a_12ff3a:
    and rax, qword ptr [rsp + 0x20]
a_12ff3f:
    add rax, qword ptr [rsp + 0x28]
a_12ff44:
    cmp r15, rax
a_12ff47:
    mov rdx, rax
a_12ff4a:
    cmovae rdx, r15
a_12ff4e:
    add rdx, rcx
a_12ff51:
    cmp qword ptr [rsp + 0x10], rdx
a_12ff56:
    .byte 0x72
    .byte (a_12ffa1 - . - 1) & 0xff
a_12ff58:
    .byte 0xeb
    .byte (a_12ffb6 - . - 1) & 0xff
a_12ff5a:
    mov r15, r8
a_12ff5d:
    mov rbp, r11
a_12ff60:
    cmp r15, qword ptr [rsp + 0x10]
a_12ff65:
    .byte 0x72
    .byte (a_12ff74 - . - 1) & 0xff
a_12ff67:
    mov dword ptr [r12], 0x35
a_12ff6f:
    .byte 0xe9
    .long a_12f242 - . - 4
a_12ff74:
    mov rax, qword ptr [rsp + 0x18]
a_12ff79:
    inc r15
a_12ff7c:
    mov edx, dword ptr [rsp + 0xc]
a_12ff80:
    mov rsi, qword ptr [rsp + 0x28]
a_12ff85:
    sub rax, rdx
a_12ff88:
    and rax, qword ptr [rsp + 0x20]
a_12ff8d:
    mov al, byte ptr [rsi + rax]
a_12ff90:
    mov byte ptr [r15 - 1], al
a_12ff94:
    mov rax, qword ptr [rsp + 0x18]
a_12ff99:
    inc rax
a_12ff9c:
    mov qword ptr [rsp + 0x18], rax
a_12ffa1:
    mov eax, r14d
a_12ffa4:
    or r14d, 0xffffffff
a_12ffa8:
    test eax, eax
a_12ffaa:
    .byte 0x0f, 0x84
    .long a_12fa31 - . - 4
a_12ffb0:
    lea r14d, [rax - 1]
a_12ffb4:
    .byte 0xeb
    .byte (a_12ff60 - . - 1) & 0xff
a_12ffb6:
    cmp r14d, 2
a_12ffba:
    .byte 0x76
    .byte (a_12ffde - . - 1) & 0xff
a_12ffbc:
    mov dl, byte ptr [rax]
a_12ffbe:
    add r15, 3
a_12ffc2:
    add rax, 3
a_12ffc6:
    sub r14d, 3
a_12ffca:
    mov byte ptr [r15 - 3], dl
a_12ffce:
    mov dl, byte ptr [rax - 2]
a_12ffd1:
    mov byte ptr [r15 - 2], dl
a_12ffd5:
    mov dl, byte ptr [rax - 1]
a_12ffd8:
    mov byte ptr [r15 - 1], dl
a_12ffdc:
    .byte 0xeb
    .byte (a_12ffb6 - . - 1) & 0xff
a_12ffde:
    test r14d, r14d
a_12ffe1:
    .byte 0x0f, 0x84
    .long a_12fa31 - . - 4
a_12ffe7:
    mov dl, byte ptr [rax]
a_12ffe9:
    cmp r14d, 2
a_12ffed:
    mov byte ptr [r15], dl
a_12fff0:
    .byte 0x75
    .byte (a_12fff9 - . - 1) & 0xff
a_12fff2:
    mov al, byte ptr [rax + 1]
a_12fff5:
    mov byte ptr [r15 + 1], al
a_12fff9:
    mov eax, r14d
a_12fffc:
    add r15, rax
a_12ffff:
    .byte 0xe9
    .long a_12fa31 - . - 4
a_130004:
    test byte ptr [r12 + 0x14], 1
a_13000a:
    .byte 0x0f, 0x84
    .long a_12f03d - . - 4
a_130010:
    .byte 0xeb
    .byte (a_130054 - . - 1) & 0xff
a_130012:
    mov r15, r8
a_130015:
    mov rbp, r11
a_130018:
    cmp rbp, qword ptr [rsp]
a_13001c:
    .byte 0x72
    .byte (a_130042 - . - 1) & 0xff
a_13001e:
    mov eax, dword ptr [rsp + 0x1a0]
a_130025:
    mov dword ptr [r12], 0x20
a_13002d:
    and eax, 2
a_130030:
    cmp eax, 1
a_130033:
    sbb r10d, r10d
a_130036:
    and r10d, 0xfffffffb
a_13003a:
    inc r10d
a_13003d:
    .byte 0xe9
    .long a_130161 - . - 4
a_130042:
    movzx eax, byte ptr [rbp]
a_130046:
    mov ecx, ebx
a_130048:
    inc rbp
a_13004b:
    add ebx, 8
a_13004e:
    shl rax, cl
a_130051:
    or r13, rax
a_130054:
    mov eax, ebx
a_130056:
    and eax, 7
a_130059:
    cmp eax, ebx
a_13005b:
    .byte 0x77
    .byte (a_130018 - . - 1) & 0xff
a_13005d:
    mov ecx, ebx
a_13005f:
    and ebx, 0xfffffff8
a_130062:
    and ecx, 7
a_130065:
    shr r13, cl
a_130068:
    cmp rbp, r11
a_13006b:
    .byte 0x76
    .byte (a_13007a - . - 1) & 0xff
a_13006d:
    cmp ebx, 7
a_130070:
    .byte 0x76
    .byte (a_13007a - . - 1) & 0xff
a_130072:
    dec rbp
a_130075:
    sub ebx, 8
a_130078:
    .byte 0xeb
    .byte (a_130068 - . - 1) & 0xff
a_13007a:
    or rax, 0xffffffffffffffff
a_13007e:
    mov ecx, ebx
a_130080:
    shl rax, cl
a_130083:
    andn r13, rax, r13
a_130088:
    test byte ptr [rsp + 0x1a0], 1
a_130090:
    .byte 0x0f, 0x84
    .long a_13014a - . - 4
a_130096:
    xor r14d, r14d
a_130099:
    test ebx, ebx
a_13009b:
    .byte 0x74
    .byte (a_1300f9 - . - 1) & 0xff
a_13009d:
    .byte 0xeb
    .byte (a_1300e1 - . - 1) & 0xff
a_13009f:
    mov r15, r8
a_1300a2:
    mov rbp, r11
a_1300a5:
    cmp rbp, qword ptr [rsp]
a_1300a9:
    .byte 0x72
    .byte (a_1300cf - . - 1) & 0xff
a_1300ab:
    mov eax, dword ptr [rsp + 0x1a0]
a_1300b2:
    mov dword ptr [r12], 0x29
a_1300ba:
    and eax, 2
a_1300bd:
    cmp eax, 1
a_1300c0:
    sbb r10d, r10d
a_1300c3:
    and r10d, 0xfffffffb
a_1300c7:
    inc r10d
a_1300ca:
    .byte 0xe9
    .long a_130161 - . - 4
a_1300cf:
    movzx eax, byte ptr [rbp]
a_1300d3:
    mov ecx, ebx
a_1300d5:
    inc rbp
a_1300d8:
    add ebx, 8
a_1300db:
    shl rax, cl
a_1300de:
    or r13, rax
a_1300e1:
    cmp ebx, 7
a_1300e4:
    .byte 0x76
    .byte (a_1300a5 - . - 1) & 0xff
a_1300e6:
    movzx edx, r13b
a_1300ea:
    sub ebx, 8
a_1300ed:
    shr r13, 8
a_1300f1:
    .byte 0xeb
    .byte (a_130127 - . - 1) & 0xff
a_1300f3:
    mov r15, r8
a_1300f6:
    mov rbp, r11
a_1300f9:
    cmp rbp, qword ptr [rsp]
a_1300fd:
    .byte 0x72
    .byte (a_130120 - . - 1) & 0xff
a_1300ff:
    mov eax, dword ptr [rsp + 0x1a0]
a_130106:
    mov dword ptr [r12], 0x2a
a_13010e:
    and eax, 2
a_130111:
    cmp eax, 1
a_130114:
    sbb r10d, r10d
a_130117:
    and r10d, 0xfffffffb
a_13011b:
    inc r10d
a_13011e:
    .byte 0xeb
    .byte (a_130161 - . - 1) & 0xff
a_130120:
    movzx edx, byte ptr [rbp]
a_130124:
    inc rbp
a_130127:
    mov eax, dword ptr [r12 + 0x10]
a_13012c:
    inc r14d
a_13012f:
    shl eax, 8
a_130132:
    or eax, edx
a_130134:
    cmp r14d, 3
a_130138:
    mov dword ptr [r12 + 0x10], eax
a_13013d:
    .byte 0x77
    .byte (a_13014a - . - 1) & 0xff
a_13013f:
    .byte 0xe9
    .long a_130099 - . - 4
a_130144:
    mov r15, r8
a_130147:
    mov rbp, r11
a_13014a:
    mov dword ptr [r12], 0x22
a_130152:
    xor r10d, r10d
a_130155:
    .byte 0xeb
    .byte (a_130161 - . - 1) & 0xff
a_130157:
    mov r15, r8
a_13015a:
    mov rbp, r11
a_13015d:
    or r10d, 0xffffffff
a_130161:
    lea ecx, [r10 + 4]
a_130165:
    mov eax, 0x21
a_13016a:
    shr rax, cl
a_13016d:
    test al, 1
a_13016f:
    .byte 0x75
    .byte (a_130183 - . - 1) & 0xff
a_130171:
    cmp rbp, r11
a_130174:
    .byte 0x76
    .byte (a_130183 - . - 1) & 0xff
a_130176:
    cmp ebx, 7
a_130179:
    .byte 0x76
    .byte (a_130183 - . - 1) & 0xff
a_13017b:
    dec rbp
a_13017e:
    sub ebx, 8
a_130181:
    .byte 0xeb
    .byte (a_130171 - . - 1) & 0xff
a_130183:
    or rax, 0xffffffffffffffff
a_130187:
    mov ecx, ebx
a_130189:
    shl rax, cl
a_13018c:
    sub rbp, r11
a_13018f:
    andn rax, rax, r13
a_130194:
    mov dword ptr [r12 + 4], ebx
a_130199:
    mov qword ptr [r12 + 0x38], rax
a_13019e:
    mov eax, dword ptr [rsp + 0xc]
a_1301a2:
    mov dword ptr [r12 + 0x24], r14d
a_1301a7:
    sub r15, r8
a_1301aa:
    test byte ptr [rsp + 0x1a0], 9
a_1301b2:
    mov dword ptr [r12 + 0x20], eax
a_1301b7:
    mov eax, dword ptr [rsp + 8]
a_1301bb:
    mov dword ptr [r12 + 0x28], eax
a_1301c0:
    mov rax, qword ptr [rsp + 0x18]
a_1301c5:
    mov qword ptr [r12 + 0x40], rax
a_1301ca:
    mov rax, qword ptr [rsp + 0x40]
a_1301cf:
    mov qword ptr [rax], rbp
a_1301d2:
    mov rax, qword ptr [rsp + 0x30]
a_1301d7:
    mov qword ptr [rax], r15
a_1301da:
    .byte 0x0f, 0x84
    .long a_1302ce - . - 4
a_1301e0:
    test r10d, r10d
a_1301e3:
    .byte 0x0f, 0x88
    .long a_1302ce - . - 4
a_1301e9:
    mov edi, 0x15b0
a_1301ee:
    mov rax, r15
a_1301f1:
    xor edx, edx
a_1301f3:
    mov ebx, dword ptr [r12 + 0x1c]
a_1301f8:
    div rdi
a_1301fb:
    mov edi, 0xfff1
a_130200:
    movzx ebp, bx
a_130203:
    shr ebx, 0x10
a_130206:
    mov rsi, rdx
a_130209:
    test r15, r15
a_13020c:
    .byte 0x0f, 0x84
    .long a_1302a7 - . - 4
a_130212:
    xor r11d, r11d
a_130215:
    lea eax, [r11 + 7]
a_130219:
    cmp rax, rsi
a_13021c:
    .byte 0x73
    .byte (a_130271 - . - 1) & 0xff
a_13021e:
    movzx ecx, byte ptr [r8]
a_130222:
    add r11d, 8
a_130226:
    movzx edx, byte ptr [r8 + 2]
a_13022b:
    add r8, 8
a_13022f:
    add ecx, ebp
a_130231:
    movzx ebp, byte ptr [r8 - 7]
a_130236:
    add ebp, ecx
a_130238:
    lea eax, [rcx + rbp]
a_13023b:
    movzx ecx, byte ptr [r8 - 5]
a_130240:
    add edx, ebp
a_130242:
    movzx ebp, byte ptr [r8 - 1]
a_130247:
    add eax, ebx
a_130249:
    add eax, edx
a_13024b:
    add ecx, edx
a_13024d:
    movzx edx, byte ptr [r8 - 4]
a_130252:
    add eax, ecx
a_130254:
    add edx, ecx
a_130256:
    movzx ecx, byte ptr [r8 - 3]
a_13025b:
    add eax, edx
a_13025d:
    add ecx, edx
a_13025f:
    movzx edx, byte ptr [r8 - 2]
a_130264:
    add eax, ecx
a_130266:
    add edx, ecx
a_130268:
    add eax, edx
a_13026a:
    add ebp, edx
a_13026c:
    lea ebx, [rax + rbp]
a_13026f:
    .byte 0xeb
    .byte (a_130215 - . - 1) & 0xff
a_130271:
    sub r11d, r8d
a_130274:
    lea eax, [r11 + r8]
a_130278:
    cmp rax, rsi
a_13027b:
    .byte 0x73
    .byte (a_13028a - . - 1) & 0xff
a_13027d:
    movzx eax, byte ptr [r8]
a_130281:
    inc r8
a_130284:
    add ebp, eax
a_130286:
    add ebx, ebp
a_130288:
    .byte 0xeb
    .byte (a_130274 - . - 1) & 0xff
a_13028a:
    mov eax, ebp
a_13028c:
    xor edx, edx
a_13028e:
    div edi
a_130290:
    mov eax, ebx
a_130292:
    sub r15, rsi
a_130295:
    mov esi, 0x15b0
a_13029a:
    mov ebp, edx
a_13029c:
    xor edx, edx
a_13029e:
    div edi
a_1302a0:
    mov ebx, edx
a_1302a2:
    .byte 0xe9
    .long a_130209 - . - 4
a_1302a7:
    shl ebx, 0x10
a_1302aa:
    add ebx, ebp
a_1302ac:
    test r10d, r10d
a_1302af:
    mov dword ptr [r12 + 0x1c], ebx
a_1302b4:
    .byte 0x75
    .byte (a_1302ce - . - 1) & 0xff
a_1302b6:
    test byte ptr [rsp + 0x1a0], 1
a_1302be:
    .byte 0x74
    .byte (a_1302ce - . - 1) & 0xff
a_1302c0:
    cmp ebx, dword ptr [r12 + 0x10]
a_1302c5:
    mov eax, 0xfffffffe
a_1302ca:
    cmovne r10d, eax
a_1302ce:
    add rsp, 0x168
a_1302d5:
    mov eax, r10d
a_1302d8:
    pop rbx
a_1302d9:
    pop rbp
a_1302da:
    pop r12
a_1302dc:
    pop r13
a_1302de:
    pop r14
a_1302e0:
    pop r15
a_1302e2:
    ret
