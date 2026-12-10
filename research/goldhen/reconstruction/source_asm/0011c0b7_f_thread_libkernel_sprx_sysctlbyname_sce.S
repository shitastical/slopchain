/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11c0b7, "ax"
    .globl f_thread_libkernel_sprx_sysctlbyname_sce
f_thread_libkernel_sprx_sysctlbyname_sce:
a_11c0b7:
    endbr64
a_11c0bb:
    sub rsp, 0x18
a_11c0bf:
    lea rdi, [rip + d_185a3c]
a_11c0c6:
    lea rsi, [rsp + 0xc]
a_11c0cb:
    mov dword ptr [rsp + 0xc], 0
a_11c0d3:
    call a_11c01f
a_11c0d8:
    mov edi, dword ptr [rsp + 0xc]
a_11c0dc:
    lea rdx, [rip + d_18a910]
a_11c0e3:
    lea rsi, [rip + d_185a4f]
a_11c0ea:
    call a_11c004
a_11c0ef:
    mov edi, dword ptr [rsp + 0xc]
a_11c0f3:
    lea rdx, [rip + d_18a908]
a_11c0fa:
    lea rsi, [rip + d_185a5c]
a_11c101:
    call a_11c004
a_11c106:
    mov edi, dword ptr [rsp + 0xc]
a_11c10a:
    lea rdx, [rip + d_18a900]
a_11c111:
    lea rsi, [rip + d_185a75]
a_11c118:
    call a_11c004
a_11c11d:
    mov edi, dword ptr [rsp + 0xc]
a_11c121:
    lea rdx, [rip + d_18a8f8]
a_11c128:
    lea rsi, [rip + d_185a87]
a_11c12f:
    call a_11c004
a_11c134:
    mov edi, dword ptr [rsp + 0xc]
a_11c138:
    lea rdx, [rip + d_18a8f0]
a_11c13f:
    lea rsi, [rip + d_185a95]
a_11c146:
    call a_11c004
a_11c14b:
    mov edi, dword ptr [rsp + 0xc]
a_11c14f:
    lea rdx, [rip + d_18a8e8]
a_11c156:
    lea rsi, [rip + d_185aa5]
a_11c15d:
    call a_11c004
a_11c162:
    mov edi, dword ptr [rsp + 0xc]
a_11c166:
    lea rdx, [rip + d_18a8e0]
a_11c16d:
    lea rsi, [rip + d_185ac5]
a_11c174:
    call a_11c004
a_11c179:
    mov edi, dword ptr [rsp + 0xc]
a_11c17d:
    lea rdx, [rip + d_18a8d8]
a_11c184:
    lea rsi, [rip + d_185adb]
a_11c18b:
    call a_11c004
a_11c190:
    mov edi, dword ptr [rsp + 0xc]
a_11c194:
    lea rdx, [rip + d_18a8d0]
a_11c19b:
    lea rsi, [rip + d_185aea]
a_11c1a2:
    call a_11c004
a_11c1a7:
    mov edi, dword ptr [rsp + 0xc]
a_11c1ab:
    lea rdx, [rip + d_18a8c8]
a_11c1b2:
    lea rsi, [rip + d_185af9]
a_11c1b9:
    call a_11c004
a_11c1be:
    mov edi, dword ptr [rsp + 0xc]
a_11c1c2:
    lea rdx, [rip + d_18a8c0]
a_11c1c9:
    lea rsi, [rip + d_185b08]
a_11c1d0:
    call a_11c004
a_11c1d5:
    mov edi, dword ptr [rsp + 0xc]
a_11c1d9:
    lea rdx, [rip + d_18a8b8]
a_11c1e0:
    lea rsi, [rip + d_185b17]
a_11c1e7:
    call a_11c004
a_11c1ec:
    mov edi, dword ptr [rsp + 0xc]
a_11c1f0:
    lea rdx, [rip + d_18a8b0]
a_11c1f7:
    lea rsi, [rip + d_185b25]
a_11c1fe:
    call a_11c004
a_11c203:
    mov edi, dword ptr [rsp + 0xc]
a_11c207:
    lea rdx, [rip + d_18a8a8]
a_11c20e:
    lea rsi, [rip + d_185b33]
a_11c215:
    call a_11c004
a_11c21a:
    mov edi, dword ptr [rsp + 0xc]
a_11c21e:
    lea rdx, [rip + d_18a8a0]
a_11c225:
    lea rsi, [rip + d_185b42]
a_11c22c:
    call a_11c004
a_11c231:
    mov edi, dword ptr [rsp + 0xc]
a_11c235:
    lea rdx, [rip + d_18a898]
a_11c23c:
    lea rsi, [rip + d_185b51]
a_11c243:
    call a_11c004
a_11c248:
    mov edi, dword ptr [rsp + 0xc]
a_11c24c:
    lea rdx, [rip + d_18a890]
a_11c253:
    lea rsi, [rip + d_185b60]
a_11c25a:
    call a_11c004
a_11c25f:
    mov edi, dword ptr [rsp + 0xc]
a_11c263:
    lea rdx, [rip + d_18a888]
a_11c26a:
    lea rsi, [rip + d_185b70]
a_11c271:
    call a_11c004
a_11c276:
    mov edi, dword ptr [rsp + 0xc]
a_11c27a:
    lea rdx, [rip + d_18a880]
a_11c281:
    lea rsi, [rip + d_185b80]
a_11c288:
    call a_11c004
a_11c28d:
    mov edi, dword ptr [rsp + 0xc]
a_11c291:
    lea rdx, [rip + d_18a878]
a_11c298:
    lea rsi, [rip + d_185b86]
a_11c29f:
    call a_11c004
a_11c2a4:
    mov edi, dword ptr [rsp + 0xc]
a_11c2a8:
    lea rdx, [rip + d_18a870]
a_11c2af:
    lea rsi, [rip + d_185b90]
a_11c2b6:
    call a_11c004
a_11c2bb:
    mov edi, dword ptr [rsp + 0xc]
a_11c2bf:
    lea rdx, [rip + d_18a868]
a_11c2c6:
    lea rsi, [rip + d_185b98]
a_11c2cd:
    call a_11c004
a_11c2d2:
    mov edi, dword ptr [rsp + 0xc]
a_11c2d6:
    lea rdx, [rip + d_18a860]
a_11c2dd:
    lea rsi, [rip + d_185b9f]
a_11c2e4:
    call a_11c004
a_11c2e9:
    mov edi, dword ptr [rsp + 0xc]
a_11c2ed:
    lea rdx, [rip + d_18a858]
a_11c2f4:
    lea rsi, [rip + d_185bb1]
a_11c2fb:
    call a_11c004
a_11c300:
    mov edi, dword ptr [rsp + 0xc]
a_11c304:
    lea rdx, [rip + d_18a850]
a_11c30b:
    lea rsi, [rip + d_185bc2]
a_11c312:
    call a_11c004
a_11c317:
    mov edi, dword ptr [rsp + 0xc]
a_11c31b:
    lea rdx, [rip + d_18a848]
a_11c322:
    lea rsi, [rip + d_185bca]
a_11c329:
    call a_11c004
a_11c32e:
    mov edi, dword ptr [rsp + 0xc]
a_11c332:
    lea rdx, [rip + d_18a840]
a_11c339:
    lea rsi, [rip + d_185bee]
a_11c340:
    call a_11c004
a_11c345:
    mov edi, dword ptr [rsp + 0xc]
a_11c349:
    lea rdx, [rip + d_18a838]
a_11c350:
    lea rsi, [rip + d_185c14]
a_11c357:
    call a_11c004
a_11c35c:
    mov edi, dword ptr [rsp + 0xc]
a_11c360:
    lea rdx, [rip + d_18a830]
a_11c367:
    lea rsi, [rip + d_185c36]
a_11c36e:
    call a_11c004
a_11c373:
    mov edi, dword ptr [rsp + 0xc]
a_11c377:
    lea rdx, [rip + d_18a828]
a_11c37e:
    lea rsi, [rip + d_185c4f]
a_11c385:
    call a_11c004
a_11c38a:
    mov edi, dword ptr [rsp + 0xc]
a_11c38e:
    lea rdx, [rip + d_18a820]
a_11c395:
    lea rsi, [rip + d_185c66]
a_11c39c:
    call a_11c004
a_11c3a1:
    mov edi, dword ptr [rsp + 0xc]
a_11c3a5:
    lea rdx, [rip + d_18a818]
a_11c3ac:
    lea rsi, [rip + d_185c7c]
a_11c3b3:
    call a_11c004
a_11c3b8:
    mov edi, dword ptr [rsp + 0xc]
a_11c3bc:
    lea rdx, [rip + d_18a810]
a_11c3c3:
    lea rsi, [rip + d_185c93]
a_11c3ca:
    call a_11c004
a_11c3cf:
    mov edi, dword ptr [rsp + 0xc]
a_11c3d3:
    lea rdx, [rip + d_18a808]
a_11c3da:
    lea rsi, [rip + d_185ca8]
a_11c3e1:
    call a_11c004
a_11c3e6:
    mov edi, dword ptr [rsp + 0xc]
a_11c3ea:
    lea rdx, [rip + d_18a7d0]
a_11c3f1:
    lea rsi, [rip + d_185cbe]
a_11c3f8:
    call a_11c004
a_11c3fd:
    mov edi, dword ptr [rsp + 0xc]
a_11c401:
    lea rdx, [rip + d_18a800]
a_11c408:
    lea rsi, [rip + d_185cd6]
a_11c40f:
    call a_11c004
a_11c414:
    mov edi, dword ptr [rsp + 0xc]
a_11c418:
    lea rdx, [rip + d_18a7f8]
a_11c41f:
    lea rsi, [rip + d_185ceb]
a_11c426:
    call a_11c004
a_11c42b:
    mov edi, dword ptr [rsp + 0xc]
a_11c42f:
    lea rdx, [rip + d_18a7f0]
a_11c436:
    lea rsi, [rip + d_185d06]
a_11c43d:
    call a_11c004
a_11c442:
    mov edi, dword ptr [rsp + 0xc]
a_11c446:
    lea rdx, [rip + d_18a7e8]
a_11c44d:
    lea rsi, [rip + d_185d27]
a_11c454:
    call a_11c004
a_11c459:
    mov edi, dword ptr [rsp + 0xc]
a_11c45d:
    lea rdx, [rip + d_18a7e0]
a_11c464:
    lea rsi, [rip + d_185d3e]
a_11c46b:
    call a_11c004
a_11c470:
    mov edi, dword ptr [rsp + 0xc]
a_11c474:
    lea rdx, [rip + d_18a7d8]
a_11c47b:
    lea rsi, [rip + d_185d51]
a_11c482:
    call a_11c004
a_11c487:
    mov edi, dword ptr [rsp + 0xc]
a_11c48b:
    lea rdx, [rip + d_18a7c8]
a_11c492:
    lea rsi, [rip + d_185d64]
a_11c499:
    call a_11c004
a_11c49e:
    mov edi, dword ptr [rsp + 0xc]
a_11c4a2:
    lea rdx, [rip + d_18a7c0]
a_11c4a9:
    lea rsi, [rip + d_185d77]
a_11c4b0:
    call a_11c004
a_11c4b5:
    mov edi, dword ptr [rsp + 0xc]
a_11c4b9:
    lea rdx, [rip + d_18a7b8]
a_11c4c0:
    lea rsi, [rip + d_185d92]
a_11c4c7:
    call a_11c004
a_11c4cc:
    mov edi, dword ptr [rsp + 0xc]
a_11c4d0:
    lea rdx, [rip + d_18a7b0]
a_11c4d7:
    lea rsi, [rip + d_185da3]
a_11c4de:
    call a_11c004
a_11c4e3:
    mov edi, dword ptr [rsp + 0xc]
a_11c4e7:
    lea rdx, [rip + d_18a7a8]
a_11c4ee:
    lea rsi, [rip + d_185db4]
a_11c4f5:
    call a_11c004
a_11c4fa:
    mov edi, dword ptr [rsp + 0xc]
a_11c4fe:
    lea rdx, [rip + d_18a7a0]
a_11c505:
    lea rsi, [rip + d_185dc3]
a_11c50c:
    call a_11c004
a_11c511:
    mov edi, dword ptr [rsp + 0xc]
a_11c515:
    lea rdx, [rip + d_18a6d8]
a_11c51c:
    lea rsi, [rip + d_185dd3]
a_11c523:
    call a_11c004
a_11c528:
    mov edi, dword ptr [rsp + 0xc]
a_11c52c:
    lea rdx, [rip + d_18a6d0]
a_11c533:
    lea rsi, [rip + d_185de7]
a_11c53a:
    call a_11c004
a_11c53f:
    mov edi, dword ptr [rsp + 0xc]
a_11c543:
    lea rdx, [rip + d_18a6c8]
a_11c54a:
    lea rsi, [rip + d_185dfe]
a_11c551:
    call a_11c004
a_11c556:
    mov edi, dword ptr [rsp + 0xc]
a_11c55a:
    lea rdx, [rip + d_18a6c0]
a_11c561:
    lea rsi, [rip + d_185e12]
a_11c568:
    call a_11c004
a_11c56d:
    mov edi, dword ptr [rsp + 0xc]
a_11c571:
    lea rdx, [rip + d_18a6b8]
a_11c578:
    lea rsi, [rip + d_185e28]
a_11c57f:
    call a_11c004
a_11c584:
    mov edi, dword ptr [rsp + 0xc]
a_11c588:
    lea rdx, [rip + d_18a6b0]
a_11c58f:
    lea rsi, [rip + d_185e2f]
a_11c596:
    call a_11c004
a_11c59b:
    mov edi, dword ptr [rsp + 0xc]
a_11c59f:
    lea rdx, [rip + d_18a6a8]
a_11c5a6:
    lea rsi, [rip + d_185e36]
a_11c5ad:
    call a_11c004
a_11c5b2:
    mov edi, dword ptr [rsp + 0xc]
a_11c5b6:
    lea rdx, [rip + d_18a6a0]
a_11c5bd:
    lea rsi, [rip + d_185e4a]
a_11c5c4:
    call a_11c004
a_11c5c9:
    xor r9d, r9d
a_11c5cc:
    xor r8d, r8d
a_11c5cf:
    xor ecx, ecx
a_11c5d1:
    xor edx, edx
a_11c5d3:
    xor esi, esi
a_11c5d5:
    lea rdi, [rip + d_185e51]
a_11c5dc:
    call qword ptr [rip + d_18a908]
a_11c5e2:
    lea rdx, [rip + d_18a940]
a_11c5e9:
    lea rsi, [rip + d_185e60]
a_11c5f0:
    mov edi, eax
a_11c5f2:
    mov dword ptr [rsp + 0xc], eax
a_11c5f6:
    call a_11c004
a_11c5fb:
    mov edi, dword ptr [rsp + 0xc]
a_11c5ff:
    lea rdx, [rip + d_18a938]
a_11c606:
    lea rsi, [rip + d_185e6b]
a_11c60d:
    call a_11c004
a_11c612:
    mov edi, dword ptr [rsp + 0xc]
a_11c616:
    lea rdx, [rip + d_18a930]
a_11c61d:
    lea rsi, [rip + d_185e76]
a_11c624:
    call a_11c004
a_11c629:
    mov edi, dword ptr [rsp + 0xc]
a_11c62d:
    lea rdx, [rip + d_18a928]
a_11c634:
    lea rsi, [rip + d_185e82]
a_11c63b:
    call a_11c004
a_11c640:
    xor r9d, r9d
a_11c643:
    xor r8d, r8d
a_11c646:
    xor ecx, ecx
a_11c648:
    xor edx, edx
a_11c64a:
    xor esi, esi
a_11c64c:
    lea rdi, [rip + d_185e92]
a_11c653:
    call qword ptr [rip + d_18a908]
a_11c659:
    lea rdx, [rip + d_18a920]
a_11c660:
    lea rsi, [rip + d_185ea9]
a_11c667:
    mov edi, eax
a_11c669:
    mov dword ptr [rsp + 0xc], eax
a_11c66d:
    call a_11c004
a_11c672:
    mov edi, dword ptr [rsp + 0xc]
a_11c676:
    lea rdx, [rip + d_18a918]
a_11c67d:
    lea rsi, [rip + d_185ec2]
a_11c684:
    call a_11c004
a_11c689:
    xor r9d, r9d
a_11c68c:
    xor r8d, r8d
a_11c68f:
    xor ecx, ecx
a_11c691:
    xor edx, edx
a_11c693:
    xor esi, esi
a_11c695:
    lea rdi, [rip + d_185ee2]
a_11c69c:
    call qword ptr [rip + d_18a908]
a_11c6a2:
    lea rdx, [rip + d_18a678]
a_11c6a9:
    lea rsi, [rip + d_185efa]
a_11c6b0:
    mov edi, eax
a_11c6b2:
    mov dword ptr [rsp + 0xc], eax
a_11c6b6:
    call a_11c004
a_11c6bb:
    mov edi, dword ptr [rsp + 0xc]
a_11c6bf:
    lea rdx, [rip + d_18a670]
a_11c6c6:
    lea rsi, [rip + d_185f0c]
a_11c6cd:
    call a_11c004
a_11c6d2:
    mov edi, dword ptr [rsp + 0xc]
a_11c6d6:
    lea rdx, [rip + d_18a668]
a_11c6dd:
    lea rsi, [rip + d_185f02]
a_11c6e4:
    call a_11c004
a_11c6e9:
    mov edi, dword ptr [rsp + 0xc]
a_11c6ed:
    lea rdx, [rip + d_18a660]
a_11c6f4:
    lea rsi, [rip + d_185f0b]
a_11c6fb:
    call a_11c004
a_11c700:
    mov edi, dword ptr [rsp + 0xc]
a_11c704:
    lea rdx, [rip + d_18a658]
a_11c70b:
    lea rsi, [rip + d_185f14]
a_11c712:
    call a_11c004
a_11c717:
    mov edi, dword ptr [rsp + 0xc]
a_11c71b:
    lea rdx, [rip + d_18a650]
a_11c722:
    lea rsi, [rip + d_185f1b]
a_11c729:
    call a_11c004
a_11c72e:
    mov edi, dword ptr [rsp + 0xc]
a_11c732:
    lea rdx, [rip + d_18a648]
a_11c739:
    lea rsi, [rip + d_185f22]
a_11c740:
    call a_11c004
a_11c745:
    mov edi, dword ptr [rsp + 0xc]
a_11c749:
    lea rdx, [rip + d_18a640]
a_11c750:
    lea rsi, [rip + d_185fb6]
a_11c757:
    call a_11c004
a_11c75c:
    mov edi, dword ptr [rsp + 0xc]
a_11c760:
    lea rdx, [rip + d_18a698]
a_11c767:
    lea rsi, [rip + d_185f2a]
a_11c76e:
    call a_11c004
a_11c773:
    mov edi, dword ptr [rsp + 0xc]
a_11c777:
    lea rdx, [rip + d_18a690]
a_11c77e:
    lea rsi, [rip + d_186325]
a_11c785:
    call a_11c004
a_11c78a:
    mov edi, dword ptr [rsp + 0xc]
a_11c78e:
    lea rdx, [rip + d_18a688]
a_11c795:
    lea rsi, [rip + d_185f31]
a_11c79c:
    call a_11c004
a_11c7a1:
    mov edi, dword ptr [rsp + 0xc]
a_11c7a5:
    lea rdx, [rip + d_18a680]
a_11c7ac:
    lea rsi, [rip + d_185f38]
a_11c7b3:
    call a_11c004
a_11c7b8:
    mov edi, dword ptr [rsp + 0xc]
a_11c7bc:
    lea rdx, [rip + d_18a638]
a_11c7c3:
    lea rsi, [rip + d_185f40]
a_11c7ca:
    call a_11c004
a_11c7cf:
    mov edi, dword ptr [rsp + 0xc]
a_11c7d3:
    lea rdx, [rip + d_18a630]
a_11c7da:
    lea rsi, [rip + d_185f47]
a_11c7e1:
    call a_11c004
a_11c7e6:
    mov edi, dword ptr [rsp + 0xc]
a_11c7ea:
    lea rdx, [rip + d_18a628]
a_11c7f1:
    lea rsi, [rip + d_185f4f]
a_11c7f8:
    call a_11c004
a_11c7fd:
    mov edi, dword ptr [rsp + 0xc]
a_11c801:
    lea rdx, [rip + d_18a620]
a_11c808:
    lea rsi, [rip + d_185f56]
a_11c80f:
    call a_11c004
a_11c814:
    mov edi, dword ptr [rsp + 0xc]
a_11c818:
    lea rdx, [rip + d_18a618]
a_11c81f:
    lea rsi, [rip + d_185f5d]
a_11c826:
    call a_11c004
a_11c82b:
    mov edi, dword ptr [rsp + 0xc]
a_11c82f:
    lea rdx, [rip + d_18a610]
a_11c836:
    lea rsi, [rip + d_185f65]
a_11c83d:
    call a_11c004
a_11c842:
    mov edi, dword ptr [rsp + 0xc]
a_11c846:
    lea rdx, [rip + d_18a608]
a_11c84d:
    lea rsi, [rip + d_185f6c]
a_11c854:
    call a_11c004
a_11c859:
    mov edi, dword ptr [rsp + 0xc]
a_11c85d:
    lea rdx, [rip + d_18a600]
a_11c864:
    lea rsi, [rip + d_185f77]
a_11c86b:
    call a_11c004
a_11c870:
    mov edi, dword ptr [rsp + 0xc]
a_11c874:
    lea rdx, [rip + d_18a5f8]
a_11c87b:
    lea rsi, [rip + d_185f7e]
a_11c882:
    call a_11c004
a_11c887:
    mov edi, dword ptr [rsp + 0xc]
a_11c88b:
    lea rdx, [rip + d_18a5f0]
a_11c892:
    lea rsi, [rip + d_185f86]
a_11c899:
    call a_11c004
a_11c89e:
    mov edi, dword ptr [rsp + 0xc]
a_11c8a2:
    lea rdx, [rip + d_18a5e8]
a_11c8a9:
    lea rsi, [rip + d_185f8d]
a_11c8b0:
    call a_11c004
a_11c8b5:
    mov edi, dword ptr [rsp + 0xc]
a_11c8b9:
    lea rdx, [rip + d_18a5e0]
a_11c8c0:
    lea rsi, [rip + d_185f94]
a_11c8c7:
    call a_11c004
a_11c8cc:
    mov edi, dword ptr [rsp + 0xc]
a_11c8d0:
    lea rdx, [rip + d_18a5d8]
a_11c8d7:
    lea rsi, [rip + d_185f9c]
a_11c8de:
    call a_11c004
a_11c8e3:
    mov edi, dword ptr [rsp + 0xc]
a_11c8e7:
    lea rdx, [rip + d_18a5d0]
a_11c8ee:
    lea rsi, [rip + d_185fa1]
a_11c8f5:
    call a_11c004
a_11c8fa:
    mov edi, dword ptr [rsp + 0xc]
a_11c8fe:
    lea rdx, [rip + d_18a5c8]
a_11c905:
    lea rsi, [rip + d_185fa6]
a_11c90c:
    call a_11c004
a_11c911:
    mov edi, dword ptr [rsp + 0xc]
a_11c915:
    lea rdx, [rip + d_18a5c0]
a_11c91c:
    lea rsi, [rip + d_185fb1]
a_11c923:
    call a_11c004
a_11c928:
    mov edi, dword ptr [rsp + 0xc]
a_11c92c:
    lea rdx, [rip + d_18a5b8]
a_11c933:
    lea rsi, [rip + d_185fbe]
a_11c93a:
    call a_11c004
a_11c93f:
    mov edi, dword ptr [rsp + 0xc]
a_11c943:
    lea rdx, [rip + d_18a5b0]
a_11c94a:
    lea rsi, [rip + d_185fc5]
a_11c951:
    call a_11c004
a_11c956:
    mov edi, dword ptr [rsp + 0xc]
a_11c95a:
    lea rdx, [rip + d_18a5a8]
a_11c961:
    lea rsi, [rip + d_185fcc]
a_11c968:
    call a_11c004
a_11c96d:
    mov edi, dword ptr [rsp + 0xc]
a_11c971:
    lea rdx, [rip + d_18a5a0]
a_11c978:
    lea rsi, [rip + d_185fd5]
a_11c97f:
    call a_11c004
a_11c984:
    mov edi, dword ptr [rsp + 0xc]
a_11c988:
    lea rdx, [rip + d_18a598]
a_11c98f:
    lea rsi, [rip + d_185fdd]
a_11c996:
    call a_11c004
a_11c99b:
    mov edi, dword ptr [rsp + 0xc]
a_11c99f:
    lea rdx, [rip + d_18a590]
a_11c9a6:
    lea rsi, [rip + d_185fe4]
a_11c9ad:
    call a_11c004
a_11c9b2:
    mov edi, dword ptr [rsp + 0xc]
a_11c9b6:
    lea rdx, [rip + d_18a588]
a_11c9bd:
    lea rsi, [rip + d_185fed]
a_11c9c4:
    call a_11c004
a_11c9c9:
    mov edi, dword ptr [rsp + 0xc]
a_11c9cd:
    lea rdx, [rip + d_18a580]
a_11c9d4:
    lea rsi, [rip + d_185ff4]
a_11c9db:
    call a_11c004
a_11c9e0:
    mov edi, dword ptr [rsp + 0xc]
a_11c9e4:
    lea rdx, [rip + d_18a578]
a_11c9eb:
    lea rsi, [rip + d_185ffa]
a_11c9f2:
    call a_11c004
a_11c9f7:
    mov edi, dword ptr [rsp + 0xc]
a_11c9fb:
    lea rdx, [rip + d_18a570]
a_11ca02:
    lea rsi, [rip + d_186002]
a_11ca09:
    call a_11c004
a_11ca0e:
    mov edi, dword ptr [rsp + 0xc]
a_11ca12:
    lea rdx, [rip + d_18a568]
a_11ca19:
    lea rsi, [rip + d_186008]
a_11ca20:
    call a_11c004
a_11ca25:
    mov edi, dword ptr [rsp + 0xc]
a_11ca29:
    lea rdx, [rip + d_18a560]
a_11ca30:
    lea rsi, [rip + d_18600f]
a_11ca37:
    call a_11c004
a_11ca3c:
    mov edi, dword ptr [rsp + 0xc]
a_11ca40:
    lea rdx, [rip + d_18a558]
a_11ca47:
    lea rsi, [rip + d_186014]
a_11ca4e:
    call a_11c004
a_11ca53:
    mov edi, dword ptr [rsp + 0xc]
a_11ca57:
    lea rdx, [rip + d_18a550]
a_11ca5e:
    lea rsi, [rip + d_18601a]
a_11ca65:
    call a_11c004
a_11ca6a:
    mov edi, dword ptr [rsp + 0xc]
a_11ca6e:
    lea rdx, [rip + d_18a548]
a_11ca75:
    lea rsi, [rip + d_186021]
a_11ca7c:
    call a_11c004
a_11ca81:
    mov edi, dword ptr [rsp + 0xc]
a_11ca85:
    lea rdx, [rip + d_18a540]
a_11ca8c:
    lea rsi, [rip + d_186028]
a_11ca93:
    call a_11c004
a_11ca98:
    mov edi, dword ptr [rsp + 0xc]
a_11ca9c:
    lea rdx, [rip + d_18a538]
a_11caa3:
    lea rsi, [rip + d_18602f]
a_11caaa:
    call a_11c004
a_11caaf:
    mov edi, dword ptr [rsp + 0xc]
a_11cab3:
    lea rdx, [rip + d_18a530]
a_11caba:
    lea rsi, [rip + d_186036]
a_11cac1:
    call a_11c004
a_11cac6:
    mov edi, dword ptr [rsp + 0xc]
a_11caca:
    lea rdx, [rip + d_18a528]
a_11cad1:
    lea rsi, [rip + d_18603d]
a_11cad8:
    call a_11c004
a_11cadd:
    mov edi, dword ptr [rsp + 0xc]
a_11cae1:
    lea rdx, [rip + d_18a520]
a_11cae8:
    lea rsi, [rip + d_186044]
a_11caef:
    call a_11c004
a_11caf4:
    mov edi, dword ptr [rsp + 0xc]
a_11caf8:
    lea rdx, [rip + d_18a518]
a_11caff:
    lea rsi, [rip + d_18604b]
a_11cb06:
    call a_11c004
a_11cb0b:
    mov edi, dword ptr [rsp + 0xc]
a_11cb0f:
    lea rdx, [rip + d_18a510]
a_11cb16:
    lea rsi, [rip + d_186055]
a_11cb1d:
    call a_11c004
a_11cb22:
    mov edi, dword ptr [rsp + 0xc]
a_11cb26:
    lea rdx, [rip + d_18a508]
a_11cb2d:
    lea rsi, [rip + d_186057]
a_11cb34:
    call a_11c004
a_11cb39:
    mov edi, dword ptr [rsp + 0xc]
a_11cb3d:
    lea rdx, [rip + d_18a500]
a_11cb44:
    lea rsi, [rip + d_18605c]
a_11cb4b:
    call a_11c004
a_11cb50:
    mov edi, dword ptr [rsp + 0xc]
a_11cb54:
    lea rdx, [rip + d_18a4f8]
a_11cb5b:
    lea rsi, [rip + d_186064]
a_11cb62:
    call a_11c004
a_11cb67:
    mov edi, dword ptr [rsp + 0xc]
a_11cb6b:
    lea rdx, [rip + d_18a4f0]
a_11cb72:
    lea rsi, [rip + d_18606c]
a_11cb79:
    call a_11c004
a_11cb7e:
    mov edi, dword ptr [rsp + 0xc]
a_11cb82:
    lea rdx, [rip + d_18a4e8]
a_11cb89:
    lea rsi, [rip + d_186075]
a_11cb90:
    call a_11c004
a_11cb95:
    mov edi, dword ptr [rsp + 0xc]
a_11cb99:
    lea rdx, [rip + d_18a4e0]
a_11cba0:
    lea rsi, [rip + d_18607d]
a_11cba7:
    call a_11c004
a_11cbac:
    mov edi, dword ptr [rsp + 0xc]
a_11cbb0:
    lea rdx, [rip + d_18a4d8]
a_11cbb7:
    lea rsi, [rip + d_186085]
a_11cbbe:
    call a_11c004
a_11cbc3:
    mov edi, dword ptr [rsp + 0xc]
a_11cbc7:
    lea rdx, [rip + d_18a4d0]
a_11cbce:
    lea rsi, [rip + d_18608e]
a_11cbd5:
    call a_11c004
a_11cbda:
    xor r9d, r9d
a_11cbdd:
    xor r8d, r8d
a_11cbe0:
    xor ecx, ecx
a_11cbe2:
    xor edx, edx
a_11cbe4:
    xor esi, esi
a_11cbe6:
    lea rdi, [rip + d_186095]
a_11cbed:
    call qword ptr [rip + d_18a908]
a_11cbf3:
    lea rdx, [rip + d_18a4c8]
a_11cbfa:
    lea rsi, [rip + d_1860aa]
a_11cc01:
    mov edi, eax
a_11cc03:
    mov dword ptr [rsp + 0xc], eax
a_11cc07:
    call a_11c004
a_11cc0c:
    mov edi, dword ptr [rsp + 0xc]
a_11cc10:
    lea rdx, [rip + d_18a4c0]
a_11cc17:
    lea rsi, [rip + d_1860be]
a_11cc1e:
    call a_11c004
a_11cc23:
    mov edi, dword ptr [rsp + 0xc]
a_11cc27:
    lea rdx, [rip + d_18a4a0]
a_11cc2e:
    lea rsi, [rip + d_1860d2]
a_11cc35:
    call a_11c004
a_11cc3a:
    mov edi, dword ptr [rsp + 0xc]
a_11cc3e:
    lea rdx, [rip + d_18a498]
a_11cc45:
    lea rsi, [rip + d_1860f4]
a_11cc4c:
    call a_11c004
a_11cc51:
    mov edi, dword ptr [rsp + 0xc]
a_11cc55:
    lea rdx, [rip + d_18a490]
a_11cc5c:
    lea rsi, [rip + d_186113]
a_11cc63:
    call a_11c004
a_11cc68:
    mov edi, dword ptr [rsp + 0xc]
a_11cc6c:
    lea rdx, [rip + d_18a488]
a_11cc73:
    lea rsi, [rip + d_186130]
a_11cc7a:
    call a_11c004
a_11cc7f:
    mov edi, dword ptr [rsp + 0xc]
a_11cc83:
    lea rdx, [rip + d_18a480]
a_11cc8a:
    lea rsi, [rip + d_18614d]
a_11cc91:
    call a_11c004
a_11cc96:
    mov edi, dword ptr [rsp + 0xc]
a_11cc9a:
    lea rdx, [rip + d_18a4b8]
a_11cca1:
    lea rsi, [rip + d_186161]
a_11cca8:
    call a_11c004
a_11ccad:
    mov edi, dword ptr [rsp + 0xc]
a_11ccb1:
    lea rdx, [rip + d_18a4b0]
a_11ccb8:
    lea rsi, [rip + d_186174]
a_11ccbf:
    call a_11c004
a_11ccc4:
    mov edi, dword ptr [rsp + 0xc]
a_11ccc8:
    lea rdx, [rip + d_18a4a8]
a_11cccf:
    lea rsi, [rip + d_186187]
a_11ccd6:
    call a_11c004
a_11ccdb:
    mov edi, dword ptr [rsp + 0xc]
a_11ccdf:
    lea rdx, [rip + d_18a478]
a_11cce6:
    lea rsi, [rip + d_18619f]
a_11cced:
    call a_11c004
a_11ccf2:
    mov edi, dword ptr [rsp + 0xc]
a_11ccf6:
    lea rdx, [rip + d_18a470]
a_11ccfd:
    lea rsi, [rip + d_1861b1]
a_11cd04:
    call a_11c004
a_11cd09:
    mov edi, dword ptr [rsp + 0xc]
a_11cd0d:
    lea rdx, [rip + d_18a468]
a_11cd14:
    lea rsi, [rip + d_1861c0]
a_11cd1b:
    call a_11c004
a_11cd20:
    mov edi, dword ptr [rsp + 0xc]
a_11cd24:
    lea rdx, [rip + d_18a460]
a_11cd2b:
    lea rsi, [rip + d_1861d5]
a_11cd32:
    call a_11c004
a_11cd37:
    mov edi, dword ptr [rsp + 0xc]
a_11cd3b:
    lea rdx, [rip + d_18a458]
a_11cd42:
    lea rsi, [rip + d_1861ef]
a_11cd49:
    call a_11c004
a_11cd4e:
    mov edi, dword ptr [rsp + 0xc]
a_11cd52:
    lea rdx, [rip + d_18a450]
a_11cd59:
    lea rsi, [rip + d_186204]
a_11cd60:
    call a_11c004
a_11cd65:
    mov edi, dword ptr [rsp + 0xc]
a_11cd69:
    lea rdx, [rip + d_18a448]
a_11cd70:
    lea rsi, [rip + d_186214]
a_11cd77:
    call a_11c004
a_11cd7c:
    mov edi, dword ptr [rsp + 0xc]
a_11cd80:
    lea rdx, [rip + d_18a440]
a_11cd87:
    lea rsi, [rip + d_186224]
a_11cd8e:
    call a_11c004
a_11cd93:
    mov edi, dword ptr [rsp + 0xc]
a_11cd97:
    lea rdx, [rip + d_18a438]
a_11cd9e:
    lea rsi, [rip + d_186233]
a_11cda5:
    call a_11c004
a_11cdaa:
    mov edi, dword ptr [rsp + 0xc]
a_11cdae:
    lea rdx, [rip + d_18a430]
a_11cdb5:
    lea rsi, [rip + d_186245]
a_11cdbc:
    call a_11c004
a_11cdc1:
    mov edi, dword ptr [rsp + 0xc]
a_11cdc5:
    lea rdx, [rip + d_18a428]
a_11cdcc:
    lea rsi, [rip + d_186265]
a_11cdd3:
    call a_11c004
a_11cdd8:
    mov edi, dword ptr [rsp + 0xc]
a_11cddc:
    lea rdx, [rip + d_18a420]
a_11cde3:
    lea rsi, [rip + d_18627f]
a_11cdea:
    call a_11c004
a_11cdef:
    mov edi, dword ptr [rsp + 0xc]
a_11cdf3:
    lea rdx, [rip + d_18a418]
a_11cdfa:
    lea rsi, [rip + d_186298]
a_11ce01:
    call a_11c004
a_11ce06:
    mov edi, dword ptr [rsp + 0xc]
a_11ce0a:
    lea rdx, [rip + d_18a410]
a_11ce11:
    lea rsi, [rip + d_1862ac]
a_11ce18:
    call a_11c004
a_11ce1d:
    mov edi, dword ptr [rsp + 0xc]
a_11ce21:
    lea rdx, [rip + d_18a408]
a_11ce28:
    lea rsi, [rip + d_1862c1]
a_11ce2f:
    call a_11c004
a_11ce34:
    mov edi, dword ptr [rsp + 0xc]
a_11ce38:
    lea rdx, [rip + d_18a400]
a_11ce3f:
    lea rsi, [rip + d_1862d6]
a_11ce46:
    call a_11c004
a_11ce4b:
    mov edi, dword ptr [rsp + 0xc]
a_11ce4f:
    lea rdx, [rip + d_18a3f8]
a_11ce56:
    lea rsi, [rip + d_1862eb]
a_11ce5d:
    call a_11c004
a_11ce62:
    mov edi, dword ptr [rsp + 0xc]
a_11ce66:
    lea rdx, [rip + d_18a3f0]
a_11ce6d:
    lea rsi, [rip + d_1862ff]
a_11ce74:
    call a_11c004
a_11ce79:
    mov edi, dword ptr [rsp + 0xc]
a_11ce7d:
    lea rdx, [rip + d_18a3e8]
a_11ce84:
    lea rsi, [rip + d_186314]
a_11ce8b:
    call a_11c004
a_11ce90:
    mov edi, dword ptr [rsp + 0xc]
a_11ce94:
    lea rdx, [rip + d_18a3e0]
a_11ce9b:
    lea rsi, [rip + d_18632a]
a_11cea2:
    call a_11c004
a_11cea7:
    mov edi, dword ptr [rsp + 0xc]
a_11ceab:
    lea rdx, [rip + d_18a3d8]
a_11ceb2:
    lea rsi, [rip + d_18634b]
a_11ceb9:
    call a_11c004
a_11cebe:
    mov edi, dword ptr [rsp + 0xc]
a_11cec2:
    lea rdx, [rip + d_18a3d0]
a_11cec9:
    lea rsi, [rip + d_18635d]
a_11ced0:
    call a_11c004
a_11ced5:
    mov edi, dword ptr [rsp + 0xc]
a_11ced9:
    lea rdx, [rip + d_18a3c8]
a_11cee0:
    lea rsi, [rip + d_186379]
a_11cee7:
    call a_11c004
a_11ceec:
    mov edi, dword ptr [rsp + 0xc]
a_11cef0:
    lea rdx, [rip + d_18a3c0]
a_11cef7:
    lea rsi, [rip + d_186383]
a_11cefe:
    call a_11c004
a_11cf03:
    mov edi, dword ptr [rsp + 0xc]
a_11cf07:
    lea rdx, [rip + d_18a3b8]
a_11cf0e:
    lea rsi, [rip + d_186399]
a_11cf15:
    call a_11c004
a_11cf1a:
    mov edi, dword ptr [rsp + 0xc]
a_11cf1e:
    lea rdx, [rip + d_18a3b0]
a_11cf25:
    lea rsi, [rip + d_1863af]
a_11cf2c:
    call a_11c004
a_11cf31:
    mov edi, dword ptr [rsp + 0xc]
a_11cf35:
    lea rdx, [rip + d_18a3a8]
a_11cf3c:
    lea rsi, [rip + d_1863c3]
a_11cf43:
    call a_11c004
a_11cf48:
    xor r9d, r9d
a_11cf4b:
    xor ecx, ecx
a_11cf4d:
    xor r8d, r8d
a_11cf50:
    xor edx, edx
a_11cf52:
    xor esi, esi
a_11cf54:
    lea rdi, [rip + d_1863d6]
a_11cf5b:
    call qword ptr [rip + d_18a908]
a_11cf61:
    lea rdx, [rip + d_18a3a0]
a_11cf68:
    lea rsi, [rip + d_1863e6]
a_11cf6f:
    mov edi, eax
a_11cf71:
    mov dword ptr [rsp + 0xc], eax
a_11cf75:
    call a_11c004
a_11cf7a:
    mov edi, dword ptr [rsp + 0xc]
a_11cf7e:
    lea rdx, [rip + d_18a398]
a_11cf85:
    lea rsi, [rip + d_186417]
a_11cf8c:
    call a_11c004
a_11cf91:
    mov edi, dword ptr [rsp + 0xc]
a_11cf95:
    lea rdx, [rip + d_18a390]
a_11cf9c:
    lea rsi, [rip + d_18643a]
a_11cfa3:
    call a_11c004
a_11cfa8:
    xor r9d, r9d
a_11cfab:
    lea rdi, [rip + d_186460]
a_11cfb2:
    xor r8d, r8d
a_11cfb5:
    xor ecx, ecx
a_11cfb7:
    xor edx, edx
a_11cfb9:
    xor esi, esi
a_11cfbb:
    call qword ptr [rip + d_18a908]
a_11cfc1:
    lea rdx, [rip + d_18a388]
a_11cfc8:
    lea rsi, [rip + d_186477]
a_11cfcf:
    mov edi, eax
a_11cfd1:
    mov dword ptr [rsp + 0xc], eax
a_11cfd5:
    call a_11c004
a_11cfda:
    mov edi, dword ptr [rsp + 0xc]
a_11cfde:
    lea rdx, [rip + d_18a380]
a_11cfe5:
    lea rsi, [rip + d_186497]
a_11cfec:
    call a_11c004
a_11cff1:
    mov edi, dword ptr [rsp + 0xc]
a_11cff5:
    lea rdx, [rip + d_18a378]
a_11cffc:
    lea rsi, [rip + d_1864b7]
a_11d003:
    call a_11c004
a_11d008:
    xor r8d, r8d
a_11d00b:
    xor ecx, ecx
a_11d00d:
    xor r9d, r9d
a_11d010:
    xor edx, edx
a_11d012:
    xor esi, esi
a_11d014:
    lea rdi, [rip + d_1864d5]
a_11d01b:
    call qword ptr [rip + d_18a908]
a_11d021:
    lea rdx, [rip + d_18a798]
a_11d028:
    lea rsi, [rip + d_1864e4]
a_11d02f:
    mov edi, eax
a_11d031:
    mov dword ptr [rsp + 0xc], eax
a_11d035:
    call a_11c004
a_11d03a:
    mov edi, dword ptr [rsp + 0xc]
a_11d03e:
    lea rdx, [rip + d_18a790]
a_11d045:
    lea rsi, [rip + d_1864f1]
a_11d04c:
    call a_11c004
a_11d051:
    mov edi, dword ptr [rsp + 0xc]
a_11d055:
    lea rdx, [rip + d_18a788]
a_11d05c:
    lea rsi, [rip + d_1864fc]
a_11d063:
    call a_11c004
a_11d068:
    mov edi, dword ptr [rsp + 0xc]
a_11d06c:
    lea rdx, [rip + d_18a780]
a_11d073:
    lea rsi, [rip + d_186509]
a_11d07a:
    call a_11c004
a_11d07f:
    mov edi, dword ptr [rsp + 0xc]
a_11d083:
    lea rdx, [rip + d_18a778]
a_11d08a:
    lea rsi, [rip + d_18651a]
a_11d091:
    call a_11c004
a_11d096:
    mov edi, dword ptr [rsp + 0xc]
a_11d09a:
    lea rdx, [rip + d_18a770]
a_11d0a1:
    lea rsi, [rip + d_186527]
a_11d0a8:
    call a_11c004
a_11d0ad:
    mov edi, dword ptr [rsp + 0xc]
a_11d0b1:
    lea rdx, [rip + d_18a768]
a_11d0b8:
    lea rsi, [rip + d_186539]
a_11d0bf:
    call a_11c004
a_11d0c4:
    mov edi, dword ptr [rsp + 0xc]
a_11d0c8:
    lea rdx, [rip + d_18a760]
a_11d0cf:
    lea rsi, [rip + d_186544]
a_11d0d6:
    call a_11c004
a_11d0db:
    mov edi, dword ptr [rsp + 0xc]
a_11d0df:
    lea rdx, [rip + d_18a758]
a_11d0e6:
    lea rsi, [rip + d_186553]
a_11d0ed:
    call a_11c004
a_11d0f2:
    mov edi, dword ptr [rsp + 0xc]
a_11d0f6:
    lea rdx, [rip + d_18a750]
a_11d0fd:
    lea rsi, [rip + d_18655f]
a_11d104:
    call a_11c004
a_11d109:
    mov edi, dword ptr [rsp + 0xc]
a_11d10d:
    lea rdx, [rip + d_18a748]
a_11d114:
    lea rsi, [rip + d_18656b]
a_11d11b:
    call a_11c004
a_11d120:
    mov edi, dword ptr [rsp + 0xc]
a_11d124:
    lea rdx, [rip + d_18a740]
a_11d12b:
    lea rsi, [rip + d_186577]
a_11d132:
    call a_11c004
a_11d137:
    mov edi, dword ptr [rsp + 0xc]
a_11d13b:
    lea rdx, [rip + d_18a738]
a_11d142:
    lea rsi, [rip + d_186586]
a_11d149:
    call a_11c004
a_11d14e:
    mov edi, dword ptr [rsp + 0xc]
a_11d152:
    lea rdx, [rip + d_18a730]
a_11d159:
    lea rsi, [rip + d_186593]
a_11d160:
    call a_11c004
a_11d165:
    mov edi, dword ptr [rsp + 0xc]
a_11d169:
    lea rdx, [rip + d_18a728]
a_11d170:
    lea rsi, [rip + d_1865a8]
a_11d177:
    call a_11c004
a_11d17c:
    mov edi, dword ptr [rsp + 0xc]
a_11d180:
    lea rdx, [rip + d_18a720]
a_11d187:
    lea rsi, [rip + d_1865c0]
a_11d18e:
    call a_11c004
a_11d193:
    mov edi, dword ptr [rsp + 0xc]
a_11d197:
    lea rdx, [rip + d_18a718]
a_11d19e:
    lea rsi, [rip + d_1865d6]
a_11d1a5:
    call a_11c004
a_11d1aa:
    mov edi, dword ptr [rsp + 0xc]
a_11d1ae:
    lea rdx, [rip + d_18a710]
a_11d1b5:
    lea rsi, [rip + d_1865e7]
a_11d1bc:
    call a_11c004
a_11d1c1:
    xor r9d, r9d
a_11d1c4:
    lea rdi, [rip + d_1865f9]
a_11d1cb:
    xor r8d, r8d
a_11d1ce:
    xor ecx, ecx
a_11d1d0:
    xor edx, edx
a_11d1d2:
    xor esi, esi
a_11d1d4:
    call qword ptr [rip + d_18a908]
a_11d1da:
    lea rdx, [rip + d_18a708]
a_11d1e1:
    lea rsi, [rip + d_18660b]
a_11d1e8:
    mov edi, eax
a_11d1ea:
    mov dword ptr [rsp + 0xc], eax
a_11d1ee:
    call a_11c004
a_11d1f3:
    mov edi, dword ptr [rsp + 0xc]
a_11d1f7:
    lea rdx, [rip + d_18a700]
a_11d1fe:
    lea rsi, [rip + d_186619]
a_11d205:
    call a_11c004
a_11d20a:
    mov edi, dword ptr [rsp + 0xc]
a_11d20e:
    lea rdx, [rip + d_18a6f8]
a_11d215:
    lea rsi, [rip + d_186627]
a_11d21c:
    call a_11c004
a_11d221:
    mov edi, dword ptr [rsp + 0xc]
a_11d225:
    lea rdx, [rip + d_18a6f0]
a_11d22c:
    lea rsi, [rip + d_186638]
a_11d233:
    call a_11c004
a_11d238:
    mov edi, dword ptr [rsp + 0xc]
a_11d23c:
    lea rdx, [rip + d_18a6e8]
a_11d243:
    lea rsi, [rip + d_186652]
a_11d24a:
    call a_11c004
a_11d24f:
    mov edi, dword ptr [rsp + 0xc]
a_11d253:
    lea rdx, [rip + d_18a6e0]
a_11d25a:
    lea rsi, [rip + d_18666e]
a_11d261:
    call a_11c004
a_11d266:
    add rsp, 0x18
a_11d26a:
    ret
