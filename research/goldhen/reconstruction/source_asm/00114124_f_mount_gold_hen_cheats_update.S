/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_114124, "ax"
    .globl f_mount_gold_hen_cheats_update
f_mount_gold_hen_cheats_update:
a_114124:
    endbr64
a_114128:
    push r14
a_11412a:
    push r13
a_11412c:
    push r12
a_11412e:
    push rbp
a_11412f:
    push rbx
a_114130:
    mov rbx, rdi
a_114133:
    sub rsp, 0x100
a_11413a:
    mov rbp, qword ptr [rip + d_18a4b8]
a_114141:
    call qword ptr [rip + d_18a468]
a_114147:
    mov rdi, rax
a_11414a:
    call rbp
a_11414c:
    cmp dword ptr [rbx], 0
a_11414f:
    mov rbp, rsp
a_114152:
    mov r13, rax
a_114155:
    .byte 0x74
    .byte (a_1141d6 - . - 1) & 0xff
a_114157:
    lea rdi, [rip + d_184d53]
a_11415e:
    xor eax, eax
a_114160:
    call a_127a03
a_114165:
    lea rdi, [rip + d_184d66]
a_11416c:
    xor eax, eax
a_11416e:
    call a_127a03
a_114173:
    lea r14, [rip + d_184d97]
a_11417a:
    lea rdi, [rip + d_184d7d]
a_114181:
    xor eax, eax
a_114183:
    lea r12, [rip + d_184dc4]
a_11418a:
    call a_127a03
a_11418f:
    mov rdi, r14
a_114192:
    xor eax, eax
a_114194:
    call a_127a03
a_114199:
    lea rdx, [rip + d_184db1]
a_1141a0:
    mov esi, 0x100
a_1141a5:
    mov rdi, rbp
a_1141a8:
    xor eax, eax
a_1141aa:
    call qword ptr [rip + d_18a668]
a_1141b0:
    mov rsi, rbp
a_1141b3:
    mov edi, 4
a_1141b8:
    call a_11b1fb
a_1141bd:
    mov eax, dword ptr [rbx]
a_1141bf:
    test eax, eax
a_1141c1:
    .byte 0x75
    .byte (a_1141f2 - . - 1) & 0xff
a_1141c3:
    mov rsi, r12
a_1141c6:
    lea rdi, [rip + d_184de6]
a_1141cd:
    call a_128777
a_1141d2:
    test al, al
a_1141d4:
    .byte 0xeb
    .byte (a_114225 - . - 1) & 0xff
a_1141d6:
    call a_11410c
a_1141db:
    cmp dword ptr [rbx], 0
a_1141de:
    .byte 0x0f, 0x85
    .long a_114157 - . - 4
a_1141e4:
    cmp eax, 1
a_1141e7:
    .byte 0x0f, 0x85
    .long a_1142a1 - . - 4
a_1141ed:
    .byte 0xe9
    .long a_114157 - . - 4
a_1141f2:
    cmp eax, 1
a_1141f5:
    .byte 0x75
    .byte (a_114249 - . - 1) & 0xff
a_1141f7:
    mov edx, 1
a_1141fc:
    mov rsi, r12
a_1141ff:
    lea rdi, [rip + d_184e36]
a_114206:
    call a_127c32
a_11420b:
    test eax, eax
a_11420d:
    .byte 0x75
    .byte (a_114227 - . - 1) & 0xff
a_11420f:
    mov edx, 1
a_114214:
    mov rsi, r12
a_114217:
    lea rdi, [rip + d_184e52]
a_11421e:
    call a_127c32
a_114223:
    test eax, eax
a_114225:
    .byte 0x74
    .byte (a_114245 - . - 1) & 0xff
a_114227:
    call qword ptr [rip + d_18a7d0]
a_11422d:
    xor edx, edx
a_11422f:
    cmp dword ptr [rbx + 4], 1
a_114233:
    mov rsi, r14
a_114236:
    mov rdi, r12
a_114239:
    setne dl
a_11423c:
    call a_11400e
a_114241:
    test al, al
a_114243:
    .byte 0x75
    .byte (a_114275 - . - 1) & 0xff
a_114245:
    mov bl, 1
a_114247:
    .byte 0xeb
    .byte (a_11427d - . - 1) & 0xff
a_114249:
    cmp eax, 2
a_11424c:
    .byte 0x75
    .byte (a_11425f - . - 1) & 0xff
a_11424e:
    mov edx, 1
a_114253:
    mov rsi, r12
a_114256:
    lea rdi, [rip + d_184e6e]
a_11425d:
    .byte 0xeb
    .byte (a_11421e - . - 1) & 0xff
a_11425f:
    cmp eax, 3
a_114262:
    .byte 0x75
    .byte (a_114227 - . - 1) & 0xff
a_114264:
    mov edx, 1
a_114269:
    mov rsi, r12
a_11426c:
    lea rdi, [rip + d_184e93]
a_114273:
    .byte 0xeb
    .byte (a_11421e - . - 1) & 0xff
a_114275:
    call qword ptr [rip + d_18a7d0]
a_11427b:
    xor ebx, ebx
a_11427d:
    mov rdi, r12
a_114280:
    call qword ptr [rip + d_18a520]
a_114286:
    test bl, bl
a_114288:
    mov rcx, qword ptr [rip + d_18a668]
a_11428f:
    lea rdx, [rip + d_184eaf]
a_114296:
    .byte 0x75
    .byte (a_1142c4 - . - 1) & 0xff
a_114298:
    lea rdx, [rip + d_184ec8]
a_11429f:
    .byte 0xeb
    .byte (a_1142c4 - . - 1) & 0xff
a_1142a1:
    test eax, eax
a_1142a3:
    mov rcx, qword ptr [rip + d_18a668]
a_1142aa:
    .byte 0x75
    .byte (a_1142bd - . - 1) & 0xff
a_1142ac:
    lea rdx, [rip + d_184ed8]
a_1142b3:
    mov esi, 0x100
a_1142b8:
    mov rdi, rbp
a_1142bb:
    .byte 0xeb
    .byte (a_1142ce - . - 1) & 0xff
a_1142bd:
    lea rdx, [rip + d_184ef0]
a_1142c4:
    mov esi, 0x100
a_1142c9:
    mov rdi, rbp
a_1142cc:
    xor eax, eax
a_1142ce:
    call rcx
a_1142d0:
    mov rsi, rbp
a_1142d3:
    mov edi, 4
a_1142d8:
    call a_11b1fb
a_1142dd:
    mov byte ptr [rip + d_189d10], 0
a_1142e4:
    mov rdi, r13
a_1142e7:
    call qword ptr [rip + d_18a4b0]
a_1142ed:
    xor edi, edi
a_1142ef:
    call qword ptr [rip + d_18a7a8]
a_1142f5:
    nop
