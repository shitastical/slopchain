/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_121f44, "ax"
    .globl f_sysinfo_gold_hen_config_ini_patches_121f44
f_sysinfo_gold_hen_config_ini_patches_121f44:
    .globl a_121f44
a_121f44:
    endbr64
a_121f48:
    push r15
a_121f4a:
    push r14
a_121f4c:
    push r13
a_121f4e:
    push r12
a_121f50:
    push rbp
a_121f51:
    push rbx
a_121f52:
    sub rsp, 0x1a8
a_121f59:
    lea r12, [rip + d_18504e]
a_121f60:
    call a_117b89
a_121f65:
    lea rsi, [rip + d_187d1b]
a_121f6c:
    lea r13, [rsp + 0x148]
a_121f74:
    mov rdi, rax
a_121f77:
    mov rbp, rax
a_121f7a:
    call a_117c39
a_121f7f:
    mov word ptr [rsp + 0x148], 0
a_121f89:
    mov rdx, r12
a_121f8c:
    mov word ptr [rsp + 0x14a], 0
a_121f96:
    mov rdi, r13
a_121f99:
    mov word ptr [rsp + 0x14c], 0
a_121fa3:
    mov esi, 2
a_121fa8:
    mov word ptr [rsp + 0x14e], 0
a_121fb2:
    xor eax, eax
a_121fb4:
    mov word ptr [rsp + 0x150], 0
a_121fbe:
    lea rbx, [rsp + 0x198]
a_121fc6:
    mov word ptr [rsp + 0x152], 0
a_121fd0:
    lea r15, [rsp + 0x19c]
a_121fd8:
    mov word ptr [rsp + 0x154], 0
a_121fe2:
    lea r14, [rsp + 0x19e]
a_121fea:
    mov word ptr [rsp + 0x156], 0
a_121ff4:
    mov word ptr [rsp + 0x158], 0
a_121ffe:
    mov word ptr [rsp + 0x15a], 0
a_122008:
    mov word ptr [rsp + 0x15c], 0
a_122012:
    mov word ptr [rsp + 0x15e], 0
a_12201c:
    mov word ptr [rsp + 0x160], 0
a_122026:
    mov word ptr [rsp + 0x162], 0
a_122030:
    mov word ptr [rsp + 0x164], 0
a_12203a:
    mov word ptr [rsp + 0x166], 0
a_122044:
    mov word ptr [rsp + 0x168], 0
a_12204e:
    mov word ptr [rsp + 0x16a], 0
a_122058:
    mov word ptr [rsp + 0x16c], 0
a_122062:
    mov word ptr [rsp + 0x16e], 0
a_12206c:
    mov word ptr [rsp + 0x170], 0
a_122076:
    mov word ptr [rsp + 0x172], 0
a_122080:
    mov word ptr [rsp + 0x174], 0
a_12208a:
    mov word ptr [rsp + 0x176], 0
a_122094:
    mov word ptr [rsp + 0x178], 0
a_12209e:
    mov word ptr [rsp + 0x17a], 0
a_1220a8:
    mov word ptr [rsp + 0x17c], 0
a_1220b2:
    mov word ptr [rsp + 0x17e], 0
a_1220bc:
    mov word ptr [rsp + 0x180], 0
a_1220c6:
    mov word ptr [rsp + 0x182], 0
a_1220d0:
    mov word ptr [rsp + 0x184], 0
a_1220da:
    mov word ptr [rsp + 0x186], 0
a_1220e4:
    mov word ptr [rsp + 0x188], 0
a_1220ee:
    movzx ecx, byte ptr [rip + d_18aa48]
a_1220f5:
    mov word ptr [rsp + 0x18a], 0
a_1220ff:
    mov word ptr [rsp + 0x18c], 0
a_122109:
    mov word ptr [rsp + 0x18e], 0
a_122113:
    mov word ptr [rsp + 0x190], 0
a_12211d:
    mov word ptr [rsp + 0x192], 0
a_122127:
    mov word ptr [rsp + 0x194], 0
a_122131:
    mov word ptr [rsp + 0x196], 0
a_12213b:
    mov word ptr [rsp + 0x198], 0
a_122145:
    mov word ptr [rsp + 0x19a], 0
a_12214f:
    mov word ptr [rsp + 0x19c], 0
a_122159:
    mov word ptr [rsp + 0x19e], 0
a_122163:
    call qword ptr [rip + d_18a668]
a_122169:
    lea r9, [rsp + 0x14a]
a_122171:
    movzx ecx, byte ptr [rip + d_18aa49]
a_122178:
    mov qword ptr [rsp + 0x138], r9
a_122180:
    mov rdi, r9
a_122183:
    mov rdx, r12
a_122186:
    mov esi, 2
a_12218b:
    xor eax, eax
a_12218d:
    call qword ptr [rip + d_18a668]
a_122193:
    lea r10, [rsp + 0x14c]
a_12219b:
    movzx ecx, byte ptr [rip + d_18aa4a]
a_1221a2:
    mov qword ptr [rsp + 0x130], r10
a_1221aa:
    mov rdi, r10
a_1221ad:
    mov rdx, r12
a_1221b0:
    mov esi, 2
a_1221b5:
    xor eax, eax
a_1221b7:
    call qword ptr [rip + d_18a668]
a_1221bd:
    lea rax, [rsp + 0x14e]
a_1221c5:
    mov ecx, dword ptr [rip + d_18aa4c]
a_1221cb:
    mov qword ptr [rsp], rax
a_1221cf:
    mov rdx, r12
a_1221d2:
    mov rdi, rax
a_1221d5:
    mov esi, 2
a_1221da:
    xor eax, eax
a_1221dc:
    call qword ptr [rip + d_18a668]
a_1221e2:
    lea rax, [rsp + 0x150]
a_1221ea:
    movzx ecx, byte ptr [rip + d_18aa50]
a_1221f1:
    mov qword ptr [rsp + 8], rax
a_1221f6:
    mov rdx, r12
a_1221f9:
    mov rdi, rax
a_1221fc:
    mov esi, 2
a_122201:
    xor eax, eax
a_122203:
    call qword ptr [rip + d_18a668]
a_122209:
    lea rax, [rsp + 0x152]
a_122211:
    mov ecx, dword ptr [rip + d_18aa54]
a_122217:
    mov qword ptr [rsp + 0x10], rax
a_12221c:
    mov rdx, r12
a_12221f:
    mov rdi, rax
a_122222:
    mov esi, 2
a_122227:
    xor eax, eax
a_122229:
    call qword ptr [rip + d_18a668]
a_12222f:
    lea rax, [rsp + 0x154]
a_122237:
    movzx ecx, byte ptr [rip + d_18aa58]
a_12223e:
    mov qword ptr [rsp + 0x18], rax
a_122243:
    mov rdx, r12
a_122246:
    mov rdi, rax
a_122249:
    mov esi, 2
a_12224e:
    xor eax, eax
a_122250:
    call qword ptr [rip + d_18a668]
a_122256:
    lea rax, [rsp + 0x156]
a_12225e:
    mov ecx, dword ptr [rip + d_18aa5c]
a_122264:
    mov qword ptr [rsp + 0x20], rax
a_122269:
    mov rdx, r12
a_12226c:
    mov rdi, rax
a_12226f:
    mov esi, 2
a_122274:
    xor eax, eax
a_122276:
    call qword ptr [rip + d_18a668]
a_12227c:
    lea rax, [rsp + 0x158]
a_122284:
    mov ecx, dword ptr [rip + d_18aa60]
a_12228a:
    mov qword ptr [rsp + 0x28], rax
a_12228f:
    mov rdx, r12
a_122292:
    mov rdi, rax
a_122295:
    mov esi, 2
a_12229a:
    xor eax, eax
a_12229c:
    call qword ptr [rip + d_18a668]
a_1222a2:
    lea rax, [rsp + 0x15a]
a_1222aa:
    movzx ecx, byte ptr [rip + d_18aa64]
a_1222b1:
    mov qword ptr [rsp + 0x30], rax
a_1222b6:
    mov rdx, r12
a_1222b9:
    mov rdi, rax
a_1222bc:
    mov esi, 2
a_1222c1:
    xor eax, eax
a_1222c3:
    call qword ptr [rip + d_18a668]
a_1222c9:
    lea rax, [rsp + 0x15c]
a_1222d1:
    movzx ecx, byte ptr [rip + d_18aa65]
a_1222d8:
    mov qword ptr [rsp + 0x38], rax
a_1222dd:
    mov rdx, r12
a_1222e0:
    mov rdi, rax
a_1222e3:
    mov esi, 2
a_1222e8:
    xor eax, eax
a_1222ea:
    call qword ptr [rip + d_18a668]
a_1222f0:
    lea rax, [rsp + 0x15e]
a_1222f8:
    movzx ecx, byte ptr [rip + d_18aa66]
a_1222ff:
    mov qword ptr [rsp + 0x40], rax
a_122304:
    mov rdx, r12
a_122307:
    mov rdi, rax
a_12230a:
    mov esi, 2
a_12230f:
    xor eax, eax
a_122311:
    call qword ptr [rip + d_18a668]
a_122317:
    lea rax, [rsp + 0x160]
a_12231f:
    movzx ecx, byte ptr [rip + d_18aa67]
a_122326:
    mov qword ptr [rsp + 0x48], rax
a_12232b:
    mov rdx, r12
a_12232e:
    mov rdi, rax
a_122331:
    mov esi, 2
a_122336:
    xor eax, eax
a_122338:
    call qword ptr [rip + d_18a668]
a_12233e:
    lea rax, [rsp + 0x162]
a_122346:
    movzx ecx, byte ptr [rip + d_18aa68]
a_12234d:
    mov qword ptr [rsp + 0x50], rax
a_122352:
    mov rdx, r12
a_122355:
    mov rdi, rax
a_122358:
    mov esi, 2
a_12235d:
    xor eax, eax
a_12235f:
    call qword ptr [rip + d_18a668]
a_122365:
    lea rax, [rsp + 0x164]
a_12236d:
    movzx ecx, byte ptr [rip + d_18aa69]
a_122374:
    mov qword ptr [rsp + 0x58], rax
a_122379:
    mov rdx, r12
a_12237c:
    mov rdi, rax
a_12237f:
    mov esi, 2
a_122384:
    xor eax, eax
a_122386:
    call qword ptr [rip + d_18a668]
a_12238c:
    lea rax, [rsp + 0x166]
a_122394:
    movzx ecx, byte ptr [rip + d_18aa6a]
a_12239b:
    mov qword ptr [rsp + 0x60], rax
a_1223a0:
    mov rdx, r12
a_1223a3:
    mov rdi, rax
a_1223a6:
    mov esi, 2
a_1223ab:
    xor eax, eax
a_1223ad:
    call qword ptr [rip + d_18a668]
a_1223b3:
    lea rax, [rsp + 0x168]
a_1223bb:
    movzx ecx, byte ptr [rip + d_18aa6b]
a_1223c2:
    mov qword ptr [rsp + 0x68], rax
a_1223c7:
    mov rdx, r12
a_1223ca:
    mov rdi, rax
a_1223cd:
    mov esi, 2
a_1223d2:
    xor eax, eax
a_1223d4:
    call qword ptr [rip + d_18a668]
a_1223da:
    lea rax, [rsp + 0x16a]
a_1223e2:
    movzx ecx, byte ptr [rip + d_18aa6c]
a_1223e9:
    mov qword ptr [rsp + 0x70], rax
a_1223ee:
    mov rdx, r12
a_1223f1:
    mov rdi, rax
a_1223f4:
    mov esi, 2
a_1223f9:
    xor eax, eax
a_1223fb:
    call qword ptr [rip + d_18a668]
a_122401:
    lea rax, [rsp + 0x16c]
a_122409:
    movzx ecx, byte ptr [rip + d_18aa6d]
a_122410:
    mov qword ptr [rsp + 0x78], rax
a_122415:
    mov rdx, r12
a_122418:
    mov rdi, rax
a_12241b:
    mov esi, 2
a_122420:
    xor eax, eax
a_122422:
    call qword ptr [rip + d_18a668]
a_122428:
    lea rax, [rsp + 0x16e]
a_122430:
    movzx ecx, byte ptr [rip + d_18aa6e]
a_122437:
    mov qword ptr [rsp + 0x80], rax
a_12243f:
    mov rdx, r12
a_122442:
    mov rdi, rax
a_122445:
    mov esi, 2
a_12244a:
    xor eax, eax
a_12244c:
    call qword ptr [rip + d_18a668]
a_122452:
    lea rax, [rsp + 0x170]
a_12245a:
    movzx ecx, byte ptr [rip + d_18aa6f]
a_122461:
    mov qword ptr [rsp + 0x88], rax
a_122469:
    mov rdx, r12
a_12246c:
    mov rdi, rax
a_12246f:
    mov esi, 2
a_122474:
    xor eax, eax
a_122476:
    call qword ptr [rip + d_18a668]
a_12247c:
    lea rax, [rsp + 0x172]
a_122484:
    mov ecx, dword ptr [rip + d_18aa70]
a_12248a:
    mov qword ptr [rsp + 0x90], rax
a_122492:
    mov rdx, r12
a_122495:
    mov rdi, rax
a_122498:
    mov esi, 2
a_12249d:
    xor eax, eax
a_12249f:
    call qword ptr [rip + d_18a668]
a_1224a5:
    lea rax, [rsp + 0x174]
a_1224ad:
    mov ecx, dword ptr [rip + d_18aa74]
a_1224b3:
    mov qword ptr [rsp + 0x98], rax
a_1224bb:
    mov rdx, r12
a_1224be:
    mov rdi, rax
a_1224c1:
    mov esi, 2
a_1224c6:
    xor eax, eax
a_1224c8:
    call qword ptr [rip + d_18a668]
a_1224ce:
    lea rax, [rsp + 0x176]
a_1224d6:
    movzx ecx, byte ptr [rip + d_18aa78]
a_1224dd:
    mov qword ptr [rsp + 0xa0], rax
a_1224e5:
    mov rdx, r12
a_1224e8:
    mov rdi, rax
a_1224eb:
    mov esi, 2
a_1224f0:
    xor eax, eax
a_1224f2:
    call qword ptr [rip + d_18a668]
a_1224f8:
    lea rax, [rsp + 0x178]
a_122500:
    mov ecx, dword ptr [rip + d_18aa7c]
a_122506:
    mov qword ptr [rsp + 0xa8], rax
a_12250e:
    mov rdx, r12
a_122511:
    mov rdi, rax
a_122514:
    mov esi, 2
a_122519:
    xor eax, eax
a_12251b:
    call qword ptr [rip + d_18a668]
a_122521:
    lea rax, [rsp + 0x17a]
a_122529:
    movzx ecx, byte ptr [rip + d_18aa80]
a_122530:
    mov qword ptr [rsp + 0xb0], rax
a_122538:
    mov rdx, r12
a_12253b:
    mov rdi, rax
a_12253e:
    mov esi, 2
a_122543:
    xor eax, eax
a_122545:
    call qword ptr [rip + d_18a668]
a_12254b:
    lea rax, [rsp + 0x17c]
a_122553:
    movzx ecx, byte ptr [rip + d_18aa81]
a_12255a:
    mov qword ptr [rsp + 0xb8], rax
a_122562:
    mov rdx, r12
a_122565:
    mov rdi, rax
a_122568:
    mov esi, 2
a_12256d:
    xor eax, eax
a_12256f:
    call qword ptr [rip + d_18a668]
a_122575:
    lea rax, [rsp + 0x17e]
a_12257d:
    mov ecx, dword ptr [rip + d_18aa84]
a_122583:
    mov qword ptr [rsp + 0xc0], rax
a_12258b:
    mov rdx, r12
a_12258e:
    mov rdi, rax
a_122591:
    mov esi, 2
a_122596:
    xor eax, eax
a_122598:
    call qword ptr [rip + d_18a668]
a_12259e:
    lea rax, [rsp + 0x180]
a_1225a6:
    mov ecx, dword ptr [rip + d_18aa88]
a_1225ac:
    mov qword ptr [rsp + 0xc8], rax
a_1225b4:
    mov rdx, r12
a_1225b7:
    mov rdi, rax
a_1225ba:
    mov esi, 2
a_1225bf:
    xor eax, eax
a_1225c1:
    call qword ptr [rip + d_18a668]
a_1225c7:
    lea rax, [rsp + 0x182]
a_1225cf:
    movzx ecx, byte ptr [rip + d_18aa8c]
a_1225d6:
    mov qword ptr [rsp + 0xd0], rax
a_1225de:
    mov rdx, r12
a_1225e1:
    mov rdi, rax
a_1225e4:
    mov esi, 2
a_1225e9:
    xor eax, eax
a_1225eb:
    call qword ptr [rip + d_18a668]
a_1225f1:
    lea rax, [rsp + 0x184]
a_1225f9:
    mov ecx, dword ptr [rip + d_18aa90]
a_1225ff:
    mov qword ptr [rsp + 0xd8], rax
a_122607:
    mov rdx, r12
a_12260a:
    mov rdi, rax
a_12260d:
    mov esi, 2
a_122612:
    xor eax, eax
a_122614:
    call qword ptr [rip + d_18a668]
a_12261a:
    lea rax, [rsp + 0x186]
a_122622:
    mov ecx, dword ptr [rip + d_18aa94]
a_122628:
    mov qword ptr [rsp + 0xe0], rax
a_122630:
    mov rdx, r12
a_122633:
    mov rdi, rax
a_122636:
    mov esi, 2
a_12263b:
    xor eax, eax
a_12263d:
    call qword ptr [rip + d_18a668]
a_122643:
    lea rax, [rsp + 0x188]
a_12264b:
    mov ecx, dword ptr [rip + d_18aa98]
a_122651:
    mov qword ptr [rsp + 0xe8], rax
a_122659:
    mov rdx, r12
a_12265c:
    mov rdi, rax
a_12265f:
    mov esi, 2
a_122664:
    xor eax, eax
a_122666:
    call qword ptr [rip + d_18a668]
a_12266c:
    lea rax, [rsp + 0x18a]
a_122674:
    mov ecx, dword ptr [rip + d_18aaa0]
a_12267a:
    mov qword ptr [rsp + 0xf0], rax
a_122682:
    mov rdx, r12
a_122685:
    mov rdi, rax
a_122688:
    mov esi, 2
a_12268d:
    xor eax, eax
a_12268f:
    call qword ptr [rip + d_18a668]
a_122695:
    lea rax, [rsp + 0x18c]
a_12269d:
    movzx ecx, byte ptr [rip + d_18aa9c]
a_1226a4:
    mov qword ptr [rsp + 0xf8], rax
a_1226ac:
    mov rdx, r12
a_1226af:
    mov rdi, rax
a_1226b2:
    mov esi, 2
a_1226b7:
    xor eax, eax
a_1226b9:
    call qword ptr [rip + d_18a668]
a_1226bf:
    lea rax, [rsp + 0x18e]
a_1226c7:
    movzx ecx, byte ptr [rip + d_18aa9d]
a_1226ce:
    mov qword ptr [rsp + 0x100], rax
a_1226d6:
    mov rdx, r12
a_1226d9:
    mov rdi, rax
a_1226dc:
    mov esi, 2
a_1226e1:
    xor eax, eax
a_1226e3:
    call qword ptr [rip + d_18a668]
a_1226e9:
    lea rax, [rsp + 0x190]
a_1226f1:
    movzx ecx, byte ptr [rip + d_18aa9e]
a_1226f8:
    mov qword ptr [rsp + 0x108], rax
a_122700:
    mov rdx, r12
a_122703:
    mov rdi, rax
a_122706:
    mov esi, 2
a_12270b:
    xor eax, eax
a_12270d:
    call qword ptr [rip + d_18a668]
a_122713:
    lea rax, [rsp + 0x192]
a_12271b:
    movzx ecx, byte ptr [rip + d_18aaa4]
a_122722:
    mov qword ptr [rsp + 0x110], rax
a_12272a:
    mov rdx, r12
a_12272d:
    mov rdi, rax
a_122730:
    mov esi, 2
a_122735:
    xor eax, eax
a_122737:
    call qword ptr [rip + d_18a668]
a_12273d:
    lea rax, [rsp + 0x194]
a_122745:
    movzx ecx, byte ptr [rip + d_18aaa5]
a_12274c:
    mov qword ptr [rsp + 0x118], rax
a_122754:
    mov rdx, r12
a_122757:
    mov rdi, rax
a_12275a:
    mov esi, 2
a_12275f:
    xor eax, eax
a_122761:
    call qword ptr [rip + d_18a668]
a_122767:
    lea r11, [rsp + 0x196]
a_12276f:
    movzx ecx, byte ptr [rip + d_18aaa6]
a_122776:
    mov qword ptr [rsp + 0x128], r11
a_12277e:
    mov rdi, r11
a_122781:
    mov rdx, r12
a_122784:
    mov esi, 2
a_122789:
    xor eax, eax
a_12278b:
    call qword ptr [rip + d_18a668]
a_122791:
    movzx ecx, byte ptr [rip + d_18aaa7]
a_122798:
    mov rdx, r12
a_12279b:
    mov rdi, rbx
a_12279e:
    mov esi, 2
a_1227a3:
    xor eax, eax
a_1227a5:
    call qword ptr [rip + d_18a668]
a_1227ab:
    lea r8, [rsp + 0x19a]
a_1227b3:
    movzx ecx, byte ptr [rip + d_18aaa8]
a_1227ba:
    mov qword ptr [rsp + 0x120], r8
a_1227c2:
    mov rdi, r8
a_1227c5:
    mov rdx, r12
a_1227c8:
    mov esi, 2
a_1227cd:
    xor eax, eax
a_1227cf:
    call qword ptr [rip + d_18a668]
a_1227d5:
    movzx ecx, byte ptr [rip + d_18aaa9]
a_1227dc:
    mov rdx, r12
a_1227df:
    mov rdi, r15
a_1227e2:
    mov esi, 2
a_1227e7:
    xor eax, eax
a_1227e9:
    call qword ptr [rip + d_18a668]
a_1227ef:
    mov ecx, dword ptr [rip + d_18aaac]
a_1227f5:
    mov rdx, r12
a_1227f8:
    mov rdi, r14
a_1227fb:
    mov esi, 2
a_122800:
    xor eax, eax
a_122802:
    call qword ptr [rip + d_18a668]
a_122808:
    mov rcx, r13
a_12280b:
    lea r13, [rip + d_187da5]
a_122812:
    mov rdx, r13
a_122815:
    mov rdi, rbp
a_122818:
    lea rsi, [rip + d_187d39]
a_12281f:
    lea r12, [rip + d_1851e9]
a_122826:
    call a_118046
a_12282b:
    mov rcx, qword ptr [rsp + 0x138]
a_122833:
    mov rdx, r13
a_122836:
    mov rdi, rbp
a_122839:
    lea rsi, [rip + d_187d43]
a_122840:
    call a_118046
a_122845:
    mov rcx, qword ptr [rsp + 0x130]
a_12284d:
    mov rdi, rbp
a_122850:
    lea rdx, [rip + d_187d4d]
a_122857:
    lea rsi, [rip + d_187d59]
a_12285e:
    call a_118046
a_122863:
    mov rcx, qword ptr [rsp]
a_122867:
    mov rsi, r12
a_12286a:
    mov rdi, rbp
a_12286d:
    lea rdx, [rip + d_187d64]
a_122874:
    call a_118046
a_122879:
    mov rcx, qword ptr [rsp + 8]
a_12287e:
    mov rsi, r12
a_122881:
    mov rdi, rbp
a_122884:
    lea rdx, [rip + d_187d71]
a_12288b:
    call a_118046
a_122890:
    mov rcx, qword ptr [rsp + 0x10]
a_122895:
    mov rsi, r12
a_122898:
    mov rdi, rbp
a_12289b:
    lea rdx, [rip + d_187d7e]
a_1228a2:
    call a_118046
a_1228a7:
    mov rcx, qword ptr [rsp + 0x18]
a_1228ac:
    mov rsi, r12
a_1228af:
    mov rdi, rbp
a_1228b2:
    lea rdx, [rip + d_187d89]
a_1228b9:
    call a_118046
a_1228be:
    mov rcx, qword ptr [rsp + 0x20]
a_1228c3:
    lea r10, [rip + d_187f37]
a_1228ca:
    mov rdx, r10
a_1228cd:
    mov rsi, r12
a_1228d0:
    mov rdi, rbp
a_1228d3:
    call a_118046
a_1228d8:
    mov rcx, qword ptr [rsp + 0x28]
a_1228dd:
    lea r9, [rip + d_187f52]
a_1228e4:
    mov rdx, r9
a_1228e7:
    mov rsi, r12
a_1228ea:
    mov rdi, rbp
a_1228ed:
    call a_118046
a_1228f2:
    mov rcx, qword ptr [rsp + 0x30]
a_1228f7:
    mov rsi, r12
a_1228fa:
    mov rdi, rbp
a_1228fd:
    lea rdx, [rip + d_187fcb]
a_122904:
    lea r12, [rip + d_187dad]
a_12290b:
    call a_118046
a_122910:
    mov rcx, qword ptr [rsp + 0x38]
a_122915:
    mov rsi, r12
a_122918:
    mov rdi, rbp
a_12291b:
    lea rdx, [rip + d_187da1]
a_122922:
    call a_118046
a_122927:
    mov rcx, qword ptr [rsp + 0x40]
a_12292c:
    mov rsi, r12
a_12292f:
    mov rdi, rbp
a_122932:
    lea rdx, [rip + d_187db9]
a_122939:
    call a_118046
a_12293e:
    mov rcx, qword ptr [rsp + 0x48]
a_122943:
    mov rsi, r12
a_122946:
    mov rdi, rbp
a_122949:
    lea rdx, [rip + d_187dc5]
a_122950:
    call a_118046
a_122955:
    mov rcx, qword ptr [rsp + 0x50]
a_12295a:
    mov rsi, r12
a_12295d:
    mov rdi, rbp
a_122960:
    lea rdx, [rip + d_187dd6]
a_122967:
    call a_118046
a_12296c:
    mov rcx, qword ptr [rsp + 0x58]
a_122971:
    mov rsi, r12
a_122974:
    mov rdi, rbp
a_122977:
    lea rdx, [rip + d_187df1]
a_12297e:
    call a_118046
a_122983:
    mov rcx, qword ptr [rsp + 0x60]
a_122988:
    mov rsi, r12
a_12298b:
    mov rdi, rbp
a_12298e:
    lea rdx, [rip + d_187e0d]
a_122995:
    call a_118046
a_12299a:
    mov rcx, qword ptr [rsp + 0x68]
a_12299f:
    mov rsi, r12
a_1229a2:
    mov rdi, rbp
a_1229a5:
    lea rdx, [rip + d_187e28]
a_1229ac:
    call a_118046
a_1229b1:
    mov rcx, qword ptr [rsp + 0x70]
a_1229b6:
    mov rsi, r12
a_1229b9:
    mov rdi, rbp
a_1229bc:
    lea rdx, [rip + d_187e47]
a_1229c3:
    call a_118046
a_1229c8:
    mov rcx, qword ptr [rsp + 0x78]
a_1229cd:
    mov rsi, r12
a_1229d0:
    mov rdi, rbp
a_1229d3:
    lea rdx, [rip + d_187e61]
a_1229da:
    call a_118046
a_1229df:
    mov rcx, qword ptr [rsp + 0x80]
a_1229e7:
    mov rsi, r12
a_1229ea:
    mov rdi, rbp
a_1229ed:
    lea rdx, [rip + d_187e7b]
a_1229f4:
    call a_118046
a_1229f9:
    mov rcx, qword ptr [rsp + 0x88]
a_122a01:
    mov rsi, r12
a_122a04:
    mov rdi, rbp
a_122a07:
    lea rdx, [rip + d_187e99]
a_122a0e:
    call a_118046
a_122a13:
    mov rcx, qword ptr [rsp + 0x90]
a_122a1b:
    mov rsi, r12
a_122a1e:
    mov rdi, rbp
a_122a21:
    lea rdx, [rip + d_187eb5]
a_122a28:
    call a_118046
a_122a2d:
    mov rcx, qword ptr [rsp + 0x98]
a_122a35:
    mov rsi, r12
a_122a38:
    mov rdi, rbp
a_122a3b:
    lea rdx, [rip + d_187ec5]
a_122a42:
    call a_118046
a_122a47:
    mov rcx, qword ptr [rsp + 0xa0]
a_122a4f:
    mov rsi, r12
a_122a52:
    mov rdi, rbp
a_122a55:
    lea rdx, [rip + d_187ed3]
a_122a5c:
    call a_118046
a_122a61:
    mov rcx, qword ptr [rsp + 0xa8]
a_122a69:
    mov rsi, r12
a_122a6c:
    mov rdi, rbp
a_122a6f:
    lea rdx, [rip + d_187ee5]
a_122a76:
    lea r12, [rip + d_187f0c]
a_122a7d:
    call a_118046
a_122a82:
    mov rcx, qword ptr [rsp + 0xb0]
a_122a8a:
    mov rsi, r12
a_122a8d:
    mov rdi, rbp
a_122a90:
    lea rdx, [rip + d_187ef7]
a_122a97:
    call a_118046
a_122a9c:
    mov rcx, qword ptr [rsp + 0xb8]
a_122aa4:
    mov rsi, r12
a_122aa7:
    mov rdi, rbp
a_122aaa:
    lea rdx, [rip + d_187f19]
a_122ab1:
    call a_118046
a_122ab6:
    mov rcx, qword ptr [rsp + 0xc0]
a_122abe:
    mov rsi, r12
a_122ac1:
    mov rdi, rbp
a_122ac4:
    lea rdx, [rip + d_187f2c]
a_122acb:
    call a_118046
a_122ad0:
    mov rcx, qword ptr [rsp + 0xc8]
a_122ad8:
    mov rsi, r12
a_122adb:
    mov rdi, rbp
a_122ade:
    lea rdx, [rip + d_187f47]
a_122ae5:
    call a_118046
a_122aea:
    mov rcx, qword ptr [rsp + 0xd0]
a_122af2:
    mov rsi, r12
a_122af5:
    mov rdi, rbp
a_122af8:
    lea rdx, [rip + d_187f65]
a_122aff:
    call a_118046
a_122b04:
    mov rcx, qword ptr [rsp + 0xd8]
a_122b0c:
    lea r10, [rip + d_187f37]
a_122b13:
    mov rdx, r10
a_122b16:
    mov rsi, r12
a_122b19:
    mov rdi, rbp
a_122b1c:
    call a_118046
a_122b21:
    mov rcx, qword ptr [rsp + 0xe0]
a_122b29:
    lea r9, [rip + d_187f52]
a_122b30:
    mov rdx, r9
a_122b33:
    mov rsi, r12
a_122b36:
    mov rdi, rbp
a_122b39:
    lea r12, [rip + d_187fb7]
a_122b40:
    call a_118046
a_122b45:
    mov rcx, qword ptr [rsp + 0xe8]
a_122b4d:
    mov rdx, r13
a_122b50:
    mov rsi, r12
a_122b53:
    mov rdi, rbp
a_122b56:
    call a_118046
a_122b5b:
    mov rcx, qword ptr [rsp + 0xf0]
a_122b63:
    mov rsi, r12
a_122b66:
    mov rdi, rbp
a_122b69:
    lea rdx, [rip + d_187fdd]
a_122b70:
    call a_118046
a_122b75:
    mov rcx, qword ptr [rsp + 0xf8]
a_122b7d:
    mov rsi, r12
a_122b80:
    mov rdi, rbp
a_122b83:
    lea rdx, [rip + d_187f75]
a_122b8a:
    call a_118046
a_122b8f:
    mov rcx, qword ptr [rsp + 0x100]
a_122b97:
    mov rsi, r12
a_122b9a:
    mov rdi, rbp
a_122b9d:
    lea rdx, [rip + d_187f8c]
a_122ba4:
    call a_118046
a_122ba9:
    mov rcx, qword ptr [rsp + 0x108]
a_122bb1:
    mov rsi, r12
a_122bb4:
    mov rdi, rbp
a_122bb7:
    lea rdx, [rip + d_187f99]
a_122bbe:
    call a_118046
a_122bc3:
    mov rcx, qword ptr [rsp + 0x110]
a_122bcb:
    mov rsi, r12
a_122bce:
    mov rdi, rbp
a_122bd1:
    lea rdx, [rip + d_187fa6]
a_122bd8:
    lea r12, [rip + d_187ff9]
a_122bdf:
    call a_118046
a_122be4:
    mov rcx, qword ptr [rsp + 0x118]
a_122bec:
    mov rdx, r13
a_122bef:
    mov rdi, rbp
a_122bf2:
    lea rsi, [rip + d_187fb3]
a_122bf9:
    call a_118046
a_122bfe:
    mov rcx, qword ptr [rsp + 0x128]
a_122c06:
    mov rdi, rbp
a_122c09:
    lea rdx, [rip + d_187f1e]
a_122c10:
    lea rsi, [rip + d_187fc5]
a_122c17:
    call a_118046
a_122c1c:
    mov rcx, rbx
a_122c1f:
    mov rsi, r12
a_122c22:
    mov rdi, rbp
a_122c25:
    lea rdx, [rip + d_187fe8]
a_122c2c:
    call a_118046
a_122c31:
    mov rcx, qword ptr [rsp + 0x120]
a_122c39:
    mov rsi, r12
a_122c3c:
    mov rdi, rbp
a_122c3f:
    lea r12, [rip + d_188025]
a_122c46:
    lea rdx, [rip + d_187fff]
a_122c4d:
    call a_118046
a_122c52:
    mov rcx, r15
a_122c55:
    mov rsi, r12
a_122c58:
    mov rdi, rbp
a_122c5b:
    lea rdx, [rip + d_188011]
a_122c62:
    call a_118046
a_122c67:
    mov rcx, r14
a_122c6a:
    lea rdx, [rip + d_18802f]
a_122c71:
    mov rsi, r12
a_122c74:
    mov rdi, rbp
a_122c77:
    call a_118046
a_122c7c:
    mov rdi, rbp
a_122c7f:
    lea rsi, [rip + d_187d1b]
a_122c86:
    call a_117f4c
a_122c8b:
    mov rdi, rbp
a_122c8e:
    call a_117bb9
a_122c93:
    add rsp, 0x1a8
a_122c9a:
    mov al, 1
a_122c9c:
    pop rbx
a_122c9d:
    pop rbp
a_122c9e:
    pop r12
a_122ca0:
    pop r13
a_122ca2:
    pop r14
a_122ca4:
    pop r15
a_122ca6:
    ret
