/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_102695, "ax"
    .globl f_install_testkit_fake_activation_patches
f_install_testkit_fake_activation_patches:
    .globl a_102695
a_102695:
    endbr64
a_102699:
    push r15
a_10269b:
    push r14
a_10269d:
    push r13
a_10269f:
    push r12
a_1026a1:
    push rbp
a_1026a2:
    push rbx
a_1026a3:
    sub rsp, 0x208
a_1026aa:
    xor eax, eax
a_1026ac:
    call a_113620
a_1026b1:
    lea rdi, [rsp + 0x38]
a_1026b6:
    movzx esi, ax
a_1026b9:
    mov dword ptr [rsp + 0x2c], esi
a_1026bd:
    call a_105ffe
a_1026c2:
    mov eax, dword ptr [rsp + 0x14c]
a_1026c9:
    mov esi, dword ptr [rsp + 0x12c]
a_1026d0:
    mov rbx, qword ptr [rsp + 0x130]
a_1026d8:
    mov r12d, dword ptr [rsp + 0x138]
a_1026e0:
    mov dword ptr [rsp + 0xc], eax
a_1026e4:
    mov eax, dword ptr [rsp + 0x154]
a_1026eb:
    mov dword ptr [rsp + 0x28], esi
a_1026ef:
    mov ebp, dword ptr [rsp + 0x148]
a_1026f6:
    mov r13d, dword ptr [rsp + 0x150]
a_1026fe:
    mov r15d, dword ptr [rsp + 0x1a8]
a_102706:
    mov dword ptr [rsp + 0x10], eax
a_10270a:
    mov eax, dword ptr [rsp + 0x160]
a_102711:
    mov dword ptr [rsp + 0x14], eax
a_102715:
    mov eax, dword ptr [rsp + 0x168]
a_10271c:
    mov dword ptr [rsp + 0x18], eax
a_102720:
    mov eax, dword ptr [rsp + 0x170]
a_102727:
    mov dword ptr [rsp + 0x1c], eax
a_10272b:
    mov eax, dword ptr [rsp + 0x178]
a_102732:
    mov dword ptr [rsp + 0x20], eax
a_102736:
    mov eax, dword ptr [rsp + 0x188]
a_10273d:
    mov dword ptr [rsp + 0x24], eax
a_102741:
    mov eax, dword ptr [rsp + 0x1a4]
a_102748:
    mov dword ptr [rsp + 8], eax
a_10274c:
    xor eax, eax
a_10274e:
    call a_113604
a_102753:
    mov r14, rax
a_102756:
    mov rax, cr0
a_102759:
    and rax, 0xfffffffffffeffff
a_10275f:
    mov cr0, rax
a_102762:
    mov eax, dword ptr [rsp + 0x118]
a_102769:
    mov ecx, dword ptr [rsp + 0x2c]
a_10276d:
    mov esi, dword ptr [rsp + 0x28]
a_102771:
    mov dword ptr [rax + r14], 0
a_102779:
    mov eax, dword ptr [rsp + 0x11c]
a_102780:
    mov dword ptr [rax + r14], 0
a_102788:
    mov eax, dword ptr [rsp + 0x120]
a_10278f:
    mov dword ptr [rax + r14], 0x90c3c031
a_102797:
    mov eax, dword ptr [rsp + 0x124]
a_10279e:
    mov dword ptr [rax + r14], 0x90c301b0
a_1027a6:
    mov eax, dword ptr [rsp + 0x128]
a_1027ad:
    mov dword ptr [rax + r14], 0x90c301b0
a_1027b5:
    lea eax, [rcx - 0x1f9]
a_1027bb:
    cmp ax, 0xfa
a_1027bf:
    .byte 0x77
    .byte (a_1027df - . - 1) & 0xff
a_1027c1:
    test r12d, r12d
a_1027c4:
    mov qword ptr [rsi + r14], rbx
a_1027c8:
    .byte 0x0f, 0x84
    .long a_10287e - . - 4
a_1027ce:
    mov rax, qword ptr [rsp + 0x140]
a_1027d6:
    mov edi, r12d
a_1027d9:
    mov dword ptr [rdi + r14], eax
a_1027dd:
    .byte 0xeb
    .byte (a_102859 - . - 1) & 0xff
a_1027df:
    lea eax, [rcx - 0x320]
a_1027e5:
    cmp ax, 0xc9
a_1027e9:
    .byte 0x77
    .byte (a_1027f5 - . - 1) & 0xff
a_1027eb:
    mov word ptr [rsi + r14], bx
a_1027f0:
    .byte 0xe9
    .long a_102a3f - . - 4
a_1027f5:
    lea eax, [rcx - 0x41a]
a_1027fb:
    cmp ax, 0x160
a_1027ff:
    .byte 0x77
    .byte (a_102850 - . - 1) & 0xff
a_102801:
    mov dword ptr [rsi + r14], ebx
a_102805:
    mov ebx, dword ptr [rsp + 0xc]
a_102809:
    add rbp, r14
a_10280c:
    add r13, r14
a_10280f:
    mov byte ptr [rbp], 0x90
a_102813:
    mov byte ptr [rbp + 1], 0x90
a_102817:
    add rbx, r14
a_10281a:
    mov byte ptr [rbp + 2], 0x90
a_10281e:
    mov byte ptr [rbp + 3], 0x90
a_102822:
    mov byte ptr [rbp + 4], 0x90
a_102826:
    mov byte ptr [rbp + 5], 0x90
a_10282a:
    mov byte ptr [rbx], 0x90
a_10282d:
    mov byte ptr [rbx + 1], 0x90
a_102831:
    mov byte ptr [rbx + 2], 0x90
a_102835:
    mov byte ptr [rbx + 3], 0x90
a_102839:
    mov byte ptr [rbx + 4], 0x90
a_10283d:
    mov byte ptr [rbx + 5], 0x90
a_102841:
    mov byte ptr [r13], 0x90
a_102846:
    mov byte ptr [r13 + 1], 0xe9
a_10284b:
    .byte 0xe9
    .long a_102a3f - . - 4
a_102850:
    test r12d, r12d
a_102853:
    .byte 0x0f, 0x85
    .long a_1027ce - . - 4
a_102859:
    cmp cx, 0x31f
a_10285e:
    .byte 0x76
    .byte (a_10287e - . - 1) & 0xff
a_102860:
    mov eax, dword ptr [rsp + 0x10]
a_102864:
    add rax, r14
a_102867:
    mov byte ptr [rax], 0x90
a_10286a:
    mov byte ptr [rax + 1], 0x90
a_10286e:
    mov byte ptr [rax + 2], 0x90
a_102872:
    mov byte ptr [rax + 3], 0x90
a_102876:
    mov byte ptr [rax + 4], 0x90
a_10287a:
    mov byte ptr [rax + 5], 0x90
a_10287e:
    mov eax, dword ptr [rsp + 0x158]
a_102885:
    mov dword ptr [rax + r14], 0x90c301b0
a_10288d:
    mov eax, dword ptr [rsp + 0x15c]
a_102894:
    mov dword ptr [rax + r14], 0x90c301b0
a_10289c:
    mov eax, dword ptr [rsp + 0x14]
a_1028a0:
    add rax, r14
a_1028a3:
    cmp cx, 0x29e
a_1028a8:
    mov byte ptr [rax], 0x31
a_1028ab:
    mov byte ptr [rax + 1], 0xc0
a_1028af:
    mov byte ptr [rax + 2], 0xeb
a_1028b3:
    mov byte ptr [rax + 3], 1
a_1028b7:
    mov eax, dword ptr [rsp + 0x164]
a_1028be:
    mov word ptr [rax + r14], 0x9090
a_1028c5:
    .byte 0x76
    .byte (a_1028d7 - . - 1) & 0xff
a_1028c7:
    mov eax, dword ptr [rsp + 0x18]
a_1028cb:
    add rax, r14
a_1028ce:
    mov word ptr [rax], 0x9090
a_1028d3:
    mov byte ptr [rax + 2], 0x90
a_1028d7:
    mov eax, dword ptr [rsp + 0x16c]
a_1028de:
    cmp cx, 0x29e
a_1028e3:
    mov word ptr [rax + r14], 0x9090
a_1028ea:
    .byte 0x76
    .byte (a_1028fc - . - 1) & 0xff
a_1028ec:
    mov eax, dword ptr [rsp + 0x1c]
a_1028f0:
    add rax, r14
a_1028f3:
    mov word ptr [rax], 0x9090
a_1028f8:
    mov byte ptr [rax + 2], 0x90
a_1028fc:
    mov eax, dword ptr [rsp + 0x174]
a_102903:
    cmp cx, 0x29e
a_102908:
    mov word ptr [rax + r14], 0x9090
a_10290f:
    .byte 0x76
    .byte (a_102921 - . - 1) & 0xff
a_102911:
    mov eax, dword ptr [rsp + 0x20]
a_102915:
    add rax, r14
a_102918:
    mov word ptr [rax], 0x9090
a_10291d:
    mov byte ptr [rax + 2], 0x90
a_102921:
    mov r12d, dword ptr [rsp + 0x24]
a_102926:
    sub cx, 0x29f
a_10292b:
    add r12, r14
a_10292e:
    cmp cx, 1
a_102932:
    .byte 0x77
    .byte (a_10293b - . - 1) & 0xff
a_102934:
    mov byte ptr [r12], 0xeb
a_102939:
    .byte 0xeb
    .byte (a_102942 - . - 1) & 0xff
a_10293b:
    mov word ptr [r12], 0x9090
a_102942:
    mov eax, dword ptr [rsp + 0x18c]
a_102949:
    lea rbp, [rip + d_102684]
a_102950:
    mov edi, dword ptr [rsp + 0x1ac]
a_102957:
    mov rsi, rbp
a_10295a:
    mov byte ptr [rax + r14], 0xc3
a_10295f:
    mov eax, dword ptr [rsp + 0x190]
a_102966:
    add rdi, r14
a_102969:
    mov dword ptr [rax + r14], 0x90c301b0
a_102971:
    mov eax, dword ptr [rsp + 0x194]
a_102978:
    mov byte ptr [rax + r14], 0x40
a_10297d:
    call a_105d7a
a_102982:
    mov edi, dword ptr [rsp + 0x1b0]
a_102989:
    mov rsi, rbp
a_10298c:
    add rdi, r14
a_10298f:
    call a_105d7a
a_102994:
    mov eax, dword ptr [rsp + 0x198]
a_10299b:
    mov rcx, qword ptr [rip + 0x99e1e]
a_1029a2:
    mov word ptr [rax + r14], 0x9090
a_1029a9:
    mov eax, dword ptr [rsp + 0x19c]
a_1029b0:
    test rcx, rcx
a_1029b3:
    mov word ptr [rax + r14], 0x9090
a_1029ba:
    mov eax, dword ptr [rsp + 0x1a0]
a_1029c1:
    mov word ptr [rax + r14], 0x9090
a_1029c8:
    .byte 0x74
    .byte (a_102a13 - . - 1) & 0xff
a_1029ca:
    xor eax, eax
a_1029cc:
    call rcx
a_1029ce:
    test eax, eax
a_1029d0:
    .byte 0x74
    .byte (a_102a13 - . - 1) & 0xff
a_1029d2:
    cmp qword ptr [rip + 0x99dde], 0
a_1029da:
    setne cl
a_1029dd:
    cmp dword ptr [rsp + 8], 0
a_1029e2:
    setne al
a_1029e5:
    test cl, al
a_1029e7:
    .byte 0x74
    .byte (a_102a13 - . - 1) & 0xff
a_1029e9:
    test r15d, r15d
a_1029ec:
    .byte 0x74
    .byte (a_102a13 - . - 1) & 0xff
a_1029ee:
    mov eax, dword ptr [rsp + 8]
a_1029f2:
    xor edi, edi
a_1029f4:
    mov byte ptr [rax + r14], 0
a_1029f9:
    mov byte ptr [r15 + r14], 0x94
a_1029fe:
    call qword ptr [rip + 0x99db4]
a_102a04:
    lea rdi, [rip + d_19acf1]
a_102a0b:
    xor eax, eax
a_102a0d:
    call qword ptr [rip + 0x99f7d]
a_102a13:
    mov rax, cr0
a_102a16:
    or rax, 0x10000
a_102a1c:
    mov cr0, rax
a_102a1f:
    add rsp, 0x208
a_102a26:
    lea rdi, [rip + d_19ad1f]
a_102a2d:
    pop rbx
a_102a2e:
    xor eax, eax
a_102a30:
    pop rbp
a_102a31:
    pop r12
a_102a33:
    pop r13
a_102a35:
    pop r14
a_102a37:
    pop r15
a_102a39:
    jmp qword ptr [rip + 0x99f51]
a_102a3f:
    test r12d, r12d
a_102a42:
    .byte 0x0f, 0x85
    .long a_1027ce - . - 4
a_102a48:
    .byte 0xe9
    .long a_102860 - . - 4
