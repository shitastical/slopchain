/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_197184, "ax"
    .globl f_bad_request_http_access
f_bad_request_http_access:
    .globl a_197184
a_197184:
    endbr64
a_197188:
    push r14
a_19718a:
    push r13
a_19718c:
    push r12
a_19718e:
    push rbp
a_19718f:
    push rbx
a_197190:
    mov ebp, edi
a_197192:
    sub rsp, 0x400
a_197199:
    test rdx, rdx
a_19719c:
    mov rbx, qword ptr [rip + 0x2169]
a_1971a3:
    mov r12d, esi
a_1971a6:
    mov r14, rdx
a_1971a9:
    .byte 0x0f, 0x84
    .long a_197284 - . - 4
a_1971af:
    mov rdi, rdx
a_1971b2:
    call qword ptr [rip + 0x2274]
a_1971b8:
    cmp r12d, 0x194
a_1971bf:
    mov r9, rax
a_1971c2:
    .byte 0x0f, 0x84
    .long a_19736f - . - 4
a_1971c8:
    .byte 0x0f, 0x8f
    .long a_197295 - . - 4
a_1971ce:
    cmp r12d, 0xc8
a_1971d5:
    .byte 0x0f, 0x84
    .long a_197317 - . - 4
a_1971db:
    cmp r12d, 0x190
a_1971e2:
    .byte 0x0f, 0x85
    .long a_19735c - . - 4
a_1971e8:
    mov r13, rsp
a_1971eb:
    lea r8, [rip + d_198a94]
a_1971f2:
    mov ecx, 0x190
a_1971f7:
    lea rdx, [rip + d_198acc]
a_1971fe:
    mov esi, 0x400
a_197203:
    mov rdi, r13
a_197206:
    xor eax, eax
a_197208:
    call rbx
a_19720a:
    mov rdi, r13
a_19720d:
    call qword ptr [rip + 0x2219]
a_197213:
    mov rdi, r14
a_197216:
    mov rbx, rax
a_197219:
    call qword ptr [rip + 0x220d]
a_19721f:
    add eax, ebx
a_197221:
    lea ebx, [rax + 2]
a_197224:
    add eax, 3
a_197227:
    movsxd rdi, eax
a_19722a:
    call a_198684
a_19722f:
    mov rsi, r13
a_197232:
    mov r12, rax
a_197235:
    mov rdi, rax
a_197238:
    call qword ptr [rip + d_1992f4]
a_19723e:
    lea rsi, [rip + d_198b7f]
a_197245:
    mov rdi, r12
a_197248:
    call qword ptr [rip + d_199364]
a_19724e:
    mov rsi, r14
a_197251:
    mov rdi, r12
a_197254:
    call qword ptr [rip + d_199364]
a_19725a:
    movsxd rdx, ebx
a_19725d:
    mov rsi, r12
a_197260:
    mov edi, ebp
a_197262:
    xor ecx, ecx
a_197264:
    call qword ptr [rip + d_199374]
a_19726a:
    mov rdi, r12
a_19726d:
    call qword ptr [rip + d_19945c]
a_197273:
    add rsp, 0x400
a_19727a:
    pop rbx
a_19727b:
    pop rbp
a_19727c:
    pop r12
a_19727e:
    pop r13
a_197280:
    pop r14
a_197282:
    ret
    .byte 0x90
a_197284:
    cmp esi, 0x194
a_19728a:
    .byte 0x0f, 0x84
    .long a_19736c - . - 4
a_197290:
    .byte 0x7e
    .byte (a_19730c - . - 1) & 0xff
a_197292:
    xor r9d, r9d
a_197295:
    cmp r12d, 0x195
a_19729c:
    lea r8, [rip + d_198aaa]
a_1972a3:
    .byte 0x0f, 0x85
    .long a_19735c - . - 4
a_1972a9:
    mov r13, rsp
a_1972ac:
    xor eax, eax
a_1972ae:
    mov ecx, r12d
a_1972b1:
    lea rdx, [rip + d_198acc]
a_1972b8:
    mov esi, 0x400
a_1972bd:
    mov rdi, r13
a_1972c0:
    call rbx
a_1972c2:
    test r14, r14
a_1972c5:
    .byte 0x0f, 0x85
    .long a_19720a - . - 4
a_1972cb:
    mov rdi, r13
a_1972ce:
    call qword ptr [rip + 0x2158]
a_1972d4:
    lea ebx, [rax + 2]
a_1972d7:
    add eax, 3
a_1972da:
    movsxd rdi, eax
a_1972dd:
    call a_198684
a_1972e2:
    mov rsi, r13
a_1972e5:
    mov r12, rax
a_1972e8:
    mov rdi, rax
a_1972eb:
    call qword ptr [rip + d_1992f4]
a_1972f1:
    lea rsi, [rip + d_198b7f]
a_1972f8:
    mov rdi, r12
a_1972fb:
    call qword ptr [rip + d_199364]
a_197301:
    .byte 0xe9
    .long a_19725a - . - 4
    .byte 0x66, 0x0f, 0x1f, 0x44, 0x00, 0x00
a_19730c:
    cmp esi, 0xc8
a_197312:
    .byte 0x75
    .byte (a_197324 - . - 1) & 0xff
a_197314:
    xor r9d, r9d
a_197317:
    lea r8, [rip + d_198a91]
a_19731e:
    .byte 0xeb
    .byte (a_1972a9 - . - 1) & 0xff
    .byte 0x0f, 0x1f, 0x40, 0x00
a_197324:
    cmp esi, 0x190
a_19732a:
    .byte 0x75
    .byte (a_197356 - . - 1) & 0xff
a_19732c:
    mov r13, rsp
a_19732f:
    xor r9d, r9d
a_197332:
    lea r8, [rip + d_198a94]
a_197339:
    mov ecx, 0x190
a_19733e:
    lea rdx, [rip + d_198acc]
a_197345:
    mov esi, 0x400
a_19734a:
    mov rdi, r13
a_19734d:
    xor eax, eax
a_19734f:
    call rbx
a_197351:
    .byte 0xe9
    .long a_1972cb - . - 4
a_197356:
    xor r9d, r9d
a_197359:
    nop dword ptr [rax]
a_19735c:
    lea r8, [rip + d_198abd]
a_197363:
    .byte 0xe9
    .long a_1972a9 - . - 4
    .byte 0x0f, 0x1f, 0x40, 0x00
a_19736c:
    xor r9d, r9d
a_19736f:
    lea r8, [rip + d_198aa0]
a_197376:
    .byte 0xe9
    .long a_1972a9 - . - 4
