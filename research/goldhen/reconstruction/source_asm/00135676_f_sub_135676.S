/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_135676, "ax"
    .globl f_sub_135676
f_sub_135676:
a_135676:
    endbr64
a_13567a:
    push r13
a_13567c:
    push r12
a_13567e:
    push rbp
a_13567f:
    push rbx
a_135680:
    sub rsp, 0x28
a_135684:
    xor ebp, ebp
a_135686:
    test rdi, rdi
a_135689:
    .byte 0x0f, 0x84
    .long a_135890 - . - 4
a_13568f:
    mov rbp, qword ptr [rdi + 0x68]
a_135693:
    mov rbx, rdi
a_135696:
    test rbp, rbp
a_135699:
    .byte 0x0f, 0x84
    .long a_135890 - . - 4
a_13569f:
    mov rdi, qword ptr [rdi + 0x40]
a_1356a3:
    mov r12d, esi
a_1356a6:
    mov r13d, edx
a_1356a9:
    mov esi, 1
a_1356ae:
    mov edx, 0x2570
a_1356b3:
    call qword ptr [rbx + 0x28]
a_1356b6:
    test rax, rax
a_1356b9:
    mov rbp, rax
a_1356bc:
    .byte 0x75
    .byte (a_1356ca - . - 1) & 0xff
a_1356be:
    mov dword ptr [rbx + 0x1c], 0x10
a_1356c5:
    .byte 0xe9
    .long a_135890 - . - 4
a_1356ca:
    lea rdx, [rax + 0x40]
a_1356ce:
    mov esi, r12d
a_1356d1:
    mov rdi, rbx
a_1356d4:
    call a_134588
a_1356d9:
    test eax, eax
a_1356db:
    .byte 0x0f, 0x84
    .long a_135884 - . - 4
a_1356e1:
    test byte ptr [rbp + 0x54], 0x61
a_1356e5:
    .byte 0x74
    .byte (a_1356f3 - . - 1) & 0xff
a_1356e7:
    mov dword ptr [rbx + 0x1c], 5
a_1356ee:
    .byte 0xe9
    .long a_135884 - . - 4
a_1356f3:
    mov r12d, r13d
a_1356f6:
    and r12d, 0x400
a_1356fd:
    .byte 0x75
    .byte (a_135713 - . - 1) & 0xff
a_1356ff:
    test word ptr [rbp + 0x56], 0xfff7
a_135705:
    .byte 0x74
    .byte (a_135713 - . - 1) & 0xff
a_135707:
    mov dword ptr [rbx + 0x1c], 4
a_13570e:
    .byte 0xe9
    .long a_135884 - . - 4
a_135713:
    mov rsi, qword ptr [rbp + 0x78]
a_135717:
    mov qword ptr [rbp], rbx
a_13571b:
    mov qword ptr [rbp + 0x498], 0
a_135726:
    mov qword ptr [rbp + 0x4a0], 0
a_135731:
    mov rdx, rsp
a_135734:
    mov dword ptr [rbp + 8], r13d
a_135738:
    mov rdi, qword ptr [rbx + 0x60]
a_13573c:
    mov dword ptr [rbp + 0xc], 0
a_135743:
    mov dword ptr [rbp + 0x2568], 0
a_13574d:
    mov ecx, 0x1e
a_135752:
    mov qword ptr [rbp + 0x18], 0
a_13575a:
    mov qword ptr [rbp + 0x30], 0
a_135762:
    mov qword ptr [rbp + 0x4a8], 0
a_13576d:
    mov qword ptr [rbp + 0x38], rsi
a_135771:
    call qword ptr [rbx + 0x48]
a_135774:
    cmp rax, 0x1e
a_135778:
    .byte 0x74
    .byte (a_135786 - . - 1) & 0xff
a_13577a:
    mov dword ptr [rbx + 0x1c], 0x14
a_135781:
    .byte 0xe9
    .long a_135884 - . - 4
a_135786:
    cmp dword ptr [rsp], 0x4034b50
a_13578d:
    .byte 0x75
    .byte (a_1357b2 - . - 1) & 0xff
a_13578f:
    movzx edx, word ptr [rsp + 0x1a]
a_135794:
    movzx eax, word ptr [rsp + 0x1c]
a_135799:
    lea eax, [rdx + rax + 0x1e]
a_13579d:
    add rax, qword ptr [rbp + 0x38]
a_1357a1:
    mov rdx, qword ptr [rbp + 0x60]
a_1357a5:
    mov qword ptr [rbp + 0x38], rax
a_1357a9:
    lea rcx, [rax + rdx]
a_1357ad:
    cmp rcx, qword ptr [rbx]
a_1357b0:
    .byte 0x76
    .byte (a_1357be - . - 1) & 0xff
a_1357b2:
    mov dword ptr [rbx + 0x1c], 9
a_1357b9:
    .byte 0xe9
    .long a_135884 - . - 4
a_1357be:
    mov rcx, qword ptr [rbx + 0x68]
a_1357c2:
    mov rcx, qword ptr [rcx + 0x80]
a_1357c9:
    test rcx, rcx
a_1357cc:
    .byte 0x74
    .byte (a_1357e2 - . - 1) & 0xff
a_1357ce:
    add rcx, rax
a_1357d1:
    mov qword ptr [rbp + 0x20], rdx
a_1357d5:
    mov qword ptr [rbp + 0x498], rcx
a_1357dc:
    mov qword ptr [rbp + 0x10], rdx
a_1357e0:
    .byte 0xeb
    .byte (a_135833 - . - 1) & 0xff
a_1357e2:
    test r12d, r12d
a_1357e5:
    .byte 0x75
    .byte (a_13581f - . - 1) & 0xff
a_1357e7:
    cmp word ptr [rbp + 0x56], 0
a_1357ec:
    .byte 0x74
    .byte (a_13581f - . - 1) & 0xff
a_1357ee:
    mov eax, 0x10000
a_1357f3:
    mov rdi, qword ptr [rbx + 0x40]
a_1357f7:
    cmp rdx, rax
a_1357fa:
    cmova rdx, rax
a_1357fe:
    mov esi, 1
a_135803:
    mov qword ptr [rbp + 0x10], rdx
a_135807:
    call qword ptr [rbx + 0x28]
a_13580a:
    test rax, rax
a_13580d:
    mov qword ptr [rbp + 0x498], rax
a_135814:
    .byte 0x75
    .byte (a_135827 - . - 1) & 0xff
a_135816:
    mov dword ptr [rbx + 0x1c], 0x10
a_13581d:
    .byte 0xeb
    .byte (a_135884 - . - 1) & 0xff
a_13581f:
    mov qword ptr [rbp + 0x10], 0
a_135827:
    mov qword ptr [rbp + 0x20], 0
a_13582f:
    mov rdx, qword ptr [rbp + 0x60]
a_135833:
    test r12d, r12d
a_135836:
    mov qword ptr [rbp + 0x28], rdx
a_13583a:
    .byte 0x75
    .byte (a_135890 - . - 1) & 0xff
a_13583c:
    cmp word ptr [rbp + 0x56], 0
a_135841:
    .byte 0x74
    .byte (a_135890 - . - 1) & 0xff
a_135843:
    mov dword ptr [rbp + 0x4b0], 0
a_13584d:
    mov rdi, qword ptr [rbx + 0x40]
a_135851:
    mov edx, 0x8000
a_135856:
    mov esi, 1
a_13585b:
    call qword ptr [rbx + 0x28]
a_13585e:
    test rax, rax
a_135861:
    mov qword ptr [rbp + 0x4a0], rax
a_135868:
    .byte 0x75
    .byte (a_135890 - . - 1) & 0xff
a_13586a:
    mov rsi, qword ptr [rbp + 0x498]
a_135871:
    mov dword ptr [rbx + 0x1c], 0x10
a_135878:
    test rsi, rsi
a_13587b:
    .byte 0x74
    .byte (a_135884 - . - 1) & 0xff
a_13587d:
    mov rdi, qword ptr [rbx + 0x40]
a_135881:
    call qword ptr [rbx + 0x30]
a_135884:
    mov rdi, qword ptr [rbx + 0x40]
a_135888:
    mov rsi, rbp
a_13588b:
    call qword ptr [rbx + 0x30]
a_13588e:
    xor ebp, ebp
a_135890:
    add rsp, 0x28
a_135894:
    mov rax, rbp
a_135897:
    pop rbx
a_135898:
    pop rbp
a_135899:
    pop r12
a_13589b:
    pop r13
a_13589d:
    ret
