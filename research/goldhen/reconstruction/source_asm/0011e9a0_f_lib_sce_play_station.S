/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11e9a0, "ax"
    .globl f_lib_sce_play_station
f_lib_sce_play_station:
a_11e9a0:
    endbr64
a_11e9a4:
    push rcx
a_11e9a5:
    call qword ptr [rip + d_18a468]
a_11e9ab:
    test rax, rax
a_11e9ae:
    mov qword ptr [rip + d_18a9d0], rax
a_11e9b5:
    .byte 0x75
    .byte (a_11e9be - . - 1) & 0xff
a_11e9b7:
    xor eax, eax
a_11e9b9:
    .byte 0xe9
    .long a_11eb9e - . - 4
a_11e9be:
    mov rdi, rax
a_11e9c1:
    call qword ptr [rip + d_18a4b8]
a_11e9c7:
    test rax, rax
a_11e9ca:
    .byte 0x74
    .byte (a_11e9b7 - . - 1) & 0xff
a_11e9cc:
    call qword ptr [rip + d_18a8e8]
a_11e9d2:
    lea rdi, [rip + d_1870ba]
a_11e9d9:
    mov rsi, rax
a_11e9dc:
    xor eax, eax
a_11e9de:
    call a_11e478
a_11e9e3:
    test rax, rax
a_11e9e6:
    mov qword ptr [rip + d_18a9b0], rax
a_11e9ed:
    .byte 0x75
    .byte (a_11ea0d - . - 1) & 0xff
a_11e9ef:
    call qword ptr [rip + d_18a8e8]
a_11e9f5:
    lea rdi, [rip + d_1870e1]
a_11e9fc:
    mov rsi, rax
a_11e9ff:
    xor eax, eax
a_11ea01:
    call a_11e478
a_11ea06:
    mov qword ptr [rip + d_18a9b0], rax
a_11ea0d:
    lea rdi, [rip + d_187112]
a_11ea14:
    xor eax, eax
a_11ea16:
    call a_11e478
a_11ea1b:
    lea rdi, [rip + d_187130]
a_11ea22:
    mov qword ptr [rip + d_18a9c0], rax
a_11ea29:
    xor eax, eax
a_11ea2b:
    call a_11e478
a_11ea30:
    mov qword ptr [rip + d_18a9b8], rax
a_11ea37:
    call qword ptr [rip + d_18a8e8]
a_11ea3d:
    lea rdi, [rip + d_187153]
a_11ea44:
    mov rsi, rax
a_11ea47:
    xor eax, eax
a_11ea49:
    call a_11e478
a_11ea4e:
    mov qword ptr [rip + d_18a9c8], rax
a_11ea55:
    call qword ptr [rip + d_18a8e8]
a_11ea5b:
    lea rdi, [rip + d_18717b]
a_11ea62:
    mov rsi, rax
a_11ea65:
    xor eax, eax
a_11ea67:
    call a_11e478
a_11ea6c:
    mov qword ptr [rip + d_18a9a8], rax
a_11ea73:
    call qword ptr [rip + d_18a8e8]
a_11ea79:
    lea rdi, [rip + d_1871a7]
a_11ea80:
    mov rsi, rax
a_11ea83:
    xor eax, eax
a_11ea85:
    call a_11e478
a_11ea8a:
    mov qword ptr [rip + d_18a9a0], rax
a_11ea91:
    call qword ptr [rip + d_18a8e8]
a_11ea97:
    lea rdi, [rip + d_1871c3]
a_11ea9e:
    mov rsi, rax
a_11eaa1:
    xor eax, eax
a_11eaa3:
    call a_11e478
a_11eaa8:
    mov qword ptr [rip + d_18a998], rax
a_11eaaf:
    call qword ptr [rip + d_18a8e8]
a_11eab5:
    lea rdi, [rip + d_1871ea]
a_11eabc:
    mov rsi, rax
a_11eabf:
    xor eax, eax
a_11eac1:
    call a_11e478
a_11eac6:
    mov qword ptr [rip + d_18a990], rax
a_11eacd:
    call qword ptr [rip + d_18a8e8]
a_11ead3:
    lea rdi, [rip + d_187208]
a_11eada:
    mov rsi, rax
a_11eadd:
    xor eax, eax
a_11eadf:
    call a_11e478
a_11eae4:
    mov qword ptr [rip + d_18a988], rax
a_11eaeb:
    call qword ptr [rip + d_18a8e8]
a_11eaf1:
    lea rdi, [rip + d_187236]
a_11eaf8:
    mov rsi, rax
a_11eafb:
    xor eax, eax
a_11eafd:
    call a_11e478
a_11eb02:
    mov qword ptr [rip + d_18a980], rax
a_11eb09:
    call qword ptr [rip + d_18a8e8]
a_11eb0f:
    lea rdi, [rip + d_187267]
a_11eb16:
    mov rsi, rax
a_11eb19:
    xor eax, eax
a_11eb1b:
    call a_11e478
a_11eb20:
    mov qword ptr [rip + d_18a978], rax
a_11eb27:
    call qword ptr [rip + d_18a8e8]
a_11eb2d:
    lea rdi, [rip + d_18729b]
a_11eb34:
    mov rsi, rax
a_11eb37:
    xor eax, eax
a_11eb39:
    call a_11e478
a_11eb3e:
    mov qword ptr [rip + d_18a970], rax
a_11eb45:
    call a_12779d
a_11eb4a:
    lea rdx, [rip + d_187076]
a_11eb51:
    lea rsi, [rip + d_18708a]
a_11eb58:
    shr eax, 0x10
a_11eb5b:
    lea rcx, [rip + d_1870a2]
a_11eb62:
    mov edi, eax
a_11eb64:
    and edi, 0xfffffffd
a_11eb67:
    cmp edi, 0x505
a_11eb6d:
    .byte 0x75
    .byte (a_11eb7c - . - 1) & 0xff
a_11eb6f:
    lea rdx, [rip + d_187058]
a_11eb76:
    mov rsi, rdx
a_11eb79:
    mov rcx, rdx
a_11eb7c:
    mov dword ptr [rip + d_18a968], eax
a_11eb82:
    mov qword ptr [rip + d_18a960], rdx
a_11eb89:
    mov qword ptr [rip + d_18a958], rsi
a_11eb90:
    mov qword ptr [rip + d_18a950], rcx
a_11eb97:
    call a_11e94c
a_11eb9c:
    mov al, 1
a_11eb9e:
    pop rdx
a_11eb9f:
    ret
