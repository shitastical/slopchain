/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_18d304, "ax"
    .globl f_crypto_decrypt_mtproc
f_crypto_decrypt_mtproc:
    .globl a_18d304
a_18d304:
    push rbp
a_18d305:
    xor eax, eax
a_18d307:
    sub rsp, 0x360
a_18d30e:
    mov ecx, 0x6c
a_18d313:
    mov rbp, rsp
a_18d316:
    mov rdi, rbp
a_18d319:
    .byte 0xf3, 0x48, 0xab
a_18d31c:
    lea rax, [rip + d_192f9e]
a_18d323:
    mov dword ptr [rsp + 0x10], 1
a_18d32b:
    mov qword ptr [rsp], rax
a_18d32f:
    lea rax, [rip + 0x3f3e]
a_18d336:
    mov qword ptr [rsp + 8], rax
a_18d33b:
    lea rax, [rip + d_192fa3]
a_18d342:
    mov qword ptr [rsp + 0x18], rax
a_18d347:
    lea rax, [rip + d_18edb4]
a_18d34e:
    mov qword ptr [rsp + 0x20], rax
a_18d353:
    lea rax, [rip + d_192fa8]
a_18d35a:
    mov qword ptr [rsp + 0x30], rax
a_18d35f:
    lea rax, [rip + 0x17ae]
a_18d366:
    mov qword ptr [rsp + 0x38], rax
a_18d36b:
    lea rax, [rip + d_192fac]
a_18d372:
    mov qword ptr [rsp + 0x48], rax
a_18d377:
    lea rax, [rip + 0x2e56]
a_18d37e:
    mov qword ptr [rsp + 0x50], rax
a_18d383:
    lea rax, [rip + d_192fb1]
a_18d38a:
    mov qword ptr [rsp + 0x60], rax
a_18d38f:
    lea rax, [rip - 0x782]
a_18d396:
    mov qword ptr [rsp + 0x68], rax
a_18d39b:
    lea rax, [rip + d_192fb6]
a_18d3a2:
    mov qword ptr [rsp + 0x78], rax
a_18d3a7:
    lea rax, [rip + 0x349e]
a_18d3ae:
    mov qword ptr [rsp + 0x80], rax
a_18d3b6:
    lea rax, [rip + d_192fbb]
a_18d3bd:
    mov qword ptr [rsp + 0x90], rax
a_18d3c5:
    lea rax, [rip + 0x14f8]
a_18d3cc:
    mov qword ptr [rsp + 0x98], rax
a_18d3d4:
    lea rax, [rip + d_192fc0]
a_18d3db:
    mov qword ptr [rsp + 0xa8], rax
a_18d3e3:
    lea rax, [rip + 0x384a]
a_18d3ea:
    mov qword ptr [rsp + 0xb0], rax
a_18d3f2:
    lea rax, [rip + d_192fc5]
a_18d3f9:
    mov qword ptr [rsp + 0xc0], rax
a_18d401:
    lea rax, [rip + 0x15cc]
a_18d408:
    mov qword ptr [rsp + 0xc8], rax
a_18d410:
    lea rax, [rip + d_192fca]
a_18d417:
    mov qword ptr [rsp + 0xd8], rax
a_18d41f:
    lea rax, [rip + d_18e6bc]
a_18d426:
    mov qword ptr [rsp + 0xe0], rax
a_18d42e:
    lea rax, [rip + d_192fce]
a_18d435:
    mov qword ptr [rsp + 0xf0], rax
a_18d43d:
    lea rax, [rip + d_18e26c]
a_18d444:
    mov dword ptr [rsp + 0x40], 1
a_18d44c:
    mov edi, 0x360
a_18d451:
    mov dword ptr [rsp + 0x58], 1
a_18d459:
    mov dword ptr [rsp + 0x88], 2
a_18d464:
    mov dword ptr [rsp + 0xa0], 1
a_18d46f:
    mov dword ptr [rsp + 0xb8], 2
a_18d47a:
    mov dword ptr [rsp + 0xd0], 2
a_18d485:
    mov dword ptr [rsp + 0xe8], 1
a_18d490:
    mov qword ptr [rsp + 0xf8], rax
a_18d498:
    lea rax, [rip + d_192fd3]
a_18d49f:
    mov qword ptr [rsp + 0x108], rax
a_18d4a7:
    lea rax, [rip + 0x44f6]
a_18d4ae:
    mov qword ptr [rsp + 0x110], rax
a_18d4b6:
    lea rax, [rip + d_192fd8]
a_18d4bd:
    mov qword ptr [rsp + 0x120], rax
a_18d4c5:
    lea rax, [rip + d_18cdfc]
a_18d4cc:
    mov qword ptr [rsp + 0x128], rax
a_18d4d4:
    lea rax, [rip + d_192fdd]
a_18d4db:
    mov qword ptr [rsp + 0x138], rax
a_18d4e3:
    lea rax, [rip + 0x89a]
a_18d4ea:
    mov qword ptr [rsp + 0x140], rax
a_18d4f2:
    lea rax, [rip + d_192fe2]
a_18d4f9:
    mov qword ptr [rsp + 0x150], rax
a_18d501:
    lea rax, [rip + d_18ce44]
a_18d508:
    mov qword ptr [rsp + 0x158], rax
a_18d510:
    lea rax, [rip + d_192fe7]
a_18d517:
    mov qword ptr [rsp + 0x168], rax
a_18d51f:
    lea rax, [rip + 0x2546]
a_18d526:
    mov qword ptr [rsp + 0x170], rax
a_18d52e:
    lea rax, [rip + d_192fec]
a_18d535:
    mov qword ptr [rsp + 0x180], rax
a_18d53d:
    lea rax, [rip + d_18ce84]
a_18d544:
    mov qword ptr [rsp + 0x188], rax
a_18d54c:
    lea rax, [rip + d_192ff1]
a_18d553:
    mov qword ptr [rsp + 0x198], rax
a_18d55b:
    lea rax, [rip + 0x2002]
a_18d562:
    mov qword ptr [rsp + 0x1a0], rax
a_18d56a:
    lea rax, [rip + d_192ff5]
a_18d571:
    mov qword ptr [rsp + 0x1b0], rax
a_18d579:
    lea rax, [rip + d_18cfd4]
a_18d580:
    mov qword ptr [rsp + 0x1b8], rax
a_18d588:
    lea rax, [rip + d_192ffa]
a_18d58f:
    mov qword ptr [rsp + 0x1c8], rax
a_18d597:
    lea rax, [rip - 0x542]
a_18d59e:
    mov qword ptr [rsp + 0x1d0], rax
a_18d5a6:
    lea rax, [rip + d_192fff]
a_18d5ad:
    mov qword ptr [rsp + 0x1e0], rax
a_18d5b5:
    lea rax, [rip + 0x40a8]
a_18d5bc:
    mov qword ptr [rsp + 0x1e8], rax
a_18d5c4:
    lea rax, [rip + d_193004]
a_18d5cb:
    mov qword ptr [rsp + 0x1f8], rax
a_18d5d3:
    lea rax, [rip + 0x2f5a]
a_18d5da:
    mov qword ptr [rsp + 0x200], rax
a_18d5e2:
    lea rax, [rip + d_193008]
a_18d5e9:
    mov qword ptr [rsp + 0x210], rax
a_18d5f1:
    lea rax, [rip + 0x2e04]
a_18d5f8:
    mov qword ptr [rsp + 0x218], rax
a_18d600:
    lea rax, [rip + d_19300d]
a_18d607:
    mov dword ptr [rsp + 0x100], 1
a_18d612:
    mov dword ptr [rsp + 0x118], 2
a_18d61d:
    mov dword ptr [rsp + 0x148], 1
a_18d628:
    mov dword ptr [rsp + 0x160], 1
a_18d633:
    mov dword ptr [rsp + 0x190], 1
a_18d63e:
    mov dword ptr [rsp + 0x1d8], 1
a_18d649:
    mov dword ptr [rsp + 0x1f0], 1
a_18d654:
    mov dword ptr [rsp + 0x208], 1
a_18d65f:
    mov dword ptr [rsp + 0x220], 1
a_18d66a:
    mov qword ptr [rsp + 0x228], rax
a_18d672:
    lea rax, [rip + 0x2c6b]
a_18d679:
    mov qword ptr [rsp + 0x230], rax
a_18d681:
    lea rax, [rip + d_193012]
a_18d688:
    mov qword ptr [rsp + 0x240], rax
a_18d690:
    lea rax, [rip + 0x2fdd]
a_18d697:
    mov qword ptr [rsp + 0x248], rax
a_18d69f:
    lea rax, [rip + d_193017]
a_18d6a6:
    mov qword ptr [rsp + 0x258], rax
a_18d6ae:
    lea rax, [rip + 0x3abf]
a_18d6b5:
    mov qword ptr [rsp + 0x260], rax
a_18d6bd:
    lea rax, [rip + d_19301c]
a_18d6c4:
    mov qword ptr [rsp + 0x270], rax
a_18d6cc:
    lea rax, [rip + d_18ee44]
a_18d6d3:
    mov qword ptr [rsp + 0x278], rax
a_18d6db:
    lea rax, [rip + d_193021]
a_18d6e2:
    mov qword ptr [rsp + 0x288], rax
a_18d6ea:
    lea rax, [rip + d_18d104]
a_18d6f1:
    mov qword ptr [rsp + 0x290], rax
a_18d6f9:
    lea rax, [rip + d_193026]
a_18d700:
    mov qword ptr [rsp + 0x2a0], rax
a_18d708:
    lea rax, [rip + d_18d144]
a_18d70f:
    mov qword ptr [rsp + 0x2a8], rax
a_18d717:
    lea rax, [rip + d_19302b]
a_18d71e:
    mov qword ptr [rsp + 0x2b8], rax
a_18d726:
    lea rax, [rip + d_18d2c4]
a_18d72d:
    mov qword ptr [rsp + 0x2c0], rax
a_18d735:
    lea rax, [rip + d_193030]
a_18d73c:
    mov qword ptr [rsp + 0x2d0], rax
a_18d744:
    lea rax, [rip + 0xb81]
a_18d74b:
    mov qword ptr [rsp + 0x2d8], rax
a_18d753:
    lea rax, [rip + d_193038]
a_18d75a:
    mov qword ptr [rsp + 0x2e8], rax
a_18d762:
    lea rax, [rip + 0x203]
a_18d769:
    mov qword ptr [rsp + 0x2f0], rax
a_18d771:
    lea rax, [rip + d_19303f]
a_18d778:
    mov qword ptr [rsp + 0x300], rax
a_18d780:
    lea rax, [rip + d_18d854]
a_18d787:
    mov qword ptr [rsp + 0x308], rax
a_18d78f:
    lea rax, [rip + d_193044]
a_18d796:
    mov qword ptr [rsp + 0x318], rax
a_18d79e:
    lea rax, [rip + d_18ed74]
a_18d7a5:
    mov qword ptr [rsp + 0x320], rax
a_18d7ad:
    lea rax, [rip + d_193049]
a_18d7b4:
    mov qword ptr [rsp + 0x330], rax
a_18d7bc:
    lea rax, [rip + 0x20d1]
a_18d7c3:
    mov qword ptr [rsp + 0x338], rax
a_18d7cb:
    lea rax, [rip + 0x6702]
a_18d7d2:
    mov dword ptr [rsp + 0x238], 1
a_18d7dd:
    mov dword ptr [rsp + 0x250], 1
a_18d7e8:
    mov dword ptr [rsp + 0x268], 1
a_18d7f3:
    mov dword ptr [rsp + 0x280], 1
a_18d7fe:
    mov dword ptr [rsp + 0x2b0], 1
a_18d809:
    mov dword ptr [rsp + 0x2c8], 2
a_18d814:
    mov dword ptr [rsp + 0x340], 1
a_18d81f:
    call qword ptr [rax]
a_18d821:
    test rax, rax
a_18d824:
    mov qword ptr [rip + d_193e44], rax
a_18d82b:
    .byte 0x74
    .byte (a_18d84c - . - 1) & 0xff
a_18d82d:
    mov rdi, rax
a_18d830:
    lea rax, [rip + 0x668d]
a_18d837:
    mov edx, 0x360
a_18d83c:
    mov rsi, rbp
a_18d83f:
    call qword ptr [rax]
a_18d841:
    xor eax, eax
a_18d843:
    add rsp, 0x360
a_18d84a:
    pop rbp
a_18d84b:
    ret
a_18d84c:
    mov eax, 0xffffffff
a_18d851:
    .byte 0xeb
    .byte (a_18d843 - . - 1) & 0xff
