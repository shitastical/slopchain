/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_103460, "ax"
    .globl f_title_content_category_ver
f_title_content_category_ver:
    .globl a_103460
a_103460:
    endbr64
a_103464:
    or eax, 0xffffffff
a_103467:
    cmp rsi, 0x13
a_10346b:
    .byte 0x0f, 0x86
    .long a_103603 - . - 4
a_103471:
    push r15
a_103473:
    push r14
a_103475:
    push r13
a_103477:
    push r12
a_103479:
    push rbp
a_10347a:
    push rbx
a_10347b:
    sub rsp, 0x18
a_10347f:
    cmp dword ptr [rdi], 0x46535000
a_103485:
    mov r13, rdi
a_103488:
    .byte 0x0f, 0x85
    .long a_1035f4 - . - 4
a_10348e:
    mov rbx, rdx
a_103491:
    lea r14, [rdi + 0x14]
a_103495:
    xor r15d, r15d
a_103498:
    cmp r15d, dword ptr [r13 + 0x10]
a_10349c:
    lea rax, [rbx + 0xbe]
a_1034a3:
    mov qword ptr [rsp], rax
a_1034a7:
    lea rax, [rbx + 0xc6]
a_1034ae:
    mov qword ptr [rsp + 8], rax
a_1034b3:
    .byte 0x0f, 0x83
    .long a_1035ca - . - 4
a_1034b9:
    movzx eax, word ptr [r14]
a_1034bd:
    mov edx, 0xa
a_1034c2:
    mov r12d, dword ptr [r13 + 8]
a_1034c6:
    lea rdi, [rip + d_19ae6f]
a_1034cd:
    mov ebp, dword ptr [r13 + 0xc]
a_1034d1:
    add r12, rax
a_1034d4:
    mov eax, dword ptr [r14 + 0xc]
a_1034d8:
    add r12, r13
a_1034db:
    mov rsi, r12
a_1034de:
    add rbp, rax
a_1034e1:
    call qword ptr [rip + 0x993b1]
a_1034e7:
    add rbp, r13
a_1034ea:
    test eax, eax
a_1034ec:
    .byte 0x75
    .byte (a_1034fe - . - 1) & 0xff
a_1034ee:
    mov edx, 0xa
a_1034f3:
    mov rsi, rbp
a_1034f6:
    mov rdi, rbx
a_1034f9:
    .byte 0xe9
    .long a_1035b8 - . - 4
a_1034fe:
    mov edx, 0x30
a_103503:
    mov rsi, r12
a_103506:
    lea rdi, [rip + d_19ae78]
a_10350d:
    call qword ptr [rip + 0x99385]
a_103513:
    test eax, eax
a_103515:
    .byte 0x75
    .byte (a_103522 - . - 1) & 0xff
a_103517:
    lea rdi, [rbx + 0xa]
a_10351b:
    mov edx, 0x30
a_103520:
    .byte 0xeb
    .byte (a_10356b - . - 1) & 0xff
a_103522:
    mov edx, 0x80
a_103527:
    mov rsi, r12
a_10352a:
    lea rdi, [rip + d_19ae83]
a_103531:
    call qword ptr [rip + 0x99361]
a_103537:
    test eax, eax
a_103539:
    .byte 0x75
    .byte (a_103546 - . - 1) & 0xff
a_10353b:
    lea rdi, [rbx + 0x3a]
a_10353f:
    mov edx, 0x80
a_103544:
    .byte 0xeb
    .byte (a_10356b - . - 1) & 0xff
a_103546:
    mov edx, 4
a_10354b:
    mov rsi, r12
a_10354e:
    lea rdi, [rip + d_19ae89]
a_103555:
    call qword ptr [rip + 0x9933d]
a_10355b:
    test eax, eax
a_10355d:
    .byte 0x75
    .byte (a_103570 - . - 1) & 0xff
a_10355f:
    lea rdi, [rbx + 0xba]
a_103566:
    mov edx, 4
a_10356b:
    mov rsi, rbp
a_10356e:
    .byte 0xeb
    .byte (a_1035b8 - . - 1) & 0xff
a_103570:
    mov edx, 8
a_103575:
    mov rsi, r12
a_103578:
    lea rdi, [rip + d_19ae92]
a_10357f:
    call qword ptr [rip + 0x99313]
a_103585:
    mov edx, 8
a_10358a:
    test eax, eax
a_10358c:
    .byte 0x75
    .byte (a_103597 - . - 1) & 0xff
a_10358e:
    mov rdi, qword ptr [rsp]
a_103592:
    mov rsi, rbp
a_103595:
    .byte 0xeb
    .byte (a_1035b8 - . - 1) & 0xff
a_103597:
    mov rsi, r12
a_10359a:
    lea rdi, [rip + d_19ae9a]
a_1035a1:
    call qword ptr [rip + 0x992f1]
a_1035a7:
    test eax, eax
a_1035a9:
    .byte 0x75
    .byte (a_1035be - . - 1) & 0xff
a_1035ab:
    mov rdi, qword ptr [rsp + 8]
a_1035b0:
    mov edx, 8
a_1035b5:
    mov rsi, rbp
a_1035b8:
    call qword ptr [rip + 0x992d2]
a_1035be:
    inc r15d
a_1035c1:
    add r14, 0x10
a_1035c5:
    .byte 0xe9
    .long a_103498 - . - 4
a_1035ca:
    mov rdi, qword ptr [rsp]
a_1035ce:
    mov rsi, rax
a_1035d1:
    call a_1052dc
a_1035d6:
    mov rsi, rax
a_1035d9:
    xor eax, eax
a_1035db:
    test rsi, rsi
a_1035de:
    .byte 0x74
    .byte (a_1035f4 - . - 1) & 0xff
a_1035e0:
    lea rdi, [rbx + 0xce]
a_1035e7:
    mov edx, 6
a_1035ec:
    call qword ptr [rip + 0x9929e]
a_1035f2:
    xor eax, eax
a_1035f4:
    add rsp, 0x18
a_1035f8:
    pop rbx
a_1035f9:
    pop rbp
a_1035fa:
    pop r12
a_1035fc:
    pop r13
a_1035fe:
    pop r14
a_103600:
    pop r15
a_103602:
    ret
a_103603:
    ret
