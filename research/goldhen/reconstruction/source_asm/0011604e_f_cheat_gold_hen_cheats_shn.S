/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11604e, "ax"
    .globl f_cheat_gold_hen_cheats_shn
f_cheat_gold_hen_cheats_shn:
    .globl a_11604e
a_11604e:
    endbr64
a_116052:
    push r15
a_116054:
    push r14
a_116056:
    push r13
a_116058:
    push r12
a_11605a:
    push rbp
a_11605b:
    push rbx
a_11605c:
    sub rsp, 0x238
a_116063:
    movzx ecx, byte ptr [rip + d_18a2a0]
a_11606a:
    lea rbp, [rip + d_189d48]
a_116071:
    lea r12, [rsp + 0x130]
a_116079:
    mov rsi, rdi
a_11607c:
    imul rax, rcx, 0xa0
a_116083:
    mov dword ptr [rsp + 0x40], ecx
a_116087:
    lea r13, [rbp + rax + 0x5c]
a_11608c:
    mov rdi, r13
a_11608f:
    call qword ptr [rip + d_18a620]
a_116095:
    mov rcx, r13
a_116098:
    lea rdx, [rip + d_184f2a]
a_11609f:
    lea rsi, [rip + d_185051]
a_1160a6:
    mov rdi, r12
a_1160a9:
    xor eax, eax
a_1160ab:
    call qword ptr [rip + d_18a670]
a_1160b1:
    xor ecx, ecx
a_1160b3:
    lea rdx, [rsp + 0x78]
a_1160b8:
    lea rsi, [rsp + 0x70]
a_1160bd:
    mov rdi, r12
a_1160c0:
    call a_127b39
a_1160c5:
    test eax, eax
a_1160c7:
    .byte 0x74
    .byte (a_1160d0 - . - 1) & 0xff
a_1160c9:
    xor eax, eax
a_1160cb:
    .byte 0xe9
    .long a_1165d1 - . - 4
a_1160d0:
    mov rdi, qword ptr [rsp + 0x70]
a_1160d5:
    lea rdx, [rip + d_185092]
a_1160dc:
    lea rsi, [rip + d_185094]
a_1160e3:
    lea r12, [rip + d_1850a6]
a_1160ea:
    call a_127ef8
a_1160ef:
    mov rdi, qword ptr [rsp + 0x70]
a_1160f4:
    lea rdx, [rip + d_18510e]
a_1160fb:
    lea rsi, [rip + d_185099]
a_116102:
    call a_127ef8
a_116107:
    mov rdi, qword ptr [rsp + 0x70]
a_11610c:
    mov rdx, r12
a_11610f:
    lea rsi, [rip + d_18509e]
a_116116:
    call a_127ef8
a_11611b:
    mov rdi, qword ptr [rsp + 0x70]
a_116120:
    lea rdx, [rip + d_1850a5]
a_116127:
    lea rsi, [rip + d_1850a8]
a_11612e:
    call a_127ef8
a_116133:
    mov rdi, qword ptr [rsp + 0x70]
a_116138:
    mov rdx, r12
a_11613b:
    lea rsi, [rip + d_1850a9]
a_116142:
    call a_127ef8
a_116147:
    mov rdi, qword ptr [rsp + 0x70]
a_11614c:
    lea rdx, [rip + d_1850ad]
a_116153:
    lea rsi, [rip + d_1850ac]
a_11615a:
    call a_127ef8
a_11615f:
    mov rdi, qword ptr [rsp + 0x70]
a_116164:
    call qword ptr [rip + d_18a628]
a_11616a:
    mov rdi, qword ptr [rsp + 0x70]
a_11616f:
    mov rsi, rax
a_116172:
    call a_12a19c
a_116177:
    test rax, rax
a_11617a:
    mov r15, rax
a_11617d:
    .byte 0x0f, 0x84
    .long a_1160c9 - . - 4
a_116183:
    mov rdi, rax
a_116186:
    call a_129a47
a_11618b:
    lea rsi, [rip + d_1850af]
a_116192:
    mov rdi, rax
a_116195:
    mov r13, rax
a_116198:
    call a_12a323
a_11619d:
    lea rsi, [rip + d_1850b5]
a_1161a4:
    mov rdi, r13
a_1161a7:
    mov r12, rax
a_1161aa:
    call a_12a323
a_1161af:
    test rax, rax
a_1161b2:
    .byte 0x0f, 0x84
    .long a_1160c9 - . - 4
a_1161b8:
    mov edi, 0x10
a_1161bd:
    call a_11c085
a_1161c2:
    test r12, r12
a_1161c5:
    mov qword ptr [rax], 0
a_1161cc:
    mov rbx, rax
a_1161cf:
    mov qword ptr [rax + 8], 0
a_1161d7:
    .byte 0x0f, 0x84
    .long a_1160c9 - . - 4
a_1161dd:
    mov rsi, r12
a_1161e0:
    mov rdi, rax
a_1161e3:
    call a_137eda
a_1161e8:
    movsxd rax, dword ptr [rsp + 0x40]
a_1161ed:
    mov edi, 0x10
a_1161f2:
    mov qword ptr [rsp + 0x38], rax
a_1161f7:
    imul rax, rax, 0xa0
a_1161fe:
    add rbp, rax
a_116201:
    mov qword ptr [rbp + 0xe8], rbx
a_116208:
    call a_11c085
a_11620d:
    mov dword ptr [rbp + 0xf0], 0
a_116217:
    mov rdi, r13
a_11621a:
    mov qword ptr [rax], 0
a_116221:
    mov r12, rax
a_116224:
    mov qword ptr [rax + 8], 0
a_11622c:
    call a_129a61
a_116231:
    mov qword ptr [rsp + 0x10], 0
a_11623a:
    mov dword ptr [rsp + 0x44], eax
a_11623e:
    mov ebx, dword ptr [rsp + 0x10]
a_116242:
    cmp dword ptr [rsp + 0x44], ebx
a_116246:
    .byte 0x0f, 0x8e
    .long a_116596 - . - 4
a_11624c:
    mov rsi, qword ptr [rsp + 0x10]
a_116251:
    mov rdi, r13
a_116254:
    call a_129a78
a_116259:
    mov rdi, rax
a_11625c:
    mov rbx, rax
a_11625f:
    call a_129a50
a_116264:
    lea rsi, [rip + d_1851e9]
a_11626b:
    mov rdx, qword ptr [rax + 8]
a_11626f:
    mov rbp, rax
a_116272:
    mov rdi, qword ptr [rax]
a_116275:
    call qword ptr [rip + d_18a630]
a_11627b:
    test eax, eax
a_11627d:
    .byte 0x75
    .byte (a_1162ae - . - 1) & 0xff
a_11627f:
    lea rsi, [rip + d_188dc3]
a_116286:
    mov rdi, rbx
a_116289:
    call a_12a323
a_11628e:
    lea rsi, [rip + d_1850bd]
a_116295:
    mov rdi, rbx
a_116298:
    mov qword ptr [rsp + 0x18], rax
a_11629d:
    call a_12a323
a_1162a2:
    mov byte ptr [rsp + 0x6e], 0
a_1162a7:
    mov qword ptr [rsp + 0x20], rax
a_1162ac:
    .byte 0xeb
    .byte (a_1162f8 - . - 1) & 0xff
a_1162ae:
    mov rdx, qword ptr [rbp + 8]
a_1162b2:
    lea rsi, [rip + d_1850c9]
a_1162b9:
    mov rdi, qword ptr [rbp]
a_1162bd:
    call qword ptr [rip + d_18a630]
a_1162c3:
    test eax, eax
a_1162c5:
    .byte 0x0f, 0x85
    .long a_11658c - . - 4
a_1162cb:
    lea rsi, [rip + d_188dc3]
a_1162d2:
    mov rdi, rbx
a_1162d5:
    call a_12a323
a_1162da:
    lea rsi, [rip + d_1850bd]
a_1162e1:
    mov rdi, rbx
a_1162e4:
    mov qword ptr [rsp + 0x18], rax
a_1162e9:
    call a_12a323
a_1162ee:
    mov byte ptr [rsp + 0x6e], 1
a_1162f3:
    mov qword ptr [rsp + 0x20], rax
a_1162f8:
    mov edi, 0x10
a_1162fd:
    call a_11c085
a_116302:
    mov rdi, rbx
a_116305:
    mov qword ptr [rax], 0
a_11630c:
    mov r14, rax
a_11630f:
    mov qword ptr [rax + 8], 0
a_116317:
    call a_129a61
a_11631c:
    mov qword ptr [rsp + 8], 0
a_116325:
    mov dword ptr [rsp + 0x68], eax
a_116329:
    mov ecx, dword ptr [rsp + 8]
a_11632d:
    cmp dword ptr [rsp + 0x68], ecx
a_116331:
    .byte 0x0f, 0x8e
    .long a_1164e2 - . - 4
a_116337:
    mov rsi, qword ptr [rsp + 8]
a_11633c:
    mov rdi, rbx
a_11633f:
    call a_129a78
a_116344:
    lea rsi, [rip + d_1850d1]
a_11634b:
    mov rdi, rax
a_11634e:
    mov rbp, rax
a_116351:
    call a_12a48c
a_116356:
    xor ecx, ecx
a_116358:
    test rax, rax
a_11635b:
    mov rdi, rax
a_11635e:
    .byte 0x74
    .byte (a_116368 - . - 1) & 0xff
a_116360:
    call qword ptr [rip + d_18a690]
a_116366:
    mov cl, 1
a_116368:
    mov rdi, rbp
a_11636b:
    lea rsi, [rip + d_1850da]
a_116372:
    mov byte ptr [rsp + 0x6f], cl
a_116376:
    call a_12a48c
a_11637b:
    mov rdi, rbp
a_11637e:
    lea rsi, [rip + d_1850e1]
a_116385:
    mov qword ptr [rsp + 0x28], rax
a_11638a:
    call a_12a48c
a_11638f:
    mov rdi, rbp
a_116392:
    lea rsi, [rip + d_1850e9]
a_116399:
    mov qword ptr [rsp + 0x30], rax
a_11639e:
    call a_12a48c
a_1163a3:
    mov esi, 0x2d
a_1163a8:
    mov rdi, rax
a_1163ab:
    mov qword ptr [rsp + 0x48], rax
a_1163b0:
    call a_127da2
a_1163b5:
    mov rdi, rbp
a_1163b8:
    lea rsi, [rip + d_1850f1]
a_1163bf:
    call a_12a48c
a_1163c4:
    mov esi, 0x2d
a_1163c9:
    mov rdi, rax
a_1163cc:
    mov rbp, rax
a_1163cf:
    call a_127da2
a_1163d4:
    mov rdi, qword ptr [rsp + 0x28]
a_1163d9:
    mov edx, 0x10
a_1163de:
    xor esi, esi
a_1163e0:
    call qword ptr [rip + d_18a5a8]
a_1163e6:
    lea rsi, [rsp + 0x80]
a_1163ee:
    mov rdi, rbp
a_1163f1:
    mov qword ptr [rsp + 0x60], rax
a_1163f6:
    call a_127894
a_1163fb:
    mov r8, qword ptr [rsp + 0x48]
a_116400:
    lea rsi, [rsp + 0xe0]
a_116408:
    mov qword ptr [rsp + 0x58], rax
a_11640d:
    mov rdi, r8
a_116410:
    mov qword ptr [rsp + 0x50], r8
a_116415:
    call a_127894
a_11641a:
    mov rdi, qword ptr [rsp + 0x30]
a_11641f:
    mov qword ptr [rsp + 0x48], rax
a_116424:
    call qword ptr [rip + d_18a5d8]
a_11642a:
    mov r10, qword ptr [rsp + 0x60]
a_11642f:
    sub rsp, 0x40
a_116433:
    mov dword ptr [rsp + 0xe8], eax
a_11643a:
    mov rax, qword ptr [rsp + 0xc0]
a_116442:
    mov r9, qword ptr [rsp + 0x98]
a_11644a:
    mov rdx, qword ptr [rsp + 0x88]
a_116452:
    mov cl, byte ptr [rsp + 0xaf]
a_116459:
    mov qword ptr [rsp + 0xf0], r10
a_116461:
    mov qword ptr [rsp + 0x108], rax
a_116469:
    mov rax, qword ptr [rsp + 0x120]
a_116471:
    mov qword ptr [rsp + 0x100], r9
a_116479:
    mov qword ptr [rsp + 0x110], rdx
a_116481:
    mov byte ptr [rsp + 0xf8], cl
a_116488:
    mov ecx, 0xe
a_11648d:
    mov qword ptr [rsp + 0x118], rax
a_116495:
    lea rsi, [rsp + 0xe8]
a_11649d:
    mov rdi, rsp
a_1164a0:
    .byte 0xf3, 0xa5
a_1164a2:
    mov rdi, r14
a_1164a5:
    call a_137f5a
a_1164aa:
    mov rdi, qword ptr [rsp + 0x68]
a_1164af:
    add rsp, 0x40
a_1164b3:
    call qword ptr [rip + d_18a690]
a_1164b9:
    mov rdi, qword ptr [rsp + 0x30]
a_1164be:
    call qword ptr [rip + d_18a690]
a_1164c4:
    mov rdi, qword ptr [rsp + 0x50]
a_1164c9:
    call qword ptr [rip + d_18a690]
a_1164cf:
    mov rdi, rbp
a_1164d2:
    call qword ptr [rip + d_18a690]
a_1164d8:
    inc qword ptr [rsp + 8]
a_1164dd:
    .byte 0xe9
    .long a_116329 - . - 4
a_1164e2:
    imul rdx, qword ptr [rsp + 0x38], 0xa0
a_1164eb:
    lea rax, [rip + d_189d48]
a_1164f2:
    lea rbp, [rsp + 0xe0]
a_1164fa:
    lea rsi, [rip + d_185048]
a_116501:
    mov rdi, rbp
a_116504:
    add rax, rdx
a_116507:
    mov edx, dword ptr [rax + 0xf0]
a_11650d:
    lea ecx, [rdx + 1]
a_116510:
    mov dword ptr [rax + 0xf0], ecx
a_116516:
    xor eax, eax
a_116518:
    call qword ptr [rip + d_18a670]
a_11651e:
    mov rdi, rbp
a_116521:
    call qword ptr [rip + d_18a5e8]
a_116527:
    mov dword ptr [rsp + 0x9c], 0
a_116532:
    sub rsp, 0x30
a_116536:
    mov qword ptr [rsp + 0xb0], rax
a_11653e:
    mov rax, qword ptr [rsp + 0x48]
a_116543:
    mov qword ptr [rsp + 0xd0], r14
a_11654b:
    mov ecx, 0xa
a_116550:
    mov qword ptr [rsp + 0xb8], rax
a_116558:
    mov rax, qword ptr [rsp + 0x50]
a_11655d:
    mov qword ptr [rsp + 0xc0], rax
a_116565:
    mov al, byte ptr [rsp + 0x9e]
a_11656c:
    mov byte ptr [rsp + 0xc8], al
a_116573:
    lea rsi, [rsp + 0xb0]
a_11657b:
    mov rdi, rsp
a_11657e:
    .byte 0xf3, 0xa5
a_116580:
    mov rdi, r12
a_116583:
    call a_137ff8
a_116588:
    add rsp, 0x30
a_11658c:
    inc qword ptr [rsp + 0x10]
a_116591:
    .byte 0xe9
    .long a_11623e - . - 4
a_116596:
    xor esi, esi
a_116598:
    mov rdi, r15
a_11659b:
    call a_129a18
a_1165a0:
    mov rdi, qword ptr [rsp + 0x70]
a_1165a5:
    call qword ptr [rip + d_18a690]
a_1165ab:
    movsxd rax, dword ptr [rsp + 0x40]
a_1165b0:
    lea rdx, [rip + d_189d48]
a_1165b7:
    imul rax, rax, 0xa0
a_1165be:
    add rax, rdx
a_1165c1:
    mov dword ptr [rax + 0x58], 1
a_1165c8:
    mov qword ptr [rax + 0xe0], r12
a_1165cf:
    mov al, 1
a_1165d1:
    add rsp, 0x238
a_1165d8:
    pop rbx
a_1165d9:
    pop rbp
a_1165da:
    pop r12
a_1165dc:
    pop r13
a_1165de:
    pop r14
a_1165e0:
    pop r15
a_1165e2:
    ret
