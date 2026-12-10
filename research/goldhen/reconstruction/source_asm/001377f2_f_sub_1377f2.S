/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1377f2, "ax"
    .globl f_sub_1377f2
f_sub_1377f2:
a_1377f2:
    endbr64
a_1377f6:
    test rdi, rdi
a_1377f9:
    push r14
a_1377fb:
    push r13
a_1377fd:
    push r12
a_1377ff:
    push rbp
a_137800:
    mov rbp, rcx
a_137803:
    push rbx
a_137804:
    mov dword ptr [rcx], 0
a_13780a:
    .byte 0x75
    .byte (a_137817 - . - 1) & 0xff
a_13780c:
    mov dword ptr [rcx], 0xffffffed
a_137812:
    .byte 0xe9
    .long a_137912 - . - 4
a_137817:
    test esi, esi
a_137819:
    mov r14, rdi
a_13781c:
    mov ebx, esi
a_13781e:
    mov r13d, edx
a_137821:
    .byte 0x78
    .byte (a_137838 - . - 1) & 0xff
a_137823:
    mov eax, esi
a_137825:
    and eax, 0xf
a_137828:
    cmp eax, 0xa
a_13782b:
    .byte 0x7e
    .byte (a_13783d - . - 1) & 0xff
a_13782d:
    mov dword ptr [rcx], 0xfffffffb
a_137833:
    .byte 0xe9
    .long a_137912 - . - 4
a_137838:
    mov ebx, 6
a_13783d:
    mov esi, 0x4e078
a_137842:
    mov edi, 1
a_137847:
    call qword ptr [rip + d_18a688]
a_13784d:
    test rax, rax
a_137850:
    mov r12, rax
a_137853:
    .byte 0x75
    .byte (a_137861 - . - 1) & 0xff
a_137855:
    mov dword ptr [rbp], 0xffffffeb
a_13785c:
    .byte 0xe9
    .long a_137915 - . - 4
a_137861:
    cmp r13b, 0x72
a_137865:
    mov dword ptr [rax + 0x70], ebx
a_137868:
    .byte 0x74
    .byte (a_1378a0 - . - 1) & 0xff
a_13786a:
    .byte 0x7f
    .byte (a_13787d - . - 1) & 0xff
a_13786c:
    cmp r13b, 0x61
a_137870:
    .byte 0x74
    .byte (a_1378bf - . - 1) & 0xff
a_137872:
    cmp r13b, 0x64
a_137876:
    .byte 0x74
    .byte (a_1378bf - . - 1) & 0xff
a_137878:
    .byte 0xe9
    .long a_137902 - . - 4
a_13787d:
    cmp r13b, 0x77
a_137881:
    .byte 0x75
    .byte (a_137902 - . - 1) & 0xff
a_137883:
    mov edx, 0x4000
a_137888:
    mov rsi, r14
a_13788b:
    mov rdi, rax
a_13788e:
    call a_131b0a
a_137893:
    test eax, eax
a_137895:
    .byte 0x75
    .byte (a_137915 - . - 1) & 0xff
a_137897:
    mov dword ptr [rbp], 0xffffffe1
a_13789e:
    .byte 0xeb
    .byte (a_137909 - . - 1) & 0xff
a_1378a0:
    or bh, 8
a_1378a3:
    xor edx, edx
a_1378a5:
    mov ecx, ebx
a_1378a7:
    mov rsi, r14
a_1378aa:
    mov rdi, rax
a_1378ad:
    call a_130d90
a_1378b2:
    test eax, eax
a_1378b4:
    .byte 0x75
    .byte (a_137915 - . - 1) & 0xff
a_1378b6:
    mov dword ptr [rbp], 0xffffffe2
a_1378bd:
    .byte 0xeb
    .byte (a_137909 - . - 1) & 0xff
a_1378bf:
    mov ecx, ebx
a_1378c1:
    xor edx, edx
a_1378c3:
    or ch, 8
a_1378c6:
    mov rsi, r14
a_1378c9:
    mov rdi, r12
a_1378cc:
    call a_130d90
a_1378d1:
    test eax, eax
a_1378d3:
    .byte 0x74
    .byte (a_1378b6 - . - 1) & 0xff
a_1378d5:
    cmp r13b, 0x61
a_1378d9:
    .byte 0x74
    .byte (a_1378e1 - . - 1) & 0xff
a_1378db:
    cmp r13b, 0x64
a_1378df:
    .byte 0x75
    .byte (a_137915 - . - 1) & 0xff
a_1378e1:
    xor edx, edx
a_1378e3:
    xor esi, esi
a_1378e5:
    mov rdi, r12
a_1378e8:
    call a_131cc0
a_1378ed:
    test eax, eax
a_1378ef:
    .byte 0x75
    .byte (a_137915 - . - 1) & 0xff
a_1378f1:
    mov dword ptr [rbp], 0xffffffe0
a_1378f8:
    mov rdi, r12
a_1378fb:
    call a_1309f9
a_137900:
    .byte 0xeb
    .byte (a_137909 - . - 1) & 0xff
a_137902:
    mov dword ptr [rbp], 0xfffffffc
a_137909:
    mov rdi, r12
a_13790c:
    call qword ptr [rip + d_18a690]
a_137912:
    xor r12d, r12d
a_137915:
    pop rbx
a_137916:
    mov rax, r12
a_137919:
    pop rbp
a_13791a:
    pop r12
a_13791c:
    pop r13
a_13791e:
    pop r14
a_137920:
    ret
