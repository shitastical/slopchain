/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_130f78, "ax"
    .globl f_sub_130f78
f_sub_130f78:
    .globl a_130f78
a_130f78:
    push r15
a_130f7a:
    push r14
a_130f7c:
    push r13
a_130f7e:
    push r12
a_130f80:
    push rbp
a_130f81:
    push rbx
a_130f82:
    sub rsp, 0x48
a_130f86:
    test r8, r8
a_130f89:
    mov r12, rdi
a_130f8c:
    mov r14d, esi
a_130f8f:
    mov rbp, rdx
a_130f92:
    mov rbx, rcx
a_130f95:
    mov r15, r8
a_130f98:
    .byte 0x74
    .byte (a_130fa1 - . - 1) & 0xff
a_130f9a:
    mov dword ptr [r8], 0
a_130fa1:
    test rbp, rbp
a_130fa4:
    .byte 0x74
    .byte (a_130fab - . - 1) & 0xff
a_130fa6:
    test rbx, rbx
a_130fa9:
    .byte 0x75
    .byte (a_130fc4 - . - 1) & 0xff
a_130fab:
    xor eax, eax
a_130fad:
    test r12, r12
a_130fb0:
    .byte 0x0f, 0x84
    .long a_13122a - . - 4
a_130fb6:
    mov dword ptr [r12 + 0x1c], 0x18
a_130fbf:
    .byte 0xe9
    .long a_13122a - . - 4
a_130fc4:
    mov rax, qword ptr [r12 + 0x68]
a_130fc9:
    mov dword ptr [rbx], r14d
a_130fcc:
    mov edx, r14d
a_130fcf:
    lea rdi, [rsp + 0x1c]
a_130fd4:
    xor esi, esi
a_130fd6:
    mov qword ptr [rsp], rdi
a_130fda:
    mov rax, qword ptr [rax + 0x20]
a_130fde:
    mov eax, dword ptr [rax + rdx*4]
a_130fe1:
    mov edx, 0x24
a_130fe6:
    mov qword ptr [rbx + 8], rax
a_130fea:
    mov ax, word ptr [rbp + 4]
a_130fee:
    mov word ptr [rbx + 0x10], ax
a_130ff2:
    mov ax, word ptr [rbp + 6]
a_130ff6:
    mov word ptr [rbx + 0x12], ax
a_130ffa:
    mov ax, word ptr [rbp + 8]
a_130ffe:
    mov word ptr [rbx + 0x14], ax
a_131002:
    mov ax, word ptr [rbp + 0xa]
a_131006:
    mov word ptr [rbx + 0x16], ax
a_13100a:
    movzx r13d, word ptr [rbp + 0xe]
a_13100f:
    movzx eax, word ptr [rbp + 0xc]
a_131013:
    mov dword ptr [rsp + 0xc], r13d
a_131018:
    mov dword ptr [rsp + 8], eax
a_13101c:
    call qword ptr [rip + d_18a650]
a_131022:
    mov eax, dword ptr [rsp + 8]
a_131026:
    mov edx, r13d
a_131029:
    sar edx, 9
a_13102c:
    mov ecx, dword ptr [rsp + 0xc]
a_131030:
    add edx, 0x50
a_131033:
    mov rdi, qword ptr [rsp]
a_131037:
    mov dword ptr [rsp + 0x30], edx
a_13103b:
    mov edx, eax
a_13103d:
    sar r13d, 5
a_131041:
    sar edx, 0xb
a_131044:
    and r13d, 0xf
a_131048:
    mov dword ptr [rsp + 0x24], edx
a_13104c:
    mov edx, eax
a_13104e:
    sar edx, 5
a_131051:
    add eax, eax
a_131053:
    and ecx, 0x1f
a_131056:
    and edx, 0x3f
a_131059:
    dec r13d
a_13105c:
    and eax, 0x3e
a_13105f:
    mov dword ptr [rsp + 0x28], ecx
a_131063:
    mov dword ptr [rsp + 0x2c], r13d
a_131068:
    mov dword ptr [rsp + 0x20], edx
a_13106c:
    mov dword ptr [rsp + 0x3c], 0xffffffff
a_131074:
    mov dword ptr [rsp + 0x1c], eax
a_131078:
    call qword ptr [rip + d_18a510]
a_13107e:
    lea rsi, [rbp + 0x2e]
a_131082:
    lea rdi, [rbx + 0x50]
a_131086:
    mov qword ptr [rbx + 0x450], rax
a_13108d:
    mov eax, dword ptr [rbp + 0x10]
a_131090:
    mov dword ptr [rbx + 0x18], eax
a_131093:
    mov eax, dword ptr [rbp + 0x14]
a_131096:
    mov qword ptr [rbx + 0x20], rax
a_13109a:
    mov eax, dword ptr [rbp + 0x18]
a_13109d:
    mov qword ptr [rbx + 0x28], rax
a_1310a1:
    mov ax, word ptr [rbp + 0x24]
a_1310a5:
    mov word ptr [rbx + 0x30], ax
a_1310a9:
    mov eax, dword ptr [rbp + 0x26]
a_1310ac:
    mov dword ptr [rbx + 0x34], eax
a_1310af:
    mov eax, dword ptr [rbp + 0x2a]
a_1310b2:
    mov qword ptr [rbx + 0x38], rax
a_1310b6:
    mov eax, 0x1ff
a_1310bb:
    movzx r13d, word ptr [rbp + 0x1c]
a_1310c0:
    cmp r13d, eax
a_1310c3:
    cmova r13, rax
a_1310c7:
    mov rdx, r13
a_1310ca:
    call qword ptr [rip + d_18a658]
a_1310d0:
    mov byte ptr [rbx + r13 + 0x50], 0
a_1310d6:
    mov eax, 0x1ff
a_1310db:
    movzx r13d, word ptr [rbp + 0x20]
a_1310e0:
    lea rdi, [rbx + 0x250]
a_1310e7:
    cmp r13d, eax
a_1310ea:
    cmova r13, rax
a_1310ee:
    mov dword ptr [rbx + 0x40], r13d
a_1310f2:
    movzx edx, word ptr [rbp + 0x1c]
a_1310f6:
    movzx eax, word ptr [rbp + 0x1e]
a_1310fa:
    lea rsi, [rdx + rax + 0x2e]
a_1310ff:
    mov rdx, r13
a_131102:
    add rsi, rbp
a_131105:
    call qword ptr [rip + d_18a658]
a_13110b:
    mov byte ptr [rbx + r13 + 0x250], 0
a_131114:
    mov rdi, r12
a_131117:
    mov esi, r14d
a_13111a:
    call a_130f27
a_13111f:
    mov esi, r14d
a_131122:
    mov dword ptr [rbx + 0x44], eax
a_131125:
    call a_130e81
a_13112a:
    mov esi, r14d
a_13112d:
    mov dword ptr [rbx + 0x48], eax
a_131130:
    call a_130ebd
a_131135:
    mov rsi, qword ptr [rbx + 0x20]
a_131139:
    mov edx, 0xffffffff
a_13113e:
    mov rdi, qword ptr [rbx + 0x28]
a_131142:
    mov dword ptr [rbx + 0x4c], eax
a_131145:
    mov r8, qword ptr [rbx + 0x38]
a_131149:
    cmp rsi, rdi
a_13114c:
    mov rax, rdi
a_13114f:
    cmovae rax, rsi
a_131153:
    cmp rax, r8
a_131156:
    cmovb rax, r8
a_13115a:
    cmp rax, rdx
a_13115d:
    .byte 0x0f, 0x85
    .long a_13120f - . - 4
a_131163:
    movzx edx, word ptr [rbp + 0x1e]
a_131167:
    test edx, edx
a_131169:
    .byte 0x0f, 0x84
    .long a_13120f - . - 4
a_13116f:
    movzx eax, word ptr [rbp + 0x1c]
a_131173:
    mov r10d, 0xfffffffc
a_131179:
    lea rax, [rbp + rax + 0x2e]
a_13117e:
    cmp edx, 3
a_131181:
    .byte 0x77
    .byte (a_131193 - . - 1) & 0xff
a_131183:
    mov dword ptr [r12 + 0x1c], 9
a_13118c:
    xor eax, eax
a_13118e:
    .byte 0xe9
    .long a_13122a - . - 4
a_131193:
    movzx ecx, word ptr [rax + 2]
a_131197:
    mov bp, word ptr [rax]
a_13119a:
    lea r11d, [rcx + 4]
a_13119e:
    cmp edx, r11d
a_1311a1:
    .byte 0x72
    .byte (a_131183 - . - 1) & 0xff
a_1311a3:
    dec bp
a_1311a6:
    .byte 0x75
    .byte (a_131216 - . - 1) & 0xff
a_1311a8:
    test r15, r15
a_1311ab:
    .byte 0x74
    .byte (a_1311b4 - . - 1) & 0xff
a_1311ad:
    mov dword ptr [r15], 1
a_1311b4:
    mov edx, 0xffffffff
a_1311b9:
    cmp rdi, rdx
a_1311bc:
    .byte 0x74
    .byte (a_1311c4 - . - 1) & 0xff
a_1311be:
    add rax, 4
a_1311c2:
    .byte 0xeb
    .byte (a_1311d8 - . - 1) & 0xff
a_1311c4:
    cmp ecx, 7
a_1311c7:
    .byte 0x76
    .byte (a_131183 - . - 1) & 0xff
a_1311c9:
    mov rdx, qword ptr [rax + 4]
a_1311cd:
    sub ecx, 8
a_1311d0:
    add rax, 0xc
a_1311d4:
    mov qword ptr [rbx + 0x28], rdx
a_1311d8:
    mov edx, 0xffffffff
a_1311dd:
    cmp rsi, rdx
a_1311e0:
    .byte 0x75
    .byte (a_1311f5 - . - 1) & 0xff
a_1311e2:
    cmp ecx, 7
a_1311e5:
    .byte 0x76
    .byte (a_131183 - . - 1) & 0xff
a_1311e7:
    mov rdx, qword ptr [rax]
a_1311ea:
    sub ecx, 8
a_1311ed:
    add rax, 8
a_1311f1:
    mov qword ptr [rbx + 0x20], rdx
a_1311f5:
    mov edx, 0xffffffff
a_1311fa:
    cmp r8, rdx
a_1311fd:
    .byte 0x75
    .byte (a_13120f - . - 1) & 0xff
a_1311ff:
    cmp ecx, 7
a_131202:
    .byte 0x0f, 0x86
    .long a_131183 - . - 4
a_131208:
    mov rax, qword ptr [rax]
a_13120b:
    mov qword ptr [rbx + 0x38], rax
a_13120f:
    mov eax, 1
a_131214:
    .byte 0xeb
    .byte (a_13122a - . - 1) & 0xff
a_131216:
    mov r9d, r10d
a_131219:
    add rax, r11
a_13121c:
    sub r9d, ecx
a_13121f:
    add edx, r9d
a_131222:
    .byte 0x0f, 0x85
    .long a_13117e - . - 4
a_131228:
    .byte 0xeb
    .byte (a_13120f - . - 1) & 0xff
a_13122a:
    add rsp, 0x48
a_13122e:
    pop rbx
a_13122f:
    pop rbp
a_131230:
    pop r12
a_131232:
    pop r13
a_131234:
    pop r14
a_131236:
    pop r15
a_131238:
    ret
