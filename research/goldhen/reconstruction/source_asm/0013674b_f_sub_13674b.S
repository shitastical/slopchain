/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_13674b, "ax"
    .globl f_sub_13674b
f_sub_13674b:
a_13674b:
    endbr64
a_13674f:
    test rdi, rdi
a_136752:
    push r14
a_136754:
    push r13
a_136756:
    push r12
a_136758:
    push rbp
a_136759:
    mov rbp, rcx
a_13675c:
    push rbx
a_13675d:
    mov dword ptr [rcx], 0
a_136763:
    .byte 0x75
    .byte (a_136771 - . - 1) & 0xff
a_136765:
    mov dword ptr [rbp], 0xffffffea
a_13676c:
    .byte 0xe9
    .long a_136891 - . - 4
a_136771:
    mov r13, rdi
a_136774:
    mov ebx, esi
a_136776:
    mov r14d, edx
a_136779:
    call qword ptr [rip + d_18a628]
a_13677f:
    test rax, rax
a_136782:
    .byte 0x74
    .byte (a_136765 - . - 1) & 0xff
a_136784:
    test ebx, ebx
a_136786:
    .byte 0x78
    .byte (a_13679e - . - 1) & 0xff
a_136788:
    mov eax, ebx
a_13678a:
    and eax, 0xf
a_13678d:
    cmp eax, 0xa
a_136790:
    .byte 0x7e
    .byte (a_1367a3 - . - 1) & 0xff
a_136792:
    mov dword ptr [rbp], 0xfffffffb
a_136799:
    .byte 0xe9
    .long a_136891 - . - 4
a_13679e:
    mov ebx, 6
a_1367a3:
    mov esi, 0x4e078
a_1367a8:
    mov edi, 1
a_1367ad:
    call qword ptr [rip + d_18a688]
a_1367b3:
    test rax, rax
a_1367b6:
    mov r12, rax
a_1367b9:
    .byte 0x75
    .byte (a_1367c7 - . - 1) & 0xff
a_1367bb:
    mov dword ptr [rbp], 0xffffffeb
a_1367c2:
    .byte 0xe9
    .long a_136894 - . - 4
a_1367c7:
    cmp r14b, 0x72
a_1367cb:
    mov dword ptr [rax + 0x70], ebx
a_1367ce:
    mov qword ptr [rax + 0x78], 0xffffffffffffffff
a_1367d6:
    .byte 0x74
    .byte (a_136818 - . - 1) & 0xff
a_1367d8:
    .byte 0x7f
    .byte (a_1367eb - . - 1) & 0xff
a_1367da:
    cmp r14b, 0x61
a_1367de:
    .byte 0x74
    .byte (a_13683a - . - 1) & 0xff
a_1367e0:
    cmp r14b, 0x64
a_1367e4:
    .byte 0x74
    .byte (a_13683a - . - 1) & 0xff
a_1367e6:
    .byte 0xe9
    .long a_136881 - . - 4
a_1367eb:
    cmp r14b, 0x77
a_1367ef:
    .byte 0x0f, 0x85
    .long a_136881 - . - 4
a_1367f5:
    xor edx, edx
a_1367f7:
    mov ecx, 0x4000
a_1367fc:
    mov rsi, r13
a_1367ff:
    mov rdi, rax
a_136802:
    call a_133f7a
a_136807:
    test eax, eax
a_136809:
    .byte 0x0f, 0x85
    .long a_136894 - . - 4
a_13680f:
    mov dword ptr [rbp], 0xffffffe1
a_136816:
    .byte 0xeb
    .byte (a_136888 - . - 1) & 0xff
a_136818:
    or bh, 8
a_13681b:
    xor r8d, r8d
a_13681e:
    xor ecx, ecx
a_136820:
    mov edx, ebx
a_136822:
    mov rsi, r13
a_136825:
    mov rdi, rax
a_136828:
    call a_130b22
a_13682d:
    test eax, eax
a_13682f:
    .byte 0x75
    .byte (a_136894 - . - 1) & 0xff
a_136831:
    mov dword ptr [rbp], 0xffffffe2
a_136838:
    .byte 0xeb
    .byte (a_136888 - . - 1) & 0xff
a_13683a:
    or bh, 8
a_13683d:
    xor r8d, r8d
a_136840:
    xor ecx, ecx
a_136842:
    mov edx, ebx
a_136844:
    mov rsi, r13
a_136847:
    mov rdi, r12
a_13684a:
    call a_130c60
a_13684f:
    test eax, eax
a_136851:
    .byte 0x74
    .byte (a_136831 - . - 1) & 0xff
a_136853:
    cmp r14b, 0x61
a_136857:
    .byte 0x74
    .byte (a_13685f - . - 1) & 0xff
a_136859:
    cmp r14b, 0x64
a_13685d:
    .byte 0x75
    .byte (a_136894 - . - 1) & 0xff
a_13685f:
    xor edx, edx
a_136861:
    mov rsi, r13
a_136864:
    mov rdi, r12
a_136867:
    call a_131cc0
a_13686c:
    test eax, eax
a_13686e:
    .byte 0x75
    .byte (a_136894 - . - 1) & 0xff
a_136870:
    mov dword ptr [rbp], 0xffffffe0
a_136877:
    mov rdi, r12
a_13687a:
    call a_1309f9
a_13687f:
    .byte 0xeb
    .byte (a_136888 - . - 1) & 0xff
a_136881:
    mov dword ptr [rbp], 0xfffffffc
a_136888:
    mov rdi, r12
a_13688b:
    call qword ptr [rip + d_18a690]
a_136891:
    xor r12d, r12d
a_136894:
    pop rbx
a_136895:
    mov rax, r12
a_136898:
    pop rbp
a_136899:
    pop r12
a_13689b:
    pop r13
a_13689d:
    pop r14
a_13689f:
    ret
