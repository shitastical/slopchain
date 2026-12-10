/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_192224, "ax"
    .globl f_thread_libkernel_sprx_sysctlbyname_sce_192224
f_thread_libkernel_sprx_sysctlbyname_sce_192224:
a_192224:
    endbr64
a_192228:
    push rbp
a_192229:
    push rbx
a_19222a:
    sub rsp, 0x18
a_19222e:
    lea rdi, [rip + d_193834]
a_192235:
    lea rbp, [rsp + 0xc]
a_19223a:
    mov dword ptr [rsp + 0xc], 0
a_192242:
    mov rsi, rbp
a_192245:
    call a_1921fc
a_19224a:
    test eax, eax
a_19224c:
    .byte 0x0f, 0x85
    .long a_192884 - . - 4
a_192252:
    mov edi, dword ptr [rsp + 0xc]
a_192256:
    lea rsi, [rip + d_193869]
a_19225d:
    lea rdx, [rip + 0x1e30]
a_192264:
    call a_1921d4
a_192269:
    mov edi, dword ptr [rsp + 0xc]
a_19226d:
    lea rsi, [rip + d_193876]
a_192274:
    lea rdx, [rip + 0x1c41]
a_19227b:
    call a_1921d4
a_192280:
    mov edi, dword ptr [rsp + 0xc]
a_192284:
    lea rsi, [rip + d_193885]
a_19228b:
    lea rdx, [rip + 0x1d8a]
a_192292:
    call a_1921d4
a_192297:
    mov edi, dword ptr [rsp + 0xc]
a_19229b:
    lea rsi, [rip + d_193895]
a_1922a2:
    lea rdx, [rip + 0x1da3]
a_1922a9:
    call a_1921d4
a_1922ae:
    mov edi, dword ptr [rsp + 0xc]
a_1922b2:
    lea rsi, [rip + d_1938a6]
a_1922b9:
    lea rdx, [rip + 0x1c84]
a_1922c0:
    call a_1921d4
a_1922c5:
    mov edi, dword ptr [rsp + 0xc]
a_1922c9:
    lea rsi, [rip + d_1938b5]
a_1922d0:
    lea rdx, [rip + 0x1d55]
a_1922d7:
    call a_1921d4
a_1922dc:
    mov edi, dword ptr [rsp + 0xc]
a_1922e0:
    lea rsi, [rip + d_1938c4]
a_1922e7:
    lea rdx, [rip + 0x1bb6]
a_1922ee:
    call a_1921d4
a_1922f3:
    mov edi, dword ptr [rsp + 0xc]
a_1922f7:
    lea rsi, [rip + d_1938d5]
a_1922fe:
    lea rdx, [rip + 0x1d37]
a_192305:
    call a_1921d4
a_19230a:
    mov edi, dword ptr [rsp + 0xc]
a_19230e:
    lea rsi, [rip + d_1938e2]
a_192315:
    lea rdx, [rip + 0x1be8]
a_19231c:
    call a_1921d4
a_192321:
    mov edi, dword ptr [rsp + 0xc]
a_192325:
    lea rsi, [rip + d_1938fb]
a_19232c:
    lea rdx, [rip + 0x1d41]
a_192333:
    call a_1921d4
a_192338:
    mov edi, dword ptr [rsp + 0xc]
a_19233c:
    lea rsi, [rip + d_193912]
a_192343:
    lea rdx, [rip + 0x1bea]
a_19234a:
    call a_1921d4
a_19234f:
    mov edi, dword ptr [rsp + 0xc]
a_192353:
    lea rsi, [rip + d_193928]
a_19235a:
    lea rdx, [rip + 0x1c4b]
a_192361:
    call a_1921d4
a_192366:
    mov edi, dword ptr [rsp + 0xc]
a_19236a:
    lea rsi, [rip + d_19393f]
a_192371:
    lea rdx, [rip + 0x1be4]
a_192378:
    call a_1921d4
a_19237d:
    mov edi, dword ptr [rsp + 0xc]
a_192381:
    lea rsi, [rip + d_193953]
a_192388:
    lea rdx, [rip + 0x1af5]
a_19238f:
    call a_1921d4
a_192394:
    mov edi, dword ptr [rsp + 0xc]
a_192398:
    lea rsi, [rip + d_19396a]
a_19239f:
    lea rdx, [rip + 0x1cae]
a_1923a6:
    call a_1921d4
a_1923ab:
    mov edi, dword ptr [rsp + 0xc]
a_1923af:
    lea rsi, [rip + d_19397e]
a_1923b6:
    lea rdx, [rip + 0x1c17]
a_1923bd:
    call a_1921d4
a_1923c2:
    lea rbx, [rip + 0x1bbb]
a_1923c9:
    lea rsi, [rip + d_193994]
a_1923d0:
    mov edi, dword ptr [rsp + 0xc]
a_1923d4:
    mov rdx, rbx
a_1923d7:
    call a_1921d4
a_1923dc:
    mov edi, dword ptr [rsp + 0xc]
a_1923e0:
    lea rsi, [rip + d_1939ad]
a_1923e7:
    lea rdx, [rip + 0x1b7e]
a_1923ee:
    call a_1921d4
a_1923f3:
    xor r9d, r9d
a_1923f6:
    xor r8d, r8d
a_1923f9:
    xor ecx, ecx
a_1923fb:
    xor edx, edx
a_1923fd:
    xor esi, esi
a_1923ff:
    lea rdi, [rip + d_1939b5]
a_192406:
    call qword ptr [rbx]
a_192408:
    lea rdx, [rip + 0x1ad5]
a_19240f:
    lea rsi, [rip + d_1939c4]
a_192416:
    mov edi, eax
a_192418:
    mov ebp, eax
a_19241a:
    call a_1921d4
a_19241f:
    lea rdx, [rip + 0x1b9e]
a_192426:
    mov edi, ebp
a_192428:
    lea rsi, [rip + d_1939d1]
a_19242f:
    call a_1921d4
a_192434:
    lea rdx, [rip + 0x1bd9]
a_19243b:
    mov edi, ebp
a_19243d:
    lea rsi, [rip + d_1939e3]
a_192444:
    call a_1921d4
a_192449:
    lea rdx, [rip + 0x1aec]
a_192450:
    mov edi, ebp
a_192452:
    lea rsi, [rip + d_1939f1]
a_192459:
    call a_1921d4
a_19245e:
    lea rdx, [rip + 0x1b8f]
a_192465:
    mov edi, ebp
a_192467:
    lea rsi, [rip + d_1939fc]
a_19246e:
    call a_1921d4
a_192473:
    lea rdx, [rip + 0x1b42]
a_19247a:
    mov edi, ebp
a_19247c:
    lea rsi, [rip + d_193a07]
a_192483:
    call a_1921d4
a_192488:
    lea rdx, [rip + 0x1bb5]
a_19248f:
    mov edi, ebp
a_192491:
    lea rsi, [rip + d_193a18]
a_192498:
    call a_1921d4
a_19249d:
    lea rdx, [rip + 0x1b60]
a_1924a4:
    mov edi, ebp
a_1924a6:
    lea rsi, [rip + d_193a25]
a_1924ad:
    call a_1921d4
a_1924b2:
    lea rdx, [rip + 0x1bc3]
a_1924b9:
    mov edi, ebp
a_1924bb:
    lea rsi, [rip + d_193a30]
a_1924c2:
    call a_1921d4
a_1924c7:
    lea rdx, [rip + 0x1bbe]
a_1924ce:
    mov edi, ebp
a_1924d0:
    lea rsi, [rip + d_193a3d]
a_1924d7:
    call a_1921d4
a_1924dc:
    lea rdx, [rip + 0x1a39]
a_1924e3:
    mov edi, ebp
a_1924e5:
    lea rsi, [rip + d_193a4f]
a_1924ec:
    call a_1921d4
a_1924f1:
    lea rdx, [rip + 0x19e4]
a_1924f8:
    mov edi, ebp
a_1924fa:
    lea rsi, [rip + d_193a61]
a_192501:
    call a_1921d4
a_192506:
    lea rdx, [rip + 0x19e7]
a_19250d:
    mov edi, ebp
a_19250f:
    lea rsi, [rip + d_193a70]
a_192516:
    call a_1921d4
a_19251b:
    lea rdx, [rip + 0x1a5a]
a_192522:
    mov edi, ebp
a_192524:
    lea rsi, [rip + d_193a7f]
a_19252b:
    call a_1921d4
a_192530:
    lea rdx, [rip + 0x19ed]
a_192537:
    mov edi, ebp
a_192539:
    lea rsi, [rip + d_193a8b]
a_192540:
    call a_1921d4
a_192545:
    xor r9d, r9d
a_192548:
    xor r8d, r8d
a_19254b:
    xor ecx, ecx
a_19254d:
    xor edx, edx
a_19254f:
    xor esi, esi
a_192551:
    lea rdi, [rip + d_193a97]
a_192558:
    call qword ptr [rbx]
a_19255a:
    lea rdx, [rip + 0x1953]
a_192561:
    lea rsi, [rip + d_193aa9]
a_192568:
    mov edi, eax
a_19256a:
    mov ebp, eax
a_19256c:
    call a_1921d4
a_192571:
    lea rdx, [rip + 0x1aac]
a_192578:
    mov edi, ebp
a_19257a:
    lea rsi, [rip + d_193ab7]
a_192581:
    call a_1921d4
a_192586:
    lea rdx, [rip + 0x193f]
a_19258d:
    mov edi, ebp
a_19258f:
    lea rsi, [rip + d_193ac5]
a_192596:
    call a_1921d4
a_19259b:
    lea rdx, [rip + 0x19b2]
a_1925a2:
    mov edi, ebp
a_1925a4:
    lea rsi, [rip + d_193ad6]
a_1925ab:
    call a_1921d4
a_1925b0:
    lea rdx, [rip + 0x1aad]
a_1925b7:
    mov edi, ebp
a_1925b9:
    lea rsi, [rip + d_193aed]
a_1925c0:
    call a_1921d4
a_1925c5:
    lea rdx, [rip + 0x1998]
a_1925cc:
    mov edi, ebp
a_1925ce:
    lea rsi, [rip + d_193b07]
a_1925d5:
    call a_1921d4
a_1925da:
    xor r9d, r9d
a_1925dd:
    xor r8d, r8d
a_1925e0:
    xor ecx, ecx
a_1925e2:
    xor edx, edx
a_1925e4:
    xor esi, esi
a_1925e6:
    lea rdi, [rip + d_193b23]
a_1925ed:
    call qword ptr [rbx]
a_1925ef:
    lea rdx, [rip + 0x18de]
a_1925f6:
    lea rsi, [rip + d_193b3b]
a_1925fd:
    mov edi, eax
a_1925ff:
    mov ebp, eax
a_192601:
    call a_1921d4
a_192606:
    lea rdx, [rip + 0x1a8f]
a_19260d:
    mov edi, ebp
a_19260f:
    lea rsi, [rip + d_193b42]
a_192616:
    call a_1921d4
a_19261b:
    lea rdx, [rip + 0x18f2]
a_192622:
    mov edi, ebp
a_192624:
    lea rsi, [rip + d_193b47]
a_19262b:
    call a_1921d4
a_192630:
    lea rdx, [rip + 0x195d]
a_192637:
    mov edi, ebp
a_192639:
    lea rsi, [rip + d_193b4e]
a_192640:
    call a_1921d4
a_192645:
    lea rdx, [rip + 0x1980]
a_19264c:
    mov edi, ebp
a_19264e:
    lea rsi, [rip + d_193b56]
a_192655:
    call a_1921d4
a_19265a:
    lea rdx, [rip + 0x1863]
a_192661:
    mov edi, ebp
a_192663:
    lea rsi, [rip + d_193b5d]
a_19266a:
    call a_1921d4
a_19266f:
    lea rdx, [rip + 0x1816]
a_192676:
    mov edi, ebp
a_192678:
    lea rsi, [rip + d_193b64]
a_19267f:
    call a_1921d4
a_192684:
    lea rdx, [rip + 0x1901]
a_19268b:
    mov edi, ebp
a_19268d:
    lea rsi, [rip + d_193b6b]
a_192694:
    call a_1921d4
a_192699:
    lea rdx, [rip + 0x188c]
a_1926a0:
    mov edi, ebp
a_1926a2:
    lea rsi, [rip + d_193b73]
a_1926a9:
    call a_1921d4
a_1926ae:
    lea rdx, [rip + 0x18ef]
a_1926b5:
    mov edi, ebp
a_1926b7:
    lea rsi, [rip + d_193b7a]
a_1926be:
    call a_1921d4
a_1926c3:
    lea rdx, [rip + 0x1992]
a_1926ca:
    mov edi, ebp
a_1926cc:
    lea rsi, [rip + d_193b82]
a_1926d3:
    call a_1921d4
a_1926d8:
    lea rdx, [rip + 0x190d]
a_1926df:
    mov edi, ebp
a_1926e1:
    lea rsi, [rip + d_193b89]
a_1926e8:
    call a_1921d4
a_1926ed:
    lea rdx, [rip + 0x1808]
a_1926f4:
    mov edi, ebp
a_1926f6:
    lea rsi, [rip + d_193b90]
a_1926fd:
    call a_1921d4
a_192702:
    lea rdx, [rip + 0x1793]
a_192709:
    mov edi, ebp
a_19270b:
    lea rsi, [rip + d_193b97]
a_192712:
    call a_1921d4
a_192717:
    lea rdx, [rip + 0x18ee]
a_19271e:
    mov edi, ebp
a_192720:
    lea rsi, [rip + d_193baa]
a_192727:
    call a_1921d4
a_19272c:
    lea rdx, [rip + 0x1779]
a_192733:
    mov edi, ebp
a_192735:
    lea rsi, [rip + d_193ba0]
a_19273c:
    call a_1921d4
a_192741:
    lea rdx, [rip + 0x174c]
a_192748:
    mov edi, ebp
a_19274a:
    lea rsi, [rip + d_193ba9]
a_192751:
    call a_1921d4
a_192756:
    lea rdx, [rip + 0x183f]
a_19275d:
    mov edi, ebp
a_19275f:
    lea rsi, [rip + d_193bb2]
a_192766:
    call a_1921d4
a_19276b:
    lea rdx, [rip + 0x18fa]
a_192772:
    mov edi, ebp
a_192774:
    lea rsi, [rip + d_193bb9]
a_19277b:
    call a_1921d4
a_192780:
    lea rdx, [rip + 0x1785]
a_192787:
    mov edi, ebp
a_192789:
    lea rsi, [rip + d_193bc0]
a_192790:
    call a_1921d4
a_192795:
    lea rdx, [rip + 0x17b0]
a_19279c:
    mov edi, ebp
a_19279e:
    lea rsi, [rip + d_193bc8]
a_1927a5:
    call a_1921d4
a_1927aa:
    lea rdx, [rip + 0x182b]
a_1927b1:
    mov edi, ebp
a_1927b3:
    lea rsi, [rip + d_193bcf]
a_1927ba:
    call a_1921d4
a_1927bf:
    lea rdx, [rip + 0x1836]
a_1927c6:
    mov edi, ebp
a_1927c8:
    lea rsi, [rip + d_193bd4]
a_1927cf:
    call a_1921d4
a_1927d4:
    lea rdx, [rip + 0x17d9]
a_1927db:
    mov edi, ebp
a_1927dd:
    lea rsi, [rip + d_193bdd]
a_1927e4:
    call a_1921d4
a_1927e9:
    lea rdx, [rip + 0x1784]
a_1927f0:
    mov edi, ebp
a_1927f2:
    lea rsi, [rip + d_193be4]
a_1927f9:
    call a_1921d4
a_1927fe:
    lea rdx, [rip + 0x17df]
a_192805:
    mov edi, ebp
a_192807:
    lea rsi, [rip + d_193be9]
a_19280e:
    call a_1921d4
a_192813:
    lea rdx, [rip + 0x16d2]
a_19281a:
    mov edi, ebp
a_19281c:
    lea rsi, [rip + d_193bf1]
a_192823:
    call a_1921d4
a_192828:
    lea rdx, [rip + 0x1855]
a_19282f:
    mov edi, ebp
a_192831:
    lea rsi, [rip + d_193bf9]
a_192838:
    call a_1921d4
a_19283d:
    xor r9d, r9d
a_192840:
    xor r8d, r8d
a_192843:
    xor ecx, ecx
a_192845:
    xor edx, edx
a_192847:
    xor esi, esi
a_192849:
    lea rdi, [rip + d_193c02]
a_192850:
    call qword ptr [rbx]
a_192852:
    lea rbx, [rip + 0x17db]
a_192859:
    lea rsi, [rip + d_193c1c]
a_192860:
    mov edi, eax
a_192862:
    mov rdx, rbx
a_192865:
    call a_1921d4
a_19286a:
    mov edi, 0x8000001c
a_19286f:
    call qword ptr [rbx]
a_192871:
    mov edi, 0x80000009
a_192876:
    call qword ptr [rbx]
a_192878:
    add rsp, 0x18
a_19287c:
    pop rbx
a_19287d:
    pop rbp
a_19287e:
    ret
    .byte 0x0f, 0x1f, 0x44, 0x00, 0x00
a_192884:
    mov rsi, rbp
a_192887:
    lea rdi, [rip + d_193843]
a_19288e:
    call a_1921fc
a_192893:
    test eax, eax
a_192895:
    .byte 0x0f, 0x84
    .long a_192252 - . - 4
a_19289b:
    mov rsi, rbp
a_19289e:
    lea rdi, [rip + d_193856]
a_1928a5:
    call a_1921fc
a_1928aa:
    .byte 0xe9
    .long a_192252 - . - 4
