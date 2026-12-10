/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_138305, "ax"
    .globl f_overlay_sub_138305
f_overlay_sub_138305:
    .globl a_138305
a_138305:
    endbr64
a_138309:
    test rdi, rdi
a_13830c:
    .byte 0x74
    .byte (a_13835d - . - 1) & 0xff
a_13830e:
    push rbp
a_13830f:
    mov rbp, rdi
a_138312:
    sub rsp, 0x10
a_138316:
    mov rax, qword ptr [rdi]
a_138319:
    test rax, rax
a_13831c:
    .byte 0x74
    .byte (a_138357 - . - 1) & 0xff
a_13831e:
    mov rdi, qword ptr [rax]
a_138321:
    test rdi, rdi
a_138324:
    .byte 0x74
    .byte (a_138357 - . - 1) & 0xff
a_138326:
    mov qword ptr [rsp + 8], rdx
a_13832b:
    call qword ptr [rip + d_18a4a0]
a_138331:
    test rax, rax
a_138334:
    mov rdi, rax
a_138337:
    .byte 0x74
    .byte (a_138357 - . - 1) & 0xff
a_138339:
    call qword ptr [rip + d_18a488]
a_13833f:
    test rax, rax
a_138342:
    mov rdi, rax
a_138345:
    .byte 0x74
    .byte (a_138357 - . - 1) & 0xff
a_138347:
    lea rdx, [rsp + 8]
a_13834c:
    xor ecx, ecx
a_13834e:
    mov rsi, rbp
a_138351:
    call qword ptr [rip + d_18a480]
a_138357:
    add rsp, 0x10
a_13835b:
    pop rbp
a_13835c:
    ret
a_13835d:
    ret
