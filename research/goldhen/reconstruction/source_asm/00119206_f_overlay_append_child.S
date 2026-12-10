/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_119206, "ax"
    .globl f_overlay_append_child
f_overlay_append_child:
    .globl a_119206
a_119206:
    endbr64
a_11920a:
    push r12
a_11920c:
    mov r12, rdi
a_11920f:
    push rbp
a_119210:
    mov edi, 0x40
a_119215:
    push rbx
a_119216:
    call a_11c085
a_11921b:
    vxorps xmm5, xmm5, xmm5
a_11921f:
    vmovss xmm4, dword ptr [rip + d_1854d4]
a_119227:
    push 0
a_119229:
    xor r8d, r8d
a_11922c:
    push 1
a_11922e:
    lea rdx, [rip + d_188e82]
a_119235:
    mov rdi, rax
a_119238:
    mov r9d, 3
a_11923e:
    mov ecx, 0x14
a_119243:
    vmovss xmm1, xmm5, xmm5
a_119247:
    vmovss xmm0, xmm5, xmm5
a_11924b:
    mov rsi, r12
a_11924e:
    mov rbp, rax
a_119251:
    vmovss xmm3, xmm4, xmm4
a_119255:
    vmovss xmm2, xmm4, xmm4
a_119259:
    call a_11d518
a_11925e:
    mov rbx, qword ptr [rip + d_18a2d8]
a_119265:
    pop rax
a_119266:
    pop rdx
a_119267:
    cmp qword ptr [rbx], 0
a_11926b:
    .byte 0x74
    .byte (a_1192cd - . - 1) & 0xff
a_11926d:
    mov rsi, r12
a_119270:
    mov rdi, rbx
a_119273:
    call a_1288de
a_119278:
    test al, al
a_11927a:
    .byte 0x75
    .byte (a_1192cd - . - 1) & 0xff
a_11927c:
    mov rdi, qword ptr [rbx + 8]
a_119280:
    mov rdx, rbp
a_119283:
    mov rsi, r12
a_119286:
    call a_11bd1f
a_11928b:
    mov rsi, qword ptr [rbx + 0x10]
a_11928f:
    mov ecx, 1
a_119294:
    mov rdi, qword ptr [rip + d_18a9c0]
a_11929b:
    lea rdx, [rip + d_185492]
a_1192a2:
    mov rbp, qword ptr [rbp]
a_1192a6:
    mov r12, qword ptr [rbx]
a_1192a9:
    call a_11e7be
a_1192ae:
    test rax, rax
a_1192b1:
    .byte 0x74
    .byte (a_1192cd - . - 1) & 0xff
a_1192b3:
    test r12, r12
a_1192b6:
    .byte 0x74
    .byte (a_1192c4 - . - 1) & 0xff
a_1192b8:
    pop rbx
a_1192b9:
    mov rsi, rbp
a_1192bc:
    mov rdi, r12
a_1192bf:
    pop rbp
a_1192c0:
    pop r12
a_1192c2:
    jmp rax
a_1192c4:
    pop rbx
a_1192c5:
    mov rdi, rbp
a_1192c8:
    pop rbp
a_1192c9:
    pop r12
a_1192cb:
    jmp rax
a_1192cd:
    pop rbx
a_1192ce:
    pop rbp
a_1192cf:
    pop r12
a_1192d1:
    ret
