/* GoldHEN 2.4b18.14 -- lifted assembly.
 * Generated from the shipped payload by decompile/lift_source.py.
 * Edit instructions here; labels and data symbols are symbolic.
 */
    .include "symbols.inc"
    .intel_syntax noprefix

    .section .k_11dc64, "ax"
    .globl f_sysinfo_goldhen_cracktro_support_toggle_patches
f_sysinfo_goldhen_cracktro_support_toggle_patches:
    .globl a_11dc64
a_11dc64:
    endbr64
a_11dc68:
    push r12
a_11dc6a:
    call a_11bfa7
a_11dc6f:
    xor ecx, ecx
a_11dc71:
    xor edx, edx
a_11dc73:
    lea rsi, [rip + d_11d7a1]
a_11dc7a:
    lea rdi, [rip + d_186b89]
a_11dc81:
    mov qword ptr [rip + d_18a948], rax
a_11dc88:
    call a_11dc18
a_11dc8d:
    xor ecx, ecx
a_11dc8f:
    xor edx, edx
a_11dc91:
    lea rsi, [rip + d_11d7b3]
a_11dc98:
    lea rdi, [rip + d_186b9d]
a_11dc9f:
    call a_11dc18
a_11dca4:
    xor ecx, ecx
a_11dca6:
    xor edx, edx
a_11dca8:
    lea rsi, [rip + d_11d7c5]
a_11dcaf:
    lea rdi, [rip + d_186ba9]
a_11dcb6:
    call a_11dc18
a_11dcbb:
    lea rcx, [rip + d_121562]
a_11dcc2:
    xor r9d, r9d
a_11dcc5:
    xor r8d, r8d
a_11dcc8:
    mov edx, 1
a_11dccd:
    lea rsi, [rip + d_18aa49]
a_11dcd4:
    lea rdi, [rip + d_186bb4]
a_11dcdb:
    call a_11dbbd
a_11dce0:
    lea rcx, [rip + d_1215de]
a_11dce7:
    xor r9d, r9d
a_11dcea:
    xor r8d, r8d
a_11dced:
    mov edx, 1
a_11dcf2:
    lea rsi, [rip + d_18aa48]
a_11dcf9:
    lea rdi, [rip + d_186bca]
a_11dd00:
    call a_11dbbd
a_11dd05:
    lea rcx, [rip + d_1215f4]
a_11dd0c:
    xor r9d, r9d
a_11dd0f:
    xor r8d, r8d
a_11dd12:
    mov edx, 1
a_11dd17:
    lea rsi, [rip + d_18aa4a]
a_11dd1e:
    lea rdi, [rip + d_186be6]
a_11dd25:
    call a_11dbbd
a_11dd2a:
    lea rcx, [rip + d_12160c]
a_11dd31:
    xor r9d, r9d
a_11dd34:
    xor r8d, r8d
a_11dd37:
    mov edx, 1
a_11dd3c:
    lea rsi, [rip + d_18aaa6]
a_11dd43:
    lea rdi, [rip + d_186c0a]
a_11dd4a:
    call a_11dbbd
a_11dd4f:
    xor r9d, r9d
a_11dd52:
    xor r8d, r8d
a_11dd55:
    lea rcx, [rip - 0x28c]
a_11dd5c:
    mov edx, 1
a_11dd61:
    lea rsi, [rip + d_18aaa7]
a_11dd68:
    lea rdi, [rip + d_186c28]
a_11dd6f:
    call a_11dbbd
a_11dd74:
    lea r12, [rip + 0x4f2d]
a_11dd7b:
    xor r9d, r9d
a_11dd7e:
    xor r8d, r8d
a_11dd81:
    mov edx, 1
a_11dd86:
    lea rsi, [rip + d_18aaa8]
a_11dd8d:
    lea rdi, [rip + d_186b67]
a_11dd94:
    mov rcx, r12
a_11dd97:
    call a_11dbbd
a_11dd9c:
    xor r9d, r9d
a_11dd9f:
    xor r8d, r8d
a_11dda2:
    lea rcx, [rip - 0x328]
a_11dda9:
    mov edx, 1
a_11ddae:
    lea rsi, [rip + d_18aa50]
a_11ddb5:
    lea rdi, [rip + d_186c49]
a_11ddbc:
    call a_11dbbd
a_11ddc1:
    xor r9d, r9d
a_11ddc4:
    mov rcx, r12
a_11ddc7:
    xor r8d, r8d
a_11ddca:
    mov edx, 2
a_11ddcf:
    lea rsi, [rip + d_18aa54]
a_11ddd6:
    lea rdi, [rip + d_186b06]
a_11dddd:
    call a_11db62
a_11dde2:
    xor r9d, r9d
a_11dde5:
    xor r8d, r8d
a_11dde8:
    mov rcx, r12
a_11ddeb:
    mov edx, 1
a_11ddf0:
    lea rsi, [rip + d_18aa58]
a_11ddf7:
    lea rdi, [rip + d_186b22]
a_11ddfe:
    call a_11dbbd
a_11de03:
    xor r9d, r9d
a_11de06:
    xor r8d, r8d
a_11de09:
    mov rcx, r12
a_11de0c:
    mov edx, 1
a_11de11:
    lea rsi, [rip + d_18aa64]
a_11de18:
    lea rdi, [rip + d_186b4c]
a_11de1f:
    call a_11dbbd
a_11de24:
    lea rcx, [rip + d_118ace]
a_11de2b:
    xor r9d, r9d
a_11de2e:
    xor r8d, r8d
a_11de31:
    mov edx, 2
a_11de36:
    lea rsi, [rip + d_18a2a8]
a_11de3d:
    lea rdi, [rip + d_186c66]
a_11de44:
    call a_11db62
a_11de49:
    xor r9d, r9d
a_11de4c:
    xor r8d, r8d
a_11de4f:
    lea rcx, [rip - 0x432]
a_11de56:
    mov edx, 1
a_11de5b:
    lea rsi, [rip + d_18aa65]
a_11de62:
    lea rdi, [rip + d_186abe]
a_11de69:
    call a_11dbbd
a_11de6e:
    xor r9d, r9d
a_11de71:
    xor r8d, r8d
a_11de74:
    lea rcx, [rip - 0x4e2]
a_11de7b:
    mov edx, 1
a_11de80:
    lea rsi, [rip + d_18aa67]
a_11de87:
    lea rdi, [rip + d_186c88]
a_11de8e:
    call a_11dbbd
a_11de93:
    xor r9d, r9d
a_11de96:
    xor r8d, r8d
a_11de99:
    lea rcx, [rip - 0x558]
a_11dea0:
    mov edx, 1
a_11dea5:
    lea rsi, [rip + d_18aa80]
a_11deac:
    lea rdi, [rip + d_1868fc]
a_11deb3:
    call a_11dbbd
a_11deb8:
    xor r9d, r9d
a_11debb:
    xor r8d, r8d
a_11debe:
    lea rcx, [rip - 0x5ce]
a_11dec5:
    mov edx, 1
a_11deca:
    lea rsi, [rip + d_18aa81]
a_11ded1:
    lea rdi, [rip + d_1868ce]
a_11ded8:
    call a_11dbbd
a_11dedd:
    xor r9d, r9d
a_11dee0:
    xor r8d, r8d
a_11dee3:
    xor esi, esi
a_11dee5:
    lea rcx, [rip + d_11d7d7]
a_11deec:
    mov edx, 5
a_11def1:
    lea rdi, [rip + d_186cb1]
a_11def8:
    call a_11db07
a_11defd:
    xor r9d, r9d
a_11df00:
    xor r8d, r8d
a_11df03:
    mov rcx, r12
a_11df06:
    mov edx, 2
a_11df0b:
    lea rsi, [rip + d_18aa84]
a_11df12:
    lea rdi, [rip + d_186ccb]
a_11df19:
    call a_11db62
a_11df1e:
    mov rcx, r12
a_11df21:
    xor r9d, r9d
a_11df24:
    xor r8d, r8d
a_11df27:
    mov edx, 2
a_11df2c:
    lea rsi, [rip + d_18aa88]
a_11df33:
    lea rdi, [rip + d_186cf5]
a_11df3a:
    call a_11db62
a_11df3f:
    xor r9d, r9d
a_11df42:
    xor r8d, r8d
a_11df45:
    lea rcx, [rip - 0x6a6]
a_11df4c:
    mov edx, 1
a_11df51:
    lea rsi, [rip + d_18aa8c]
a_11df58:
    lea rdi, [rip + d_1868a3]
a_11df5f:
    call a_11dbbd
a_11df64:
    xor r9d, r9d
a_11df67:
    xor r8d, r8d
a_11df6a:
    mov rcx, r12
a_11df6d:
    mov edx, 2
a_11df72:
    lea rsi, [rip + d_18aa90]
a_11df79:
    lea rdi, [rip + d_186d22]
a_11df80:
    call a_11db62
a_11df85:
    xor r9d, r9d
a_11df88:
    xor r8d, r8d
a_11df8b:
    xor esi, esi
a_11df8d:
    lea rcx, [rip + d_11d7e0]
a_11df94:
    mov edx, 5
a_11df99:
    lea rdi, [rip + d_186d4d]
a_11dfa0:
    call a_11db07
a_11dfa5:
    xor r9d, r9d
a_11dfa8:
    xor r8d, r8d
a_11dfab:
    mov rcx, r12
a_11dfae:
    mov edx, 2
a_11dfb3:
    lea rsi, [rip + d_18aaa0]
a_11dfba:
    lea rdi, [rip + d_186d68]
a_11dfc1:
    call a_11db62
a_11dfc6:
    xor r9d, r9d
a_11dfc9:
    xor r8d, r8d
a_11dfcc:
    mov rcx, r12
a_11dfcf:
    mov edx, 1
a_11dfd4:
    lea rsi, [rip + d_18aa9c]
a_11dfdb:
    lea rdi, [rip + d_186d89]
a_11dfe2:
    call a_11dbbd
a_11dfe7:
    xor r9d, r9d
a_11dfea:
    xor r8d, r8d
a_11dfed:
    mov rcx, r12
a_11dff0:
    mov edx, 1
a_11dff5:
    lea rsi, [rip + d_18aa9d]
a_11dffc:
    lea rdi, [rip + d_186db9]
a_11e003:
    call a_11dbbd
a_11e008:
    xor r9d, r9d
a_11e00b:
    xor r8d, r8d
a_11e00e:
    mov rcx, r12
a_11e011:
    mov edx, 1
a_11e016:
    lea rsi, [rip + d_18aa9e]
a_11e01d:
    lea rdi, [rip + d_186de0]
a_11e024:
    call a_11dbbd
a_11e029:
    xor r9d, r9d
a_11e02c:
    xor r8d, r8d
a_11e02f:
    mov rcx, r12
a_11e032:
    mov edx, 1
a_11e037:
    lea rsi, [rip + d_18aaa4]
a_11e03e:
    lea rdi, [rip + d_186e07]
a_11e045:
    call a_11dbbd
a_11e04a:
    xor r9d, r9d
a_11e04d:
    xor r8d, r8d
a_11e050:
    mov rcx, r12
a_11e053:
    mov edx, 1
a_11e058:
    lea rsi, [rip + d_18aa66]
a_11e05f:
    lea rdi, [rip + d_186ae2]
a_11e066:
    call a_11dbbd
a_11e06b:
    xor r8d, r8d
a_11e06e:
    mov rcx, r12
a_11e071:
    xor r9d, r9d
a_11e074:
    mov edx, 1
a_11e079:
    lea rsi, [rip + d_18aa68]
a_11e080:
    lea rdi, [rip + d_18691f]
a_11e087:
    call a_11dbbd
a_11e08c:
    xor r9d, r9d
a_11e08f:
    mov rcx, r12
a_11e092:
    xor r8d, r8d
a_11e095:
    mov edx, 1
a_11e09a:
    lea rsi, [rip + d_18aa69]
a_11e0a1:
    lea rdi, [rip + d_186952]
a_11e0a8:
    call a_11dbbd
a_11e0ad:
    xor r9d, r9d
a_11e0b0:
    xor r8d, r8d
a_11e0b3:
    mov rcx, r12
a_11e0b6:
    mov edx, 1
a_11e0bb:
    lea rsi, [rip + d_18aa6a]
a_11e0c2:
    lea rdi, [rip + d_186986]
a_11e0c9:
    call a_11dbbd
a_11e0ce:
    xor r9d, r9d
a_11e0d1:
    xor r8d, r8d
a_11e0d4:
    mov rcx, r12
a_11e0d7:
    mov edx, 1
a_11e0dc:
    lea rsi, [rip + d_18aa6b]
a_11e0e3:
    lea rdi, [rip + d_1869b9]
a_11e0ea:
    call a_11dbbd
a_11e0ef:
    xor r9d, r9d
a_11e0f2:
    xor r8d, r8d
a_11e0f5:
    mov rcx, r12
a_11e0f8:
    mov edx, 1
a_11e0fd:
    lea rsi, [rip + d_18aa6c]
a_11e104:
    lea rdi, [rip + d_1869f0]
a_11e10b:
    call a_11dbbd
a_11e110:
    xor r9d, r9d
a_11e113:
    xor r8d, r8d
a_11e116:
    mov rcx, r12
a_11e119:
    mov edx, 1
a_11e11e:
    lea rsi, [rip + d_18aa6d]
a_11e125:
    lea rdi, [rip + d_186a22]
a_11e12c:
    call a_11dbbd
a_11e131:
    xor r9d, r9d
a_11e134:
    xor r8d, r8d
a_11e137:
    mov rcx, r12
a_11e13a:
    mov edx, 1
a_11e13f:
    lea rsi, [rip + d_18aa6e]
a_11e146:
    lea rdi, [rip + d_186a54]
a_11e14d:
    call a_11dbbd
a_11e152:
    xor r9d, r9d
a_11e155:
    xor r8d, r8d
a_11e158:
    mov rcx, r12
a_11e15b:
    mov edx, 1
a_11e160:
    lea rsi, [rip + d_18aa6f]
a_11e167:
    lea rdi, [rip + d_186a8a]
a_11e16e:
    call a_11dbbd
a_11e173:
    xor r9d, r9d
a_11e176:
    xor r8d, r8d
a_11e179:
    lea rcx, [rip + d_11d86d]
a_11e180:
    mov edx, 2
a_11e185:
    lea rsi, [rip + d_18aa70]
a_11e18c:
    lea rdi, [rip + d_186e2e]
a_11e193:
    call a_11db62
a_11e198:
    xor r9d, r9d
a_11e19b:
    xor r8d, r8d
a_11e19e:
    lea rcx, [rip + d_11d834]
a_11e1a5:
    mov edx, 2
a_11e1aa:
    lea rsi, [rip + d_18aa74]
a_11e1b1:
    lea rdi, [rip + d_186e54]
a_11e1b8:
    call a_11db62
a_11e1bd:
    xor r9d, r9d
a_11e1c0:
    xor r8d, r8d
a_11e1c3:
    lea rcx, [rip - 0x9cd]
a_11e1ca:
    mov edx, 1
a_11e1cf:
    lea rsi, [rip + d_18aa78]
a_11e1d6:
    lea rdi, [rip + d_186e78]
a_11e1dd:
    call a_11dbbd
a_11e1e2:
    lea rcx, [rip + d_11a31e]
a_11e1e9:
    xor r9d, r9d
a_11e1ec:
    xor r8d, r8d
a_11e1ef:
    mov edx, 2
a_11e1f4:
    lea rsi, [rip + d_18aa7c]
a_11e1fb:
    lea rdi, [rip + d_186879]
a_11e202:
    call a_11db62
a_11e207:
    mov rcx, r12
a_11e20a:
    xor r9d, r9d
a_11e20d:
    xor r8d, r8d
a_11e210:
    mov edx, 2
a_11e215:
    lea rsi, [rip + d_18aa98]
a_11e21c:
    lea rdi, [rip + d_186ea2]
a_11e223:
    call a_11db62
a_11e228:
    mov rcx, r12
a_11e22b:
    xor r9d, r9d
a_11e22e:
    xor r8d, r8d
a_11e231:
    mov edx, 1
a_11e236:
    lea rsi, [rip + d_18aaa5]
a_11e23d:
    lea rdi, [rip + d_186ec4]
a_11e244:
    call a_11dbbd
a_11e249:
    mov rcx, r12
a_11e24c:
    xor r9d, r9d
a_11e24f:
    xor r8d, r8d
a_11e252:
    mov edx, 2
a_11e257:
    lea rsi, [rip + d_18aa5c]
a_11e25e:
    lea rdi, [rip + d_186eeb]
a_11e265:
    call a_11db62
a_11e26a:
    mov rcx, r12
a_11e26d:
    xor r9d, r9d
a_11e270:
    xor r8d, r8d
a_11e273:
    mov edx, 2
a_11e278:
    lea rsi, [rip + d_18aa60]
a_11e27f:
    lea rdi, [rip + d_186f15]
a_11e286:
    call a_11db62
a_11e28b:
    xor r9d, r9d
a_11e28e:
    xor r8d, r8d
a_11e291:
    lea rcx, [rip + d_11d7e9]
a_11e298:
    mov edx, 5
a_11e29d:
    xor esi, esi
a_11e29f:
    lea rdi, [rip + d_186f42]
a_11e2a6:
    call a_11db07
a_11e2ab:
    xor r9d, r9d
a_11e2ae:
    xor r8d, r8d
a_11e2b1:
    lea rcx, [rip + d_11d7f2]
a_11e2b8:
    mov edx, 5
a_11e2bd:
    xor esi, esi
a_11e2bf:
    lea rdi, [rip + d_186f5c]
a_11e2c6:
    call a_11db07
a_11e2cb:
    xor r9d, r9d
a_11e2ce:
    xor r8d, r8d
a_11e2d1:
    lea rcx, [rip + d_11d798]
a_11e2d8:
    mov edx, 1
a_11e2dd:
    lea rsi, [rip + d_18aaa9]
a_11e2e4:
    lea rdi, [rip + d_186f77]
a_11e2eb:
    call a_11dbbd
a_11e2f0:
    mov rcx, r12
a_11e2f3:
    pop r12
a_11e2f5:
    xor r9d, r9d
a_11e2f8:
    xor r8d, r8d
a_11e2fb:
    mov edx, 2
a_11e300:
    lea rsi, [rip + d_18aaac]
a_11e307:
    lea rdi, [rip + d_186f96]
a_11e30e:
    jmp a_11db62
