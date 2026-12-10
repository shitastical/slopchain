/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18eea4, "ax"
    .globl f_sub_18eea4
f_sub_18eea4:
    .globl a_18eea4
a_18eea4:
    push r15
a_18eea6:
    push r14
a_18eea8:
    push r13
a_18eeaa:
    push r12
a_18eeac:
    push rbp
a_18eead:
    push rbx
a_18eeae:
    sub rsp, 0x9f8
a_18eeb5:
    mov r12, rsi
a_18eeb8:
    mov rbx, rdi
a_18eebb:
    lea rsi, [rsp + 0x70]
a_18eec0:
    mov rdi, r12
a_18eec3:
    mov r14, rdx
a_18eec6:
    mov ebp, ecx
a_18eec8:
    call a_18c8c0
a_18eecd:
    test eax, eax
a_18eecf:
    .byte 0x0f, 0x88
    .long a_18f161 - . - 4
a_18eed5:
    movzx eax, word ptr [rsp + 0x78]
a_18eeda:
    mov byte ptr [rsp + 0xf0], 0
a_18eee2:
    and ax, 0xf000
a_18eee6:
    cmp ax, 0xa000
a_18eeea:
    .byte 0x0f, 0x84
    .long a_18f184 - . - 4
a_18eef0:
    lea rax, [rip + 0x5105]
a_18eef7:
    lea rsi, [rsp + 0x40]
a_18eefc:
    lea rdi, [rsp + 0x98]
a_18ef04:
    call qword ptr [rax]
a_18ef06:
    cmp ebp, dword ptr [rsp + 0x54]
a_18ef0a:
    .byte 0x0f, 0x84
    .long a_18f4c7 - . - 4
a_18ef10:
    lea r13, [rip + 0x4f95]
a_18ef17:
    lea ecx, [rbp + 0x76c]
a_18ef1d:
    lea r12, [rsp + 0x3a]
a_18ef22:
    lea rdx, [rip + d_192f62]
a_18ef29:
    xor eax, eax
a_18ef2b:
    mov esi, 6
a_18ef30:
    mov rdi, r12
a_18ef33:
    call qword ptr [r13]
a_18ef37:
    mov rax, qword ptr [r13]
a_18ef3b:
    movsxd rdx, dword ptr [rsp + 0x50]
a_18ef40:
    movzx r11d, word ptr [rsp + 0x78]
a_18ef46:
    mov qword ptr [rsp], rax
a_18ef4a:
    mov eax, dword ptr [rsp + 0x4c]
a_18ef4e:
    mov dword ptr [rsp + 8], eax
a_18ef52:
    lea rax, [rip + d_192e44]
a_18ef59:
    lea r15, [rax + rdx*4]
a_18ef5d:
    mov rax, qword ptr [rsp + 0xb8]
a_18ef65:
    mov qword ptr [rsp + 0x10], rax
a_18ef6a:
    mov eax, dword ptr [rsp + 0x80]
a_18ef71:
    mov dword ptr [rsp + 0x1c], eax
a_18ef75:
    mov eax, dword ptr [rsp + 0x7c]
a_18ef79:
    mov dword ptr [rsp + 0x20], eax
a_18ef7d:
    movzx eax, word ptr [rsp + 0x7a]
a_18ef82:
    mov dword ptr [rsp + 0x24], eax
a_18ef86:
    mov eax, r11d
a_18ef89:
    and ax, 0x200
a_18ef8d:
    cmp ax, 1
a_18ef91:
    sbb r13d, r13d
a_18ef94:
    test r11b, 1
a_18ef98:
    .byte 0x0f, 0x85
    .long a_18f174 - . - 4
a_18ef9e:
    and r13d, 0xffffffd9
a_18efa2:
    add r13d, 0x54
a_18efa6:
    mov eax, r11d
a_18efa9:
    and eax, 2
a_18efac:
    cmp ax, 1
a_18efb0:
    mov eax, r11d
a_18efb3:
    sbb r10d, r10d
a_18efb6:
    and eax, 4
a_18efb9:
    and r10d, 0xffffffb6
a_18efbd:
    add r10d, 0x77
a_18efc1:
    cmp ax, 1
a_18efc5:
    sbb edi, edi
a_18efc7:
    mov eax, r11d
a_18efca:
    and edi, 0xffffffbb
a_18efcd:
    and ax, 0x400
a_18efd1:
    add edi, 0x72
a_18efd4:
    cmp ax, 1
a_18efd8:
    sbb esi, esi
a_18efda:
    test r11b, 8
a_18efde:
    .byte 0x0f, 0x84
    .long a_18f3f4 - . - 4
a_18efe4:
    and esi, 5
a_18efe7:
    add esi, 0x73
a_18efea:
    mov eax, r11d
a_18efed:
    and eax, 0x10
a_18eff0:
    cmp ax, 1
a_18eff4:
    mov eax, r11d
a_18eff7:
    sbb ecx, ecx
a_18eff9:
    and eax, 0x20
a_18effc:
    and ecx, 0xffffffb6
a_18efff:
    add ecx, 0x77
a_18f002:
    cmp ax, 1
a_18f006:
    sbb edx, edx
a_18f008:
    mov eax, r11d
a_18f00b:
    and edx, 0xffffffbb
a_18f00e:
    and ax, 0x800
a_18f012:
    add edx, 0x72
a_18f015:
    cmp ax, 1
a_18f019:
    sbb eax, eax
a_18f01b:
    test r11b, 0x40
a_18f01f:
    .byte 0x0f, 0x84
    .long a_18f3e4 - . - 4
a_18f025:
    and eax, 5
a_18f028:
    add eax, 0x73
a_18f02b:
    mov r8d, r11d
a_18f02e:
    and r8w, 0x80
a_18f034:
    cmp r8w, 1
a_18f039:
    mov r8d, r11d
a_18f03c:
    sbb r9d, r9d
a_18f03f:
    and r8w, 0x100
a_18f045:
    and r9d, 0xffffffb6
a_18f049:
    add r9d, 0x77
a_18f04d:
    cmp r8w, 1
a_18f052:
    sbb r8d, r8d
a_18f055:
    and r11w, 0xf000
a_18f05b:
    and r8d, 0xffffffbb
a_18f05f:
    add r8d, 0x72
a_18f063:
    cmp r11w, 0x8000
a_18f069:
    .byte 0x0f, 0x84
    .long a_18f44c - . - 4
a_18f06f:
    cmp r11w, 0x4000
a_18f075:
    .byte 0x0f, 0x84
    .long a_18f51c - . - 4
a_18f07b:
    cmp r11w, 0xa000
a_18f081:
    .byte 0x0f, 0x84
    .long a_18f53c - . - 4
a_18f087:
    cmp r11w, 0x6000
a_18f08d:
    .byte 0x0f, 0x84
    .long a_18f50c - . - 4
a_18f093:
    cmp r11w, 0x2000
a_18f099:
    .byte 0x0f, 0x84
    .long a_18f54c - . - 4
a_18f09f:
    cmp r11w, 0x1000
a_18f0a5:
    .byte 0x0f, 0x84
    .long a_18f557 - . - 4
a_18f0ab:
    cmp r11w, 0xc000
a_18f0b1:
    mov ebp, 0x3f
a_18f0b6:
    mov r11d, 0x73
a_18f0bc:
    cmovne r11d, ebp
a_18f0c0:
    .byte 0xe9
    .long a_18f452 - . - 4
    .byte 0x0f, 0x1f, 0x80, 0x00, 0x00, 0x00, 0x00
a_18f0cc:
    mov r13d, 0x2d
a_18f0d2:
    lea rbp, [rsp + 0x4f0]
a_18f0da:
    push qword ptr [rsp + 0x28]
a_18f0de:
    push r14
a_18f0e0:
    push r12
a_18f0e2:
    push r15
a_18f0e4:
    push qword ptr [rsp + 0x28]
a_18f0e8:
    push qword ptr [rsp + 0x38]
a_18f0ec:
    mov r15d, dword ptr [rsp + 0x4c]
a_18f0f1:
    push r15
a_18f0f3:
    mov r14d, dword ptr [rsp + 0x58]
a_18f0f8:
    push r14
a_18f0fa:
    mov r15d, dword ptr [rsp + 0x64]
a_18f0ff:
    push r15
a_18f101:
    push r11
a_18f103:
    push rsi
a_18f104:
    push rcx
a_18f105:
    push r10
a_18f107:
    push rdx
a_18f108:
    push rax
a_18f109:
    push rdi
a_18f10a:
    mov r14, qword ptr [rsp + 0x80]
a_18f112:
    mov ecx, r13d
a_18f115:
    lea rdx, [rip + d_193554]
a_18f11c:
    mov esi, 0x4ff
a_18f121:
    mov rdi, rbp
a_18f124:
    xor eax, eax
a_18f126:
    call r14
a_18f129:
    sub rsp, -0x80
a_18f12d:
    lea rax, [rip + 0x4e08]
a_18f134:
    mov rdi, rbp
a_18f137:
    cmp dword ptr [rbx + 0x34], 1
a_18f13b:
    mov r12, qword ptr [rax]
a_18f13e:
    lea rax, [rip + 0x4f17]
a_18f145:
    mov rax, qword ptr [rax]
a_18f148:
    .byte 0x0f, 0x84
    .long a_18f3bc - . - 4
a_18f14e:
    call rax
a_18f150:
    mov edi, dword ptr [rbx + 0x10]
a_18f153:
    mov ecx, 0x20000
a_18f158:
    mov rdx, rax
a_18f15b:
    mov rsi, rbp
a_18f15e:
    call r12
a_18f161:
    add rsp, 0x9f8
a_18f168:
    pop rbx
a_18f169:
    pop rbp
a_18f16a:
    pop r12
a_18f16c:
    pop r13
a_18f16e:
    pop r14
a_18f170:
    pop r15
a_18f172:
    ret
    .byte 0x90
a_18f174:
    and r13d, 4
a_18f178:
    add r13d, 0x74
a_18f17c:
    .byte 0xe9
    .long a_18efa6 - . - 4
    .byte 0x0f, 0x1f, 0x00
a_18f184:
    lea rax, [rsp + 0xf0]
a_18f18c:
    mov edx, 0x400
a_18f191:
    mov rsi, rax
a_18f194:
    mov rdi, r12
a_18f197:
    mov qword ptr [rsp + 0x28], rax
a_18f19c:
    call a_18c86c
a_18f1a1:
    cdqe
a_18f1a3:
    test rax, rax
a_18f1a6:
    .byte 0x7e
    .byte (a_18f1b0 - . - 1) & 0xff
a_18f1a8:
    mov byte ptr [rsp + rax + 0xf0], 0
a_18f1b0:
    lea rax, [rip + 0x4e45]
a_18f1b7:
    cmp byte ptr [rsp + 0xf0], 0
a_18f1bf:
    mov rdx, qword ptr [rax]
a_18f1c2:
    .byte 0x0f, 0x84
    .long a_18eef7 - . - 4
a_18f1c8:
    lea rsi, [rsp + 0x40]
a_18f1cd:
    lea rdi, [rsp + 0x98]
a_18f1d5:
    call rdx
a_18f1d7:
    cmp ebp, dword ptr [rsp + 0x54]
a_18f1db:
    .byte 0x0f, 0x84
    .long a_18f404 - . - 4
a_18f1e1:
    lea r13, [rip + 0x4cc4]
a_18f1e8:
    lea ecx, [rbp + 0x76c]
a_18f1ee:
    lea r12, [rsp + 0x3a]
a_18f1f3:
    lea rdx, [rip + d_192f62]
a_18f1fa:
    xor eax, eax
a_18f1fc:
    mov esi, 6
a_18f201:
    mov rdi, r12
a_18f204:
    call qword ptr [r13]
a_18f208:
    mov rax, qword ptr [r13]
a_18f20c:
    movsxd rdx, dword ptr [rsp + 0x50]
a_18f211:
    movzx ebp, word ptr [rsp + 0x78]
a_18f216:
    mov r15d, dword ptr [rsp + 0x4c]
a_18f21b:
    mov qword ptr [rsp], rax
a_18f21f:
    lea rax, [rip + d_192e44]
a_18f226:
    lea rax, [rax + rdx*4]
a_18f22a:
    mov qword ptr [rsp + 8], rax
a_18f22f:
    mov rax, qword ptr [rsp + 0xb8]
a_18f237:
    mov qword ptr [rsp + 0x10], rax
a_18f23c:
    mov eax, dword ptr [rsp + 0x80]
a_18f243:
    mov dword ptr [rsp + 0x1c], eax
a_18f247:
    mov eax, dword ptr [rsp + 0x7c]
a_18f24b:
    mov dword ptr [rsp + 0x20], eax
a_18f24f:
    movzx eax, word ptr [rsp + 0x7a]
a_18f254:
    mov dword ptr [rsp + 0x24], eax
a_18f258:
    mov eax, ebp
a_18f25a:
    and ax, 0x200
a_18f25e:
    cmp ax, 1
a_18f262:
    sbb r11d, r11d
a_18f265:
    test bpl, 1
a_18f269:
    .byte 0x0f, 0x84
    .long a_18f38c - . - 4
a_18f26f:
    and r11d, 4
a_18f273:
    add r11d, 0x74
a_18f277:
    mov eax, ebp
a_18f279:
    and eax, 2
a_18f27c:
    cmp ax, 1
a_18f280:
    mov eax, ebp
a_18f282:
    sbb esi, esi
a_18f284:
    and eax, 4
a_18f287:
    and esi, 0xffffffb6
a_18f28a:
    add esi, 0x77
a_18f28d:
    cmp ax, 1
a_18f291:
    sbb ecx, ecx
a_18f293:
    mov eax, ebp
a_18f295:
    and ecx, 0xffffffbb
a_18f298:
    and ax, 0x400
a_18f29c:
    add ecx, 0x72
a_18f29f:
    cmp ax, 1
a_18f2a3:
    sbb r10d, r10d
a_18f2a6:
    test bpl, 8
a_18f2aa:
    .byte 0x0f, 0x84
    .long a_18f3ac - . - 4
a_18f2b0:
    and r10d, 5
a_18f2b4:
    add r10d, 0x73
a_18f2b8:
    mov eax, ebp
a_18f2ba:
    mov edi, ebp
a_18f2bc:
    and eax, 0x10
a_18f2bf:
    cmp ax, 1
a_18f2c3:
    mov eax, ebp
a_18f2c5:
    sbb edx, edx
a_18f2c7:
    and eax, 0x20
a_18f2ca:
    and edx, 0xffffffb6
a_18f2cd:
    add edx, 0x77
a_18f2d0:
    cmp ax, 1
a_18f2d4:
    sbb eax, eax
a_18f2d6:
    and di, 0x800
a_18f2db:
    and eax, 0xffffffbb
a_18f2de:
    add eax, 0x72
a_18f2e1:
    cmp di, 1
a_18f2e5:
    sbb edi, edi
a_18f2e7:
    test bpl, 0x40
a_18f2eb:
    .byte 0x0f, 0x84
    .long a_18f39c - . - 4
a_18f2f1:
    and edi, 5
a_18f2f4:
    add edi, 0x73
a_18f2f7:
    mov r8d, ebp
a_18f2fa:
    and r8w, 0x80
a_18f300:
    cmp r8w, 1
a_18f305:
    mov r8d, ebp
a_18f308:
    sbb r9d, r9d
a_18f30b:
    and r8w, 0x100
a_18f311:
    and r9d, 0xffffffb6
a_18f315:
    add r9d, 0x77
a_18f319:
    cmp r8w, 1
a_18f31e:
    sbb r8d, r8d
a_18f321:
    and bp, 0xf000
a_18f326:
    and r8d, 0xffffffbb
a_18f32a:
    add r8d, 0x72
a_18f32e:
    cmp bp, 0x8000
a_18f333:
    .byte 0x0f, 0x84
    .long a_18f0cc - . - 4
a_18f339:
    cmp bp, 0x4000
a_18f33e:
    .byte 0x0f, 0x84
    .long a_18f3d4 - . - 4
a_18f344:
    cmp bp, 0xa000
a_18f349:
    .byte 0x0f, 0x84
    .long a_18f43c - . - 4
a_18f34f:
    cmp bp, 0x6000
a_18f354:
    .byte 0x0f, 0x84
    .long a_18f4bc - . - 4
a_18f35a:
    cmp bp, 0x2000
a_18f35f:
    .byte 0x0f, 0x84
    .long a_18f52c - . - 4
a_18f365:
    cmp bp, 0x1000
a_18f36a:
    .byte 0x0f, 0x84
    .long a_18f4fc - . - 4
a_18f370:
    cmp bp, 0xc000
a_18f375:
    mov r13d, 0x73
a_18f37b:
    mov ebp, 0x3f
a_18f380:
    cmovne r13d, ebp
a_18f384:
    .byte 0xe9
    .long a_18f0d2 - . - 4
    .byte 0x0f, 0x1f, 0x00
a_18f38c:
    and r11d, 0xffffffd9
a_18f390:
    add r11d, 0x54
a_18f394:
    .byte 0xe9
    .long a_18f277 - . - 4
    .byte 0x0f, 0x1f, 0x00
a_18f39c:
    and edi, 0xffffffda
a_18f39f:
    add edi, 0x53
a_18f3a2:
    .byte 0xe9
    .long a_18f2f7 - . - 4
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_18f3ac:
    and r10d, 0xffffffda
a_18f3b0:
    add r10d, 0x53
a_18f3b4:
    .byte 0xe9
    .long a_18f2b8 - . - 4
    .byte 0x0f, 0x1f, 0x00
a_18f3bc:
    call rax
a_18f3be:
    mov edi, dword ptr [rbx + 0xc]
a_18f3c1:
    mov ecx, 0x20000
a_18f3c6:
    mov rdx, rax
a_18f3c9:
    mov rsi, rbp
a_18f3cc:
    call r12
a_18f3cf:
    .byte 0xe9
    .long a_18f161 - . - 4
a_18f3d4:
    mov r13d, 0x64
a_18f3da:
    .byte 0xe9
    .long a_18f0d2 - . - 4
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_18f3e4:
    and eax, 0xffffffda
a_18f3e7:
    add eax, 0x53
a_18f3ea:
    .byte 0xe9
    .long a_18f02b - . - 4
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_18f3f4:
    and esi, 0xffffffda
a_18f3f7:
    add esi, 0x53
a_18f3fa:
    .byte 0xe9
    .long a_18efea - . - 4
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_18f404:
    lea r13, [rip + 0x4aa1]
a_18f40b:
    lea r12, [rsp + 0x3a]
a_18f410:
    mov ecx, dword ptr [rsp + 0x48]
a_18f414:
    lea rdx, [rip + d_19323c]
a_18f41b:
    mov r8d, dword ptr [rsp + 0x44]
a_18f420:
    mov esi, 6
a_18f425:
    mov rdi, r12
a_18f428:
    xor eax, eax
a_18f42a:
    call qword ptr [r13]
a_18f42e:
    lea ecx, [rbp + 0x76c]
a_18f434:
    .byte 0xe9
    .long a_18f1f3 - . - 4
    .byte 0x0f, 0x1f, 0x00
a_18f43c:
    mov r13d, 0x6c
a_18f442:
    .byte 0xe9
    .long a_18f0d2 - . - 4
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_18f44c:
    mov r11d, 0x2d
a_18f452:
    lea rbp, [rsp + 0x4f0]
a_18f45a:
    sub rsp, 8
a_18f45e:
    push r14
a_18f460:
    push r12
a_18f462:
    mov r14d, dword ptr [rsp + 0x20]
a_18f467:
    push r14
a_18f469:
    push r15
a_18f46b:
    push qword ptr [rsp + 0x38]
a_18f46f:
    mov r15d, dword ptr [rsp + 0x4c]
a_18f474:
    push r15
a_18f476:
    mov r15d, dword ptr [rsp + 0x58]
a_18f47b:
    push r15
a_18f47d:
    mov r14d, dword ptr [rsp + 0x64]
a_18f482:
    push r14
a_18f484:
    push r13
a_18f486:
    push r10
a_18f488:
    push rdi
a_18f489:
    push rsi
a_18f48a:
    push rcx
a_18f48b:
    push rdx
a_18f48c:
    push rax
a_18f48d:
    mov r10, qword ptr [rsp + 0x80]
a_18f495:
    mov ecx, r11d
a_18f498:
    lea rdx, [rip + d_19358c]
a_18f49f:
    mov esi, 0x4ff
a_18f4a4:
    mov rdi, rbp
a_18f4a7:
    xor eax, eax
a_18f4a9:
    call r10
a_18f4ac:
    sub rsp, -0x80
a_18f4b0:
    .byte 0xe9
    .long a_18f12d - . - 4
    .byte 0x0f, 0x1f, 0x80, 0x00, 0x00, 0x00, 0x00
a_18f4bc:
    mov r13d, 0x62
a_18f4c2:
    .byte 0xe9
    .long a_18f0d2 - . - 4
a_18f4c7:
    lea r13, [rip + 0x49de]
a_18f4ce:
    lea r12, [rsp + 0x3a]
a_18f4d3:
    mov ecx, dword ptr [rsp + 0x48]
a_18f4d7:
    lea rdx, [rip + d_19323c]
a_18f4de:
    mov r8d, dword ptr [rsp + 0x44]
a_18f4e3:
    mov esi, 6
a_18f4e8:
    mov rdi, r12
a_18f4eb:
    xor eax, eax
a_18f4ed:
    call qword ptr [r13]
a_18f4f1:
    lea ecx, [rbp + 0x76c]
a_18f4f7:
    .byte 0xe9
    .long a_18ef22 - . - 4
a_18f4fc:
    mov r13d, 0x70
a_18f502:
    .byte 0xe9
    .long a_18f0d2 - . - 4
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_18f50c:
    mov r11d, 0x62
a_18f512:
    .byte 0xe9
    .long a_18f452 - . - 4
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_18f51c:
    mov r11d, 0x64
a_18f522:
    .byte 0xe9
    .long a_18f452 - . - 4
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_18f52c:
    mov r13d, 0x63
a_18f532:
    .byte 0xe9
    .long a_18f0d2 - . - 4
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_18f53c:
    mov r11d, 0x6c
a_18f542:
    .byte 0xe9
    .long a_18f452 - . - 4
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_18f54c:
    mov r11d, 0x63
a_18f552:
    .byte 0xe9
    .long a_18f452 - . - 4
a_18f557:
    mov r11d, 0x70
a_18f55d:
    .byte 0xe9
    .long a_18f452 - . - 4
