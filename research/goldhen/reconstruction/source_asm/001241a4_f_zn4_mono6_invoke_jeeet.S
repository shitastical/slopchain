/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1241a4, "ax"
    .globl f_zn4_mono6_invoke_jeeet
f_zn4_mono6_invoke_jeeet:
a_1241a4:
    endbr64
a_1241a8:
    push r15
a_1241aa:
    push r14
a_1241ac:
    push r13
a_1241ae:
    push r12
a_1241b0:
    push rbp
a_1241b1:
    push rbx
a_1241b2:
    sub rsp, 0x18
a_1241b6:
    test rdi, rdi
a_1241b9:
    mov r13, rdi
a_1241bc:
    mov r12, rsi
a_1241bf:
    mov r14, rdx
a_1241c2:
    .byte 0x0f, 0x84
    .long a_1242f6 - . - 4
a_1241c8:
    test rsi, rsi
a_1241cb:
    .byte 0x0f, 0x84
    .long a_1242f6 - . - 4
a_1241d1:
    lea rsi, [rip + d_187d6e]
a_1241d8:
    mov rdi, r12
a_1241db:
    mov rbx, qword ptr [rip + d_18a3f8]
a_1241e2:
    call a_138095
a_1241e7:
    mov rdi, rax
a_1241ea:
    call rbx
a_1241ec:
    lea rsi, [rip + d_187021]
a_1241f3:
    mov rdi, r12
a_1241f6:
    mov rbx, qword ptr [rip + d_18a3f8]
a_1241fd:
    mov r15, rax
a_124200:
    call a_138095
a_124205:
    mov rdi, rax
a_124208:
    call rbx
a_12420a:
    mov edi, 0x30
a_12420f:
    mov rbp, rax
a_124212:
    call a_11c085
a_124217:
    mov rdi, qword ptr [rip + d_18a948]
a_12421e:
    lea rdx, [rsp + 8]
a_124223:
    mov rsi, r15
a_124226:
    mov qword ptr [rsp + 8], rax
a_12422b:
    call a_11be38
a_124230:
    test eax, eax
a_124232:
    .byte 0x0f, 0x85
    .long a_1242e4 - . - 4
a_124238:
    mov rdx, qword ptr [rsp + 8]
a_12423d:
    mov eax, dword ptr [rdx]
a_12423f:
    cmp eax, 1
a_124242:
    .byte 0x75
    .byte (a_124261 - . - 1) & 0xff
a_124244:
    mov rdi, rbp
a_124247:
    call qword ptr [rip + d_18a5d8]
a_12424d:
    mov r8d, eax
a_124250:
    mov rax, qword ptr [rsp + 8]
a_124255:
    test r8d, r8d
a_124258:
    mov rax, qword ptr [rax + 8]
a_12425c:
    setg byte ptr [rax]
a_12425f:
    .byte 0xeb
    .byte (a_1242cb - . - 1) & 0xff
a_124261:
    cmp eax, 2
a_124264:
    .byte 0x75
    .byte (a_124277 - . - 1) & 0xff
a_124266:
    mov rbx, qword ptr [rdx + 8]
a_12426a:
    mov rdi, rbp
a_12426d:
    call qword ptr [rip + d_18a5d8]
a_124273:
    mov dword ptr [rbx], eax
a_124275:
    .byte 0xeb
    .byte (a_1242cb - . - 1) & 0xff
a_124277:
    cmp eax, 3
a_12427a:
    .byte 0x75
    .byte (a_1242b9 - . - 1) & 0xff
a_12427c:
    mov rdi, rbp
a_12427f:
    call qword ptr [rip + d_18a5d0]
a_124285:
    vmovsd xmm1, qword ptr [rip + d_188780]
a_12428d:
    mov rax, qword ptr [rsp + 8]
a_124292:
    mov rax, qword ptr [rax + 8]
a_124296:
    vcomisd xmm0, xmm1
a_12429a:
    .byte 0x73
    .byte (a_1242a6 - . - 1) & 0xff
a_12429c:
    vcvttsd2si rdx, xmm0
a_1242a1:
    mov qword ptr [rax], rdx
a_1242a4:
    .byte 0xeb
    .byte (a_1242cb - . - 1) & 0xff
a_1242a6:
    vsubsd xmm0, xmm0, xmm1
a_1242aa:
    vcvttsd2si rdx, xmm0
a_1242af:
    mov qword ptr [rax], rdx
a_1242b2:
    btc qword ptr [rax], 0x3f
a_1242b7:
    .byte 0xeb
    .byte (a_1242cb - . - 1) & 0xff
a_1242b9:
    cmp eax, 4
a_1242bc:
    .byte 0x75
    .byte (a_1242cb - . - 1) & 0xff
a_1242be:
    mov rdi, qword ptr [rdx + 8]
a_1242c2:
    mov rsi, rbp
a_1242c5:
    call qword ptr [rip + d_18a620]
a_1242cb:
    mov rax, qword ptr [rsp + 8]
a_1242d0:
    mov rax, qword ptr [rax + 0x28]
a_1242d4:
    test rax, rax
a_1242d7:
    .byte 0x74
    .byte (a_1242e4 - . - 1) & 0xff
a_1242d9:
    mov rdx, r14
a_1242dc:
    mov rsi, r12
a_1242df:
    mov rdi, r13
a_1242e2:
    call rax
a_1242e4:
    mov rdi, r15
a_1242e7:
    call qword ptr [rip + d_18a3c8]
a_1242ed:
    mov rdi, rbp
a_1242f0:
    call qword ptr [rip + d_18a3c8]
a_1242f6:
    mov rax, qword ptr [rip + d_18ab78]
a_1242fd:
    mov rcx, r14
a_124300:
    mov rdx, r12
a_124303:
    mov rsi, r13
a_124306:
    mov rdi, qword ptr [rax + 8]
a_12430a:
    add rsp, 0x18
a_12430e:
    pop rbx
a_12430f:
    pop rbp
a_124310:
    pop r12
a_124312:
    pop r13
a_124314:
    pop r14
a_124316:
    pop r15
a_124318:
    jmp a_122f14
