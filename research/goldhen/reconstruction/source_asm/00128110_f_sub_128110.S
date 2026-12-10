/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_128110, "ax"
    .globl f_sub_128110
f_sub_128110:
    .globl a_128110
a_128110:
    endbr64
a_128114:
    push r15
a_128116:
    push r14
a_128118:
    push r13
a_12811a:
    push r12
a_12811c:
    push rbp
a_12811d:
    push rbx
a_12811e:
    push rcx
a_12811f:
    mov dword ptr [rdi], 0
a_128125:
    mov rbx, rdi
a_128128:
    lea rdi, [rip + d_188ca3]
a_12812f:
    call qword ptr [rip + d_18a500]
a_128135:
    xor ebp, ebp
a_128137:
    lea r14, [rip + d_187aad]
a_12813e:
    test rax, rax
a_128141:
    mov r12, rax
a_128144:
    .byte 0x0f, 0x84
    .long a_1281cc - . - 4
a_12814a:
    mov rdi, r12
a_12814d:
    call qword ptr [rip + d_18a4f8]
a_128153:
    test rax, rax
a_128156:
    mov r15, rax
a_128159:
    .byte 0x74
    .byte (a_1281c0 - . - 1) & 0xff
a_12815b:
    lea r13, [r15 + 8]
a_12815f:
    mov rsi, r14
a_128162:
    mov rdi, r13
a_128165:
    call qword ptr [rip + d_18a638]
a_12816b:
    test eax, eax
a_12816d:
    .byte 0x74
    .byte (a_12814a - . - 1) & 0xff
a_12816f:
    lea rsi, [rip + d_1874f7]
a_128176:
    mov rdi, r13
a_128179:
    call qword ptr [rip + d_18a638]
a_12817f:
    test eax, eax
a_128181:
    .byte 0x74
    .byte (a_12814a - . - 1) & 0xff
a_128183:
    cmp byte ptr [r15 + 6], 4
a_128188:
    .byte 0x75
    .byte (a_12814a - . - 1) & 0xff
a_12818a:
    mov eax, dword ptr [rbx]
a_12818c:
    mov rdi, rbp
a_12818f:
    lea esi, [rax + 1]
a_128192:
    movsxd rsi, esi
a_128195:
    shl rsi, 3
a_128199:
    call qword ptr [rip + d_18a680]
a_12819f:
    mov rdx, qword ptr [rip + d_18a5e8]
a_1281a6:
    mov rdi, r13
a_1281a9:
    mov rbp, rax
a_1281ac:
    movsxd rax, dword ptr [rbx]
a_1281af:
    lea ecx, [rax + 1]
a_1281b2:
    lea r15, [rbp + rax*8]
a_1281b7:
    mov dword ptr [rbx], ecx
a_1281b9:
    call rdx
a_1281bb:
    mov qword ptr [r15], rax
a_1281be:
    .byte 0xeb
    .byte (a_12814a - . - 1) & 0xff
a_1281c0:
    mov rdi, r12
a_1281c3:
    mov r12, rbp
a_1281c6:
    call qword ptr [rip + d_18a4f0]
a_1281cc:
    pop rdx
a_1281cd:
    mov rax, r12
a_1281d0:
    pop rbx
a_1281d1:
    pop rbp
a_1281d2:
    pop r12
a_1281d4:
    pop r13
a_1281d6:
    pop r14
a_1281d8:
    pop r15
a_1281da:
    ret
