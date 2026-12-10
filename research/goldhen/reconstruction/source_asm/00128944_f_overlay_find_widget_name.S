/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_128944, "ax"
    .globl f_overlay_find_widget_name
f_overlay_find_widget_name:
a_128944:
    endbr64
a_128948:
    push r13
a_12894a:
    push r12
a_12894c:
    push rbp
a_12894d:
    push rbx
a_12894e:
    sub rsp, 0x18
a_128952:
    mov rbx, rdi
a_128955:
    mov rbp, rsi
a_128958:
    xor r13d, r13d
a_12895b:
    call a_1288de
a_128960:
    test al, al
a_128962:
    .byte 0x74
    .byte (a_1289c6 - . - 1) & 0xff
a_128964:
    mov edi, 0x18
a_128969:
    call a_11c085
a_12896e:
    mov rdi, rax
a_128971:
    mov r12, rax
a_128974:
    call a_1288ac
a_128979:
    mov rdi, qword ptr [rbx + 8]
a_12897d:
    lea rdx, [rsp + 8]
a_128982:
    mov rsi, rbp
a_128985:
    mov qword ptr [rsp + 8], r12
a_12898a:
    call a_11be38
a_12898f:
    test eax, eax
a_128991:
    .byte 0x75
    .byte (a_1289c6 - . - 1) & 0xff
a_128993:
    mov rdi, rbp
a_128996:
    call a_11e5a2
a_12899b:
    mov rsi, qword ptr [rbx + 0x10]
a_12899f:
    lea rcx, [rip + d_185371]
a_1289a6:
    mov rdx, qword ptr [rbx]
a_1289a9:
    mov r8, rax
a_1289ac:
    mov rdi, qword ptr [rip + d_18a9c0]
a_1289b3:
    mov rbp, qword ptr [rsp + 8]
a_1289b8:
    call a_138cbb
a_1289bd:
    mov r13, qword ptr [rsp + 8]
a_1289c2:
    mov qword ptr [rbp], rax
a_1289c6:
    add rsp, 0x18
a_1289ca:
    mov rax, r13
a_1289cd:
    pop rbx
a_1289ce:
    pop rbp
a_1289cf:
    pop r12
a_1289d1:
    pop r13
a_1289d3:
    ret
