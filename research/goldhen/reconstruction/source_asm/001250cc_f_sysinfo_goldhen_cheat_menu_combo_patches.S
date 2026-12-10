/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1250cc, "ax"
    .globl f_sysinfo_goldhen_cheat_menu_combo_patches
f_sysinfo_goldhen_cheat_menu_combo_patches:
a_1250cc:
    endbr64
a_1250d0:
    push r14
a_1250d2:
    push r13
a_1250d4:
    push r12
a_1250d6:
    push rbp
a_1250d7:
    sub rsp, 0x18
a_1250db:
    test rdi, rdi
a_1250de:
    mov r13, rdi
a_1250e1:
    mov r12, rsi
a_1250e4:
    mov r14, rdx
a_1250e7:
    .byte 0x0f, 0x84
    .long a_125491 - . - 4
a_1250ed:
    test rsi, rsi
a_1250f0:
    .byte 0x0f, 0x84
    .long a_125491 - . - 4
a_1250f6:
    lea rsi, [rip + d_187d6e]
a_1250fd:
    mov rdi, r12
a_125100:
    mov rbp, qword ptr [rip + d_18a3f8]
a_125107:
    call a_138095
a_12510c:
    mov rdi, rax
a_12510f:
    call rbp
a_125111:
    lea rsi, [rip + d_186b06]
a_125118:
    mov rbp, rax
a_12511b:
    mov rdi, rax
a_12511e:
    call qword ptr [rip + d_18a638]
a_125124:
    test eax, eax
a_125126:
    .byte 0x75
    .byte (a_125140 - . - 1) & 0xff
a_125128:
    movzx edx, byte ptr [rip + d_18aa50]
a_12512f:
    lea rsi, [rip + d_187da5]
a_125136:
    mov rdi, r12
a_125139:
    call a_1386e0
a_12513e:
    .byte 0xeb
    .byte (a_125154 - . - 1) & 0xff
a_125140:
    lea rsi, [rip + d_186b22]
a_125147:
    mov rdi, rbp
a_12514a:
    call qword ptr [rip + d_18a638]
a_125150:
    test eax, eax
a_125152:
    .byte 0x74
    .byte (a_125128 - . - 1) & 0xff
a_125154:
    lea rsi, [rip + d_186b4c]
a_12515b:
    mov rdi, rbp
a_12515e:
    call qword ptr [rip + d_18a638]
a_125164:
    test eax, eax
a_125166:
    .byte 0x75
    .byte (a_12518f - . - 1) & 0xff
a_125168:
    mov dl, byte ptr [rip + d_18aa50]
a_12516e:
    test dl, dl
a_125170:
    .byte 0x74
    .byte (a_12517d - . - 1) & 0xff
a_125172:
    call a_126794
a_125177:
    test rax, rax
a_12517a:
    sete dl
a_12517d:
    movzx edx, dl
a_125180:
    lea rsi, [rip + d_187da5]
a_125187:
    mov rdi, r12
a_12518a:
    call a_1386e0
a_12518f:
    lea rsi, [rip + d_186abe]
a_125196:
    mov rdi, rbp
a_125199:
    call qword ptr [rip + d_18a638]
a_12519f:
    test eax, eax
a_1251a1:
    .byte 0x75
    .byte (a_1251bf - . - 1) & 0xff
a_1251a3:
    call a_126794
a_1251a8:
    xor edx, edx
a_1251aa:
    lea rsi, [rip + d_187da5]
a_1251b1:
    test rax, rax
a_1251b4:
    mov rdi, r12
a_1251b7:
    sete dl
a_1251ba:
    call a_1386e0
a_1251bf:
    lea rsi, [rip + d_186ae2]
a_1251c6:
    mov rdi, rbp
a_1251c9:
    call qword ptr [rip + d_18a638]
a_1251cf:
    test eax, eax
a_1251d1:
    .byte 0x75
    .byte (a_1251e9 - . - 1) & 0xff
a_1251d3:
    movzx edx, byte ptr [rip + d_18aa65]
a_1251da:
    lea rsi, [rip + d_187da5]
a_1251e1:
    mov rdi, r12
a_1251e4:
    call a_1386e0
a_1251e9:
    lea rsi, [rip + d_186c88]
a_1251f0:
    mov rdi, rbp
a_1251f3:
    call qword ptr [rip + d_18a638]
a_1251f9:
    test eax, eax
a_1251fb:
    .byte 0x75
    .byte (a_125219 - . - 1) & 0xff
a_1251fd:
    call a_126794
a_125202:
    xor edx, edx
a_125204:
    lea rsi, [rip + d_187da5]
a_12520b:
    test rax, rax
a_12520e:
    mov rdi, r12
a_125211:
    sete dl
a_125214:
    call a_1386e0
a_125219:
    lea rsi, [rip + d_18691f]
a_125220:
    mov rdi, rbp
a_125223:
    call qword ptr [rip + d_18a638]
a_125229:
    test eax, eax
a_12522b:
    .byte 0x75
    .byte (a_125248 - . - 1) & 0xff
a_12522d:
    movzx edx, byte ptr [rip + d_18aa67]
a_125234:
    lea rsi, [rip + d_187da5]
a_12523b:
    mov rdi, r12
a_12523e:
    call a_1386e0
a_125243:
    .byte 0xe9
    .long a_1252dc - . - 4
a_125248:
    lea rsi, [rip + d_186952]
a_12524f:
    mov rdi, rbp
a_125252:
    call qword ptr [rip + d_18a638]
a_125258:
    test eax, eax
a_12525a:
    .byte 0x74
    .byte (a_12522d - . - 1) & 0xff
a_12525c:
    lea rsi, [rip + d_186986]
a_125263:
    mov rdi, rbp
a_125266:
    call qword ptr [rip + d_18a638]
a_12526c:
    test eax, eax
a_12526e:
    .byte 0x74
    .byte (a_12522d - . - 1) & 0xff
a_125270:
    lea rsi, [rip + d_1869b9]
a_125277:
    mov rdi, rbp
a_12527a:
    call qword ptr [rip + d_18a638]
a_125280:
    test eax, eax
a_125282:
    .byte 0x74
    .byte (a_12522d - . - 1) & 0xff
a_125284:
    lea rsi, [rip + d_1869f0]
a_12528b:
    mov rdi, rbp
a_12528e:
    call qword ptr [rip + d_18a638]
a_125294:
    test eax, eax
a_125296:
    .byte 0x74
    .byte (a_12522d - . - 1) & 0xff
a_125298:
    lea rsi, [rip + d_186a22]
a_12529f:
    mov rdi, rbp
a_1252a2:
    call qword ptr [rip + d_18a638]
a_1252a8:
    test eax, eax
a_1252aa:
    .byte 0x74
    .byte (a_12522d - . - 1) & 0xff
a_1252ac:
    lea rsi, [rip + d_186a54]
a_1252b3:
    mov rdi, rbp
a_1252b6:
    call qword ptr [rip + d_18a638]
a_1252bc:
    test eax, eax
a_1252be:
    .byte 0x0f, 0x84
    .long a_12522d - . - 4
a_1252c4:
    lea rsi, [rip + d_186a8a]
a_1252cb:
    mov rdi, rbp
a_1252ce:
    call qword ptr [rip + d_18a638]
a_1252d4:
    test eax, eax
a_1252d6:
    .byte 0x0f, 0x84
    .long a_12522d - . - 4
a_1252dc:
    lea rsi, [rip + d_186879]
a_1252e3:
    mov rdi, rbp
a_1252e6:
    call qword ptr [rip + d_18a638]
a_1252ec:
    test eax, eax
a_1252ee:
    .byte 0x75
    .byte (a_125306 - . - 1) & 0xff
a_1252f0:
    movzx edx, byte ptr [rip + d_18aa78]
a_1252f7:
    lea rsi, [rip + d_187da5]
a_1252fe:
    mov rdi, r12
a_125301:
    call a_1386e0
a_125306:
    lea rsi, [rip + d_1868fc]
a_12530d:
    mov rdi, rbp
a_125310:
    call qword ptr [rip + d_18a638]
a_125316:
    test eax, eax
a_125318:
    .byte 0x75
    .byte (a_125336 - . - 1) & 0xff
a_12531a:
    call a_126794
a_12531f:
    xor edx, edx
a_125321:
    lea rsi, [rip + d_187da5]
a_125328:
    test rax, rax
a_12532b:
    mov rdi, r12
a_12532e:
    sete dl
a_125331:
    call a_1386e0
a_125336:
    lea rsi, [rip + d_1868ce]
a_12533d:
    mov rdi, rbp
a_125340:
    call qword ptr [rip + d_18a638]
a_125346:
    test eax, eax
a_125348:
    .byte 0x75
    .byte (a_125379 - . - 1) & 0xff
a_12534a:
    call a_126794
a_12534f:
    xor edx, edx
a_125351:
    test rax, rax
a_125354:
    .byte 0x75
    .byte (a_125367 - . - 1) & 0xff
a_125356:
    lea rdi, [rip + d_188707]
a_12535d:
    call a_127b12
a_125362:
    test eax, eax
a_125364:
    setne dl
a_125367:
    movzx edx, dl
a_12536a:
    lea rsi, [rip + d_187da5]
a_125371:
    mov rdi, r12
a_125374:
    call a_1386e0
a_125379:
    lea rsi, [rip + d_1868a3]
a_125380:
    mov rdi, rbp
a_125383:
    call qword ptr [rip + d_18a638]
a_125389:
    test eax, eax
a_12538b:
    .byte 0x75
    .byte (a_1253bc - . - 1) & 0xff
a_12538d:
    call a_126794
a_125392:
    xor edx, edx
a_125394:
    test rax, rax
a_125397:
    .byte 0x75
    .byte (a_1253aa - . - 1) & 0xff
a_125399:
    lea rdi, [rip + d_188731]
a_1253a0:
    call a_127b12
a_1253a5:
    test eax, eax
a_1253a7:
    setne dl
a_1253aa:
    movzx edx, dl
a_1253ad:
    lea rsi, [rip + d_187da5]
a_1253b4:
    mov rdi, r12
a_1253b7:
    call a_1386e0
a_1253bc:
    lea rsi, [rip + d_186b67]
a_1253c3:
    mov rdi, rbp
a_1253c6:
    call qword ptr [rip + d_18a638]
a_1253cc:
    test eax, eax
a_1253ce:
    .byte 0x75
    .byte (a_1253e6 - . - 1) & 0xff
a_1253d0:
    movzx edx, byte ptr [rip + d_18aaa7]
a_1253d7:
    lea rsi, [rip + d_187da5]
a_1253de:
    mov rdi, r12
a_1253e1:
    call a_1386e0
a_1253e6:
    mov edi, 0x30
a_1253eb:
    call a_11c085
a_1253f0:
    mov rdi, qword ptr [rip + d_18a948]
a_1253f7:
    lea rdx, [rsp + 8]
a_1253fc:
    mov rsi, rbp
a_1253ff:
    mov qword ptr [rsp + 8], rax
a_125404:
    call a_11be38
a_125409:
    test eax, eax
a_12540b:
    .byte 0x75
    .byte (a_125488 - . - 1) & 0xff
a_12540d:
    mov rax, qword ptr [rsp + 8]
a_125412:
    mov edx, dword ptr [rax]
a_125414:
    cmp edx, 1
a_125417:
    .byte 0x75
    .byte (a_125432 - . - 1) & 0xff
a_125419:
    mov rax, qword ptr [rax + 8]
a_12541d:
    lea rdi, [rip + d_187cc8]
a_125424:
    cmp byte ptr [rax], 0
a_125427:
    .byte 0x75
    .byte (a_125456 - . - 1) & 0xff
a_125429:
    lea rdi, [rip + d_187306]
a_125430:
    .byte 0xeb
    .byte (a_125456 - . - 1) & 0xff
a_125432:
    cmp edx, 2
a_125435:
    .byte 0x75
    .byte (a_12544d - . - 1) & 0xff
a_125437:
    mov rax, qword ptr [rax + 8]
a_12543b:
    lea rdi, [rip + d_18504e]
a_125442:
    mov esi, dword ptr [rax]
a_125444:
    xor eax, eax
a_125446:
    call a_11e5a2
a_12544b:
    .byte 0xeb
    .byte (a_12545d - . - 1) & 0xff
a_12544d:
    cmp edx, 4
a_125450:
    .byte 0x75
    .byte (a_12546f - . - 1) & 0xff
a_125452:
    mov rdi, qword ptr [rax + 8]
a_125456:
    xor eax, eax
a_125458:
    call a_11e5a2
a_12545d:
    mov rdx, rax
a_125460:
    lea rsi, [rip + d_187021]
a_125467:
    mov rdi, r12
a_12546a:
    call a_138534
a_12546f:
    mov rax, qword ptr [rsp + 8]
a_125474:
    mov rax, qword ptr [rax + 0x18]
a_125478:
    test rax, rax
a_12547b:
    .byte 0x74
    .byte (a_125488 - . - 1) & 0xff
a_12547d:
    mov rdx, r14
a_125480:
    mov rsi, r12
a_125483:
    mov rdi, r13
a_125486:
    call rax
a_125488:
    mov rdi, rbp
a_12548b:
    call qword ptr [rip + d_18a3c8]
a_125491:
    mov rax, qword ptr [rip + d_18ab98]
a_125498:
    mov rcx, r14
a_12549b:
    mov rdx, r12
a_12549e:
    mov rsi, r13
a_1254a1:
    mov rdi, qword ptr [rax + 8]
a_1254a5:
    add rsp, 0x18
a_1254a9:
    pop rbp
a_1254aa:
    pop r12
a_1254ac:
    pop r13
a_1254ae:
    pop r14
a_1254b0:
    jmp a_122f14
