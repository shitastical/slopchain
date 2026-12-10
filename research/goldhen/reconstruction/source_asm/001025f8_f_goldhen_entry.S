/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_1025f8, "ax"
    .globl f_goldhen_entry
f_goldhen_entry:
a_1025f8:
    endbr64
a_1025fc:
    push rax
a_1025fd:
    xor eax, eax
a_1025ff:
    call a_113c33
a_102604:
    mov esi, 0x1f4
a_102609:
    lea rdi, [rip + d_19aca9]
a_102610:
    call qword ptr [rip + 0x9a332]
a_102616:
    xor eax, eax
a_102618:
    call a_105cc6
a_10261d:
    xor eax, eax
a_10261f:
    call a_100945
a_102624:
    xor eax, eax
a_102626:
    call a_100f92
a_10262b:
    xor eax, eax
a_10262d:
    call a_102a4d
a_102632:
    xor eax, eax
a_102634:
    call a_10244e
a_102639:
    xor eax, eax
a_10263b:
    call a_103306
a_102640:
    xor esi, esi
a_102642:
    lea rdi, [rip + d_19acb1]
a_102649:
    call a_113c51
a_10264e:
    xor eax, eax
a_102650:
    call a_1032c4
a_102655:
    xor eax, eax
a_102657:
    call a_10325a
a_10265c:
    xor eax, eax
a_10265e:
    call a_10328f
a_102663:
    xor eax, eax
a_102665:
    call a_1031af
a_10266a:
    xor eax, eax
a_10266c:
    call a_1001dd
a_102671:
    lea rdi, [rip + d_19acdc]
a_102678:
    xor eax, eax
a_10267a:
    call qword ptr [rip + 0x9a310]
a_102680:
    xor eax, eax
a_102682:
    pop rdx
a_102683:
    ret
