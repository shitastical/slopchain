/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12e478, "ax"
    .globl f_sub_12e478
f_sub_12e478:
    .globl a_12e478
a_12e478:
    endbr64
a_12e47c:
    mov eax, ecx
a_12e47e:
    push rbp
a_12e47f:
    and eax, 0xfff
a_12e484:
    push rbx
a_12e485:
    add eax, 2
a_12e488:
    push r8
a_12e48a:
    mov qword ptr [rdi], rsi
a_12e48d:
    mov esi, 3
a_12e492:
    mov qword ptr [rdi + 8], rdx
a_12e496:
    cdq
a_12e497:
    idiv esi
a_12e499:
    mov dword ptr [rdi + 0x10], ecx
a_12e49c:
    mov rbx, rdi
a_12e49f:
    inc eax
a_12e4a1:
    mov dword ptr [rdi + 0x14], eax
a_12e4a4:
    mov eax, ecx
a_12e4a6:
    shr eax, 0xe
a_12e4a9:
    and eax, 1
a_12e4ac:
    mov dword ptr [rdi + 0x1c], eax
a_12e4af:
    mov eax, ecx
a_12e4b1:
    sar eax, 2
a_12e4b4:
    and eax, 0x3ff
a_12e4b9:
    add eax, 2
a_12e4bc:
    cdq
a_12e4bd:
    idiv esi
a_12e4bf:
    inc eax
a_12e4c1:
    and ecx, 0x8000
a_12e4c7:
    mov dword ptr [rdi + 0x18], eax
a_12e4ca:
    mov ebp, ecx
a_12e4cc:
    .byte 0x75
    .byte (a_12e4e2 - . - 1) & 0xff
a_12e4ce:
    lea rdi, [rdi + 0x292aa]
a_12e4d5:
    mov edx, 0x10000
a_12e4da:
    xor esi, esi
a_12e4dc:
    call qword ptr [rip + d_18a650]
a_12e4e2:
    lea rax, [rbx + 0x92ab]
a_12e4e9:
    test ebp, ebp
a_12e4eb:
    mov qword ptr [rbx + 0x30], rax
a_12e4ef:
    lea rax, [rbx + 0x92aa]
a_12e4f6:
    mov qword ptr [rbx + 0x38], rax
a_12e4fa:
    lea rax, [rbx + 0x392aa]
a_12e501:
    mov byte ptr [rbx + 0x92aa], 0
a_12e508:
    mov qword ptr [rbx + 0x40], rax
a_12e50c:
    mov qword ptr [rbx + 0x48], rax
a_12e510:
    mov qword ptr [rbx + 0x20], 1
a_12e518:
    mov qword ptr [rbx + 0x28], 0
a_12e520:
    mov qword ptr [rbx + 0x50], 8
a_12e528:
    mov qword ptr [rbx + 0x58], 0
a_12e530:
    mov qword ptr [rbx + 0x60], 0
a_12e538:
    mov qword ptr [rbx + 0x68], 0
a_12e540:
    mov qword ptr [rbx + 0x70], 0
a_12e548:
    mov qword ptr [rbx + 0x78], 0
a_12e550:
    mov qword ptr [rbx + 0x80], 0
a_12e55b:
    mov qword ptr [rbx + 0x88], 0
a_12e566:
    mov qword ptr [rbx + 0x90], 0
a_12e571:
    mov qword ptr [rbx + 0x98], 0
a_12e57c:
    mov qword ptr [rbx + 0xa0], 0
a_12e587:
    mov dword ptr [rbx + 0xa8], 0
a_12e591:
    mov qword ptr [rbx + 0xb0], 0
a_12e59c:
    mov qword ptr [rbx + 0xb8], 0
a_12e5a7:
    mov qword ptr [rbx + 0xc0], 0
a_12e5b2:
    .byte 0x75
    .byte (a_12e5c8 - . - 1) & 0xff
a_12e5b4:
    lea rdi, [rbx + 0xc8]
a_12e5bb:
    mov edx, 0x8101
a_12e5c0:
    xor esi, esi
a_12e5c2:
    call qword ptr [rip + d_18a650]
a_12e5c8:
    lea rdi, [rbx + 0x81ca]
a_12e5cf:
    mov edx, 0x240
a_12e5d4:
    xor esi, esi
a_12e5d6:
    call qword ptr [rip + d_18a650]
a_12e5dc:
    lea rdi, [rbx + 0x840a]
a_12e5e3:
    mov edx, 0x40
a_12e5e8:
    xor esi, esi
a_12e5ea:
    call qword ptr [rip + d_18a650]
a_12e5f0:
    pop rdx
a_12e5f1:
    xor eax, eax
a_12e5f3:
    pop rbx
a_12e5f4:
    pop rbp
a_12e5f5:
    ret
