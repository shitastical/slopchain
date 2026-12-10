/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12ce8f, "ax"
    .globl f_sub_12ce8f
f_sub_12ce8f:
    .globl a_12ce8f
a_12ce8f:
    push r15
a_12ce91:
    push r14
a_12ce93:
    push r13
a_12ce95:
    push r12
a_12ce97:
    push rbp
a_12ce98:
    push rbx
a_12ce99:
    sub rsp, 0x78
a_12ce9d:
    mov rbp, 0xffffffffffffffeb
a_12cea4:
    mov qword ptr [rsp + 0x30], rdi
a_12cea9:
    movsxd rdi, edx
a_12ceac:
    mov qword ptr [rsp + 8], rsi
a_12ceb1:
    mov rbx, rdi
a_12ceb4:
    mov esi, 4
a_12ceb9:
    call qword ptr [rip + d_18a688]
a_12cebf:
    test rax, rax
a_12cec2:
    .byte 0x0f, 0x84
    .long a_12d3f0 - . - 4
a_12cec8:
    mov r13, rax
a_12cecb:
    mov rax, qword ptr [rsp + 0x30]
a_12ced0:
    mov r12, qword ptr [rax + 0x68]
a_12ced4:
    mov dword ptr [rax + 0x14], 2
a_12cedb:
    mov rdi, qword ptr [r12 + 0x70]
a_12cee0:
    test rdi, rdi
a_12cee3:
    .byte 0x75
    .byte (a_12cf0a - . - 1) & 0xff
a_12cee5:
    mov dword ptr [rsp + 0x18], 0
a_12ceed:
    xor ebp, ebp
a_12ceef:
    mov qword ptr [rsp + 0x10], 0
a_12cef8:
    xor ecx, ecx
a_12cefa:
    mov qword ptr [rsp + 0x48], 0
a_12cf03:
    xor eax, eax
a_12cf05:
    .byte 0xe9
    .long a_12d05e - . - 4
a_12cf0a:
    xor edx, edx
a_12cf0c:
    xor esi, esi
a_12cf0e:
    call qword ptr [rip + d_18a528]
a_12cf14:
    test eax, eax
a_12cf16:
    .byte 0x74
    .byte (a_12cee5 - . - 1) & 0xff
a_12cf18:
    mov rdi, r13
a_12cf1b:
    mov rbp, 0xfffffffffffffffd
a_12cf22:
    call qword ptr [rip + d_18a690]
a_12cf28:
    .byte 0xe9
    .long a_12d3f0 - . - 4
a_12cf2d:
    mov rcx, r14
a_12cf30:
    mov rdi, qword ptr [rsp + 8]
a_12cf35:
    mov rsi, rdx
a_12cf38:
    shl rsi, 5
a_12cf3c:
    mov eax, edx
a_12cf3e:
    cmp dword ptr [rdi + rsi + 8], 0
a_12cf43:
    .byte 0x0f, 0x85
    .long a_12d075 - . - 4
a_12cf49:
    mov rax, qword ptr [rsp + 8]
a_12cf4e:
    add r14, qword ptr [rax + rsi + 0x18]
a_12cf53:
    lea eax, [rdx + 1]
a_12cf56:
    inc rdx
a_12cf59:
    cmp ebx, edx
a_12cf5b:
    .byte 0x7f
    .byte (a_12cf2d - . - 1) & 0xff
a_12cf5d:
    mov qword ptr [rsp + 0x58], r14
a_12cf62:
    cdqe
a_12cf64:
    sub rbp, rax
a_12cf67:
    lea rcx, [rbp + rax]
a_12cf6c:
    cmp ebx, eax
a_12cf6e:
    mov qword ptr [rsp + 0x60], rcx
a_12cf73:
    mov dword ptr [rsp + 0x18], eax
a_12cf77:
    .byte 0x0f, 0x8f
    .long a_12d082 - . - 4
a_12cf7d:
    mov rax, qword ptr [rsp + 0x30]
a_12cf82:
    mov esi, 0x1000
a_12cf87:
    mov edi, 1
a_12cf8c:
    mov rbp, 0xffffffffffffffeb
a_12cf93:
    mov rax, qword ptr [rax + 0x68]
a_12cf97:
    mov qword ptr [rsp + 0x50], rax
a_12cf9c:
    call qword ptr [rip + d_18a688]
a_12cfa2:
    test rax, rax
a_12cfa5:
    mov qword ptr [rsp + 0x38], rax
a_12cfaa:
    .byte 0x0f, 0x84
    .long a_12d03b - . - 4
a_12cfb0:
    mov rax, qword ptr [rsp + 0x10]
a_12cfb5:
    mov qword ptr [rsp + 0x28], r14
a_12cfba:
    xor ebp, ebp
a_12cfbc:
    mov qword ptr [rsp + 0x40], rax
a_12cfc1:
    mov rax, qword ptr [rsp + 0x58]
a_12cfc6:
    mov qword ptr [rsp + 0x20], rax
a_12cfcb:
    cmp qword ptr [rsp + 0x40], 0
a_12cfd1:
    .byte 0x7e
    .byte (a_12d030 - . - 1) & 0xff
a_12cfd3:
    mov rax, qword ptr [rsp + 0x50]
a_12cfd8:
    mov r15d, 0x1000
a_12cfde:
    cmp qword ptr [rsp + 0x40], 0x1000
a_12cfe7:
    cmovb r15, qword ptr [rsp + 0x40]
a_12cfed:
    mov rcx, qword ptr [rax + 0x70]
a_12cff1:
    test rcx, rcx
a_12cff4:
    .byte 0x0f, 0x84
    .long a_12d178 - . - 4
a_12cffa:
    cmp r15, 0x1000
a_12d001:
    .byte 0x0f, 0x8f
    .long a_12d1d7 - . - 4
a_12d007:
    mov rsi, qword ptr [rsp + 0x28]
a_12d00c:
    mov qword ptr [rsp + 0x68], rcx
a_12d011:
    xor edx, edx
a_12d013:
    mov rdi, rcx
a_12d016:
    call qword ptr [rip + d_18a528]
a_12d01c:
    mov rcx, qword ptr [rsp + 0x68]
a_12d021:
    test eax, eax
a_12d023:
    .byte 0x0f, 0x84
    .long a_12d110 - . - 4
a_12d029:
    mov rbp, 0xffffffffffffffe5
a_12d030:
    mov rdi, qword ptr [rsp + 0x38]
a_12d035:
    call qword ptr [rip + d_18a690]
a_12d03b:
    cmp qword ptr [rsp + 0x10], rbp
a_12d040:
    .byte 0x0f, 0x85
    .long a_12d3ce - . - 4
a_12d046:
    mov rax, qword ptr [rsp + 0x58]
a_12d04b:
    mov rsi, qword ptr [rsp + 0x10]
a_12d050:
    add rax, qword ptr [rsp + 0x10]
a_12d055:
    mov rbp, qword ptr [rsp + 0x60]
a_12d05a:
    lea rcx, [r14 + rsi]
a_12d05e:
    cmp dword ptr [rsp + 0x18], ebx
a_12d062:
    .byte 0x0f, 0x8d
    .long a_12d207 - . - 4
a_12d068:
    movsxd rdx, dword ptr [rsp + 0x18]
a_12d06d:
    mov r14, rax
a_12d070:
    .byte 0xe9
    .long a_12cf30 - . - 4
a_12d075:
    mov qword ptr [rsp + 0x58], r14
a_12d07a:
    mov r14, rcx
a_12d07d:
    .byte 0xe9
    .long a_12cf62 - . - 4
a_12d082:
    mov rsi, qword ptr [rsp + 8]
a_12d087:
    mov rdx, rax
a_12d08a:
    shl rdx, 5
a_12d08e:
    cmp dword ptr [rsi + rdx + 8], 1
a_12d093:
    .byte 0x75
    .byte (a_12d0b8 - . - 1) & 0xff
a_12d095:
    mov rsi, qword ptr [rsp + 8]
a_12d09a:
    mov dword ptr [r13 + rax*4], 1
a_12d0a3:
    inc rax
a_12d0a6:
    mov rdx, qword ptr [rsi + rdx + 0x18]
a_12d0ab:
    add qword ptr [rsp + 0x48], rdx
a_12d0b0:
    add r14, rdx
a_12d0b3:
    .byte 0xe9
    .long a_12cf67 - . - 4
a_12d0b8:
    movsxd rdx, eax
a_12d0bb:
    lea rax, [rdx*4]
a_12d0c3:
    cmp ebx, edx
a_12d0c5:
    mov dword ptr [rsp + 0x18], edx
a_12d0c9:
    .byte 0x0f, 0x8e
    .long a_12cf7d - . - 4
a_12d0cf:
    mov rcx, qword ptr [rsp + 8]
a_12d0d4:
    cmp dword ptr [rcx + rax*8 + 8], 2
a_12d0d9:
    .byte 0x0f, 0x85
    .long a_12cf7d - . - 4
a_12d0df:
    mov rcx, qword ptr [rsp + 8]
a_12d0e4:
    inc rdx
a_12d0e7:
    mov rsi, qword ptr [rcx + rax*8 + 0x18]
a_12d0ec:
    mov rcx, qword ptr [r12 + 0x20]
a_12d0f1:
    add qword ptr [rsp + 0x10], rsi
a_12d0f6:
    mov ecx, dword ptr [rcx + rax]
a_12d0f9:
    add rax, 4
a_12d0fd:
    add rcx, qword ptr [r12]
a_12d101:
    .byte 0x0f, 0x84
    .long a_12cf18 - . - 4
a_12d107:
    mov edi, dword ptr [rsp + 0x48]
a_12d10b:
    sub dword ptr [rcx + 0x2a], edi
a_12d10e:
    .byte 0xeb
    .byte (a_12d0c3 - . - 1) & 0xff
a_12d110:
    mov rdi, qword ptr [rsp + 0x38]
a_12d115:
    mov qword ptr [rsp + 0x68], rcx
a_12d11a:
    mov rdx, r15
a_12d11d:
    mov esi, 1
a_12d122:
    call qword ptr [rip + d_18a570]
a_12d128:
    cmp r15, rax
a_12d12b:
    .byte 0x0f, 0x85
    .long a_12d1e3 - . - 4
a_12d131:
    mov rsi, qword ptr [rsp + 0x20]
a_12d136:
    xor edx, edx
a_12d138:
    mov rdi, qword ptr [rsp + 0x68]
a_12d13d:
    call qword ptr [rip + d_18a528]
a_12d143:
    test eax, eax
a_12d145:
    .byte 0x0f, 0x85
    .long a_12d029 - . - 4
a_12d14b:
    mov rcx, qword ptr [rsp + 0x68]
a_12d150:
    mov rdx, r15
a_12d153:
    mov rdi, qword ptr [rsp + 0x38]
a_12d158:
    mov esi, 1
a_12d15d:
    call qword ptr [rip + d_18a530]
a_12d163:
    cmp r15, rax
a_12d166:
    .byte 0x0f, 0x84
    .long a_12d3d9 - . - 4
a_12d16c:
    mov rbp, 0xffffffffffffffe3
a_12d173:
    .byte 0xe9
    .long a_12d030 - . - 4
a_12d178:
    mov rax, qword ptr [rsp + 0x50]
a_12d17d:
    mov rsi, qword ptr [rax + 0x80]
a_12d184:
    test rsi, rsi
a_12d187:
    .byte 0x74
    .byte (a_12d1fb - . - 1) & 0xff
a_12d189:
    mov rcx, qword ptr [rsp + 0x28]
a_12d18e:
    cmp qword ptr [rsp + 0x20], rcx
a_12d193:
    mov rdx, qword ptr [rax + 0x88]
a_12d19a:
    cmovae rcx, qword ptr [rsp + 0x20]
a_12d1a0:
    lea rax, [rsi + rdx]
a_12d1a4:
    cmp rdx, rcx
a_12d1a7:
    .byte 0x72
    .byte (a_12d1ef - . - 1) & 0xff
a_12d1a9:
    mov rcx, qword ptr [rsp + 0x20]
a_12d1ae:
    lea rdi, [rsi + rcx]
a_12d1b2:
    add rsi, qword ptr [rsp + 0x28]
a_12d1b7:
    lea rdx, [rdi + r15]
a_12d1bb:
    cmp rax, rdx
a_12d1be:
    .byte 0x72
    .byte (a_12d1ef - . - 1) & 0xff
a_12d1c0:
    lea rdx, [rsi + r15]
a_12d1c4:
    cmp rax, rdx
a_12d1c7:
    .byte 0x72
    .byte (a_12d1ef - . - 1) & 0xff
a_12d1c9:
    mov rdx, r15
a_12d1cc:
    call qword ptr [rip + d_18a648]
a_12d1d2:
    .byte 0xe9
    .long a_12d3d9 - . - 4
a_12d1d7:
    mov rbp, 0xffffffffffffffe6
a_12d1de:
    .byte 0xe9
    .long a_12d030 - . - 4
a_12d1e3:
    mov rbp, 0xffffffffffffffe4
a_12d1ea:
    .byte 0xe9
    .long a_12d030 - . - 4
a_12d1ef:
    mov rbp, 0xfffffffffffffff6
a_12d1f6:
    .byte 0xe9
    .long a_12d030 - . - 4
a_12d1fb:
    mov rbp, 0xffffffffffffffed
a_12d202:
    .byte 0xe9
    .long a_12d03b - . - 4
a_12d207:
    mov rax, qword ptr [rsp + 0x30]
a_12d20c:
    xor r15d, r15d
a_12d20f:
    mov rsi, qword ptr [rsp + 0x30]
a_12d214:
    mov rdi, qword ptr [rsp + 0x48]
a_12d219:
    sub qword ptr [rax], rdi
a_12d21c:
    mov eax, ebx
a_12d21e:
    sub eax, ebp
a_12d220:
    mov dword ptr [rsi + 0x10], eax
a_12d223:
    cmp ebx, r15d
a_12d226:
    .byte 0x0f, 0x8e
    .long a_12d34f - . - 4
a_12d22c:
    movsxd rcx, r15d
a_12d22f:
    cmp ebx, ecx
a_12d231:
    mov esi, ecx
a_12d233:
    .byte 0x7e
    .byte (a_12d240 - . - 1) & 0xff
a_12d235:
    inc rcx
a_12d238:
    cmp dword ptr [r13 + rcx*4 - 4], 0
a_12d23e:
    .byte 0x74
    .byte (a_12d22f - . - 1) & 0xff
a_12d240:
    movsxd rdx, esi
a_12d243:
    mov rax, rdx
a_12d246:
    cmp ebx, eax
a_12d248:
    mov r15d, eax
a_12d24b:
    .byte 0x7e
    .byte (a_12d258 - . - 1) & 0xff
a_12d24d:
    inc rax
a_12d250:
    cmp dword ptr [r13 + rax*4 - 4], 0
a_12d256:
    .byte 0x75
    .byte (a_12d246 - . - 1) & 0xff
a_12d258:
    cmp ebx, esi
a_12d25a:
    .byte 0x74
    .byte (a_12d223 - . - 1) & 0xff
a_12d25c:
    mov rax, qword ptr [r12 + 0x20]
a_12d261:
    xor r14d, r14d
a_12d264:
    cmp ebx, r15d
a_12d267:
    mov r8d, dword ptr [rax + rdx*4]
a_12d26b:
    .byte 0x0f, 0x84
    .long a_12d342 - . - 4
a_12d271:
    movsxd rdx, r15d
a_12d274:
    mov rdi, qword ptr [r12]
a_12d278:
    mov esi, dword ptr [rax + rdx*4]
a_12d27b:
    lea r9, [rdx*4]
a_12d283:
    mov r14, qword ptr [r12 + 8]
a_12d288:
    mov dword ptr [rsp + 8], esi
a_12d28c:
    sub r14, rsi
a_12d28f:
    add rsi, rdi
a_12d292:
    .byte 0x0f, 0x84
    .long a_12d342 - . - 4
a_12d298:
    test r8, r8
a_12d29b:
    .byte 0x75
    .byte (a_12d2e8 - . - 1) & 0xff
a_12d29d:
    mov qword ptr [rsp + 0x18], r9
a_12d2a2:
    mov rdx, r14
a_12d2a5:
    mov qword ptr [rsp + 0x10], r8
a_12d2aa:
    call qword ptr [rip + d_18a648]
a_12d2b0:
    mov rdi, qword ptr [r12]
a_12d2b4:
    mov rsi, r14
a_12d2b7:
    call qword ptr [rip + d_18a680]
a_12d2bd:
    mov r8, qword ptr [rsp + 0x10]
a_12d2c2:
    mov r9, qword ptr [rsp + 0x18]
a_12d2c7:
    mov qword ptr [r12], rax
a_12d2cb:
    mov eax, r15d
a_12d2ce:
    cmp ebx, eax
a_12d2d0:
    .byte 0x7e
    .byte (a_12d342 - . - 1) & 0xff
a_12d2d2:
    mov rdx, qword ptr [r12 + 0x20]
a_12d2d7:
    inc eax
a_12d2d9:
    mov ecx, dword ptr [rsp + 8]
a_12d2dd:
    add rdx, r9
a_12d2e0:
    add r9, 4
a_12d2e4:
    sub dword ptr [rdx], ecx
a_12d2e6:
    .byte 0xeb
    .byte (a_12d2ce - . - 1) & 0xff
a_12d2e8:
    test rsi, rsi
a_12d2eb:
    mov qword ptr [rsp + 0x20], r9
a_12d2f0:
    mov dword ptr [rsp + 0x18], r8d
a_12d2f5:
    .byte 0x74
    .byte (a_12d342 - . - 1) & 0xff
a_12d2f7:
    mov rax, r8
a_12d2fa:
    imul rax, r14
a_12d2fe:
    test rax, rax
a_12d301:
    .byte 0x74
    .byte (a_12d342 - . - 1) & 0xff
a_12d303:
    mov qword ptr [rsp + 0x10], r8
a_12d308:
    add rdi, r8
a_12d30b:
    mov rdx, r14
a_12d30e:
    call qword ptr [rip + d_18a648]
a_12d314:
    mov r10d, dword ptr [rsp + 0x18]
a_12d319:
    mov eax, r15d
a_12d31c:
    sub r10d, dword ptr [rsp + 8]
a_12d321:
    mov r8, qword ptr [rsp + 0x10]
a_12d326:
    mov r9, qword ptr [rsp + 0x20]
a_12d32b:
    cmp ebx, eax
a_12d32d:
    .byte 0x7e
    .byte (a_12d342 - . - 1) & 0xff
a_12d32f:
    mov rdx, qword ptr [r12 + 0x20]
a_12d334:
    inc eax
a_12d336:
    add rdx, r9
a_12d339:
    add r9, 4
a_12d33d:
    add dword ptr [rdx], r10d
a_12d340:
    .byte 0xeb
    .byte (a_12d32b - . - 1) & 0xff
a_12d342:
    add r8, r14
a_12d345:
    mov qword ptr [r12 + 8], r8
a_12d34a:
    .byte 0xe9
    .long a_12d223 - . - 4
a_12d34f:
    xor edi, edi
a_12d351:
    xor eax, eax
a_12d353:
    cmp ebx, eax
a_12d355:
    .byte 0x7e
    .byte (a_12d3c0 - . - 1) & 0xff
a_12d357:
    cmp dword ptr [r13 + rax*4], 0
a_12d35d:
    mov esi, eax
a_12d35f:
    .byte 0x75
    .byte (a_12d36f - . - 1) & 0xff
a_12d361:
    lea esi, [rax + 1]
a_12d364:
    inc rax
a_12d367:
    cmp ebx, eax
a_12d369:
    .byte 0x7f
    .byte (a_12d357 - . - 1) & 0xff
a_12d36b:
    cmp ebx, esi
a_12d36d:
    .byte 0x74
    .byte (a_12d3c0 - . - 1) & 0xff
a_12d36f:
    movsxd rdx, esi
a_12d372:
    mov rcx, rdx
a_12d375:
    cmp ebx, ecx
a_12d377:
    movsxd rax, ecx
a_12d37a:
    .byte 0x7f
    .byte (a_12d38c - . - 1) & 0xff
a_12d37c:
    movsxd rcx, eax
a_12d37f:
    shl rdx, 2
a_12d383:
    shl rcx, 2
a_12d387:
    mov r8d, eax
a_12d38a:
    .byte 0xeb
    .byte (a_12d399 - . - 1) & 0xff
a_12d38c:
    inc rcx
a_12d38f:
    cmp dword ptr [r13 + rcx*4 - 4], 0
a_12d395:
    .byte 0x75
    .byte (a_12d375 - . - 1) & 0xff
a_12d397:
    .byte 0xeb
    .byte (a_12d37c - . - 1) & 0xff
a_12d399:
    cmp ebx, r8d
a_12d39c:
    .byte 0x7e
    .byte (a_12d3b8 - . - 1) & 0xff
a_12d39e:
    mov r9, qword ptr [r12 + 0x20]
a_12d3a3:
    inc r8d
a_12d3a6:
    mov r10d, dword ptr [r9 + rcx]
a_12d3aa:
    add rcx, 4
a_12d3ae:
    mov dword ptr [r9 + rdx], r10d
a_12d3b2:
    add rdx, 4
a_12d3b6:
    .byte 0xeb
    .byte (a_12d399 - . - 1) & 0xff
a_12d3b8:
    mov edx, eax
a_12d3ba:
    sub edx, esi
a_12d3bc:
    add edi, edx
a_12d3be:
    .byte 0xeb
    .byte (a_12d353 - . - 1) & 0xff
a_12d3c0:
    sub ebx, edi
a_12d3c2:
    movsxd rbx, ebx
a_12d3c5:
    shl rbx, 2
a_12d3c9:
    mov qword ptr [r12 + 0x28], rbx
a_12d3ce:
    mov rdi, r13
a_12d3d1:
    call qword ptr [rip + d_18a690]
a_12d3d7:
    .byte 0xeb
    .byte (a_12d3f0 - . - 1) & 0xff
a_12d3d9:
    add qword ptr [rsp + 0x20], r15
a_12d3de:
    add rbp, r15
a_12d3e1:
    add qword ptr [rsp + 0x28], r15
a_12d3e6:
    sub qword ptr [rsp + 0x40], r15
a_12d3eb:
    .byte 0xe9
    .long a_12cfcb - . - 4
a_12d3f0:
    add rsp, 0x78
a_12d3f4:
    mov rax, rbp
a_12d3f7:
    pop rbx
a_12d3f8:
    pop rbp
a_12d3f9:
    pop r12
a_12d3fb:
    pop r13
a_12d3fd:
    pop r14
a_12d3ff:
    pop r15
a_12d401:
    ret
