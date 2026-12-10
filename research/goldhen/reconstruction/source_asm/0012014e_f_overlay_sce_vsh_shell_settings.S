/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_12014e, "ax"
    .globl f_overlay_sce_vsh_shell_settings
f_overlay_sce_vsh_shell_settings:
    .globl a_12014e
a_12014e:
    endbr64
a_120152:
    push r15
a_120154:
    push r14
a_120156:
    push r13
a_120158:
    push r12
a_12015a:
    push rbp
a_12015b:
    push rbx
a_12015c:
    sub rsp, 0x18
a_120160:
    mov r12, rdi
a_120163:
    mov rdi, qword ptr [rip + d_18a9c0]
a_12016a:
    lea r15, [rip + d_1876b9]
a_120171:
    lea rdx, [rip + d_1876ad]
a_120178:
    mov ebx, esi
a_12017a:
    mov rsi, r15
a_12017d:
    call a_11e562
a_120182:
    mov rdi, qword ptr [rip + d_18a9c0]
a_120189:
    lea rcx, [rip + d_1876d7]
a_120190:
    mov rdx, r12
a_120193:
    mov rsi, rax
a_120196:
    mov r13, rax
a_120199:
    call a_138f8a
a_12019e:
    test rax, rax
a_1201a1:
    .byte 0x0f, 0x84
    .long a_1203f3 - . - 4
a_1201a7:
    lea rsi, [rip + d_187d6e]
a_1201ae:
    mov rdi, rax
a_1201b1:
    mov rbp, qword ptr [rip + d_18a3f8]
a_1201b8:
    mov r14, rax
a_1201bb:
    call a_138095
a_1201c0:
    mov rdi, rax
a_1201c3:
    call rbp
a_1201c5:
    mov rdx, qword ptr [rip + d_18aa08]
a_1201cc:
    test rax, rax
a_1201cf:
    mov rbp, rax
a_1201d2:
    .byte 0x0f, 0x84
    .long a_1203f3 - . - 4
a_1201d8:
    test rdx, rdx
a_1201db:
    .byte 0x0f, 0x84
    .long a_1203dc - . - 4
a_1201e1:
    mov rax, qword ptr [rdx + 0x10]
a_1201e5:
    mov qword ptr [rsp + 8], rdx
a_1201ea:
    mov rsi, rbp
a_1201ed:
    mov rdi, qword ptr [rax]
a_1201f0:
    call qword ptr [rip + d_18a638]
a_1201f6:
    mov rdx, qword ptr [rsp + 8]
a_1201fb:
    test eax, eax
a_1201fd:
    .byte 0x75
    .byte (a_120266 - . - 1) & 0xff
a_1201ff:
    test bl, bl
a_120201:
    .byte 0x74
    .byte (a_120209 - . - 1) & 0xff
a_120203:
    mov rax, qword ptr [rdx + 8]
a_120207:
    .byte 0xeb
    .byte (a_12020c - . - 1) & 0xff
a_120209:
    mov rax, qword ptr [rdx]
a_12020c:
    test rax, rax
a_12020f:
    .byte 0x0f, 0x84
    .long a_1203dc - . - 4
a_120215:
    mov rcx, qword ptr [rdx + 0x10]
a_120219:
    mov rsi, qword ptr [rax + 0x10]
a_12021d:
    mov qword ptr [rdx + 0x10], rsi
a_120221:
    mov qword ptr [rax + 0x10], rcx
a_120225:
    mov byte ptr [rip + d_18aa00], 1
a_12022c:
    call a_11f67e
a_120231:
    mov rdi, qword ptr [rip + d_18a9c0]
a_120238:
    mov rsi, r15
a_12023b:
    lea rdx, [rip + d_187768]
a_120242:
    call a_11e562
a_120247:
    lea rsi, [rip + d_18703d]
a_12024e:
    mov rdi, rax
a_120251:
    mov r15, rax
a_120254:
    call a_11e84e
a_120259:
    test rax, rax
a_12025c:
    mov rbx, rax
a_12025f:
    .byte 0x75
    .byte (a_12026e - . - 1) & 0xff
a_120261:
    .byte 0xe9
    .long a_1203dc - . - 4
a_120266:
    mov rdx, qword ptr [rdx]
a_120269:
    .byte 0xe9
    .long a_1201d8 - . - 4
a_12026e:
    lea rsi, [rip + d_188bb7]
a_120275:
    mov rdi, r14
a_120278:
    call a_1380ed
a_12027d:
    mov rdi, rbp
a_120280:
    mov r14, rax
a_120283:
    xor eax, eax
a_120285:
    call a_11e5a2
a_12028a:
    mov rdi, qword ptr [rip + d_18a9c0]
a_120291:
    mov ecx, 1
a_120296:
    lea rdx, [rip + d_187772]
a_12029d:
    mov rsi, r15
a_1202a0:
    mov qword ptr [rsp + 8], rax
a_1202a5:
    call a_11e7be
a_1202aa:
    test rax, rax
a_1202ad:
    .byte 0x74
    .byte (a_1202b9 - . - 1) & 0xff
a_1202af:
    mov rsi, qword ptr [rsp + 8]
a_1202b4:
    mov rdi, rbx
a_1202b7:
    call rax
a_1202b9:
    mov rdx, qword ptr [rip + d_18aa08]
a_1202c0:
    test rdx, rdx
a_1202c3:
    .byte 0x74
    .byte (a_12030d - . - 1) & 0xff
a_1202c5:
    mov rax, qword ptr [rdx + 0x10]
a_1202c9:
    mov qword ptr [rsp + 8], rdx
a_1202ce:
    mov rsi, rbp
a_1202d1:
    mov rdi, qword ptr [rax]
a_1202d4:
    call qword ptr [rip + d_18a638]
a_1202da:
    mov rdx, qword ptr [rsp + 8]
a_1202df:
    test eax, eax
a_1202e1:
    mov rdx, qword ptr [rdx]
a_1202e4:
    .byte 0x75
    .byte (a_1202c0 - . - 1) & 0xff
a_1202e6:
    test rdx, rdx
a_1202e9:
    .byte 0x74
    .byte (a_12030d - . - 1) & 0xff
a_1202eb:
    mov rax, qword ptr [rdx + 0x10]
a_1202ef:
    mov rdi, qword ptr [rax]
a_1202f2:
    test rdi, rdi
a_1202f5:
    .byte 0x74
    .byte (a_12030d - . - 1) & 0xff
a_1202f7:
    xor eax, eax
a_1202f9:
    call a_11e5a2
a_1202fe:
    mov r8, r14
a_120301:
    lea rcx, [rip + d_187781]
a_120308:
    mov r9, rax
a_12030b:
    .byte 0xeb
    .byte (a_120328 - . - 1) & 0xff
a_12030d:
    lea rdi, [rip + d_188e82]
a_120314:
    xor eax, eax
a_120316:
    call a_11e5a2
a_12031b:
    mov r8, r14
a_12031e:
    lea rcx, [rip + d_187790]
a_120325:
    mov r9, rax
a_120328:
    mov rdi, qword ptr [rip + d_18a9c0]
a_12032f:
    mov rdx, rbx
a_120332:
    mov rsi, r15
a_120335:
    call a_138fb3
a_12033a:
    mov rdi, rbp
a_12033d:
    xor eax, eax
a_12033f:
    call a_11e5a2
a_120344:
    lea rsi, [rip + d_18779c]
a_12034b:
    mov rdi, r12
a_12034e:
    mov rdx, rax
a_120351:
    call a_138534
a_120356:
    mov rdi, qword ptr [rip + d_18a9c0]
a_12035d:
    mov ecx, 1
a_120362:
    lea rdx, [rip + d_1877ab]
a_120369:
    mov rsi, r13
a_12036c:
    call a_11e7be
a_120371:
    test rax, rax
a_120374:
    .byte 0x74
    .byte (a_12038e - . - 1) & 0xff
a_120376:
    test r12, r12
a_120379:
    .byte 0x74
    .byte (a_120387 - . - 1) & 0xff
a_12037b:
    mov esi, 1
a_120380:
    mov rdi, r12
a_120383:
    call rax
a_120385:
    .byte 0xeb
    .byte (a_12038e - . - 1) & 0xff
a_120387:
    mov edi, 1
a_12038c:
    call rax
a_12038e:
    mov rdi, rbp
a_120391:
    xor eax, eax
a_120393:
    call a_11e5a2
a_120398:
    mov rdi, qword ptr [rip + d_18a9c0]
a_12039f:
    mov ecx, 1
a_1203a4:
    lea rdx, [rip + d_1877b1]
a_1203ab:
    mov rsi, r13
a_1203ae:
    mov r14, rax
a_1203b1:
    call a_11e7be
a_1203b6:
    test rax, rax
a_1203b9:
    .byte 0x74
    .byte (a_1203cf - . - 1) & 0xff
a_1203bb:
    test r12, r12
a_1203be:
    .byte 0x74
    .byte (a_1203ca - . - 1) & 0xff
a_1203c0:
    mov rsi, r14
a_1203c3:
    mov rdi, r12
a_1203c6:
    call rax
a_1203c8:
    .byte 0xeb
    .byte (a_1203cf - . - 1) & 0xff
a_1203ca:
    mov rdi, r14
a_1203cd:
    call rax
a_1203cf:
    mov esi, 1
a_1203d4:
    mov rdi, r12
a_1203d7:
    call a_11fda4
a_1203dc:
    add rsp, 0x18
a_1203e0:
    mov rdi, rbp
a_1203e3:
    pop rbx
a_1203e4:
    pop rbp
a_1203e5:
    pop r12
a_1203e7:
    pop r13
a_1203e9:
    pop r14
a_1203eb:
    pop r15
a_1203ed:
    jmp qword ptr [rip + d_18a3c8]
a_1203f3:
    add rsp, 0x18
a_1203f7:
    pop rbx
a_1203f8:
    pop rbp
a_1203f9:
    pop r12
a_1203fb:
    pop r13
a_1203fd:
    pop r14
a_1203ff:
    pop r15
a_120401:
    ret
