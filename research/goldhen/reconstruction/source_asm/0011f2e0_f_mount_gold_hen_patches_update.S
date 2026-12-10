/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11f2e0, "ax"
    .globl f_mount_gold_hen_patches_update
f_mount_gold_hen_patches_update:
a_11f2e0:
    endbr64
a_11f2e4:
    push r15
a_11f2e6:
    push r14
a_11f2e8:
    push r13
a_11f2ea:
    push r12
a_11f2ec:
    push rbp
a_11f2ed:
    push rbx
a_11f2ee:
    sub rsp, 0x118
a_11f2f5:
    mov rbx, rdi
a_11f2f8:
    mov rbp, qword ptr [rip + d_18a4b8]
a_11f2ff:
    call qword ptr [rip + d_18a468]
a_11f305:
    mov rdi, rax
a_11f308:
    call rbp
a_11f30a:
    cmp dword ptr [rbx], 0
a_11f30d:
    lea rbp, [rsp + 0x10]
a_11f312:
    mov r14, rax
a_11f315:
    .byte 0x74
    .byte (a_11f385 - . - 1) & 0xff
a_11f317:
    lea rdi, [rip + d_184d53]
a_11f31e:
    xor eax, eax
a_11f320:
    call a_127a03
a_11f325:
    lea rdi, [rip + d_184d66]
a_11f32c:
    xor eax, eax
a_11f32e:
    call a_127a03
a_11f333:
    lea r15, [rip + d_1874cb]
a_11f33a:
    lea rdi, [rip + d_184d7d]
a_11f341:
    xor eax, eax
a_11f343:
    lea r12, [rip + d_1874fa]
a_11f34a:
    call a_127a03
a_11f34f:
    mov rdi, r15
a_11f352:
    xor eax, eax
a_11f354:
    call a_127a03
a_11f359:
    lea rdx, [rip + d_1874e6]
a_11f360:
    mov esi, 0x100
a_11f365:
    mov rdi, rbp
a_11f368:
    xor eax, eax
a_11f36a:
    call qword ptr [rip + d_18a668]
a_11f370:
    mov rsi, rbp
a_11f373:
    mov edi, 4
a_11f378:
    call a_11b1fb
a_11f37d:
    mov eax, dword ptr [rbx]
a_11f37f:
    test eax, eax
a_11f381:
    .byte 0x75
    .byte (a_11f3d1 - . - 1) & 0xff
a_11f383:
    .byte 0xeb
    .byte (a_11f39d - . - 1) & 0xff
a_11f385:
    call a_11f2c8
a_11f38a:
    cmp dword ptr [rbx], 0
a_11f38d:
    .byte 0x75
    .byte (a_11f317 - . - 1) & 0xff
a_11f38f:
    cmp eax, 1
a_11f392:
    .byte 0x0f, 0x85
    .long a_11f483 - . - 4
a_11f398:
    .byte 0xe9
    .long a_11f317 - . - 4
a_11f39d:
    call a_11f170
a_11f3a2:
    test rax, rax
a_11f3a5:
    mov r13, rax
a_11f3a8:
    .byte 0x75
    .byte (a_11f3b1 - . - 1) & 0xff
a_11f3aa:
    mov bl, 1
a_11f3ac:
    .byte 0xe9
    .long a_11f45f - . - 4
a_11f3b1:
    mov rsi, r12
a_11f3b4:
    mov rdi, rax
a_11f3b7:
    call a_128777
a_11f3bc:
    mov rdi, r13
a_11f3bf:
    mov byte ptr [rsp + 0xf], al
a_11f3c3:
    call qword ptr [rip + d_18a690]
a_11f3c9:
    mov al, byte ptr [rsp + 0xf]
a_11f3cd:
    test al, al
a_11f3cf:
    .byte 0xeb
    .byte (a_11f42c - . - 1) & 0xff
a_11f3d1:
    cmp eax, 1
a_11f3d4:
    .byte 0x75
    .byte (a_11f433 - . - 1) & 0xff
a_11f3d6:
    mov edx, 1
a_11f3db:
    mov rsi, r12
a_11f3de:
    lea rdi, [rip + d_18751c]
a_11f3e5:
    call a_127c32
a_11f3ea:
    test eax, eax
a_11f3ec:
    .byte 0x74
    .byte (a_11f416 - . - 1) & 0xff
a_11f3ee:
    call qword ptr [rip + d_18a7d0]
a_11f3f4:
    xor edx, edx
a_11f3f6:
    cmp dword ptr [rbx + 4], 1
a_11f3fa:
    mov rsi, r15
a_11f3fd:
    mov rdi, r12
a_11f400:
    setne dl
a_11f403:
    call a_11f0da
a_11f408:
    test al, al
a_11f40a:
    .byte 0x74
    .byte (a_11f3aa - . - 1) & 0xff
a_11f40c:
    call qword ptr [rip + d_18a7d0]
a_11f412:
    xor ebx, ebx
a_11f414:
    .byte 0xeb
    .byte (a_11f45f - . - 1) & 0xff
a_11f416:
    mov edx, 1
a_11f41b:
    mov rsi, r12
a_11f41e:
    lea rdi, [rip + d_187538]
a_11f425:
    call a_127c32
a_11f42a:
    test eax, eax
a_11f42c:
    .byte 0x75
    .byte (a_11f3ee - . - 1) & 0xff
a_11f42e:
    .byte 0xe9
    .long a_11f3aa - . - 4
a_11f433:
    cmp eax, 2
a_11f436:
    .byte 0x75
    .byte (a_11f449 - . - 1) & 0xff
a_11f438:
    mov edx, 1
a_11f43d:
    mov rsi, r12
a_11f440:
    lea rdi, [rip + d_187554]
a_11f447:
    .byte 0xeb
    .byte (a_11f425 - . - 1) & 0xff
a_11f449:
    cmp eax, 3
a_11f44c:
    .byte 0x75
    .byte (a_11f3ee - . - 1) & 0xff
a_11f44e:
    mov edx, 1
a_11f453:
    mov rsi, r12
a_11f456:
    lea rdi, [rip + d_187579]
a_11f45d:
    .byte 0xeb
    .byte (a_11f425 - . - 1) & 0xff
a_11f45f:
    mov rdi, r12
a_11f462:
    call qword ptr [rip + d_18a520]
a_11f468:
    test bl, bl
a_11f46a:
    mov rcx, qword ptr [rip + d_18a668]
a_11f471:
    lea rdx, [rip + d_187595]
a_11f478:
    .byte 0x75
    .byte (a_11f4a6 - . - 1) & 0xff
a_11f47a:
    lea rdx, [rip + d_1875af]
a_11f481:
    .byte 0xeb
    .byte (a_11f4a6 - . - 1) & 0xff
a_11f483:
    test eax, eax
a_11f485:
    mov rcx, qword ptr [rip + d_18a668]
a_11f48c:
    .byte 0x75
    .byte (a_11f49f - . - 1) & 0xff
a_11f48e:
    lea rdx, [rip + d_1875c0]
a_11f495:
    mov esi, 0x100
a_11f49a:
    mov rdi, rbp
a_11f49d:
    .byte 0xeb
    .byte (a_11f4b0 - . - 1) & 0xff
a_11f49f:
    lea rdx, [rip + d_184ef0]
a_11f4a6:
    mov esi, 0x100
a_11f4ab:
    mov rdi, rbp
a_11f4ae:
    xor eax, eax
a_11f4b0:
    call rcx
a_11f4b2:
    mov rsi, rbp
a_11f4b5:
    mov edi, 4
a_11f4ba:
    call a_11b1fb
a_11f4bf:
    mov byte ptr [rip + d_18a9e8], 0
a_11f4c6:
    mov rdi, r14
a_11f4c9:
    call qword ptr [rip + d_18a4b0]
a_11f4cf:
    xor edi, edi
a_11f4d1:
    call qword ptr [rip + d_18a7a8]
a_11f4d7:
    nop
