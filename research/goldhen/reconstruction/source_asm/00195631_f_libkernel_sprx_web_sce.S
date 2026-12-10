/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_195631, "ax"
    .globl f_libkernel_sprx_web_sce
f_libkernel_sprx_web_sce:
    .globl a_195631
a_195631:
    endbr64
a_195635:
    push rbp
a_195636:
    push rbx
a_195637:
    sub rsp, 0x18
a_19563b:
    lea rdi, [rip + d_1960a7]
a_195642:
    lea rbp, [rsp + 0xc]
a_195647:
    mov dword ptr [rsp + 0xc], 0
a_19564f:
    mov rsi, rbp
a_195652:
    call a_195613
a_195657:
    test eax, eax
a_195659:
    .byte 0x74
    .byte (a_19567d - . - 1) & 0xff
a_19565b:
    mov rsi, rbp
a_19565e:
    lea rdi, [rip + d_1960b6]
a_195665:
    call a_195613
a_19566a:
    test eax, eax
a_19566c:
    .byte 0x74
    .byte (a_19567d - . - 1) & 0xff
a_19566e:
    mov rsi, rbp
a_195671:
    lea rdi, [rip + d_1960c9]
a_195678:
    call a_195613
a_19567d:
    mov edi, dword ptr [rsp + 0xc]
a_195681:
    lea rdx, [rip + 0x145c]
a_195688:
    lea rsi, [rip + d_1960dc]
a_19568f:
    call a_1955f8
a_195694:
    mov edi, dword ptr [rsp + 0xc]
a_195698:
    lea rdx, [rip + 0x148d]
a_19569f:
    lea rsi, [rip + d_1960f5]
a_1956a6:
    mov ebx, eax
a_1956a8:
    call a_1955f8
a_1956ad:
    mov edi, dword ptr [rsp + 0xc]
a_1956b1:
    lea rdx, [rip + 0x146c]
a_1956b8:
    lea rsi, [rip + d_196104]
a_1956bf:
    add ebx, eax
a_1956c1:
    call a_1955f8
a_1956c6:
    mov edi, dword ptr [rsp + 0xc]
a_1956ca:
    lea rdx, [rip + 0x1403]
a_1956d1:
    lea rsi, [rip + d_19610a]
a_1956d8:
    add ebx, eax
a_1956da:
    call a_1955f8
a_1956df:
    xor r9d, r9d
a_1956e2:
    xor r8d, r8d
a_1956e5:
    xor ecx, ecx
a_1956e7:
    add ebx, eax
a_1956e9:
    xor edx, edx
a_1956eb:
    xor esi, esi
a_1956ed:
    lea rdi, [rip + d_196119]
a_1956f4:
    call qword ptr [rip + 0x13ea]
a_1956fa:
    lea rdx, [rip + d_196ab4]
a_195701:
    lea rsi, [rip + d_196131]
a_195708:
    mov edi, eax
a_19570a:
    mov ebp, eax
a_19570c:
    call a_1955f8
a_195711:
    mov edi, ebp
a_195713:
    lea rdx, [rip + 0x1432]
a_19571a:
    lea rsi, [rip + d_196138]
a_195721:
    add ebx, eax
a_195723:
    call a_1955f8
a_195728:
    mov edi, ebp
a_19572a:
    lea rdx, [rip + d_196ac4]
a_195731:
    lea rsi, [rip + d_19613d]
a_195738:
    add ebx, eax
a_19573a:
    call a_1955f8
a_19573f:
    mov edi, ebp
a_195741:
    lea rdx, [rip + 0x13ac]
a_195748:
    lea rsi, [rip + d_196144]
a_19574f:
    add ebx, eax
a_195751:
    call a_1955f8
a_195756:
    mov edi, ebp
a_195758:
    lea rdx, [rip + 0x13a5]
a_19575f:
    lea rsi, [rip + d_19614c]
a_195766:
    add ebx, eax
a_195768:
    call a_1955f8
a_19576d:
    mov edi, ebp
a_19576f:
    lea rdx, [rip + d_196aac]
a_195776:
    lea rsi, [rip + d_196153]
a_19577d:
    add ebx, eax
a_19577f:
    call a_1955f8
a_195784:
    mov edi, ebp
a_195786:
    lea rdx, [rip + 0x135f]
a_19578d:
    lea rsi, [rip + d_19615a]
a_195794:
    add ebx, eax
a_195796:
    call a_1955f8
a_19579b:
    mov edi, ebp
a_19579d:
    lea rdx, [rip + 0x1370]
a_1957a4:
    lea rsi, [rip + d_196165]
a_1957ab:
    add ebx, eax
a_1957ad:
    call a_1955f8
a_1957b2:
    mov edi, ebp
a_1957b4:
    lea rdx, [rip + 0x1389]
a_1957bb:
    lea rsi, [rip + d_19616c]
a_1957c2:
    add ebx, eax
a_1957c4:
    call a_1955f8
a_1957c9:
    mov edi, ebp
a_1957cb:
    lea rdx, [rip + d_196a94]
a_1957d2:
    lea rsi, [rip + d_196173]
a_1957d9:
    add ebx, eax
a_1957db:
    call a_1955f8
a_1957e0:
    mov edi, ebp
a_1957e2:
    lea rdx, [rip + 0x134b]
a_1957e9:
    lea rsi, [rip + d_19617a]
a_1957f0:
    add ebx, eax
a_1957f2:
    call a_1955f8
a_1957f7:
    mov edi, ebp
a_1957f9:
    lea rdx, [rip + d_196a9c]
a_195800:
    lea rsi, [rip + d_196180]
a_195807:
    add ebx, eax
a_195809:
    call a_1955f8
a_19580e:
    mov edi, ebp
a_195810:
    lea rdx, [rip + d_196acc]
a_195817:
    lea rsi, [rip + d_19617f]
a_19581e:
    add ebx, eax
a_195820:
    call a_1955f8
a_195825:
    mov edi, ebp
a_195827:
    lea rdx, [rip + 0x12ce]
a_19582e:
    lea rsi, [rip + d_196187]
a_195835:
    add ebx, eax
a_195837:
    call a_1955f8
a_19583c:
    mov edi, ebp
a_19583e:
    lea rdx, [rip + 0x12c7]
a_195845:
    lea rsi, [rip + d_19618d]
a_19584c:
    add ebx, eax
a_19584e:
    call a_1955f8
a_195853:
    mov edi, ebp
a_195855:
    lea rdx, [rip + 0x12c0]
a_19585c:
    lea rsi, [rip + d_196194]
a_195863:
    add ebx, eax
a_195865:
    call a_1955f8
a_19586a:
    mov edi, ebp
a_19586c:
    lea rdx, [rip + d_196abc]
a_195873:
    lea rsi, [rip + d_19619a]
a_19587a:
    add ebx, eax
a_19587c:
    call a_1955f8
a_195881:
    mov edi, ebp
a_195883:
    lea rdx, [rip + 0x12b2]
a_19588a:
    lea rsi, [rip + d_1961a1]
a_195891:
    add ebx, eax
a_195893:
    call a_1955f8
a_195898:
    mov edi, ebp
a_19589a:
    lea rdx, [rip + d_196aa4]
a_1958a1:
    lea rsi, [rip + d_1961a8]
a_1958a8:
    add ebx, eax
a_1958aa:
    call a_1955f8
a_1958af:
    mov edi, ebp
a_1958b1:
    lea rdx, [rip + 0x1224]
a_1958b8:
    lea rsi, [rip + d_1961b1]
a_1958bf:
    add ebx, eax
a_1958c1:
    call a_1955f8
a_1958c6:
    add rsp, 0x18
a_1958ca:
    add eax, ebx
a_1958cc:
    pop rbx
a_1958cd:
    pop rbp
a_1958ce:
    ret
