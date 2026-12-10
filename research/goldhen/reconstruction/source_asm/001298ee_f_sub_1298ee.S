/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1298ee, "ax"
    .globl f_sub_1298ee
f_sub_1298ee:
    .globl a_1298ee
a_1298ee:
    push r13
a_1298f0:
    push r12
a_1298f2:
    push rbp
a_1298f3:
    push rbx
a_1298f4:
    push rcx
a_1298f5:
    mov r12, qword ptr [rdi + 8]
a_1298f9:
    mov rbx, rdi
a_1298fc:
    xor ebp, ebp
a_1298fe:
    xor r13d, r13d
a_129901:
    mov rax, qword ptr [rbx + 0x10]
a_129905:
    lea rdx, [r12 + rbp]
a_129909:
    cmp rax, rdx
a_12990c:
    .byte 0x76
    .byte (a_12995f - . - 1) & 0xff
a_12990e:
    mov rdx, qword ptr [rbx + 8]
a_129912:
    xor edi, edi
a_129914:
    cmp rax, rdx
a_129917:
    .byte 0x76
    .byte (a_129929 - . - 1) & 0xff
a_129919:
    mov rax, qword ptr [rbx]
a_12991c:
    movzx edi, byte ptr [rax + rdx]
a_129920:
    cmp dil, 0x22
a_129924:
    .byte 0x75
    .byte (a_129929 - . - 1) & 0xff
a_129926:
    inc r13d
a_129929:
    test r13b, 1
a_12992d:
    .byte 0x74
    .byte (a_129941 - . - 1) & 0xff
a_12992f:
    mov esi, 1
a_129934:
    mov rdi, rbx
a_129937:
    call a_1297d5
a_12993c:
    inc rbp
a_12993f:
    .byte 0xeb
    .byte (a_129901 - . - 1) & 0xff
a_129941:
    cmp dil, 0x3e
a_129945:
    .byte 0x74
    .byte (a_12995f - . - 1) & 0xff
a_129947:
    call qword ptr [rip + d_18a4e0]
a_12994d:
    mov esi, 1
a_129952:
    mov rdi, rbx
a_129955:
    inc rbp
a_129958:
    call a_1297d5
a_12995d:
    .byte 0xeb
    .byte (a_129901 - . - 1) & 0xff
a_12995f:
    xor esi, esi
a_129961:
    mov rdi, rbx
a_129964:
    call a_129794
a_129969:
    mov r8d, eax
a_12996c:
    xor eax, eax
a_12996e:
    cmp r8b, 0x3e
a_129972:
    .byte 0x75
    .byte (a_129996 - . - 1) & 0xff
a_129974:
    mov esi, 1
a_129979:
    mov rdi, rbx
a_12997c:
    call a_1297d5
a_129981:
    mov edi, 0x10
a_129986:
    call qword ptr [rip + d_18a698]
a_12998c:
    add r12, qword ptr [rbx]
a_12998f:
    mov qword ptr [rax + 8], rbp
a_129993:
    mov qword ptr [rax], r12
a_129996:
    pop rdx
a_129997:
    pop rbx
a_129998:
    pop rbp
a_129999:
    pop r12
a_12999b:
    pop r13
a_12999d:
    ret
