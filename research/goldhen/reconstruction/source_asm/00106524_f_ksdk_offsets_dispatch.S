/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_106524, "ax"
    .globl f_ksdk_offsets_dispatch
f_ksdk_offsets_dispatch:
    .globl a_106524
a_106524:
    endbr64
a_106528:
    mov eax, esi
a_10652a:
    push r12
a_10652c:
    and eax, 0xfffffffd
a_10652f:
    mov r12, rdi
a_106532:
    cmp ax, 0x1f9
a_106536:
    .byte 0x75
    .byte (a_106544 - . - 1) & 0xff
a_106538:
    xor eax, eax
a_10653a:
    call a_10c6ad
a_10653f:
    .byte 0xe9
    .long a_1067b1 - . - 4
a_106544:
    cmp si, 0x29f
a_106549:
    .byte 0x75
    .byte (a_106557 - . - 1) & 0xff
a_10654b:
    xor eax, eax
a_10654d:
    call a_10ccad
a_106552:
    .byte 0xe9
    .long a_1067b1 - . - 4
a_106557:
    cmp si, 0x2a0
a_10655c:
    .byte 0x75
    .byte (a_10656a - . - 1) & 0xff
a_10655e:
    xor eax, eax
a_106560:
    call a_10d2cd
a_106565:
    .byte 0xe9
    .long a_1067b1 - . - 4
a_10656a:
    lea edx, [rsi - 0x2bc]
a_106570:
    cmp dx, 2
a_106574:
    .byte 0x77
    .byte (a_106582 - . - 1) & 0xff
a_106576:
    xor eax, eax
a_106578:
    call a_10d8ed
a_10657d:
    .byte 0xe9
    .long a_1067b1 - . - 4
a_106582:
    cmp si, 0x2ee
a_106587:
    .byte 0x75
    .byte (a_106595 - . - 1) & 0xff
a_106589:
    xor eax, eax
a_10658b:
    call a_10df14
a_106590:
    .byte 0xe9
    .long a_1067b1 - . - 4
a_106595:
    cmp si, 0x2ef
a_10659a:
    .byte 0x75
    .byte (a_1065a8 - . - 1) & 0xff
a_10659c:
    xor eax, eax
a_10659e:
    call a_10e558
a_1065a3:
    .byte 0xe9
    .long a_1067b1 - . - 4
a_1065a8:
    cmp si, 0x2f3
a_1065ad:
    .byte 0x75
    .byte (a_1065bb - . - 1) & 0xff
a_1065af:
    xor eax, eax
a_1065b1:
    call a_10eb9c
a_1065b6:
    .byte 0xe9
    .long a_1067b1 - . - 4
a_1065bb:
    cmp si, 0x320
a_1065c0:
    .byte 0x75
    .byte (a_1065ce - . - 1) & 0xff
a_1065c2:
    xor eax, eax
a_1065c4:
    call a_10f1c3
a_1065c9:
    .byte 0xe9
    .long a_1067b1 - . - 4
a_1065ce:
    cmp si, 0x321
a_1065d3:
    .byte 0x75
    .byte (a_1065e1 - . - 1) & 0xff
a_1065d5:
    xor eax, eax
a_1065d7:
    call a_10f7e4
a_1065dc:
    .byte 0xe9
    .long a_1067b1 - . - 4
a_1065e1:
    cmp si, 0x323
a_1065e6:
    .byte 0x75
    .byte (a_1065f4 - . - 1) & 0xff
a_1065e8:
    xor eax, eax
a_1065ea:
    call a_10fe22
a_1065ef:
    .byte 0xe9
    .long a_1067b1 - . - 4
a_1065f4:
    cmp si, 0x352
a_1065f9:
    .byte 0x75
    .byte (a_106607 - . - 1) & 0xff
a_1065fb:
    xor eax, eax
a_1065fd:
    call a_110460
a_106602:
    .byte 0xe9
    .long a_1067b1 - . - 4
a_106607:
    cmp si, 0x354
a_10660c:
    .byte 0x75
    .byte (a_10661a - . - 1) & 0xff
a_10660e:
    xor eax, eax
a_106610:
    call a_110a9e
a_106615:
    .byte 0xe9
    .long a_1067b1 - . - 4
a_10661a:
    cmp si, 0x384
a_10661f:
    .byte 0x75
    .byte (a_10662d - . - 1) & 0xff
a_106621:
    xor eax, eax
a_106623:
    call a_1110dc
a_106628:
    .byte 0xe9
    .long a_1067b1 - . - 4
a_10662d:
    cmp si, 0x387
a_106632:
    .byte 0x75
    .byte (a_106640 - . - 1) & 0xff
a_106634:
    xor eax, eax
a_106636:
    call a_1116fd
a_10663b:
    .byte 0xe9
    .long a_1067b1 - . - 4
a_106640:
    cmp si, 0x388
a_106645:
    .byte 0x75
    .byte (a_106653 - . - 1) & 0xff
a_106647:
    xor eax, eax
a_106649:
    call a_111d3b
a_10664e:
    .byte 0xe9
    .long a_1067b1 - . - 4
a_106653:
    cmp si, 0x3b6
a_106658:
    .byte 0x75
    .byte (a_106666 - . - 1) & 0xff
a_10665a:
    xor eax, eax
a_10665c:
    call a_112379
a_106661:
    .byte 0xe9
    .long a_1067b1 - . - 4
a_106666:
    cmp si, 0x3b7
a_10666b:
    .byte 0x75
    .byte (a_106679 - . - 1) & 0xff
a_10666d:
    xor eax, eax
a_10666f:
    call a_1129b1
a_106674:
    .byte 0xe9
    .long a_1067b1 - . - 4
a_106679:
    cmp si, 0x3c0
a_10667e:
    .byte 0x75
    .byte (a_10668c - . - 1) & 0xff
a_106680:
    xor eax, eax
a_106682:
    call a_112fe9
a_106687:
    .byte 0xe9
    .long a_1067b1 - . - 4
a_10668c:
    cmp si, 0x3e8
a_106691:
    .byte 0x75
    .byte (a_10669f - . - 1) & 0xff
a_106693:
    xor eax, eax
a_106695:
    call a_1069ab
a_10669a:
    .byte 0xe9
    .long a_1067b1 - . - 4
a_10669f:
    cmp si, 0x3e9
a_1066a4:
    .byte 0x75
    .byte (a_1066b2 - . - 1) & 0xff
a_1066a6:
    xor eax, eax
a_1066a8:
    call a_106fc6
a_1066ad:
    .byte 0xe9
    .long a_1067b1 - . - 4
a_1066b2:
    cmp si, 0x41a
a_1066b7:
    .byte 0x75
    .byte (a_1066c5 - . - 1) & 0xff
a_1066b9:
    xor eax, eax
a_1066bb:
    call a_1075e1
a_1066c0:
    .byte 0xe9
    .long a_1067b1 - . - 4
a_1066c5:
    lea edx, [rsi - 0x42e]
a_1066cb:
    cmp dx, 1
a_1066cf:
    .byte 0x77
    .byte (a_1066dd - . - 1) & 0xff
a_1066d1:
    xor eax, eax
a_1066d3:
    call a_107c13
a_1066d8:
    .byte 0xe9
    .long a_1067b1 - . - 4
a_1066dd:
    cmp si, 0x44c
a_1066e2:
    .byte 0x75
    .byte (a_1066f0 - . - 1) & 0xff
a_1066e4:
    xor eax, eax
a_1066e6:
    call a_108245
a_1066eb:
    .byte 0xe9
    .long a_1067b1 - . - 4
a_1066f0:
    cmp si, 0x44e
a_1066f5:
    .byte 0x75
    .byte (a_106703 - . - 1) & 0xff
a_1066f7:
    xor eax, eax
a_1066f9:
    call a_10887d
a_1066fe:
    .byte 0xe9
    .long a_1067b1 - . - 4
a_106703:
    lea edx, [rsi - 0x47e]
a_106709:
    test dx, 0xfffd
a_10670e:
    .byte 0x75
    .byte (a_10671c - . - 1) & 0xff
a_106710:
    xor eax, eax
a_106712:
    call a_108eb5
a_106717:
    .byte 0xe9
    .long a_1067b1 - . - 4
a_10671c:
    cmp ax, 0x4b0
a_106720:
    .byte 0x75
    .byte (a_10672e - . - 1) & 0xff
a_106722:
    xor eax, eax
a_106724:
    call a_1094ed
a_106729:
    .byte 0xe9
    .long a_1067b1 - . - 4
a_10672e:
    lea eax, [rsi - 0x4e2]
a_106734:
    test ax, 0xfffd
a_106738:
    .byte 0x75
    .byte (a_106743 - . - 1) & 0xff
a_10673a:
    xor eax, eax
a_10673c:
    call a_109b25
a_106741:
    .byte 0xeb
    .byte (a_1067b1 - . - 1) & 0xff
a_106743:
    cmp si, 0x514
a_106748:
    .byte 0x75
    .byte (a_106753 - . - 1) & 0xff
a_10674a:
    xor eax, eax
a_10674c:
    call a_10a15d
a_106751:
    .byte 0xeb
    .byte (a_1067b1 - . - 1) & 0xff
a_106753:
    lea eax, [rsi - 0x516]
a_106759:
    test ax, 0xfffd
a_10675d:
    .byte 0x75
    .byte (a_106768 - . - 1) & 0xff
a_10675f:
    xor eax, eax
a_106761:
    call a_10a795
a_106766:
    .byte 0xeb
    .byte (a_1067b1 - . - 1) & 0xff
a_106768:
    cmp si, 0x546
a_10676d:
    .byte 0x75
    .byte (a_106778 - . - 1) & 0xff
a_10676f:
    xor eax, eax
a_106771:
    call a_10adcd
a_106776:
    .byte 0xeb
    .byte (a_1067b1 - . - 1) & 0xff
a_106778:
    cmp si, 0x548
a_10677d:
    .byte 0x75
    .byte (a_106788 - . - 1) & 0xff
a_10677f:
    xor eax, eax
a_106781:
    call a_10b405
a_106786:
    .byte 0xeb
    .byte (a_1067b1 - . - 1) & 0xff
a_106788:
    cmp si, 0x578
a_10678d:
    .byte 0x75
    .byte (a_106798 - . - 1) & 0xff
a_10678f:
    xor eax, eax
a_106791:
    call a_10ba3d
a_106796:
    .byte 0xeb
    .byte (a_1067b1 - . - 1) & 0xff
a_106798:
    cmp si, 0x57a
a_10679d:
    .byte 0x75
    .byte (a_1067a8 - . - 1) & 0xff
a_10679f:
    xor eax, eax
a_1067a1:
    call a_10c075
a_1067a6:
    .byte 0xeb
    .byte (a_1067b1 - . - 1) & 0xff
a_1067a8:
    mov ecx, 0x4d
a_1067ad:
    xor eax, eax
a_1067af:
    .byte 0xf3, 0xab
a_1067b1:
    mov rax, r12
a_1067b4:
    pop r12
a_1067b6:
    ret
