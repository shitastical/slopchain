/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_127937, "ax"
    .globl f_bbb_bbbabbb
f_bbb_bbbabbb:
    .globl a_127937
a_127937:
    endbr64
a_12793b:
    mov r8, rdx
a_12793e:
    add rsi, rdi
a_127941:
    xor edx, edx
a_127943:
    xor eax, eax
a_127945:
    xor r9d, r9d
a_127948:
    lea r11, [rip + d_183748]
a_12794f:
    cmp rdi, rsi
a_127952:
    .byte 0x73
    .byte (a_1279b1 - . - 1) & 0xff
a_127954:
    lea r10, [rdi + 1]
a_127958:
    movsx rdi, byte ptr [rdi]
a_12795c:
    movzx edi, byte ptr [r11 + rdi]
a_127961:
    cmp dil, 0x41
a_127965:
    .byte 0x74
    .byte (a_1279a9 - . - 1) & 0xff
a_127967:
    cmp dil, 0x42
a_12796b:
    .byte 0x0f, 0x84
    .long a_1279f9 - . - 4
a_127971:
    cmp dil, 0x40
a_127975:
    .byte 0x74
    .byte (a_1279ac - . - 1) & 0xff
a_127977:
    shl eax, 6
a_12797a:
    inc r9d
a_12797d:
    or eax, edi
a_12797f:
    cmp r9b, 4
a_127983:
    .byte 0x75
    .byte (a_1279ac - . - 1) & 0xff
a_127985:
    add rdx, 3
a_127989:
    cmp qword ptr [rcx], rdx
a_12798c:
    .byte 0x72
    .byte (a_1279f9 - . - 1) & 0xff
a_12798e:
    mov edi, eax
a_127990:
    movbe word ptr [r8 + 1], ax
a_127997:
    shr edi, 0x10
a_12799a:
    add r8, 3
a_12799e:
    mov byte ptr [r8 - 3], dil
a_1279a2:
    xor eax, eax
a_1279a4:
    xor r9d, r9d
a_1279a7:
    .byte 0xeb
    .byte (a_1279ac - . - 1) & 0xff
a_1279a9:
    mov r10, rsi
a_1279ac:
    mov rdi, r10
a_1279af:
    .byte 0xeb
    .byte (a_12794f - . - 1) & 0xff
a_1279b1:
    cmp r9b, 3
a_1279b5:
    .byte 0x75
    .byte (a_1279d7 - . - 1) & 0xff
a_1279b7:
    add rdx, 2
a_1279bb:
    cmp qword ptr [rcx], rdx
a_1279be:
    mov r9d, 1
a_1279c4:
    .byte 0x72
    .byte (a_1279ff - . - 1) & 0xff
a_1279c6:
    mov esi, eax
a_1279c8:
    shr eax, 2
a_1279cb:
    shr esi, 0xa
a_1279ce:
    mov byte ptr [r8 + 1], al
a_1279d2:
    mov byte ptr [r8], sil
a_1279d5:
    .byte 0xeb
    .byte (a_1279f1 - . - 1) & 0xff
a_1279d7:
    cmp r9b, 2
a_1279db:
    .byte 0x75
    .byte (a_1279f1 - . - 1) & 0xff
a_1279dd:
    inc rdx
a_1279e0:
    cmp qword ptr [rcx], rdx
a_1279e3:
    mov r9d, 1
a_1279e9:
    .byte 0x72
    .byte (a_1279ff - . - 1) & 0xff
a_1279eb:
    shr eax, 4
a_1279ee:
    mov byte ptr [r8], al
a_1279f1:
    mov qword ptr [rcx], rdx
a_1279f4:
    xor r9d, r9d
a_1279f7:
    .byte 0xeb
    .byte (a_1279ff - . - 1) & 0xff
a_1279f9:
    mov r9d, 1
a_1279ff:
    mov eax, r9d
a_127a02:
    ret
