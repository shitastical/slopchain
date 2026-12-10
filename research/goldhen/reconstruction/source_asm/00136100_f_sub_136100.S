/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_136100, "ax"
    .globl f_sub_136100
f_sub_136100:
    .globl a_136100
a_136100:
    push r15
a_136102:
    push r14
a_136104:
    push r13
a_136106:
    push r12
a_136108:
    push rbp
a_136109:
    push rbx
a_13610a:
    sub rsp, 0xaa8
a_136111:
    mov rbp, rsi
a_136114:
    lea rax, [rsp + 0x45]
a_136119:
    mov qword ptr [rsp + 0x28], rcx
a_13611e:
    mov qword ptr [rsp + 0x20], rax
a_136123:
    mov rbx, r8
a_136126:
    xor esi, esi
a_136128:
    mov qword ptr [rsp + 0x18], rdx
a_13612d:
    mov r13, rdi
a_136130:
    mov edx, 0x201
a_136135:
    mov rdi, rax
a_136138:
    call qword ptr [rip + d_18a650]
a_13613e:
    xor esi, esi
a_136140:
    lea rdi, [rsp + 0x246]
a_136148:
    mov edx, 0x201
a_13614d:
    call qword ptr [rip + d_18a650]
a_136153:
    mov rdi, rbp
a_136156:
    call qword ptr [rip + d_18a628]
a_13615c:
    lea r12, [rax + 1]
a_136160:
    cmp r12, 0x200
a_136167:
    .byte 0x76
    .byte (a_136173 - . - 1) & 0xff
a_136169:
    mov eax, 0xfffffffe
a_13616e:
    .byte 0xe9
    .long a_1366a9 - . - 4
a_136173:
    mov r15, rax
a_136176:
    xor esi, esi
a_136178:
    lea rdi, [rsp + 0x648]
a_136180:
    mov edx, 0x458
a_136185:
    call qword ptr [rip + d_18a650]
a_13618b:
    mov rdi, qword ptr [rsp + 0x20]
a_136190:
    mov edx, 0x200
a_136195:
    mov rsi, rbp
a_136198:
    call qword ptr [rip + d_18a618]
a_13619e:
    mov al, byte ptr [rsp + r15 + 0x44]
a_1361a3:
    cmp al, 0x5c
a_1361a5:
    .byte 0x74
    .byte (a_1361b4 - . - 1) & 0xff
a_1361a7:
    cmp al, 0x2f
a_1361a9:
    .byte 0x74
    .byte (a_1361b4 - . - 1) & 0xff
a_1361ab:
    mov byte ptr [rsp + r15 + 0x45], 0x2f
a_1361b1:
    mov r15, r12
a_1361b4:
    mov eax, 0x200
a_1361b9:
    sub rax, r15
a_1361bc:
    mov qword ptr [rsp + 0x10], rax
a_1361c1:
    mov eax, 0x200
a_1361c6:
    cmp qword ptr [rsp + 0x10], rax
a_1361cb:
    cmovbe rax, qword ptr [rsp + 0x10]
a_1361d1:
    test r13, r13
a_1361d4:
    mov qword ptr [rsp + 0x10], rax
a_1361d9:
    .byte 0x75
    .byte (a_1361e2 - . - 1) & 0xff
a_1361db:
    xor eax, eax
a_1361dd:
    .byte 0xe9
    .long a_1366a9 - . - 4
a_1361e2:
    mov eax, dword ptr [r13 + 0x10]
a_1361e6:
    mov dword ptr [rsp + 0xc], 0
a_1361ee:
    mov dword ptr [rsp + 0x34], eax
a_1361f2:
    mov ecx, dword ptr [rsp + 0x34]
a_1361f6:
    cmp dword ptr [rsp + 0xc], ecx
a_1361fa:
    .byte 0x74
    .byte (a_1361db - . - 1) & 0xff
a_1361fc:
    mov esi, dword ptr [rsp + 0xc]
a_136200:
    lea rdx, [rsp + 0x648]
a_136208:
    mov rdi, r13
a_13620b:
    call a_134588
a_136210:
    test eax, eax
a_136212:
    .byte 0x0f, 0x84
    .long a_1362b5 - . - 4
a_136218:
    lea rbp, [rsp + 0x698]
a_136220:
    mov rdi, rbp
a_136223:
    call qword ptr [rip + d_18a628]
a_136229:
    test rax, rax
a_13622c:
    .byte 0x0f, 0x84
    .long a_136169 - . - 4
a_136232:
    mov rax, rbp
a_136235:
    mov dl, byte ptr [rax]
a_136237:
    mov rdi, rax
a_13623a:
    lea rax, [rax + 1]
a_13623e:
    cmp dl, 0x2f
a_136241:
    .byte 0x74
    .byte (a_136235 - . - 1) & 0xff
a_136243:
    cmp dl, 0x5c
a_136246:
    .byte 0x74
    .byte (a_136235 - . - 1) & 0xff
a_136248:
    xor eax, eax
a_13624a:
    xor esi, esi
a_13624c:
    lea r8, [rsp + 0x648]
a_136254:
    mov dl, byte ptr [rdi]
a_136256:
    inc rdi
a_136259:
    test dl, dl
a_13625b:
    .byte 0x74
    .byte (a_13629a - . - 1) & 0xff
a_13625d:
    cmp dl, 0x2f
a_136260:
    .byte 0x74
    .byte (a_136267 - . - 1) & 0xff
a_136262:
    cmp dl, 0x5c
a_136265:
    .byte 0x75
    .byte (a_136284 - . - 1) & 0xff
a_136267:
    test rax, rax
a_13626a:
    .byte 0x74
    .byte (a_136254 - . - 1) & 0xff
a_13626c:
    xor ecx, ecx
a_13626e:
    lea r9, [r8 + rsi]
a_136272:
    cmp byte ptr [r9 + rcx + 0x50], 0x2e
a_136278:
    .byte 0x75
    .byte (a_1362bf - . - 1) & 0xff
a_13627a:
    inc rcx
a_13627d:
    cmp rax, rcx
a_136280:
    .byte 0x75
    .byte (a_136272 - . - 1) & 0xff
a_136282:
    .byte 0xeb
    .byte (a_1362cd - . - 1) & 0xff
a_136284:
    lea rcx, [rax + 0xaa0]
a_13628b:
    inc rax
a_13628e:
    add rcx, rsp
a_136291:
    mov byte ptr [rsi + rcx - 0x408], dl
a_136298:
    .byte 0xeb
    .byte (a_136254 - . - 1) & 0xff
a_13629a:
    lea rcx, [rbp + rsi]
a_13629f:
    xor edx, edx
a_1362a1:
    cmp rax, rdx
a_1362a4:
    .byte 0x0f, 0x84
    .long a_1366a1 - . - 4
a_1362aa:
    cmp byte ptr [rcx + rdx], 0x2e
a_1362ae:
    .byte 0x75
    .byte (a_1362d1 - . - 1) & 0xff
a_1362b0:
    inc rdx
a_1362b3:
    .byte 0xeb
    .byte (a_1362a1 - . - 1) & 0xff
a_1362b5:
    mov eax, 0xfffffffd
a_1362ba:
    .byte 0xe9
    .long a_1366a9 - . - 4
a_1362bf:
    add rax, rsi
a_1362c2:
    mov byte ptr [rsp + rax + 0x698], dl
a_1362c9:
    lea rsi, [rax + 1]
a_1362cd:
    xor eax, eax
a_1362cf:
    .byte 0xeb
    .byte (a_136254 - . - 1) & 0xff
a_1362d1:
    add rax, 0xaa0
a_1362d7:
    add rax, rsp
a_1362da:
    mov byte ptr [rsi + rax - 0x408], 0
a_1362e2:
    mov rdi, qword ptr [rbx + 0x10]
a_1362e6:
    test rdi, rdi
a_1362e9:
    .byte 0x74
    .byte (a_136312 - . - 1) & 0xff
a_1362eb:
    mov r12, qword ptr [rip + d_18a630]
a_1362f2:
    call qword ptr [rip + d_18a628]
a_1362f8:
    mov rsi, qword ptr [rbx + 0x10]
a_1362fc:
    mov rdi, rbp
a_1362ff:
    mov rdx, rax
a_136302:
    call r12
a_136305:
    test eax, eax
a_136307:
    .byte 0x74
    .byte (a_136312 - . - 1) & 0xff
a_136309:
    inc dword ptr [rsp + 0xc]
a_13630d:
    .byte 0xe9
    .long a_1361f2 - . - 4
a_136312:
    cmp qword ptr [rbx], 0
a_136316:
    .byte 0x74
    .byte (a_136337 - . - 1) & 0xff
a_136318:
    xor r12d, r12d
a_13631b:
    cmp dword ptr [rbx + 8], r12d
a_13631f:
    .byte 0x7e
    .byte (a_136309 - . - 1) & 0xff
a_136321:
    mov rax, qword ptr [rbx]
a_136324:
    mov rdi, rbp
a_136327:
    mov rsi, qword ptr [rax + r12*8]
a_13632b:
    inc r12
a_13632e:
    call a_12807e
a_136333:
    test eax, eax
a_136335:
    .byte 0x74
    .byte (a_13631b - . - 1) & 0xff
a_136337:
    cmp byte ptr [rbx + 0x18], 0
a_13633b:
    .byte 0x74
    .byte (a_136380 - . - 1) & 0xff
a_13633d:
    mov edx, 7
a_136342:
    lea rsi, [rip + d_184d5e]
a_136349:
    mov rdi, rbp
a_13634c:
    call qword ptr [rip + d_18a630]
a_136352:
    test eax, eax
a_136354:
    .byte 0x75
    .byte (a_136380 - . - 1) & 0xff
a_136356:
    mov esi, 0x2f
a_13635b:
    mov rdi, rbp
a_13635e:
    call qword ptr [rip + d_18a610]
a_136364:
    test rax, rax
a_136367:
    mov r12, rax
a_13636a:
    .byte 0x74
    .byte (a_136380 - . - 1) & 0xff
a_13636c:
    mov rdi, rax
a_13636f:
    call qword ptr [rip + d_18a628]
a_136375:
    cmp rax, 1
a_136379:
    .byte 0x76
    .byte (a_136380 - . - 1) & 0xff
a_13637b:
    lea rbp, [r12 + 1]
a_136380:
    cmp dword ptr [rbx + 0x30], 0
a_136384:
    .byte 0x7e
    .byte (a_1363bb - . - 1) & 0xff
a_136386:
    xor r12d, r12d
a_136389:
    mov esi, 0x2f
a_13638e:
    mov rdi, rbp
a_136391:
    call qword ptr [rip + d_18a610]
a_136397:
    test rax, rax
a_13639a:
    mov r14, rax
a_13639d:
    .byte 0x74
    .byte (a_1363bb - . - 1) & 0xff
a_13639f:
    mov rdi, rax
a_1363a2:
    call qword ptr [rip + d_18a628]
a_1363a8:
    cmp rax, 1
a_1363ac:
    .byte 0x76
    .byte (a_1363bb - . - 1) & 0xff
a_1363ae:
    inc r12d
a_1363b1:
    cmp dword ptr [rbx + 0x30], r12d
a_1363b5:
    lea rbp, [r14 + 1]
a_1363b9:
    .byte 0x7f
    .byte (a_136389 - . - 1) & 0xff
a_1363bb:
    cmp byte ptr [rbp], 0
a_1363bf:
    .byte 0x0f, 0x84
    .long a_136309 - . - 4
a_1363c5:
    cmp qword ptr [rbx + 0x20], 0
a_1363ca:
    .byte 0x0f, 0x84
    .long a_1364a0 - . - 4
a_1363d0:
    cmp byte ptr [rbx + 0x2c], 0
a_1363d4:
    .byte 0x0f, 0x84
    .long a_136476 - . - 4
a_1363da:
    mov esi, 0x2f
a_1363df:
    mov rdi, rbp
a_1363e2:
    call qword ptr [rip + d_18a5e0]
a_1363e8:
    mov r14, rbp
a_1363eb:
    test rax, rax
a_1363ee:
    .byte 0x74
    .byte (a_1363f4 - . - 1) & 0xff
a_1363f0:
    lea r14, [rax + 1]
a_1363f4:
    mov esi, 0x2e
a_1363f9:
    mov rdi, r14
a_1363fc:
    call qword ptr [rip + d_18a5e0]
a_136402:
    test rax, rax
a_136405:
    mov r12, rax
a_136408:
    .byte 0x74
    .byte (a_13640f - . - 1) & 0xff
a_13640a:
    sub r12, r14
a_13640d:
    .byte 0xeb
    .byte (a_13641b - . - 1) & 0xff
a_13640f:
    mov rdi, r14
a_136412:
    call qword ptr [rip + d_18a628]
a_136418:
    mov r12, rax
a_13641b:
    mov dword ptr [rsp + 0x30], 0
a_136423:
    mov eax, dword ptr [rsp + 0x30]
a_136427:
    cmp dword ptr [rbx + 0x28], eax
a_13642a:
    .byte 0x0f, 0x86
    .long a_136309 - . - 4
a_136430:
    mov edx, dword ptr [rsp + 0x30]
a_136434:
    mov rax, qword ptr [rbx + 0x20]
a_136438:
    mov rdi, qword ptr [rax + rdx*8]
a_13643c:
    test rdi, rdi
a_13643f:
    .byte 0x75
    .byte (a_136447 - . - 1) & 0xff
a_136441:
    inc dword ptr [rsp + 0x30]
a_136445:
    .byte 0xeb
    .byte (a_136423 - . - 1) & 0xff
a_136447:
    mov qword ptr [rsp + 0x38], rdx
a_13644c:
    call qword ptr [rip + d_18a628]
a_136452:
    mov rdx, qword ptr [rsp + 0x38]
a_136457:
    cmp rax, r12
a_13645a:
    .byte 0x75
    .byte (a_136441 - . - 1) & 0xff
a_13645c:
    mov rax, qword ptr [rbx + 0x20]
a_136460:
    mov rdi, r14
a_136463:
    mov rsi, qword ptr [rax + rdx*8]
a_136467:
    mov rdx, r12
a_13646a:
    call qword ptr [rip + d_18a630]
a_136470:
    test eax, eax
a_136472:
    .byte 0x75
    .byte (a_136441 - . - 1) & 0xff
a_136474:
    .byte 0xeb
    .byte (a_1364a0 - . - 1) & 0xff
a_136476:
    xor r12d, r12d
a_136479:
    cmp dword ptr [rbx + 0x28], r12d
a_13647d:
    .byte 0x0f, 0x86
    .long a_136309 - . - 4
a_136483:
    mov rdx, qword ptr [rbx + 0x20]
a_136487:
    mov eax, r12d
a_13648a:
    mov rdi, rbp
a_13648d:
    mov rsi, qword ptr [rdx + rax*8]
a_136491:
    call a_127e37
a_136496:
    test rax, rax
a_136499:
    .byte 0x75
    .byte (a_1364a0 - . - 1) & 0xff
a_13649b:
    inc r12d
a_13649e:
    .byte 0xeb
    .byte (a_136479 - . - 1) & 0xff
a_1364a0:
    mov rax, qword ptr [rsp + 0x20]
a_1364a5:
    mov rsi, rbp
a_1364a8:
    mov rdx, qword ptr [rsp + 0x10]
a_1364ad:
    lea rbp, [rsp + 0x447]
a_1364b5:
    xor r12d, r12d
a_1364b8:
    lea rdi, [rax + r15]
a_1364bc:
    call qword ptr [rip + d_18a618]
a_1364c2:
    mov edx, 0x201
a_1364c7:
    xor esi, esi
a_1364c9:
    mov rdi, rbp
a_1364cc:
    call qword ptr [rip + d_18a650]
a_1364d2:
    mov r14, qword ptr [rsp + 0x20]
a_1364d7:
    cmp r12d, 0x200
a_1364de:
    mov al, byte ptr [r14]
a_1364e1:
    mov ecx, r12d
a_1364e4:
    .byte 0x74
    .byte (a_13653d - . - 1) & 0xff
a_1364e6:
    test al, al
a_1364e8:
    .byte 0x74
    .byte (a_13653d - . - 1) & 0xff
a_1364ea:
    cmp al, 0x2f
a_1364ec:
    sete dl
a_1364ef:
    cmp al, 0x5c
a_1364f1:
    sete sil
a_1364f5:
    or dl, sil
a_1364f8:
    .byte 0x74
    .byte (a_1364fe - . - 1) & 0xff
a_1364fa:
    test ecx, ecx
a_1364fc:
    .byte 0x75
    .byte (a_13650e - . - 1) & 0xff
a_1364fe:
    mov al, byte ptr [r14]
a_136501:
    inc r14
a_136504:
    mov byte ptr [rbp + r12], al
a_136509:
    inc r12
a_13650c:
    .byte 0xeb
    .byte (a_1364d7 - . - 1) & 0xff
a_13650e:
    cmp al, 0x5c
a_136510:
    .byte 0x75
    .byte (a_136516 - . - 1) & 0xff
a_136512:
    mov byte ptr [r14], 0x2f
a_136516:
    mov esi, 0x1ed
a_13651b:
    mov rdi, rbp
a_13651e:
    call qword ptr [rip + d_18a8d8]
a_136524:
    inc eax
a_136526:
    .byte 0x75
    .byte (a_1364fe - . - 1) & 0xff
a_136528:
    call qword ptr [rip + d_18a850]
a_13652e:
    cmp dword ptr [rax], 0x11
a_136531:
    .byte 0x74
    .byte (a_1364fe - . - 1) & 0xff
a_136533:
    mov eax, 0xffffffe9
a_136538:
    .byte 0xe9
    .long a_1366a9 - . - 4
a_13653d:
    cmp byte ptr [rbx + 0x19], 0
a_136541:
    .byte 0x74
    .byte (a_136554 - . - 1) & 0xff
a_136543:
    cmp byte ptr [rsp + 0x45], 0
a_136548:
    .byte 0x74
    .byte (a_136554 - . - 1) & 0xff
a_13654a:
    lea rdi, [rsp + 0x45]
a_13654f:
    call a_12c031
a_136554:
    mov esi, dword ptr [rsp + 0xc]
a_136558:
    mov rdi, r13
a_13655b:
    call a_130f27
a_136560:
    test eax, eax
a_136562:
    .byte 0x0f, 0x85
    .long a_136662 - . - 4
a_136568:
    movzx eax, byte ptr [rsp + 0x659]
a_136570:
    and eax, 0xffffffef
a_136573:
    cmp ax, 3
a_136577:
    .byte 0x0f, 0x85
    .long a_13660b - . - 4
a_13657d:
    test byte ptr [rsp + 0x67f], 0x20
a_136585:
    .byte 0x0f, 0x84
    .long a_13660b - . - 4
a_13658b:
    cmp qword ptr [rsp + 0x670], 0x200
a_136597:
    .byte 0x76
    .byte (a_1365a3 - . - 1) & 0xff
a_136599:
    mov eax, 0xffffffee
a_13659e:
    .byte 0xe9
    .long a_1366a9 - . - 4
a_1365a3:
    lea r12, [rsp + 0x246]
a_1365ab:
    push rax
a_1365ac:
    push 0
a_1365ae:
    mov esi, dword ptr [rsp + 0x1c]
a_1365b2:
    xor r9d, r9d
a_1365b5:
    xor r8d, r8d
a_1365b8:
    mov ecx, 0x200
a_1365bd:
    mov rdx, r12
a_1365c0:
    call a_134971
a_1365c5:
    pop rdx
a_1365c6:
    test eax, eax
a_1365c8:
    pop rcx
a_1365c9:
    .byte 0x74
    .byte (a_136599 - . - 1) & 0xff
a_1365cb:
    mov rax, qword ptr [rsp + 0x670]
a_1365d3:
    lea rbp, [rsp + 0x45]
a_1365d8:
    mov rsi, rbp
a_1365db:
    mov rdi, r12
a_1365de:
    mov byte ptr [rsp + rax + 0x246], 0
a_1365e6:
    call qword ptr [rip + d_18a870]
a_1365ec:
    test eax, eax
a_1365ee:
    .byte 0x0f, 0x85
    .long a_13668c - . - 4
a_1365f4:
    cmp byte ptr [rbx + 0x19], 0
a_1365f8:
    .byte 0x74
    .byte (a_136662 - . - 1) & 0xff
a_1365fa:
    cmp byte ptr [rsp + 0x45], 0
a_1365ff:
    .byte 0x74
    .byte (a_136662 - . - 1) & 0xff
a_136601:
    mov rdi, rbp
a_136604:
    call a_12c031
a_136609:
    .byte 0xeb
    .byte (a_136662 - . - 1) & 0xff
a_13660b:
    mov esi, dword ptr [rsp + 0xc]
a_13660f:
    lea rbp, [rsp + 0x45]
a_136614:
    xor ecx, ecx
a_136616:
    mov rdx, rbp
a_136619:
    mov rdi, r13
a_13661c:
    call a_1358e2
a_136621:
    test eax, eax
a_136623:
    .byte 0x74
    .byte (a_136693 - . - 1) & 0xff
a_136625:
    cmp byte ptr [rbx + 0x19], 0
a_136629:
    .byte 0x75
    .byte (a_13663f - . - 1) & 0xff
a_13662b:
    movzx esi, word ptr [rsp + 0x67e]
a_136633:
    lea eax, [rsi - 1]
a_136636:
    cmp eax, 0xfffe
a_13663b:
    .byte 0x77
    .byte (a_136662 - . - 1) & 0xff
a_13663d:
    .byte 0xeb
    .byte (a_136656 - . - 1) & 0xff
a_13663f:
    cmp byte ptr [rsp + 0x45], 0
a_136644:
    .byte 0x74
    .byte (a_136662 - . - 1) & 0xff
a_136646:
    mov rdi, rbp
a_136649:
    call a_12c031
a_13664e:
    cmp byte ptr [rbx + 0x19], 0
a_136652:
    .byte 0x75
    .byte (a_136662 - . - 1) & 0xff
a_136654:
    .byte 0xeb
    .byte (a_13662b - . - 1) & 0xff
a_136656:
    mov rdi, rbp
a_136659:
    call a_11c06d
a_13665e:
    test eax, eax
a_136660:
    .byte 0x78
    .byte (a_13669a - . - 1) & 0xff
a_136662:
    cmp qword ptr [rsp + 0x18], 0
a_136668:
    .byte 0x0f, 0x84
    .long a_136309 - . - 4
a_13666e:
    mov rsi, qword ptr [rsp + 0x28]
a_136673:
    lea rdi, [rsp + 0x45]
a_136678:
    mov rax, qword ptr [rsp + 0x18]
a_13667d:
    call rax
a_13667f:
    test eax, eax
a_136681:
    .byte 0x0f, 0x89
    .long a_136309 - . - 4
a_136687:
    .byte 0xe9
    .long a_1361db - . - 4
a_13668c:
    mov eax, 0xffffffe8
a_136691:
    .byte 0xeb
    .byte (a_1366a9 - . - 1) & 0xff
a_136693:
    mov eax, 0xffffffed
a_136698:
    .byte 0xeb
    .byte (a_1366a9 - . - 1) & 0xff
a_13669a:
    mov eax, 0xffffffec
a_13669f:
    .byte 0xeb
    .byte (a_1366a9 - . - 1) & 0xff
a_1366a1:
    mov byte ptr [rcx], 0
a_1366a4:
    .byte 0xe9
    .long a_1362e2 - . - 4
a_1366a9:
    add rsp, 0xaa8
a_1366b0:
    pop rbx
a_1366b1:
    pop rbp
a_1366b2:
    pop r12
a_1366b4:
    pop r13
a_1366b6:
    pop r14
a_1366b8:
    pop r15
a_1366ba:
    ret
