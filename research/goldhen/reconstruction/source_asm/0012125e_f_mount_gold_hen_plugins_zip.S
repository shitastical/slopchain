/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12125e, "ax"
    .globl f_mount_gold_hen_plugins_zip
f_mount_gold_hen_plugins_zip:
a_12125e:
    endbr64
a_121262:
    push r15
a_121264:
    push r14
a_121266:
    push r13
a_121268:
    push r12
a_12126a:
    push rbp
a_12126b:
    push rbx
a_12126c:
    sub rsp, 0x118
a_121273:
    mov rbx, rdi
a_121276:
    mov rbp, qword ptr [rip + d_18a4b8]
a_12127d:
    call qword ptr [rip + d_18a468]
a_121283:
    mov rdi, rax
a_121286:
    call rbp
a_121288:
    cmp dword ptr [rbx], 0
a_12128b:
    lea rbp, [rsp + 0x10]
a_121290:
    mov r14, rax
a_121293:
    .byte 0x74
    .byte (a_121314 - . - 1) & 0xff
a_121295:
    lea r15, [rip + d_184d53]
a_12129c:
    xor eax, eax
a_12129e:
    mov rdi, r15
a_1212a1:
    lea r12, [rip + d_187bd1]
a_1212a8:
    call a_127a03
a_1212ad:
    lea rdi, [rip + d_184d66]
a_1212b4:
    xor eax, eax
a_1212b6:
    call a_127a03
a_1212bb:
    lea rdi, [rip + d_184d7d]
a_1212c2:
    xor eax, eax
a_1212c4:
    call a_127a03
a_1212c9:
    lea rdi, [rip + d_187b59]
a_1212d0:
    xor eax, eax
a_1212d2:
    call a_127a03
a_1212d7:
    lea rdx, [rip + d_187b74]
a_1212de:
    mov esi, 0x100
a_1212e3:
    mov rdi, rbp
a_1212e6:
    xor eax, eax
a_1212e8:
    call qword ptr [rip + d_18a668]
a_1212ee:
    mov rsi, rbp
a_1212f1:
    mov edi, 4
a_1212f6:
    call a_11b1fb
a_1212fb:
    lea rdi, [rip + d_187b88]
a_121302:
    call a_1210e4
a_121307:
    test rax, rax
a_12130a:
    mov rdi, rax
a_12130d:
    .byte 0x75
    .byte (a_121330 - . - 1) & 0xff
a_12130f:
    .byte 0xe9
    .long a_1213f6 - . - 4
a_121314:
    call a_12110a
a_121319:
    cmp dword ptr [rbx], 0
a_12131c:
    .byte 0x0f, 0x85
    .long a_121295 - . - 4
a_121322:
    cmp eax, 1
a_121325:
    .byte 0x0f, 0x85
    .long a_12141c - . - 4
a_12132b:
    .byte 0xe9
    .long a_121295 - . - 4
a_121330:
    mov qword ptr [rsp + 8], rax
a_121335:
    call a_121122
a_12133a:
    mov rdi, qword ptr [rsp + 8]
a_12133f:
    mov r13, rax
a_121342:
    call qword ptr [rip + d_18a3c8]
a_121348:
    test r13, r13
a_12134b:
    .byte 0x0f, 0x84
    .long a_1213f6 - . - 4
a_121351:
    mov eax, dword ptr [rbx]
a_121353:
    test eax, eax
a_121355:
    .byte 0x75
    .byte (a_121392 - . - 1) & 0xff
a_121357:
    mov rsi, r12
a_12135a:
    mov rdi, r13
a_12135d:
    call a_128777
a_121362:
    test al, al
a_121364:
    .byte 0x0f, 0x84
    .long a_121488 - . - 4
a_12136a:
    call qword ptr [rip + d_18a7d0]
a_121370:
    xor edx, edx
a_121372:
    mov rsi, r15
a_121375:
    mov rdi, r12
a_121378:
    call a_120ffe
a_12137d:
    test al, al
a_12137f:
    .byte 0x0f, 0x84
    .long a_121488 - . - 4
a_121385:
    call qword ptr [rip + d_18a7d0]
a_12138b:
    xor ebx, ebx
a_12138d:
    .byte 0xe9
    .long a_12148a - . - 4
a_121392:
    cmp eax, 1
a_121395:
    .byte 0x75
    .byte (a_1213c0 - . - 1) & 0xff
a_121397:
    mov edx, 1
a_12139c:
    mov rsi, r12
a_12139f:
    lea rdi, [rip + d_187bf4]
a_1213a6:
    call a_127c32
a_1213ab:
    test eax, eax
a_1213ad:
    .byte 0x75
    .byte (a_12136a - . - 1) & 0xff
a_1213af:
    mov edx, 1
a_1213b4:
    mov rsi, r12
a_1213b7:
    lea rdi, [rip + d_187c11]
a_1213be:
    .byte 0xeb
    .byte (a_1213ea - . - 1) & 0xff
a_1213c0:
    cmp eax, 2
a_1213c3:
    .byte 0x75
    .byte (a_1213d6 - . - 1) & 0xff
a_1213c5:
    mov edx, 1
a_1213ca:
    mov rsi, r12
a_1213cd:
    lea rdi, [rip + d_187c2e]
a_1213d4:
    .byte 0xeb
    .byte (a_1213ea - . - 1) & 0xff
a_1213d6:
    cmp eax, 3
a_1213d9:
    .byte 0x75
    .byte (a_12136a - . - 1) & 0xff
a_1213db:
    mov edx, 1
a_1213e0:
    mov rsi, r12
a_1213e3:
    lea rdi, [rip + d_187c54]
a_1213ea:
    call a_127c32
a_1213ef:
    test eax, eax
a_1213f1:
    .byte 0xe9
    .long a_121364 - . - 4
a_1213f6:
    mov bl, 1
a_1213f8:
    mov rdi, r12
a_1213fb:
    call qword ptr [rip + d_18a520]
a_121401:
    test bl, bl
a_121403:
    mov rcx, qword ptr [rip + d_18a668]
a_12140a:
    lea rdx, [rip + d_187c71]
a_121411:
    .byte 0x75
    .byte (a_12143f - . - 1) & 0xff
a_121413:
    lea rdx, [rip + d_187c8b]
a_12141a:
    .byte 0xeb
    .byte (a_12143f - . - 1) & 0xff
a_12141c:
    test eax, eax
a_12141e:
    mov rcx, qword ptr [rip + d_18a668]
a_121425:
    .byte 0x75
    .byte (a_121438 - . - 1) & 0xff
a_121427:
    lea rdx, [rip + d_187c9c]
a_12142e:
    mov esi, 0x100
a_121433:
    mov rdi, rbp
a_121436:
    .byte 0xeb
    .byte (a_121449 - . - 1) & 0xff
a_121438:
    lea rdx, [rip + d_184ef0]
a_12143f:
    mov esi, 0x100
a_121444:
    mov rdi, rbp
a_121447:
    xor eax, eax
a_121449:
    call rcx
a_12144b:
    mov rsi, rbp
a_12144e:
    mov edi, 4
a_121453:
    call a_11b1fb
a_121458:
    lea rdi, [rip + d_1868ce]
a_12145f:
    call a_1272e0
a_121464:
    lea rdi, [rip + d_1868a3]
a_12146b:
    call a_1272e0
a_121470:
    mov byte ptr [rip + d_18aa20], 0
a_121477:
    mov rdi, r14
a_12147a:
    call qword ptr [rip + d_18a4b0]
a_121480:
    xor edi, edi
a_121482:
    call qword ptr [rip + d_18a7a8]
a_121488:
    mov bl, 1
a_12148a:
    mov rdi, r13
a_12148d:
    call qword ptr [rip + d_18a690]
a_121493:
    .byte 0xe9
    .long a_1213f8 - . - 4
