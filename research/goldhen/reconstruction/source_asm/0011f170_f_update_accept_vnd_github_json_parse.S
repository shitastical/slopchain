/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11f170, "ax"
    .globl f_update_accept_vnd_github_json_parse
f_update_accept_vnd_github_json_parse:
    .globl a_11f170
a_11f170:
    endbr64
a_11f174:
    push r12
a_11f176:
    push rbp
a_11f177:
    push rbx
a_11f178:
    sub rsp, 0x1000
a_11f17f:
    or qword ptr [rsp], 0
a_11f184:
    sub rsp, 0x1000
a_11f18b:
    or qword ptr [rsp], 0
a_11f190:
    sub rsp, 0x800
a_11f197:
    lea rsi, [rip + d_1873af]
a_11f19e:
    lea rdi, [rip + d_1873d6]
a_11f1a5:
    call a_128378
a_11f1aa:
    test rax, rax
a_11f1ad:
    mov r12, rax
a_11f1b0:
    .byte 0x0f, 0x84
    .long a_11f250 - . - 4
a_11f1b6:
    mov rdi, rax
a_11f1b9:
    mov rsi, rsp
a_11f1bc:
    mov edx, 0x100
a_11f1c1:
    call a_1296b5
a_11f1c6:
    test rax, rax
a_11f1c9:
    mov rdi, rax
a_11f1cc:
    .byte 0x75
    .byte (a_11f1d2 - . - 1) & 0xff
a_11f1ce:
    xor ebx, ebx
a_11f1d0:
    .byte 0xeb
    .byte (a_11f244 - . - 1) & 0xff
a_11f1d2:
    lea rsi, [rip + d_187423]
a_11f1d9:
    call a_1292ba
a_11f1de:
    test rax, rax
a_11f1e1:
    .byte 0x74
    .byte (a_11f1ce - . - 1) & 0xff
a_11f1e3:
    cmp dword ptr [rax + 0x20], 1
a_11f1e7:
    .byte 0x75
    .byte (a_11f1ce - . - 1) & 0xff
a_11f1e9:
    mov rbx, qword ptr [rax + 0x10]
a_11f1ed:
    lea rbp, [rip + d_18610e]
a_11f1f4:
    test rbx, rbx
a_11f1f7:
    .byte 0x74
    .byte (a_11f1ce - . - 1) & 0xff
a_11f1f9:
    mov rdi, rbx
a_11f1fc:
    mov rsi, rbp
a_11f1ff:
    call a_129312
a_11f204:
    test rax, rax
a_11f207:
    mov rdi, rax
a_11f20a:
    .byte 0x74
    .byte (a_11f23f - . - 1) & 0xff
a_11f20c:
    lea rsi, [rip + d_18752d]
a_11f213:
    call qword ptr [rip + d_18a638]
a_11f219:
    test eax, eax
a_11f21b:
    .byte 0x75
    .byte (a_11f23f - . - 1) & 0xff
a_11f21d:
    mov rdi, rbx
a_11f220:
    lea rsi, [rip + d_18742a]
a_11f227:
    call a_129312
a_11f22c:
    test rax, rax
a_11f22f:
    mov rdi, rax
a_11f232:
    .byte 0x74
    .byte (a_11f23f - . - 1) & 0xff
a_11f234:
    call qword ptr [rip + d_18a5e8]
a_11f23a:
    mov rbx, rax
a_11f23d:
    .byte 0xeb
    .byte (a_11f244 - . - 1) & 0xff
a_11f23f:
    mov rbx, qword ptr [rbx]
a_11f242:
    .byte 0xeb
    .byte (a_11f1f4 - . - 1) & 0xff
a_11f244:
    mov rdi, r12
a_11f247:
    mov r12, rbx
a_11f24a:
    call qword ptr [rip + d_18a3c8]
a_11f250:
    add rsp, 0x2800
a_11f257:
    mov rax, r12
a_11f25a:
    pop rbx
a_11f25b:
    pop rbp
a_11f25c:
    pop r12
a_11f25e:
    ret
