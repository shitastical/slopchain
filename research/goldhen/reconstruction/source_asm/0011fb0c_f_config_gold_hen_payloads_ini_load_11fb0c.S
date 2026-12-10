/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11fb0c, "ax"
    .globl f_config_gold_hen_payloads_ini_load_11fb0c
f_config_gold_hen_payloads_ini_load_11fb0c:
    .globl a_11fb0c
a_11fb0c:
    endbr64
a_11fb10:
    push r15
a_11fb12:
    push r14
a_11fb14:
    push r13
a_11fb16:
    push r12
a_11fb18:
    push rbp
a_11fb19:
    push rbx
a_11fb1a:
    push rdx
a_11fb1b:
    call a_11f61a
a_11fb20:
    call a_117b89
a_11fb25:
    lea rsi, [rip + d_1875d9]
a_11fb2c:
    mov rdi, rax
a_11fb2f:
    mov rbp, rax
a_11fb32:
    call a_117c39
a_11fb37:
    test al, al
a_11fb39:
    .byte 0x75
    .byte (a_11fb56 - . - 1) & 0xff
a_11fb3b:
    mov rdi, rbp
a_11fb3e:
    call a_117bb9
a_11fb43:
    mov byte ptr [rip + d_18aa00], 0
a_11fb4a:
    pop rax
a_11fb4b:
    pop rbx
a_11fb4c:
    pop rbp
a_11fb4d:
    pop r12
a_11fb4f:
    pop r13
a_11fb51:
    pop r14
a_11fb53:
    pop r15
a_11fb55:
    ret
a_11fb56:
    xor r12d, r12d
a_11fb59:
    lea r13, [rip + d_1875f9]
a_11fb60:
    cmp dword ptr [rbp + 8], r12d
a_11fb64:
    .byte 0x7e
    .byte (a_11fb3b - . - 1) & 0xff
a_11fb66:
    imul rbx, r12, 0x18
a_11fb6a:
    mov rax, qword ptr [rbp]
a_11fb6e:
    mov rsi, r13
a_11fb71:
    inc r12
a_11fb74:
    mov rdi, qword ptr [rax + rbx]
a_11fb78:
    call qword ptr [rip + d_18a638]
a_11fb7e:
    test eax, eax
a_11fb80:
    .byte 0x75
    .byte (a_11fb60 - . - 1) & 0xff
a_11fb82:
    xor r15d, r15d
a_11fb85:
    add rbx, qword ptr [rbp]
a_11fb89:
    lea r13, [rip + d_187cc8]
a_11fb90:
    .byte 0x74
    .byte (a_11fb3b - . - 1) & 0xff
a_11fb92:
    cmp dword ptr [rbx + 0x10], r15d
a_11fb96:
    .byte 0x7e
    .byte (a_11fb3b - . - 1) & 0xff
a_11fb98:
    mov rax, qword ptr [rbx + 8]
a_11fb9c:
    mov r14, r15
a_11fb9f:
    shl r14, 4
a_11fba3:
    mov rax, qword ptr [rax + r14]
a_11fba7:
    test rax, rax
a_11fbaa:
    .byte 0x74
    .byte (a_11fc04 - . - 1) & 0xff
a_11fbac:
    cmp byte ptr [rax], 0
a_11fbaf:
    .byte 0x74
    .byte (a_11fc04 - . - 1) & 0xff
a_11fbb1:
    mov edi, 0x10
a_11fbb6:
    call a_11c085
a_11fbbb:
    mov r12, rax
a_11fbbe:
    mov qword ptr [rax], 0
a_11fbc5:
    mov byte ptr [rax + 8], 0
a_11fbc9:
    mov rax, qword ptr [rbx + 8]
a_11fbcd:
    mov rdi, qword ptr [rax + r14]
a_11fbd1:
    call qword ptr [rip + d_18a5e8]
a_11fbd7:
    mov rsi, r13
a_11fbda:
    mov qword ptr [r12], rax
a_11fbde:
    mov rax, qword ptr [rbx + 8]
a_11fbe2:
    mov rdi, qword ptr [rax + r14 + 8]
a_11fbe7:
    call qword ptr [rip + d_18a638]
a_11fbed:
    mov rsi, r12
a_11fbf0:
    lea rdi, [rip + d_18aa08]
a_11fbf7:
    test eax, eax
a_11fbf9:
    sete byte ptr [r12 + 8]
a_11fbff:
    call a_138f0a
a_11fc04:
    inc r15
a_11fc07:
    .byte 0xeb
    .byte (a_11fb92 - . - 1) & 0xff
