/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_131de4, "ax"
    .globl f_sub_131de4
f_sub_131de4:
    .globl a_131de4
a_131de4:
    endbr64
a_131de8:
    push r15
a_131dea:
    push r14
a_131dec:
    push r13
a_131dee:
    push r12
a_131df0:
    push rbp
a_131df1:
    push rbx
a_131df2:
    sub rsp, 0xc8
a_131df9:
    mov rbx, qword ptr [rdi]
a_131dfc:
    mov eax, dword ptr [rsp + 0x100]
a_131e03:
    mov r12, rcx
a_131e06:
    mov qword ptr [rsp + 8], rsi
a_131e0b:
    mov rcx, qword ptr [rsp + 0x118]
a_131e13:
    mov qword ptr [rsp + 0x20], rdx
a_131e18:
    mov qword ptr [rsp + 0x40], r8
a_131e1d:
    mov r13, rdi
a_131e20:
    test eax, eax
a_131e22:
    mov dword ptr [rsp + 0x3c], r9d
a_131e27:
    mov word ptr [rsp + 0x54], 0
a_131e2e:
    mov word ptr [rsp + 0x56], 0
a_131e35:
    mov qword ptr [rsp + 0x28], rbx
a_131e3a:
    mov qword ptr [rsp + 0x58], rbx
a_131e3f:
    mov qword ptr [rsp + 0x60], 0
a_131e48:
    .byte 0x79
    .byte (a_131e4f - . - 1) & 0xff
a_131e4a:
    mov eax, 6
a_131e4f:
    mov rsi, qword ptr [rsp + 0x108]
a_131e57:
    mov word ptr [rsp + 0x16], 8
a_131e5e:
    test rsi, rsi
a_131e61:
    .byte 0x75
    .byte (a_131e86 - . - 1) & 0xff
a_131e63:
    test r12, r12
a_131e66:
    mov word ptr [rsp + 0x16], 0
a_131e6d:
    .byte 0x74
    .byte (a_131e86 - . - 1) & 0xff
a_131e6f:
    mov edx, eax
a_131e71:
    shr edx, 0xa
a_131e74:
    xor edx, 1
a_131e77:
    and edx, 1
a_131e7a:
    lea ebx, [rdx*8]
a_131e81:
    mov word ptr [rsp + 0x16], bx
a_131e86:
    bt eax, 0x10
a_131e8a:
    .byte 0x72
    .byte (a_131e93 - . - 1) & 0xff
a_131e8c:
    or word ptr [rsp + 0x16], 0x800
a_131e93:
    mov ebx, eax
a_131e95:
    and ebx, 0xf
a_131e98:
    mov dl, 1
a_131e9a:
    mov dword ptr [rsp + 0x1c], ebx
a_131e9e:
    .byte 0x74
    .byte (a_131ea8 - . - 1) & 0xff
a_131ea0:
    mov edx, eax
a_131ea2:
    shr edx, 0xa
a_131ea5:
    and edx, 1
a_131ea8:
    mov r14, qword ptr [r13 + 0x68]
a_131eac:
    movzx ebx, dl
a_131eaf:
    mov dword ptr [rsp + 0x18], ebx
a_131eb3:
    test r14, r14
a_131eb6:
    .byte 0x74
    .byte (a_131efb - . - 1) & 0xff
a_131eb8:
    cmp dword ptr [r13 + 0x14], 2
a_131ebd:
    .byte 0x75
    .byte (a_131efb - . - 1) & 0xff
a_131ebf:
    test r12, r12
a_131ec2:
    setne r15b
a_131ec6:
    cmp qword ptr [rsp + 0x20], 0
a_131ecc:
    sete dl
a_131ecf:
    test dl, r15b
a_131ed2:
    .byte 0x75
    .byte (a_131efb - . - 1) & 0xff
a_131ed4:
    cmp qword ptr [rsp + 8], 0
a_131eda:
    .byte 0x74
    .byte (a_131efb - . - 1) & 0xff
a_131edc:
    cmp word ptr [rsp + 0x3c], 0
a_131ee2:
    setne dil
a_131ee6:
    cmp qword ptr [rsp + 0x40], 0
a_131eec:
    sete dl
a_131eef:
    test dil, dl
a_131ef2:
    .byte 0x75
    .byte (a_131efb - . - 1) & 0xff
a_131ef4:
    cmp dword ptr [rsp + 0x1c], 0xa
a_131ef9:
    .byte 0x76
    .byte (a_131f05 - . - 1) & 0xff
a_131efb:
    mov dword ptr [r13 + 0x1c], 0x18
a_131f03:
    .byte 0xeb
    .byte (a_131f1c - . - 1) & 0xff
a_131f05:
    cmp dword ptr [r14 + 0x64], 0
a_131f0a:
    mov edx, dword ptr [r13 + 0x10]
a_131f0e:
    .byte 0x74
    .byte (a_131f24 - . - 1) & 0xff
a_131f10:
    inc edx
a_131f12:
    .byte 0x75
    .byte (a_131f4c - . - 1) & 0xff
a_131f14:
    mov dword ptr [r13 + 0x1c], 2
a_131f1c:
    xor r15d, r15d
a_131f1f:
    .byte 0xe9
    .long a_132625 - . - 4
a_131f24:
    cmp edx, 0xffff
a_131f2a:
    .byte 0x75
    .byte (a_131f34 - . - 1) & 0xff
a_131f2c:
    mov dword ptr [r14 + 0x64], 1
a_131f34:
    mov rdi, rsi
a_131f37:
    mov edx, 0xffffffff
a_131f3c:
    or rdi, r12
a_131f3f:
    cmp rdi, rdx
a_131f42:
    .byte 0x76
    .byte (a_131f4c - . - 1) & 0xff
a_131f44:
    mov dword ptr [r14 + 0x64], 1
a_131f4c:
    and eax, 0x400
a_131f51:
    mov dword ptr [rsp + 0x30], eax
a_131f55:
    .byte 0x75
    .byte (a_131f5c - . - 1) & 0xff
a_131f57:
    test rsi, rsi
a_131f5a:
    .byte 0x75
    .byte (a_131efb - . - 1) & 0xff
a_131f5c:
    mov rax, qword ptr [rsp + 8]
a_131f61:
    cmp byte ptr [rax], 0x2f
a_131f64:
    .byte 0x0f, 0x84
    .long a_131ffd - . - 4
a_131f6a:
    test rcx, rcx
a_131f6d:
    .byte 0x74
    .byte (a_131f7e - . - 1) & 0xff
a_131f6f:
    mov rdi, qword ptr [rcx]
a_131f72:
    lea rdx, [rsp + 0x56]
a_131f77:
    lea rsi, [rsp + 0x54]
a_131f7c:
    .byte 0xeb
    .byte (a_131f9e - . - 1) & 0xff
a_131f7e:
    lea rdi, [rsp + 0xa0]
a_131f86:
    call qword ptr [rip + d_18a508]
a_131f8c:
    mov rdi, qword ptr [rsp + 0xa0]
a_131f94:
    lea rdx, [rsp + 0x56]
a_131f99:
    lea rsi, [rsp + 0x54]
a_131f9e:
    call a_12ce37
a_131fa3:
    cmp dword ptr [rsp + 0x30], 0
a_131fa8:
    .byte 0x75
    .byte (a_131fe7 - . - 1) & 0xff
a_131faa:
    mov rsi, qword ptr [rsp + 0x20]
a_131faf:
    xor edi, edi
a_131fb1:
    mov rdx, r12
a_131fb4:
    call a_12d66b
a_131fb9:
    cmp r12, 3
a_131fbd:
    mov qword ptr [rsp + 0x108], r12
a_131fc5:
    mov dword ptr [rsp + 0x110], eax
a_131fcc:
    mov eax, dword ptr [rsp + 0x1c]
a_131fd0:
    cmovbe eax, dword ptr [rsp + 0x30]
a_131fd5:
    mov dword ptr [rsp + 0x1c], eax
a_131fd9:
    mov eax, 1
a_131fde:
    cmova eax, dword ptr [rsp + 0x18]
a_131fe3:
    mov dword ptr [rsp + 0x18], eax
a_131fe7:
    mov rdi, qword ptr [rsp + 8]
a_131fec:
    call qword ptr [rip + d_18a628]
a_131ff2:
    cmp rax, 0xffff
a_131ff8:
    mov rbp, rax
a_131ffb:
    .byte 0x76
    .byte (a_13200a - . - 1) & 0xff
a_131ffd:
    mov dword ptr [r13 + 0x1c], 0x19
a_132005:
    .byte 0xe9
    .long a_131f1c - . - 4
a_13200a:
    mov rdi, r13
a_13200d:
    mov esi, 0xfffffffe
a_132012:
    call a_12be06
a_132017:
    mov rcx, qword ptr [r14 + 8]
a_13201b:
    movzx edx, word ptr [rsp + 0x3c]
a_132020:
    mov ebx, eax
a_132022:
    lea rax, [rcx + rdx + 0x4a]
a_132027:
    add rax, rbp
a_13202a:
    cmp rax, rsi
a_13202d:
    .byte 0x76
    .byte (a_13203c - . - 1) & 0xff
a_13202f:
    mov dword ptr [r13 + 0x1c], 0xf
a_132037:
    .byte 0xe9
    .long a_131f1c - . - 4
a_13203c:
    cmp dword ptr [r14 + 0x64], 0
a_132041:
    .byte 0x75
    .byte (a_13207f - . - 1) & 0xff
a_132043:
    mov esi, dword ptr [rsp + 0x138]
a_13204a:
    mov eax, dword ptr [rsp + 0x128]
a_132051:
    lea rax, [rsi + rax + 0x72]
a_132056:
    lea rsi, [rbp + rbp]
a_13205b:
    add rax, rdx
a_13205e:
    add rax, qword ptr [r13]
a_132062:
    add rax, rcx
a_132065:
    add rax, rsi
a_132068:
    mov esi, ebx
a_13206a:
    add rax, rsi
a_13206d:
    mov esi, 0xffffffff
a_132072:
    cmp rax, rsi
a_132075:
    .byte 0x76
    .byte (a_13207f - . - 1) & 0xff
a_132077:
    mov dword ptr [r14 + 0x64], 1
a_13207f:
    test rbp, rbp
a_132082:
    mov dword ptr [rsp + 0x38], 0
a_13208a:
    .byte 0x74
    .byte (a_1320b1 - . - 1) & 0xff
a_13208c:
    mov rax, qword ptr [rsp + 8]
a_132091:
    cmp byte ptr [rax + rbp - 1], 0x2f
a_132096:
    .byte 0x75
    .byte (a_1320b1 - . - 1) & 0xff
a_132098:
    mov rax, r12
a_13209b:
    or rax, qword ptr [rsp + 0x108]
a_1320a3:
    .byte 0x0f, 0x85
    .long a_131efb - . - 4
a_1320a9:
    mov dword ptr [rsp + 0x38], 0x10
a_1320b1:
    mov eax, dword ptr [r14 + 0x64]
a_1320b5:
    lea rdx, [rcx + rdx + 0x2e]
a_1320ba:
    neg eax
a_1320bc:
    sbb rax, rax
a_1320bf:
    add rdx, rbp
a_1320c2:
    and eax, 0x1c
a_1320c5:
    add rdx, rax
a_1320c8:
    cmp qword ptr [r14 + 0x10], rdx
a_1320cc:
    .byte 0x72
    .byte (a_1320de - . - 1) & 0xff
a_1320ce:
    mov rax, qword ptr [r14 + 0x28]
a_1320d2:
    lea rdx, [rax + 1]
a_1320d6:
    cmp rdx, qword ptr [r14 + 0x30]
a_1320da:
    .byte 0x76
    .byte (a_132109 - . - 1) & 0xff
a_1320dc:
    .byte 0xeb
    .byte (a_1320f4 - . - 1) & 0xff
a_1320de:
    mov ecx, 1
a_1320e3:
    mov rsi, r14
a_1320e6:
    mov rdi, r13
a_1320e9:
    call a_12b8c7
a_1320ee:
    test eax, eax
a_1320f0:
    .byte 0x75
    .byte (a_1320ce - . - 1) & 0xff
a_1320f2:
    .byte 0xeb
    .byte (a_13213a - . - 1) & 0xff
a_1320f4:
    lea rsi, [r14 + 0x20]
a_1320f8:
    mov ecx, 1
a_1320fd:
    mov rdi, r13
a_132100:
    call a_12b8c7
a_132105:
    test eax, eax
a_132107:
    .byte 0x74
    .byte (a_13213a - . - 1) & 0xff
a_132109:
    test byte ptr [rsp + 0x18], 1
a_13210e:
    .byte 0x75
    .byte (a_132115 - . - 1) & 0xff
a_132110:
    test r15b, r15b
a_132113:
    .byte 0x75
    .byte (a_13211f - . - 1) & 0xff
a_132115:
    mov qword ptr [rsp], 0
a_13211d:
    .byte 0xeb
    .byte (a_132147 - . - 1) & 0xff
a_13211f:
    mov rdi, qword ptr [r13 + 0x40]
a_132123:
    mov edx, 0x4df78
a_132128:
    mov esi, 1
a_13212d:
    call qword ptr [r13 + 0x28]
a_132131:
    test rax, rax
a_132134:
    mov qword ptr [rsp], rax
a_132138:
    .byte 0x75
    .byte (a_132147 - . - 1) & 0xff
a_13213a:
    mov dword ptr [r13 + 0x1c], 0x10
a_132142:
    .byte 0xe9
    .long a_131f1c - . - 4
a_132147:
    mov rsi, qword ptr [rsp + 0x28]
a_13214c:
    mov edx, ebx
a_13214e:
    mov rdi, r13
a_132151:
    call a_12be1d
a_132156:
    test eax, eax
a_132158:
    mov r15d, eax
a_13215b:
    .byte 0x75
    .byte (a_13216e - . - 1) & 0xff
a_13215d:
    mov rdi, qword ptr [r13 + 0x40]
a_132161:
    mov rsi, qword ptr [rsp]
a_132165:
    call qword ptr [r13 + 0x30]
a_132169:
    .byte 0xe9
    .long a_132625 - . - 4
a_13216e:
    lea r11, [rsp + 0xa0]
a_132176:
    add qword ptr [rsp + 0x58], rbx
a_13217b:
    mov edx, 0x1e
a_132180:
    add rbx, qword ptr [rsp + 0x28]
a_132185:
    mov qword ptr [rsp + 0x48], r11
a_13218a:
    xor esi, esi
a_13218c:
    mov rdi, r11
a_13218f:
    call qword ptr [rip + d_18a650]
a_132195:
    cmp dword ptr [rsp + 0x30], 0
a_13219a:
    mov eax, dword ptr [rsp + 0x18]
a_13219e:
    mov r15d, dword ptr [r14 + 0x64]
a_1321a2:
    mov r11, qword ptr [rsp + 0x48]
a_1321a7:
    setne dl
a_1321aa:
    xor eax, 1
a_1321ad:
    or eax, edx
a_1321af:
    and eax, 1
a_1321b2:
    shl eax, 3
a_1321b5:
    test r15d, r15d
a_1321b8:
    mov word ptr [rsp + 0x28], ax
a_1321bd:
    .byte 0x0f, 0x84
    .long a_1322fa - . - 4
a_1321c3:
    mov eax, 0xfffffffe
a_1321c8:
    cmp qword ptr [rsp + 0x108], rax
a_1321d0:
    mov rdx, qword ptr [rsp + 0x58]
a_1321d5:
    .byte 0x77
    .byte (a_1321e4 - . - 1) & 0xff
a_1321d7:
    cmp rdx, rax
a_1321da:
    .byte 0x77
    .byte (a_132204 - . - 1) & 0xff
a_1321dc:
    xor r14d, r14d
a_1321df:
    xor r15d, r15d
a_1321e2:
    .byte 0xeb
    .byte (a_132220 - . - 1) & 0xff
a_1321e4:
    cmp rdx, rax
a_1321e7:
    lea rcx, [rsp + 0x58]
a_1321ec:
    mov eax, 0
a_1321f1:
    lea rdx, [rsp + 0x60]
a_1321f6:
    cmovbe rcx, rax
a_1321fa:
    lea rsi, [rsp + 0x108]
a_132202:
    .byte 0xeb
    .byte (a_13220d - . - 1) & 0xff
a_132204:
    lea rcx, [rsp + 0x58]
a_132209:
    xor edx, edx
a_13220b:
    xor esi, esi
a_13220d:
    lea r15, [rsp + 0x84]
a_132215:
    mov rdi, r15
a_132218:
    call a_12bdb6
a_13221d:
    mov r14d, eax
a_132220:
    movzx eax, word ptr [rsp + 0x56]
a_132225:
    lea r11, [rsp + 0xa0]
a_13222d:
    mov edx, r14d
a_132230:
    add edx, dword ptr [rsp + 0x128]
a_132237:
    xor r9d, r9d
a_13223a:
    xor r8d, r8d
a_13223d:
    xor ecx, ecx
a_13223f:
    push rax
a_132240:
    movzx eax, word ptr [rsp + 0x5c]
a_132245:
    mov rdi, r11
a_132248:
    movzx edx, dx
a_13224b:
    mov esi, ebp
a_13224d:
    push rax
a_13224e:
    movzx eax, word ptr [rsp + 0x26]
a_132253:
    push rax
a_132254:
    movzx eax, word ptr [rsp + 0x40]
a_132259:
    push rax
a_13225a:
    mov qword ptr [rsp + 0x50], r11
a_13225f:
    call a_12c0a8
a_132264:
    add rsp, 0x20
a_132268:
    mov r11, qword ptr [rsp + 0x30]
a_13226d:
    test eax, eax
a_13226f:
    .byte 0x75
    .byte (a_13227e - . - 1) & 0xff
a_132271:
    mov dword ptr [r13 + 0x1c], 0x1b
a_132279:
    .byte 0xe9
    .long a_131f1c - . - 4
a_13227e:
    mov rdi, qword ptr [r13 + 0x60]
a_132282:
    mov ecx, 0x1e
a_132287:
    mov rsi, qword ptr [rsp + 0x58]
a_13228c:
    mov rdx, r11
a_13228f:
    call qword ptr [r13 + 0x50]
a_132293:
    cmp rax, 0x1e
a_132297:
    .byte 0x0f, 0x85
    .long a_13241c - . - 4
a_13229d:
    add rbx, 0x1e
a_1322a1:
    mov rdi, qword ptr [r13 + 0x60]
a_1322a5:
    mov rdx, qword ptr [rsp + 8]
a_1322aa:
    mov rcx, rbp
a_1322ad:
    mov rsi, rbx
a_1322b0:
    call qword ptr [r13 + 0x50]
a_1322b4:
    cmp rax, rbp
a_1322b7:
    .byte 0x0f, 0x85
    .long a_132410 - . - 4
a_1322bd:
    add rbx, rbp
a_1322c0:
    test r15, r15
a_1322c3:
    .byte 0x0f, 0x84
    .long a_1323bb - . - 4
a_1322c9:
    mov ecx, r14d
a_1322cc:
    mov rdi, qword ptr [r13 + 0x60]
a_1322d0:
    mov qword ptr [rsp + 0x30], rcx
a_1322d5:
    mov rsi, rbx
a_1322d8:
    lea rdx, [rsp + 0x84]
a_1322e0:
    call qword ptr [r13 + 0x50]
a_1322e4:
    mov rcx, qword ptr [rsp + 0x30]
a_1322e9:
    add rbx, rcx
a_1322ec:
    cmp rcx, rax
a_1322ef:
    .byte 0x0f, 0x85
    .long a_13241c - . - 4
a_1322f5:
    .byte 0xe9
    .long a_1323bb - . - 4
a_1322fa:
    mov rdx, qword ptr [rsp + 0x60]
a_1322ff:
    mov eax, 0xffffffff
a_132304:
    or rdx, rbx
a_132307:
    cmp rdx, rax
a_13230a:
    .byte 0x76
    .byte (a_132319 - . - 1) & 0xff
a_13230c:
    mov dword ptr [r13 + 0x1c], 0x1d
a_132314:
    .byte 0xe9
    .long a_132625 - . - 4
a_132319:
    movzx eax, word ptr [rsp + 0x56]
a_13231e:
    xor r9d, r9d
a_132321:
    movzx edx, word ptr [rsp + 0x128]
a_132329:
    xor r8d, r8d
a_13232c:
    xor ecx, ecx
a_13232e:
    mov esi, ebp
a_132330:
    mov rdi, r11
a_132333:
    push rax
a_132334:
    movzx eax, word ptr [rsp + 0x5c]
a_132339:
    push rax
a_13233a:
    movzx eax, word ptr [rsp + 0x26]
a_13233f:
    push rax
a_132340:
    movzx eax, word ptr [rsp + 0x40]
a_132345:
    push rax
a_132346:
    mov qword ptr [rsp + 0x50], r11
a_13234b:
    call a_12c0a8
a_132350:
    add rsp, 0x20
a_132354:
    test eax, eax
a_132356:
    .byte 0x0f, 0x84
    .long a_132271 - . - 4
a_13235c:
    mov rdi, qword ptr [r13 + 0x60]
a_132360:
    mov ecx, 0x1e
a_132365:
    mov rdx, qword ptr [rsp + 0x30]
a_13236a:
    mov rsi, qword ptr [rsp + 0x58]
a_13236f:
    call qword ptr [r13 + 0x50]
a_132373:
    cmp rax, 0x1e
a_132377:
    .byte 0x0f, 0x85
    .long a_13241c - . - 4
a_13237d:
    add rbx, 0x1e
a_132381:
    mov rdi, qword ptr [r13 + 0x60]
a_132385:
    mov rdx, qword ptr [rsp + 8]
a_13238a:
    mov rcx, rbp
a_13238d:
    mov rsi, rbx
a_132390:
    call qword ptr [r13 + 0x50]
a_132394:
    cmp rax, rbp
a_132397:
    .byte 0x74
    .byte (a_1323b2 - . - 1) & 0xff
a_132399:
    mov rdi, qword ptr [r13 + 0x40]
a_13239d:
    mov rsi, qword ptr [rsp]
a_1323a1:
    call qword ptr [r13 + 0x30]
a_1323a5:
    mov dword ptr [r13 + 0x1c], 0x13
a_1323ad:
    .byte 0xe9
    .long a_132625 - . - 4
a_1323b2:
    add rbx, rbp
a_1323b5:
    xor r14d, r14d
a_1323b8:
    xor r15d, r15d
a_1323bb:
    cmp dword ptr [rsp + 0x128], 0
a_1323c3:
    .byte 0x74
    .byte (a_1323f1 - . - 1) & 0xff
a_1323c5:
    mov ecx, dword ptr [rsp + 0x128]
a_1323cc:
    mov rsi, rbx
a_1323cf:
    mov rdi, qword ptr [r13 + 0x60]
a_1323d3:
    mov rdx, qword ptr [rsp + 0x120]
a_1323db:
    mov qword ptr [rsp + 0x30], rcx
a_1323e0:
    call qword ptr [r13 + 0x50]
a_1323e4:
    mov rcx, qword ptr [rsp + 0x30]
a_1323e9:
    cmp rcx, rax
a_1323ec:
    .byte 0x75
    .byte (a_13241c - . - 1) & 0xff
a_1323ee:
    add rbx, rcx
a_1323f1:
    cmp dword ptr [rsp + 0x18], 0
a_1323f6:
    .byte 0x74
    .byte (a_132436 - . - 1) & 0xff
a_1323f8:
    mov rdi, qword ptr [r13 + 0x60]
a_1323fc:
    mov rcx, r12
a_1323ff:
    mov rdx, qword ptr [rsp + 0x20]
a_132404:
    mov rsi, rbx
a_132407:
    call qword ptr [r13 + 0x50]
a_13240b:
    cmp rax, r12
a_13240e:
    .byte 0x74
    .byte (a_132429 - . - 1) & 0xff
a_132410:
    mov rdi, qword ptr [r13 + 0x40]
a_132414:
    mov rsi, qword ptr [rsp]
a_132418:
    call qword ptr [r13 + 0x30]
a_13241c:
    mov dword ptr [r13 + 0x1c], 0x13
a_132424:
    .byte 0xe9
    .long a_131f1c - . - 4
a_132429:
    mov qword ptr [rsp + 0x60], r12
a_13242e:
    add rbx, r12
a_132431:
    .byte 0xe9
    .long a_1324c1 - . - 4
a_132436:
    test r12, r12
a_132439:
    .byte 0x0f, 0x84
    .long a_1324c1 - . - 4
a_13243f:
    mov edi, dword ptr [rsp + 0x1c]
a_132443:
    xor edx, edx
a_132445:
    mov esi, 0xfffffff1
a_13244a:
    mov qword ptr [rsp + 0x68], r13
a_13244f:
    mov qword ptr [rsp + 0x70], rbx
a_132454:
    mov qword ptr [rsp + 0x78], 0
a_13245d:
    call a_12e7eb
a_132462:
    mov rdi, qword ptr [rsp]
a_132466:
    lea rdx, [rsp + 0x68]
a_13246b:
    mov ecx, eax
a_13246d:
    lea rsi, [rip + d_12bd75]
a_132474:
    call a_12e478
a_132479:
    test eax, eax
a_13247b:
    .byte 0x75
    .byte (a_1324a8 - . - 1) & 0xff
a_13247d:
    mov rsi, qword ptr [rsp + 0x20]
a_132482:
    mov ecx, 4
a_132487:
    mov rdi, qword ptr [rsp]
a_13248b:
    mov rdx, r12
a_13248e:
    call a_12e454
a_132493:
    dec eax
a_132495:
    .byte 0x75
    .byte (a_1324a8 - . - 1) & 0xff
a_132497:
    mov rax, qword ptr [rsp + 0x78]
a_13249c:
    mov rbx, qword ptr [rsp + 0x70]
a_1324a1:
    mov qword ptr [rsp + 0x60], rax
a_1324a6:
    .byte 0xeb
    .byte (a_1324c1 - . - 1) & 0xff
a_1324a8:
    mov rdi, qword ptr [r13 + 0x40]
a_1324ac:
    mov rsi, qword ptr [rsp]
a_1324b0:
    call qword ptr [r13 + 0x30]
a_1324b4:
    mov dword ptr [r13 + 0x1c], 0xc
a_1324bc:
    .byte 0xe9
    .long a_131f1c - . - 4
a_1324c1:
    mov rdi, qword ptr [r13 + 0x40]
a_1324c5:
    mov rsi, qword ptr [rsp]
a_1324c9:
    call qword ptr [r13 + 0x30]
a_1324cd:
    mov rdx, qword ptr [rsp + 0x108]
a_1324d5:
    mov ecx, dword ptr [rsp + 0x108]
a_1324dc:
    test rdx, rdx
a_1324df:
    .byte 0x74
    .byte (a_132558 - . - 1) & 0xff
a_1324e1:
    mov eax, dword ptr [rsp + 0x110]
a_1324e8:
    test r15, r15
a_1324eb:
    mov dword ptr [rsp + 0x68], 0x8074b50
a_1324f3:
    mov esi, dword ptr [rsp + 0x60]
a_1324f7:
    mov dword ptr [rsp + 0x6c], eax
a_1324fb:
    mov rax, qword ptr [rsp + 0x60]
a_132500:
    .byte 0x75
    .byte (a_132529 - . - 1) & 0xff
a_132502:
    mov edx, 0xffffffff
a_132507:
    cmp rax, rdx
a_13250a:
    .byte 0x76
    .byte (a_132519 - . - 1) & 0xff
a_13250c:
    mov dword ptr [r13 + 0x1c], 0x1d
a_132514:
    .byte 0xe9
    .long a_131f1c - . - 4
a_132519:
    mov dword ptr [rsp + 0x70], esi
a_13251d:
    mov r12d, 0x10
a_132523:
    mov dword ptr [rsp + 0x74], ecx
a_132527:
    .byte 0xeb
    .byte (a_132539 - . - 1) & 0xff
a_132529:
    mov qword ptr [rsp + 0x70], rax
a_13252e:
    mov r12d, 0x18
a_132534:
    mov qword ptr [rsp + 0x78], rdx
a_132539:
    mov rdi, qword ptr [r13 + 0x60]
a_13253d:
    lea rdx, [rsp + 0x68]
a_132542:
    mov rcx, r12
a_132545:
    mov rsi, rbx
a_132548:
    call qword ptr [r13 + 0x50]
a_13254c:
    cmp r12, rax
a_13254f:
    .byte 0x0f, 0x85
    .long a_131f1c - . - 4
a_132555:
    add rbx, r12
a_132558:
    test r15, r15
a_13255b:
    .byte 0x74
    .byte (a_13259f - . - 1) & 0xff
a_13255d:
    mov eax, 0xfffffffe
a_132562:
    xor edx, edx
a_132564:
    cmp qword ptr [rsp + 0x58], rax
a_132569:
    lea rcx, [rsp + 0x58]
a_13256e:
    cmovbe rcx, rdx
a_132572:
    cmp qword ptr [rsp + 0x108], rax
a_13257a:
    .byte 0x76
    .byte (a_13258b - . - 1) & 0xff
a_13257c:
    lea rdx, [rsp + 0x60]
a_132581:
    lea rsi, [rsp + 0x108]
a_132589:
    .byte 0xeb
    .byte (a_13258f - . - 1) & 0xff
a_13258b:
    xor edx, edx
a_13258d:
    xor esi, esi
a_13258f:
    lea rdi, [rsp + 0x84]
a_132597:
    call a_12bdb6
a_13259c:
    mov r14d, eax
a_13259f:
    mov eax, dword ptr [rsp + 0x138]
a_1325a6:
    mov rcx, r15
a_1325a9:
    movzx r8d, r14w
a_1325ad:
    mov edx, ebp
a_1325af:
    mov rdi, r13
a_1325b2:
    push rax
a_1325b3:
    push qword ptr [rsp + 0x138]
a_1325ba:
    mov eax, dword ptr [rsp + 0x48]
a_1325be:
    push rax
a_1325bf:
    push qword ptr [rsp + 0x70]
a_1325c3:
    movzx eax, word ptr [rsp + 0x76]
a_1325c8:
    push rax
a_1325c9:
    movzx eax, word ptr [rsp + 0x7c]
a_1325ce:
    push rax
a_1325cf:
    movzx eax, word ptr [rsp + 0x46]
a_1325d4:
    push rax
a_1325d5:
    movzx eax, word ptr [rsp + 0x60]
a_1325da:
    push rax
a_1325db:
    mov eax, dword ptr [rsp + 0x150]
a_1325e2:
    push rax
a_1325e3:
    push qword ptr [rsp + 0xa8]
a_1325ea:
    push qword ptr [rsp + 0x158]
a_1325f1:
    movzx eax, word ptr [rsp + 0x94]
a_1325f9:
    push rax
a_1325fa:
    mov r9, qword ptr [rsp + 0xa0]
a_132602:
    mov rsi, qword ptr [rsp + 0x68]
a_132607:
    call a_12c172
a_13260c:
    add rsp, 0x60
a_132610:
    test eax, eax
a_132612:
    mov r15d, eax
a_132615:
    .byte 0x74
    .byte (a_132625 - . - 1) & 0xff
a_132617:
    inc dword ptr [r13 + 0x10]
a_13261b:
    mov qword ptr [r13], rbx
a_13261f:
    mov r15d, 1
a_132625:
    add rsp, 0xc8
a_13262c:
    mov eax, r15d
a_13262f:
    pop rbx
a_132630:
    pop rbp
a_132631:
    pop r12
a_132633:
    pop r13
a_132635:
    pop r14
a_132637:
    pop r15
a_132639:
    ret
