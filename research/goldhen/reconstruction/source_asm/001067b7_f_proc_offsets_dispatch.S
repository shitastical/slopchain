/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1067b7, "ax"
    .globl f_proc_offsets_dispatch
f_proc_offsets_dispatch:
    .globl a_1067b7
a_1067b7:
    endbr64
a_1067bb:
    mov eax, edi
a_1067bd:
    and eax, 0xfffffffd
a_1067c0:
    cmp ax, 0x1f9
a_1067c4:
    .byte 0x75
    .byte (a_1067cd - . - 1) & 0xff
a_1067c6:
    xor eax, eax
a_1067c8:
    jmp a_10c914
a_1067cd:
    cmp di, 0x29f
a_1067d2:
    .byte 0x75
    .byte (a_1067db - . - 1) & 0xff
a_1067d4:
    xor eax, eax
a_1067d6:
    jmp a_10cf14
a_1067db:
    cmp di, 0x2a0
a_1067e0:
    .byte 0x75
    .byte (a_1067e9 - . - 1) & 0xff
a_1067e2:
    xor eax, eax
a_1067e4:
    jmp a_10d534
a_1067e9:
    lea edx, [rdi - 0x2bc]
a_1067ef:
    cmp dx, 2
a_1067f3:
    .byte 0x77
    .byte (a_1067fc - . - 1) & 0xff
a_1067f5:
    xor eax, eax
a_1067f7:
    jmp a_10db54
a_1067fc:
    cmp di, 0x2ee
a_106801:
    .byte 0x75
    .byte (a_10680a - . - 1) & 0xff
a_106803:
    xor eax, eax
a_106805:
    jmp a_10e17b
a_10680a:
    cmp di, 0x2ef
a_10680f:
    .byte 0x75
    .byte (a_106818 - . - 1) & 0xff
a_106811:
    xor eax, eax
a_106813:
    jmp a_10e7bf
a_106818:
    cmp di, 0x2f3
a_10681d:
    .byte 0x75
    .byte (a_106826 - . - 1) & 0xff
a_10681f:
    xor eax, eax
a_106821:
    jmp a_10ee03
a_106826:
    cmp di, 0x320
a_10682b:
    .byte 0x75
    .byte (a_106834 - . - 1) & 0xff
a_10682d:
    xor eax, eax
a_10682f:
    jmp a_10f42a
a_106834:
    cmp di, 0x321
a_106839:
    .byte 0x75
    .byte (a_106842 - . - 1) & 0xff
a_10683b:
    xor eax, eax
a_10683d:
    jmp a_10fa4b
a_106842:
    cmp di, 0x323
a_106847:
    .byte 0x75
    .byte (a_106850 - . - 1) & 0xff
a_106849:
    xor eax, eax
a_10684b:
    jmp a_110089
a_106850:
    cmp di, 0x352
a_106855:
    .byte 0x75
    .byte (a_10685e - . - 1) & 0xff
a_106857:
    xor eax, eax
a_106859:
    jmp a_1106c7
a_10685e:
    cmp di, 0x354
a_106863:
    .byte 0x75
    .byte (a_10686c - . - 1) & 0xff
a_106865:
    xor eax, eax
a_106867:
    jmp a_110d05
a_10686c:
    cmp di, 0x384
a_106871:
    .byte 0x75
    .byte (a_10687a - . - 1) & 0xff
a_106873:
    xor eax, eax
a_106875:
    jmp a_111343
a_10687a:
    cmp di, 0x387
a_10687f:
    .byte 0x75
    .byte (a_106888 - . - 1) & 0xff
a_106881:
    xor eax, eax
a_106883:
    jmp a_111964
a_106888:
    cmp di, 0x388
a_10688d:
    .byte 0x75
    .byte (a_106896 - . - 1) & 0xff
a_10688f:
    xor eax, eax
a_106891:
    jmp a_111fa2
a_106896:
    cmp di, 0x3b6
a_10689b:
    .byte 0x75
    .byte (a_1068a4 - . - 1) & 0xff
a_10689d:
    xor eax, eax
a_10689f:
    jmp a_1125e0
a_1068a4:
    cmp di, 0x3b7
a_1068a9:
    .byte 0x75
    .byte (a_1068b2 - . - 1) & 0xff
a_1068ab:
    xor eax, eax
a_1068ad:
    jmp a_112c18
a_1068b2:
    cmp di, 0x3c0
a_1068b7:
    .byte 0x75
    .byte (a_1068c0 - . - 1) & 0xff
a_1068b9:
    xor eax, eax
a_1068bb:
    jmp a_113250
a_1068c0:
    cmp di, 0x3e8
a_1068c5:
    .byte 0x75
    .byte (a_1068ce - . - 1) & 0xff
a_1068c7:
    xor eax, eax
a_1068c9:
    jmp a_106c12
a_1068ce:
    cmp di, 0x3e9
a_1068d3:
    .byte 0x75
    .byte (a_1068dc - . - 1) & 0xff
a_1068d5:
    xor eax, eax
a_1068d7:
    jmp a_10722d
a_1068dc:
    cmp di, 0x41a
a_1068e1:
    .byte 0x75
    .byte (a_1068ea - . - 1) & 0xff
a_1068e3:
    xor eax, eax
a_1068e5:
    jmp a_107848
a_1068ea:
    lea edx, [rdi - 0x42e]
a_1068f0:
    cmp dx, 1
a_1068f4:
    .byte 0x77
    .byte (a_1068fd - . - 1) & 0xff
a_1068f6:
    xor eax, eax
a_1068f8:
    jmp a_107e7a
a_1068fd:
    cmp di, 0x44c
a_106902:
    .byte 0x75
    .byte (a_10690b - . - 1) & 0xff
a_106904:
    xor eax, eax
a_106906:
    jmp a_1084ac
a_10690b:
    cmp di, 0x44e
a_106910:
    .byte 0x75
    .byte (a_106919 - . - 1) & 0xff
a_106912:
    xor eax, eax
a_106914:
    jmp a_108ae4
a_106919:
    lea edx, [rdi - 0x47e]
a_10691f:
    test dx, 0xfffd
a_106924:
    .byte 0x75
    .byte (a_10692d - . - 1) & 0xff
a_106926:
    xor eax, eax
a_106928:
    jmp a_10911c
a_10692d:
    cmp ax, 0x4b0
a_106931:
    .byte 0x75
    .byte (a_10693a - . - 1) & 0xff
a_106933:
    xor eax, eax
a_106935:
    jmp a_109754
a_10693a:
    lea eax, [rdi - 0x4e2]
a_106940:
    test ax, 0xfffd
a_106944:
    .byte 0x75
    .byte (a_10694d - . - 1) & 0xff
a_106946:
    xor eax, eax
a_106948:
    jmp a_109d8c
a_10694d:
    cmp di, 0x514
a_106952:
    .byte 0x75
    .byte (a_10695b - . - 1) & 0xff
a_106954:
    xor eax, eax
a_106956:
    jmp a_10a3c4
a_10695b:
    lea eax, [rdi - 0x516]
a_106961:
    test ax, 0xfffd
a_106965:
    .byte 0x75
    .byte (a_10696e - . - 1) & 0xff
a_106967:
    xor eax, eax
a_106969:
    jmp a_10a9fc
a_10696e:
    cmp di, 0x546
a_106973:
    .byte 0x75
    .byte (a_10697c - . - 1) & 0xff
a_106975:
    xor eax, eax
a_106977:
    jmp a_10b034
a_10697c:
    cmp di, 0x548
a_106981:
    .byte 0x75
    .byte (a_10698a - . - 1) & 0xff
a_106983:
    xor eax, eax
a_106985:
    jmp a_10b66c
a_10698a:
    cmp di, 0x578
a_10698f:
    .byte 0x75
    .byte (a_106998 - . - 1) & 0xff
a_106991:
    xor eax, eax
a_106993:
    jmp a_10bca4
a_106998:
    cmp di, 0x57a
a_10699d:
    .byte 0x75
    .byte (a_1069a6 - . - 1) & 0xff
a_10699f:
    xor eax, eax
a_1069a1:
    jmp a_10c2dc
a_1069a6:
    xor eax, eax
a_1069a8:
    xor edx, edx
a_1069aa:
    ret
