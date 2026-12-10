/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12aec7, "ax"
    .globl f_sub_12aec7
f_sub_12aec7:
    .globl a_12aec7
a_12aec7:
    test esi, esi
a_12aec9:
    push r15
a_12aecb:
    push r14
a_12aecd:
    push r13
a_12aecf:
    push r12
a_12aed1:
    push rbp
a_12aed2:
    push rbx
a_12aed3:
    mov rbx, rdi
a_12aed6:
    push rcx
a_12aed7:
    .byte 0x0f, 0x84
    .long a_12afb4 - . - 4
a_12aedd:
    xor eax, eax
a_12aedf:
    mov byte ptr [rbx + rax + 0x8f4a], 8
a_12aee7:
    inc rax
a_12aeea:
    cmp rax, 0x90
a_12aef0:
    .byte 0x75
    .byte (a_12aedf - . - 1) & 0xff
a_12aef2:
    xor eax, eax
a_12aef4:
    mov byte ptr [rbx + rax + 0x8fda], 9
a_12aefc:
    inc rax
a_12aeff:
    cmp rax, 0x70
a_12af03:
    .byte 0x75
    .byte (a_12aef4 - . - 1) & 0xff
a_12af05:
    xor eax, eax
a_12af07:
    mov byte ptr [rbx + rax + 0x904a], 7
a_12af0f:
    inc rax
a_12af12:
    cmp rax, 0x18
a_12af16:
    .byte 0x75
    .byte (a_12af07 - . - 1) & 0xff
a_12af18:
    xor eax, eax
a_12af1a:
    mov byte ptr [rbx + rax + 0x9062], 8
a_12af22:
    inc rax
a_12af25:
    cmp rax, 8
a_12af29:
    .byte 0x75
    .byte (a_12af1a - . - 1) & 0xff
a_12af2b:
    lea rdi, [rbx + 0x906a]
a_12af32:
    mov edx, 0x20
a_12af37:
    mov esi, 5
a_12af3c:
    call qword ptr [rip + d_18a650]
a_12af42:
    mov r8d, 1
a_12af48:
    mov ecx, 0xf
a_12af4d:
    mov edx, 0x120
a_12af52:
    xor esi, esi
a_12af54:
    mov rdi, rbx
a_12af57:
    call a_12a4e0
a_12af5c:
    mov ecx, 0xf
a_12af61:
    mov r8d, 1
a_12af67:
    mov edx, 0x20
a_12af6c:
    mov esi, 1
a_12af71:
    mov rdi, rbx
a_12af74:
    call a_12a4e0
a_12af79:
    mov ecx, dword ptr [rbx + 0x5c]
a_12af7c:
    mov eax, 1
a_12af81:
    shl eax, cl
a_12af83:
    or dword ptr [rbx + 0x60], eax
a_12af86:
    add ecx, 2
a_12af89:
    cmp ecx, 7
a_12af8c:
    mov dword ptr [rbx + 0x5c], ecx
a_12af8f:
    .byte 0x76
    .byte (a_12afb9 - . - 1) & 0xff
a_12af91:
    mov rax, qword ptr [rbx + 0x40]
a_12af95:
    cmp rax, qword ptr [rbx + 0x48]
a_12af99:
    .byte 0x73
    .byte (a_12afa8 - . - 1) & 0xff
a_12af9b:
    mov edx, dword ptr [rbx + 0x60]
a_12af9e:
    lea rcx, [rax + 1]
a_12afa2:
    mov qword ptr [rbx + 0x40], rcx
a_12afa6:
    mov byte ptr [rax], dl
a_12afa8:
    mov eax, dword ptr [rbx + 0x5c]
a_12afab:
    shr dword ptr [rbx + 0x60], 8
a_12afaf:
    lea ecx, [rax - 8]
a_12afb2:
    .byte 0xeb
    .byte (a_12af89 - . - 1) & 0xff
a_12afb4:
    call a_12a946
a_12afb9:
    lea rax, [rbx + 0x92aa]
a_12afc0:
    mov edi, 1
a_12afc5:
    lea r15, [rip + d_1846c8]
a_12afcc:
    lea r10, [rip + d_184048]
a_12afd3:
    lea r13, [rip + d_1843c8]
a_12afda:
    lea r14, [rip + d_1841c8]
a_12afe1:
    cmp rax, qword ptr [rbx + 0x30]
a_12afe5:
    mov ecx, dword ptr [rbx + 0x5c]
a_12afe8:
    .byte 0x0f, 0x83
    .long a_12b1c5 - . - 4
a_12afee:
    cmp edi, 1
a_12aff1:
    movzx edx, byte ptr [rax]
a_12aff4:
    .byte 0x75
    .byte (a_12b001 - . - 1) & 0xff
a_12aff6:
    mov edi, edx
a_12aff8:
    inc rax
a_12affb:
    or edi, 0x100
a_12b001:
    movzx r9d, byte ptr [rax]
a_12b005:
    test dil, 1
a_12b009:
    mov r11d, dword ptr [rbx + 0x60]
a_12b00d:
    mov rsi, r9
a_12b010:
    .byte 0x0f, 0x84
    .long a_12b174 - . - 4
a_12b016:
    movzx r8d, word ptr [r15 + r9*2]
a_12b01b:
    add rax, 3
a_12b01f:
    movzx edx, word ptr [rax - 2]
a_12b023:
    movzx r12d, byte ptr [rbx + r8 + 0x8f4a]
a_12b02c:
    movzx r8d, word ptr [rbx + r8*2 + 0x888a]
a_12b035:
    mov ebp, edx
a_12b037:
    shl r8d, cl
a_12b03a:
    add ecx, r12d
a_12b03d:
    or r8d, r11d
a_12b040:
    mov dword ptr [rbx + 0x60], r8d
a_12b044:
    cmp ecx, 7
a_12b047:
    mov dword ptr [rbx + 0x5c], ecx
a_12b04a:
    mov r8d, dword ptr [rbx + 0x60]
a_12b04e:
    .byte 0x76
    .byte (a_12b071 - . - 1) & 0xff
a_12b050:
    mov rcx, qword ptr [rbx + 0x40]
a_12b054:
    cmp rcx, qword ptr [rbx + 0x48]
a_12b058:
    .byte 0x73
    .byte (a_12b065 - . - 1) & 0xff
a_12b05a:
    lea r11, [rcx + 1]
a_12b05e:
    mov qword ptr [rbx + 0x40], r11
a_12b062:
    mov byte ptr [rcx], r8b
a_12b065:
    mov ecx, dword ptr [rbx + 0x5c]
a_12b068:
    shr dword ptr [rbx + 0x60], 8
a_12b06c:
    sub ecx, 8
a_12b06f:
    .byte 0xeb
    .byte (a_12b044 - . - 1) & 0xff
a_12b071:
    lea r11, [rip + d_1845c8]
a_12b078:
    movzx r11d, byte ptr [r11 + r9]
a_12b07d:
    and esi, dword ptr [r10 + r11*4]
a_12b081:
    shl esi, cl
a_12b083:
    add ecx, r11d
a_12b086:
    or esi, r8d
a_12b089:
    mov dword ptr [rbx + 0x60], esi
a_12b08c:
    cmp ecx, 7
a_12b08f:
    mov dword ptr [rbx + 0x5c], ecx
a_12b092:
    mov r9d, dword ptr [rbx + 0x60]
a_12b096:
    .byte 0x76
    .byte (a_12b0b9 - . - 1) & 0xff
a_12b098:
    mov rcx, qword ptr [rbx + 0x40]
a_12b09c:
    cmp rcx, qword ptr [rbx + 0x48]
a_12b0a0:
    .byte 0x73
    .byte (a_12b0ad - . - 1) & 0xff
a_12b0a2:
    lea rsi, [rcx + 1]
a_12b0a6:
    mov qword ptr [rbx + 0x40], rsi
a_12b0aa:
    mov byte ptr [rcx], r9b
a_12b0ad:
    mov esi, dword ptr [rbx + 0x5c]
a_12b0b0:
    shr dword ptr [rbx + 0x60], 8
a_12b0b4:
    lea ecx, [rsi - 8]
a_12b0b7:
    .byte 0xeb
    .byte (a_12b08c - . - 1) & 0xff
a_12b0b9:
    cmp bp, 0x1ff
a_12b0be:
    .byte 0x77
    .byte (a_12b0cf - . - 1) & 0xff
a_12b0c0:
    mov esi, edx
a_12b0c2:
    movzx r8d, byte ptr [r13 + rsi]
a_12b0c8:
    movzx esi, byte ptr [r14 + rsi]
a_12b0cd:
    .byte 0xeb
    .byte (a_12b0ec - . - 1) & 0xff
a_12b0cf:
    mov esi, edx
a_12b0d1:
    lea r11, [rip + d_184148]
a_12b0d8:
    shr esi, 8
a_12b0db:
    movzx r8d, byte ptr [r11 + rsi]
a_12b0e0:
    lea r11, [rip + d_1840c8]
a_12b0e7:
    movzx esi, byte ptr [r11 + rsi]
a_12b0ec:
    movzx r11d, byte ptr [rbx + r8 + 0x906a]
a_12b0f5:
    movzx r8d, word ptr [rbx + r8*2 + 0x8aca]
a_12b0fe:
    shl r8d, cl
a_12b101:
    add ecx, r11d
a_12b104:
    or r8d, r9d
a_12b107:
    mov dword ptr [rbx + 0x60], r8d
a_12b10b:
    cmp ecx, 7
a_12b10e:
    mov dword ptr [rbx + 0x5c], ecx
a_12b111:
    mov r8d, dword ptr [rbx + 0x60]
a_12b115:
    .byte 0x76
    .byte (a_12b138 - . - 1) & 0xff
a_12b117:
    mov rcx, qword ptr [rbx + 0x40]
a_12b11b:
    cmp rcx, qword ptr [rbx + 0x48]
a_12b11f:
    .byte 0x73
    .byte (a_12b12c - . - 1) & 0xff
a_12b121:
    lea r9, [rcx + 1]
a_12b125:
    mov qword ptr [rbx + 0x40], r9
a_12b129:
    mov byte ptr [rcx], r8b
a_12b12c:
    mov ecx, dword ptr [rbx + 0x5c]
a_12b12f:
    shr dword ptr [rbx + 0x60], 8
a_12b133:
    sub ecx, 8
a_12b136:
    .byte 0xeb
    .byte (a_12b10b - . - 1) & 0xff
a_12b138:
    mov r9d, esi
a_12b13b:
    add esi, ecx
a_12b13d:
    and edx, dword ptr [r10 + r9*4]
a_12b141:
    shl edx, cl
a_12b143:
    or edx, r8d
a_12b146:
    mov dword ptr [rbx + 0x60], edx
a_12b149:
    cmp esi, 7
a_12b14c:
    mov dword ptr [rbx + 0x5c], esi
a_12b14f:
    .byte 0x76
    .byte (a_12b1be - . - 1) & 0xff
a_12b151:
    mov rdx, qword ptr [rbx + 0x40]
a_12b155:
    cmp rdx, qword ptr [rbx + 0x48]
a_12b159:
    .byte 0x73
    .byte (a_12b168 - . - 1) & 0xff
a_12b15b:
    mov ecx, dword ptr [rbx + 0x60]
a_12b15e:
    lea rsi, [rdx + 1]
a_12b162:
    mov qword ptr [rbx + 0x40], rsi
a_12b166:
    mov byte ptr [rdx], cl
a_12b168:
    mov edx, dword ptr [rbx + 0x5c]
a_12b16b:
    shr dword ptr [rbx + 0x60], 8
a_12b16f:
    lea esi, [rdx - 8]
a_12b172:
    .byte 0xeb
    .byte (a_12b149 - . - 1) & 0xff
a_12b174:
    movzx esi, word ptr [rbx + r9*2 + 0x888a]
a_12b17d:
    inc rax
a_12b180:
    movzx edx, byte ptr [rbx + r9 + 0x8f4a]
a_12b189:
    shl esi, cl
a_12b18b:
    or esi, r11d
a_12b18e:
    add edx, ecx
a_12b190:
    mov dword ptr [rbx + 0x60], esi
a_12b193:
    cmp edx, 7
a_12b196:
    mov dword ptr [rbx + 0x5c], edx
a_12b199:
    .byte 0x76
    .byte (a_12b1be - . - 1) & 0xff
a_12b19b:
    mov rdx, qword ptr [rbx + 0x40]
a_12b19f:
    cmp rdx, qword ptr [rbx + 0x48]
a_12b1a3:
    .byte 0x73
    .byte (a_12b1b2 - . - 1) & 0xff
a_12b1a5:
    mov ecx, dword ptr [rbx + 0x60]
a_12b1a8:
    lea rsi, [rdx + 1]
a_12b1ac:
    mov qword ptr [rbx + 0x40], rsi
a_12b1b0:
    mov byte ptr [rdx], cl
a_12b1b2:
    mov edx, dword ptr [rbx + 0x5c]
a_12b1b5:
    shr dword ptr [rbx + 0x60], 8
a_12b1b9:
    sub edx, 8
a_12b1bc:
    .byte 0xeb
    .byte (a_12b193 - . - 1) & 0xff
a_12b1be:
    shr edi, 1
a_12b1c0:
    .byte 0xe9
    .long a_12afe1 - . - 4
a_12b1c5:
    movzx edx, word ptr [rbx + 0x8a8a]
a_12b1cc:
    movzx eax, byte ptr [rbx + 0x904a]
a_12b1d3:
    shl edx, cl
a_12b1d5:
    or dword ptr [rbx + 0x60], edx
a_12b1d8:
    add eax, ecx
a_12b1da:
    cmp eax, 7
a_12b1dd:
    mov dword ptr [rbx + 0x5c], eax
a_12b1e0:
    mov rdx, qword ptr [rbx + 0x40]
a_12b1e4:
    mov rcx, qword ptr [rbx + 0x48]
a_12b1e8:
    .byte 0x76
    .byte (a_12b208 - . - 1) & 0xff
a_12b1ea:
    cmp rdx, rcx
a_12b1ed:
    .byte 0x73
    .byte (a_12b1fc - . - 1) & 0xff
a_12b1ef:
    mov eax, dword ptr [rbx + 0x60]
a_12b1f2:
    lea rcx, [rdx + 1]
a_12b1f6:
    mov qword ptr [rbx + 0x40], rcx
a_12b1fa:
    mov byte ptr [rdx], al
a_12b1fc:
    mov eax, dword ptr [rbx + 0x5c]
a_12b1ff:
    shr dword ptr [rbx + 0x60], 8
a_12b203:
    sub eax, 8
a_12b206:
    .byte 0xeb
    .byte (a_12b1da - . - 1) & 0xff
a_12b208:
    xor eax, eax
a_12b20a:
    cmp rdx, rcx
a_12b20d:
    setb al
a_12b210:
    pop rdx
a_12b211:
    pop rbx
a_12b212:
    pop rbp
a_12b213:
    pop r12
a_12b215:
    pop r13
a_12b217:
    pop r14
a_12b219:
    pop r15
a_12b21b:
    ret
