/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_115052, "ax"
    .globl f_cheat_gold_hen_legacy
f_cheat_gold_hen_legacy:
    .globl a_115052
a_115052:
    endbr64
a_115056:
    push r15
a_115058:
    push r14
a_11505a:
    push r13
a_11505c:
    push r12
a_11505e:
    push rbp
a_11505f:
    push rbx
a_115060:
    sub rsp, 0x38
a_115064:
    call a_114452
a_115069:
    test eax, eax
a_11506b:
    mov dword ptr [rip + d_189d68], eax
a_115071:
    .byte 0x79
    .byte (a_11507b - . - 1) & 0xff
a_115073:
    xor r12d, r12d
a_115076:
    .byte 0xe9
    .long a_115343 - . - 4
a_11507b:
    lea r13, [rsp + 0x20]
a_115080:
    xor esi, esi
a_115082:
    mov edx, 0x10
a_115087:
    mov rdi, r13
a_11508a:
    call qword ptr [rip + d_18a650]
a_115090:
    movsxd rdi, dword ptr [rip + d_189d68]
a_115097:
    mov rdx, r13
a_11509a:
    mov esi, 4
a_11509f:
    call a_11b1df
a_1150a4:
    test eax, eax
a_1150a6:
    mov r12d, eax
a_1150a9:
    .byte 0x75
    .byte (a_115073 - . - 1) & 0xff
a_1150ab:
    imul edi, dword ptr [rsp + 0x28], 0x3a
a_1150b0:
    call qword ptr [rip + d_18a698]
a_1150b6:
    test rax, rax
a_1150b9:
    mov qword ptr [rsp + 0x20], rax
a_1150be:
    .byte 0x74
    .byte (a_115073 - . - 1) & 0xff
a_1150c0:
    movsxd rdi, dword ptr [rip + d_189d68]
a_1150c7:
    mov rdx, r13
a_1150ca:
    mov esi, 4
a_1150cf:
    call a_11b1df
a_1150d4:
    mov rdi, qword ptr [rsp + 0x20]
a_1150d9:
    test eax, eax
a_1150db:
    .byte 0x74
    .byte (a_1150e8 - . - 1) & 0xff
a_1150dd:
    call qword ptr [rip + d_18a690]
a_1150e3:
    .byte 0xe9
    .long a_115343 - . - 4
a_1150e8:
    xor r14d, r14d
a_1150eb:
    cmp qword ptr [rdi + 0x5a], 0x4000
a_1150f3:
    .byte 0x75
    .byte (a_115103 - . - 1) & 0xff
a_1150f5:
    mov qword ptr [rip + d_189d30], 0x4000
a_115100:
    mov r14b, 1
a_115103:
    xor ebp, ebp
a_115105:
    lea r12, [rip + d_184fd0]
a_11510c:
    mov ebx, ebp
a_11510e:
    cmp rbx, qword ptr [rsp + 0x28]
a_115113:
    mov rdi, qword ptr [rsp + 0x20]
a_115118:
    .byte 0x73
    .byte (a_115156 - . - 1) & 0xff
a_11511a:
    imul rbx, rbx, 0x3a
a_11511e:
    mov rsi, r12
a_115121:
    add rdi, rbx
a_115124:
    call qword ptr [rip + d_18a638]
a_11512a:
    test eax, eax
a_11512c:
    .byte 0x75
    .byte (a_115152 - . - 1) & 0xff
a_11512e:
    add rbx, qword ptr [rsp + 0x20]
a_115133:
    mov rdx, qword ptr [rbx + 0x20]
a_115137:
    mov rax, qword ptr [rbx + 0x28]
a_11513b:
    sub rax, rdx
a_11513e:
    cmp rax, 0x10000
a_115144:
    .byte 0x75
    .byte (a_115152 - . - 1) & 0xff
a_115146:
    mov qword ptr [rip + d_189d38], rdx
a_11514d:
    mov r13b, 1
a_115150:
    .byte 0xeb
    .byte (a_115159 - . - 1) & 0xff
a_115152:
    inc ebp
a_115154:
    .byte 0xeb
    .byte (a_11510c - . - 1) & 0xff
a_115156:
    xor r13d, r13d
a_115159:
    mov rax, qword ptr [rsp + 0x28]
a_11515e:
    xor r12d, r12d
a_115161:
    mov rdx, qword ptr [rsp + 0x20]
a_115166:
    mov ebp, r12d
a_115169:
    cmp rbp, rax
a_11516c:
    .byte 0x0f, 0x83
    .long a_115073 - . - 4
a_115172:
    imul rbp, rbp, 0x3a
a_115176:
    cmp qword ptr [rdx + rbp + 0x20], 0x400000
a_11517f:
    .byte 0x75
    .byte (a_115196 - . - 1) & 0xff
a_115181:
    test r12d, r12d
a_115184:
    mov qword ptr [rip + d_189d88], 0x400000
a_11518f:
    .byte 0x75
    .byte (a_11519b - . - 1) & 0xff
a_115191:
    .byte 0xe9
    .long a_115073 - . - 4
a_115196:
    inc r12d
a_115199:
    .byte 0xeb
    .byte (a_115166 - . - 1) & 0xff
a_11519b:
    mov rdi, qword ptr [rip + d_189d90]
a_1151a2:
    test rdi, rdi
a_1151a5:
    .byte 0x74
    .byte (a_1151ad - . - 1) & 0xff
a_1151a7:
    call qword ptr [rip + d_18a690]
a_1151ad:
    mov edi, 0x320
a_1151b2:
    call qword ptr [rip + d_18a698]
a_1151b8:
    mov edx, 0x320
a_1151bd:
    xor esi, esi
a_1151bf:
    mov qword ptr [rip + d_189d90], rax
a_1151c6:
    mov rdi, rax
a_1151c9:
    call qword ptr [rip + d_18a650]
a_1151cf:
    mov eax, dword ptr [rsp + 0x28]
a_1151d3:
    mov dword ptr [rip + d_189d98], 0
a_1151dd:
    sub eax, r12d
a_1151e0:
    mov dword ptr [rsp + 0xc], eax
a_1151e4:
    cmp r12d, dword ptr [rsp + 0xc]
a_1151e9:
    mov rdi, qword ptr [rsp + 0x20]
a_1151ee:
    .byte 0x0f, 0x83
    .long a_1152d2 - . - 4
a_1151f4:
    add rdi, rbp
a_1151f7:
    mov ax, word ptr [rdi + 0x38]
a_1151fb:
    cmp ax, 7
a_1151ff:
    .byte 0x75
    .byte (a_11520a - . - 1) & 0xff
a_115201:
    inc r12d
a_115204:
    add rbp, 0x3a
a_115208:
    .byte 0xeb
    .byte (a_1151e4 - . - 1) & 0xff
a_11520a:
    test al, 1
a_11520c:
    .byte 0x74
    .byte (a_115201 - . - 1) & 0xff
a_11520e:
    mov r15, qword ptr [rdi + 0x20]
a_115212:
    and eax, 5
a_115215:
    mov rbx, qword ptr [rdi + 0x28]
a_115219:
    mov r9d, 0x8000000
a_11521f:
    sub rbx, r15
a_115222:
    cmp ax, 5
a_115226:
    cmove r9, rbx
a_11522a:
    test rbx, rbx
a_11522d:
    .byte 0x74
    .byte (a_115201 - . - 1) & 0xff
a_11522f:
    xor r10d, r10d
a_115232:
    cmp rbx, r9
a_115235:
    .byte 0x72
    .byte (a_115240 - . - 1) & 0xff
a_115237:
    sub rbx, r9
a_11523a:
    mov r10, rbx
a_11523d:
    mov rbx, r9
a_115240:
    mov esi, dword ptr [rip + d_189d98]
a_115246:
    xor edx, edx
a_115248:
    mov edi, 0x64
a_11524d:
    mov rax, rsi
a_115250:
    div rdi
a_115253:
    cmp rdx, 0x63
a_115257:
    .byte 0x75
    .byte (a_1152a0 - . - 1) & 0xff
a_115259:
    mov rdi, qword ptr [rip + d_189d90]
a_115260:
    mov qword ptr [rsp + 0x18], r9
a_115265:
    mov qword ptr [rsp + 0x10], r10
a_11526a:
    lea rsi, [rsi*8 + 0x320]
a_115272:
    call qword ptr [rip + d_18a680]
a_115278:
    mov edx, dword ptr [rip + d_189d98]
a_11527e:
    xor esi, esi
a_115280:
    mov qword ptr [rip + d_189d90], rax
a_115287:
    lea rdi, [rax + rdx*8]
a_11528b:
    mov edx, 0x320
a_115290:
    call qword ptr [rip + d_18a650]
a_115296:
    mov r9, qword ptr [rsp + 0x18]
a_11529b:
    mov r10, qword ptr [rsp + 0x10]
a_1152a0:
    mov esi, dword ptr [rip + d_189d98]
a_1152a6:
    mov rdx, qword ptr [rip + d_189d90]
a_1152ad:
    mov rax, rsi
a_1152b0:
    inc eax
a_1152b2:
    mov qword ptr [rdx + rsi*8], r15
a_1152b6:
    cmp eax, 0x400
a_1152bb:
    mov dword ptr [rip + d_189d98], eax
a_1152c1:
    .byte 0x0f, 0x87
    .long a_115201 - . - 4
a_1152c7:
    add r15, rbx
a_1152ca:
    mov rbx, r10
a_1152cd:
    .byte 0xe9
    .long a_11522a - . - 4
a_1152d2:
    call qword ptr [rip + d_18a690]
a_1152d8:
    test r14b, r14b
a_1152db:
    .byte 0x75
    .byte (a_1152f7 - . - 1) & 0xff
a_1152dd:
    lea rdx, [rip + d_184fde]
a_1152e4:
    mov esi, 0x80000
a_1152e9:
    xor edi, edi
a_1152eb:
    call a_114b9e
a_1152f0:
    mov qword ptr [rip + d_189d30], rax
a_1152f7:
    test r13b, r13b
a_1152fa:
    .byte 0x75
    .byte (a_11531b - . - 1) & 0xff
a_1152fc:
    lea rdx, [rip + d_184fd0]
a_115303:
    mov esi, 0x10000
a_115308:
    mov edi, 0x100000
a_11530d:
    call a_114b9e
a_115312:
    mov qword ptr [rip + d_189d38], rax
a_115319:
    .byte 0xeb
    .byte (a_115331 - . - 1) & 0xff
a_11531b:
    call a_114dca
a_115320:
    mov byte ptr [rip + d_18a2a0], al
a_115326:
    call a_114fe6
a_11532b:
    mov byte ptr [rip + d_18a2a2], al
a_115331:
    xor r12d, r12d
a_115334:
    cmp qword ptr [rip + d_189d88], 0x400000
a_11533f:
    sete r12b
a_115343:
    add rsp, 0x38
a_115347:
    mov eax, r12d
a_11534a:
    pop rbx
a_11534b:
    pop rbp
a_11534c:
    pop r12
a_11534e:
    pop r13
a_115350:
    pop r14
a_115352:
    pop r15
a_115354:
    ret
