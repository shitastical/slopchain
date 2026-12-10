/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1315ef, "ax"
    .globl f_sub_1315ef
f_sub_1315ef:
a_1315ef:
    endbr64
a_1315f3:
    push r15
a_1315f5:
    push r14
a_1315f7:
    push r13
a_1315f9:
    push r12
a_1315fb:
    push rbp
a_1315fc:
    push rbx
a_1315fd:
    sub rsp, 0x18
a_131601:
    xor r12d, r12d
a_131604:
    test rdi, rdi
a_131607:
    .byte 0x0f, 0x84
    .long a_131862 - . - 4
a_13160d:
    mov rax, qword ptr [rdi]
a_131610:
    mov rbx, rdi
a_131613:
    test rax, rax
a_131616:
    .byte 0x0f, 0x84
    .long a_131862 - . - 4
a_13161c:
    mov r13, rdx
a_13161f:
    mov rdx, qword ptr [rax + 0x68]
a_131623:
    test rdx, rdx
a_131626:
    .byte 0x0f, 0x84
    .long a_13185f - . - 4
a_13162c:
    test rsi, rsi
a_13162f:
    mov rbp, rsi
a_131632:
    .byte 0x0f, 0x84
    .long a_13185f - . - 4
a_131638:
    test byte ptr [rdi + 9], 4
a_13163c:
    .byte 0x75
    .byte (a_131649 - . - 1) & 0xff
a_13163e:
    cmp word ptr [rdi + 0x56], 0
a_131643:
    .byte 0x0f, 0x85
    .long a_1316d7 - . - 4
a_131649:
    mov r12, qword ptr [rbx + 0x28]
a_13164d:
    cmp r13, r12
a_131650:
    cmovbe r12, r13
a_131654:
    cmp qword ptr [rdx + 0x80], 0
a_13165c:
    .byte 0x74
    .byte (a_13167a - . - 1) & 0xff
a_13165e:
    mov rsi, qword ptr [rbx + 0x498]
a_131665:
    mov rdx, r12
a_131668:
    mov rdi, rbp
a_13166b:
    call qword ptr [rip + d_18a658]
a_131671:
    add qword ptr [rbx + 0x498], r12
a_131678:
    .byte 0xeb
    .byte (a_1316a9 - . - 1) & 0xff
a_13167a:
    mov rsi, qword ptr [rbx + 0x38]
a_13167e:
    mov rcx, r12
a_131681:
    mov rdi, qword ptr [rax + 0x60]
a_131685:
    mov rdx, rbp
a_131688:
    call qword ptr [rax + 0x48]
a_13168b:
    cmp rax, r12
a_13168e:
    .byte 0x74
    .byte (a_1316a9 - . - 1) & 0xff
a_131690:
    mov rax, qword ptr [rbx]
a_131693:
    test rax, rax
a_131696:
    .byte 0x74
    .byte (a_13169f - . - 1) & 0xff
a_131698:
    mov dword ptr [rax + 0x1c], 0x14
a_13169f:
    mov dword ptr [rbx + 0xc], 0xffffffff
a_1316a6:
    xor r12d, r12d
a_1316a9:
    test byte ptr [rbx + 9], 4
a_1316ad:
    .byte 0x75
    .byte (a_1316c6 - . - 1) & 0xff
a_1316af:
    mov edi, dword ptr [rbx + 0x2568]
a_1316b5:
    mov rdx, r12
a_1316b8:
    mov rsi, rbp
a_1316bb:
    call a_12d66b
a_1316c0:
    mov dword ptr [rbx + 0x2568], eax
a_1316c6:
    add qword ptr [rbx + 0x38], r12
a_1316ca:
    add qword ptr [rbx + 0x30], r12
a_1316ce:
    sub qword ptr [rbx + 0x28], r12
a_1316d2:
    .byte 0xe9
    .long a_131862 - . - 4
a_1316d7:
    xor r12d, r12d
a_1316da:
    mov rax, qword ptr [rbx + 0x30]
a_1316de:
    mov edx, 0x8000
a_1316e3:
    mov r14, qword ptr [rbx + 0x4a0]
a_1316ea:
    and eax, 0x7fff
a_1316ef:
    sub rdx, rax
a_1316f2:
    add r14, rax
a_1316f5:
    cmp qword ptr [rbx + 0x4a8], 0
a_1316fd:
    mov qword ptr [rsp + 8], rdx
a_131702:
    .byte 0x0f, 0x85
    .long a_1317d3 - . - 4
a_131708:
    cmp qword ptr [rbx + 0x20], 0
a_13170d:
    mov rcx, qword ptr [rbx + 0x28]
a_131711:
    mov rdx, qword ptr [rbx + 0x498]
a_131718:
    .byte 0x75
    .byte (a_131776 - . - 1) & 0xff
a_13171a:
    mov rax, qword ptr [rbx]
a_13171d:
    mov rsi, qword ptr [rax + 0x68]
a_131721:
    cmp qword ptr [rsi + 0x80], 0
a_131729:
    .byte 0x75
    .byte (a_131776 - . - 1) & 0xff
a_13172b:
    mov rsi, qword ptr [rbx + 0x10]
a_13172f:
    mov rdi, qword ptr [rax + 0x60]
a_131733:
    cmp rcx, rsi
a_131736:
    cmova rcx, rsi
a_13173a:
    mov rsi, qword ptr [rbx + 0x38]
a_13173e:
    mov qword ptr [rbx + 0x20], rcx
a_131742:
    call qword ptr [rax + 0x48]
a_131745:
    cmp rax, qword ptr [rbx + 0x20]
a_131749:
    .byte 0x74
    .byte (a_131766 - . - 1) & 0xff
a_13174b:
    mov rax, qword ptr [rbx]
a_13174e:
    test rax, rax
a_131751:
    .byte 0x74
    .byte (a_13175a - . - 1) & 0xff
a_131753:
    mov dword ptr [rax + 0x1c], 0x14
a_13175a:
    mov dword ptr [rbx + 0xc], 0xffffffff
a_131761:
    .byte 0xe9
    .long a_131862 - . - 4
a_131766:
    add qword ptr [rbx + 0x38], rax
a_13176a:
    mov qword ptr [rbx + 0x18], 0
a_131772:
    sub qword ptr [rbx + 0x28], rax
a_131776:
    mov rax, qword ptr [rbx + 0x20]
a_13177a:
    mov rdx, rsp
a_13177d:
    mov rsi, qword ptr [rbx + 0x18]
a_131781:
    lea rdi, [rbx + 0x4b0]
a_131788:
    mov rcx, qword ptr [rbx + 0x4a0]
a_13178f:
    mov r8, r14
a_131792:
    add rsi, qword ptr [rbx + 0x498]
a_131799:
    mov qword ptr [rsp], rax
a_13179d:
    push rax
a_13179e:
    xor eax, eax
a_1317a0:
    cmp qword ptr [rbx + 0x28], 0
a_1317a5:
    setne al
a_1317a8:
    add eax, eax
a_1317aa:
    push rax
a_1317ab:
    lea r9, [rsp + 0x18]
a_1317b0:
    call a_12ed1b
a_1317b5:
    mov dword ptr [rbx + 0xc], eax
a_1317b8:
    mov rax, qword ptr [rsp + 0x10]
a_1317bd:
    sub qword ptr [rbx + 0x20], rax
a_1317c1:
    add qword ptr [rbx + 0x18], rax
a_1317c5:
    mov rax, qword ptr [rsp + 0x18]
a_1317ca:
    mov qword ptr [rbx + 0x4a8], rax
a_1317d1:
    pop rdx
a_1317d2:
    pop rcx
a_1317d3:
    mov rax, qword ptr [rbx + 0x4a8]
a_1317da:
    test rax, rax
a_1317dd:
    .byte 0x74
    .byte (a_13184a - . - 1) & 0xff
a_1317df:
    mov rdx, r13
a_1317e2:
    lea rdi, [rbp + r12]
a_1317e7:
    sub rdx, r12
a_1317ea:
    mov rsi, r14
a_1317ed:
    cmp rdx, rax
a_1317f0:
    cmovbe rax, rdx
a_1317f4:
    mov r15, rax
a_1317f7:
    mov rdx, rax
a_1317fa:
    call qword ptr [rip + d_18a658]
a_131800:
    mov edi, dword ptr [rbx + 0x2568]
a_131806:
    mov rdx, r15
a_131809:
    mov rsi, r14
a_13180c:
    call a_12d66b
a_131811:
    sub qword ptr [rbx + 0x4a8], r15
a_131818:
    mov dword ptr [rbx + 0x2568], eax
a_13181e:
    mov rax, qword ptr [rbx + 0x30]
a_131822:
    add rax, r15
a_131825:
    cmp rax, qword ptr [rbx + 0x68]
a_131829:
    mov qword ptr [rbx + 0x30], rax
a_13182d:
    .byte 0x76
    .byte (a_131847 - . - 1) & 0xff
a_13182f:
    mov rax, qword ptr [rbx]
a_131832:
    test rax, rax
a_131835:
    .byte 0x0f, 0x84
    .long a_13175a - . - 4
a_13183b:
    mov dword ptr [rax + 0x1c], 0xb
a_131842:
    .byte 0xe9
    .long a_13175a - . - 4
a_131847:
    add r12, r15
a_13184a:
    cmp r12, r13
a_13184d:
    .byte 0x73
    .byte (a_131862 - . - 1) & 0xff
a_13184f:
    mov eax, dword ptr [rbx + 0xc]
a_131852:
    dec eax
a_131854:
    cmp eax, 1
a_131857:
    .byte 0x0f, 0x86
    .long a_1316da - . - 4
a_13185d:
    .byte 0xeb
    .byte (a_131862 - . - 1) & 0xff
a_13185f:
    xor r12d, r12d
a_131862:
    add rsp, 0x18
a_131866:
    mov rax, r12
a_131869:
    pop rbx
a_13186a:
    pop rbp
a_13186b:
    pop r12
a_13186d:
    pop r13
a_13186f:
    pop r14
a_131871:
    pop r15
a_131873:
    ret
