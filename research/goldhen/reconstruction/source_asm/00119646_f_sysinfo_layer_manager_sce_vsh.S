/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_119646, "ax"
    .globl f_sysinfo_layer_manager_sce_vsh
f_sysinfo_layer_manager_sce_vsh:
    .globl a_119646
a_119646:
    endbr64
a_11964a:
    push r12
a_11964c:
    push rbp
a_11964d:
    push rbx
a_11964e:
    mov rbp, rdi
a_119651:
    call a_11bfa7
a_119656:
    movzx edi, byte ptr [rip + d_18aa65]
a_11965d:
    mov qword ptr [rip + d_18a2b8], rax
a_119664:
    call a_11b292
a_119669:
    mov rdi, rbp
a_11966c:
    call a_11908c
a_119671:
    call a_125bb0
a_119676:
    mov rdi, qword ptr [rip + d_18a9c0]
a_11967d:
    lea rdx, [rip + d_185578]
a_119684:
    lea rsi, [rip + d_185585]
a_11968b:
    mov byte ptr [rip + d_18a2c0], 0
a_119692:
    call a_11e562
a_119697:
    lea rdi, [rip + d_18559f]
a_11969e:
    mov rbp, rax
a_1196a1:
    xor eax, eax
a_1196a3:
    call a_11e5a2
a_1196a8:
    mov rdi, qword ptr [rip + d_18a9c0]
a_1196af:
    mov rsi, rbp
a_1196b2:
    mov ecx, 1
a_1196b7:
    lea rdx, [rip + d_1855a4]
a_1196be:
    mov r12, rax
a_1196c1:
    xor ebp, ebp
a_1196c3:
    call a_11e7be
a_1196c8:
    test rax, rax
a_1196cb:
    .byte 0x74
    .byte (a_1196d5 - . - 1) & 0xff
a_1196cd:
    mov rdi, r12
a_1196d0:
    call rax
a_1196d2:
    mov rbp, rax
a_1196d5:
    mov edi, 0x18
a_1196da:
    call a_11c085
a_1196df:
    mov rdi, rax
a_1196e2:
    mov rbx, rax
a_1196e5:
    call a_1288ac
a_1196ea:
    test rbp, rbp
a_1196ed:
    mov qword ptr [rip + d_18a2d8], rbx
a_1196f4:
    .byte 0x75
    .byte (a_1196fa - . - 1) & 0xff
a_1196f6:
    xor eax, eax
a_1196f8:
    .byte 0xeb
    .byte (a_119745 - . - 1) & 0xff
a_1196fa:
    mov rax, qword ptr [rbp]
a_1196fe:
    test rax, rax
a_119701:
    .byte 0x74
    .byte (a_1196f6 - . - 1) & 0xff
a_119703:
    mov rdi, qword ptr [rax]
a_119706:
    test rdi, rdi
a_119709:
    .byte 0x74
    .byte (a_1196f6 - . - 1) & 0xff
a_11970b:
    lea rsi, [rip + d_1855bd]
a_119712:
    call qword ptr [rip + d_18a4a0]
a_119718:
    test rax, rax
a_11971b:
    mov rdi, rax
a_11971e:
    .byte 0x74
    .byte (a_1196f6 - . - 1) & 0xff
a_119720:
    call qword ptr [rip + d_18a490]
a_119726:
    test rax, rax
a_119729:
    mov rsi, rax
a_11972c:
    .byte 0x74
    .byte (a_1196f6 - . - 1) & 0xff
a_11972e:
    mov rdi, qword ptr [rip + d_18a9d0]
a_119735:
    call qword ptr [rip + d_18a4c8]
a_11973b:
    test rax, rax
a_11973e:
    .byte 0x74
    .byte (a_1196f6 - . - 1) & 0xff
a_119740:
    mov rdi, rbp
a_119743:
    call rax
a_119745:
    mov rsi, qword ptr [rip + d_18a958]
a_11974c:
    lea rdx, [rip + d_18884a]
a_119753:
    mov rdi, qword ptr [rip + d_18a9b0]
a_11975a:
    mov qword ptr [rbx], rax
a_11975d:
    call a_11e562
a_119762:
    mov rsi, qword ptr [rip + d_18a958]
a_119769:
    lea rdx, [rip + d_185414]
a_119770:
    mov rdi, qword ptr [rip + d_18a9b0]
a_119777:
    mov qword ptr [rip + d_18a2d0], rax
a_11977e:
    call a_11e562
a_119783:
    cmp byte ptr [rip + d_18aa65], 0
a_11978a:
    mov qword ptr [rip + d_18a2c8], rax
a_119791:
    .byte 0x74
    .byte (a_1197a6 - . - 1) & 0xff
a_119793:
    lea rdi, [rip + d_185518]
a_11979a:
    call a_119206
a_11979f:
    mov byte ptr [rip + d_18a2ed], 1
a_1197a6:
    cmp byte ptr [rip + d_18aa67], 0
a_1197ad:
    .byte 0x74
    .byte (a_119816 - . - 1) & 0xff
a_1197af:
    lea rdi, [rip + d_18551d]
a_1197b6:
    call a_119206
a_1197bb:
    lea rdi, [rip + d_18551c]
a_1197c2:
    call a_119206
a_1197c7:
    lea rdi, [rip + d_185527]
a_1197ce:
    call a_119206
a_1197d3:
    lea rdi, [rip + d_185531]
a_1197da:
    call a_119206
a_1197df:
    lea rdi, [rip + d_18553f]
a_1197e6:
    call a_119206
a_1197eb:
    lea rdi, [rip + d_185548]
a_1197f2:
    call a_119206
a_1197f7:
    lea rdi, [rip + d_185551]
a_1197fe:
    call a_119206
a_119803:
    lea rdi, [rip + d_18555e]
a_11980a:
    call a_119206
a_11980f:
    mov byte ptr [rip + d_18a2eb], 1
a_119816:
    call a_119140
a_11981b:
    call a_1190fe
a_119820:
    call a_11958c
a_119825:
    pop rbx
a_119826:
    mov byte ptr [rip + d_18a2c1], 1
a_11982d:
    pop rbp
a_11982e:
    pop r12
a_119830:
    ret
