/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1050a9, "ax"
    .globl f_lib_sce_service_sprx
f_lib_sce_service_sprx:
    .globl a_1050a9
a_1050a9:
    endbr64
a_1050ad:
    push r13
a_1050af:
    push r12
a_1050b1:
    push rbp
a_1050b2:
    push rbx
a_1050b3:
    sub rsp, 0x28
a_1050b7:
    mov r8, rdx
a_1050ba:
    lea rcx, [rsp + 0x18]
a_1050bf:
    xor edx, edx
a_1050c1:
    mov rbp, rdi
a_1050c4:
    call a_104f11
a_1050c9:
    test eax, eax
a_1050cb:
    .byte 0x74
    .byte (a_1050d7 - . - 1) & 0xff
a_1050cd:
    mov eax, 1
a_1050d2:
    .byte 0xe9
    .long a_10516d - . - 4
a_1050d7:
    lea rdx, [rsp + 0x10]
a_1050dc:
    lea rsi, [rsp + 8]
a_1050e1:
    mov rdi, rbp
a_1050e4:
    call a_1039ef
a_1050e9:
    test eax, eax
a_1050eb:
    .byte 0x75
    .byte (a_1050cd - . - 1) & 0xff
a_1050ed:
    mov rbx, qword ptr [rsp + 8]
a_1050f2:
    xor r12d, r12d
a_1050f5:
    lea r13, [rip + d_19ad9f]
a_1050fc:
    test rbx, rbx
a_1050ff:
    .byte 0x74
    .byte (a_1050cd - . - 1) & 0xff
a_105101:
    cmp qword ptr [rsp + 0x10], r12
a_105106:
    .byte 0x76
    .byte (a_105147 - . - 1) & 0xff
a_105108:
    cmp word ptr [rbx + 0x38], 5
a_10510d:
    .byte 0x75
    .byte (a_10513e - . - 1) & 0xff
a_10510f:
    mov edx, 0xa
a_105114:
    mov rsi, r13
a_105117:
    mov rdi, rbx
a_10511a:
    call qword ptr [rip + 0x97840]
a_105120:
    test eax, eax
a_105122:
    .byte 0x75
    .byte (a_10513e - . - 1) & 0xff
a_105124:
    mov rsi, qword ptr [rbx + 0x20]
a_105128:
    mov ecx, 7
a_10512d:
    mov rdx, qword ptr [rbx + 0x28]
a_105131:
    mov rdi, rbp
a_105134:
    sub rdx, rsi
a_105137:
    call a_103e75
a_10513c:
    .byte 0xeb
    .byte (a_105147 - . - 1) & 0xff
a_10513e:
    inc r12
a_105141:
    add rbx, 0x3a
a_105145:
    .byte 0xeb
    .byte (a_105101 - . - 1) & 0xff
a_105147:
    lea rsi, [rip + d_19af49]
a_10514e:
    mov rdi, rbp
a_105151:
    call a_104fd1
a_105156:
    mov rsi, qword ptr [rsp + 0x18]
a_10515b:
    xor edx, edx
a_10515d:
    mov rdi, rbp
a_105160:
    call a_103ee0
a_105165:
    test eax, eax
a_105167:
    setne al
a_10516a:
    movzx eax, al
a_10516d:
    add rsp, 0x28
a_105171:
    pop rbx
a_105172:
    pop rbp
a_105173:
    pop r12
a_105175:
    pop r13
a_105177:
    ret
