/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1281db, "ax"
    .globl f_web_client_ssl_bypass_init
f_web_client_ssl_bypass_init:
    .globl a_1281db
a_1281db:
    endbr64
a_1281df:
    push r13
a_1281e1:
    push r12
a_1281e3:
    push rbp
a_1281e4:
    sub rsp, 0x120
a_1281eb:
    cmp byte ptr [rip + 0xbcbae], 0
a_1281f2:
    .byte 0x74
    .byte (a_128222 - . - 1) & 0xff
a_1281f4:
    lea rbp, [rsp + 0x20]
a_1281f9:
    lea rdx, [rip + d_188cae]
a_128200:
    mov rdi, rbp
a_128203:
    mov esi, 0x100
a_128208:
    xor eax, eax
a_12820a:
    call qword ptr [rip + d_18a668]
a_128210:
    mov rsi, rbp
a_128213:
    mov edi, 5
a_128218:
    call a_11b1fb
a_12821d:
    .byte 0xe9
    .long a_12834a - . - 4
a_128222:
    mov rdi, qword ptr [rip + d_18a970]
a_128229:
    lea rdx, [rip + d_188ce4]
a_128230:
    lea rsi, [rip + d_188cf8]
a_128237:
    call a_11e562
a_12823c:
    mov rdi, qword ptr [rip + d_18a970]
a_128243:
    lea rdx, [rip + d_188d03]
a_12824a:
    lea rsi, [rip + d_188d27]
a_128251:
    mov rbp, rax
a_128254:
    call a_11e562
a_128259:
    test rbp, rbp
a_12825c:
    mov r12, rax
a_12825f:
    .byte 0x0f, 0x84
    .long a_12834a - . - 4
a_128265:
    test rax, rax
a_128268:
    .byte 0x0f, 0x84
    .long a_12834a - . - 4
a_12826e:
    mov edx, 2
a_128273:
    lea rsi, [rip + d_1853f1]
a_12827a:
    mov rdi, rax
a_12827d:
    call qword ptr [rip + d_18a430]
a_128283:
    test rax, rax
a_128286:
    mov r13, rax
a_128289:
    .byte 0x0f, 0x84
    .long a_12834a - . - 4
a_12828f:
    mov rdi, qword ptr [rip + d_18a9d0]
a_128296:
    mov rsi, r12
a_128299:
    call qword ptr [rip + d_18a450]
a_12829f:
    mov qword ptr [rsp + 0x20], 0
a_1282a8:
    xor ecx, ecx
a_1282aa:
    mov r12, rax
a_1282ad:
    lea rax, [rip + d_127796]
a_1282b4:
    mov qword ptr [rsp + 8], rax
a_1282b9:
    lea rax, [rsp + 8]
a_1282be:
    mov qword ptr [rsp + 0x28], rax
a_1282c3:
    lea rdx, [rsp + 0x20]
a_1282c8:
    mov rsi, r12
a_1282cb:
    mov rdi, r13
a_1282ce:
    call qword ptr [rip + d_18a480]
a_1282d4:
    mov rdi, rbp
a_1282d7:
    mov edx, 1
a_1282dc:
    lea rsi, [rip + d_188d3b]
a_1282e3:
    call qword ptr [rip + d_18a430]
a_1282e9:
    test rax, rax
a_1282ec:
    mov rdi, rax
a_1282ef:
    .byte 0x74
    .byte (a_12834a - . - 1) & 0xff
a_1282f1:
    mov qword ptr [rsp + 0x10], r12
a_1282f6:
    xor ecx, ecx
a_1282f8:
    xor esi, esi
a_1282fa:
    lea rdx, [rsp + 0x10]
a_1282ff:
    call qword ptr [rip + d_18a480]
a_128305:
    mov rdi, rbp
a_128308:
    mov edx, 1
a_12830d:
    lea rsi, [rip + d_188d63]
a_128314:
    call qword ptr [rip + d_18a430]
a_12831a:
    test rax, rax
a_12831d:
    mov rdi, rax
a_128320:
    .byte 0x74
    .byte (a_128343 - . - 1) & 0xff
a_128322:
    lea rax, [rsp + 4]
a_128327:
    mov dword ptr [rsp + 4], 0xc00
a_12832f:
    mov qword ptr [rsp + 0x18], rax
a_128334:
    lea rdx, [rsp + 0x18]
a_128339:
    xor ecx, ecx
a_12833b:
    xor esi, esi
a_12833d:
    call qword ptr [rip + d_18a480]
a_128343:
    mov byte ptr [rip + 0xbca56], 1
a_12834a:
    add rsp, 0x120
a_128351:
    pop rbp
a_128352:
    pop r12
a_128354:
    pop r13
a_128356:
    ret
