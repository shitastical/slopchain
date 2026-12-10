#!/bin/bash
set -u
ok=0; tot=0
gcc $CFLAGS -fcf-protection=full -c /w/src/000.c -o /w/000.o 2>/dev/null || { echo '000 COMPILE_FAIL'; continue; }
ld -o /w/000.elf /w/000.o -T /w/000.ld --defsym g=0x19c780 --defsym saved=0x19c6c0 --defsym handler=0x100005 2>/dev/null || { echo '000 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/000.elf /w/000.bin 2>/dev/null || { echo '000 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/000.bin /w/target/000.bin; then ok=$((ok+1)); echo '000 MATCH cr0_slot_patch'; else echo '000 DIFF cr0_slot_patch'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/001.c -o /w/001.o 2>/dev/null || { echo '001 COMPILE_FAIL'; continue; }
ld -o /w/001.elf /w/001.o -T /w/001.ld --defsym gp=0x19c758 2>/dev/null || { echo '001 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/001.elf /w/001.bin 2>/dev/null || { echo '001 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/001.bin /w/target/001.bin; then ok=$((ok+1)); echo '001 MATCH list_find'; else echo '001 DIFF list_find'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/002.c -o /w/002.o 2>/dev/null || { echo '002 COMPILE_FAIL'; continue; }
ld -o /w/002.elf /w/002.o -T /w/002.ld --defsym GETSELF=0x19c820 2>/dev/null || { echo '002 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/002.elf /w/002.bin 2>/dev/null || { echo '002 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/002.bin /w/target/002.bin; then ok=$((ok+1)); echo '002 MATCH is_fself'; else echo '002 DIFF is_fself'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/003.c -o /w/003.o 2>/dev/null || { echo '003 COMPILE_FAIL'; continue; }
ld -o /w/003.elf /w/003.o -T /w/003.ld --defsym g=0x103e16 2>/dev/null || { echo '003 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/003.elf /w/003.bin 2>/dev/null || { echo '003 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/003.bin /w/target/003.bin; then ok=$((ok+1)); echo '003 MATCH tail_pair_args'; else echo '003 DIFF tail_pair_args'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/004.c -o /w/004.o 2>/dev/null || { echo '004 COMPILE_FAIL'; continue; }
ld -o /w/004.elf /w/004.o -T /w/004.ld --defsym g=0x103e75 2>/dev/null || { echo '004 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/004.elf /w/004.bin 2>/dev/null || { echo '004 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/004.bin /w/target/004.bin; then ok=$((ok+1)); echo '004 MATCH protect_process_memory_handler'; else echo '004 DIFF protect_process_memory_handler'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/005.c -o /w/005.o 2>/dev/null || { echo '005 COMPILE_FAIL'; continue; }
ld -o /w/005.elf /w/005.o -T /w/005.ld --defsym g=0x1050a9 2>/dev/null || { echo '005 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/005.elf /w/005.bin 2>/dev/null || { echo '005 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/005.bin /w/target/005.bin; then ok=$((ok+1)); echo '005 MATCH tail_pair_args'; else echo '005 DIFF tail_pair_args'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/006.c -o /w/006.o 2>/dev/null || { echo '006 COMPILE_FAIL'; continue; }
ld -o /w/006.elf /w/006.o -T /w/006.ld --defsym g=0x104fc3 2>/dev/null || { echo '006 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/006.elf /w/006.bin 2>/dev/null || { echo '006 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/006.bin /w/target/006.bin; then ok=$((ok+1)); echo '006 MATCH tail_pair_args'; else echo '006 DIFF tail_pair_args'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/007.c -o /w/007.o 2>/dev/null || { echo '007 COMPILE_FAIL'; continue; }
ld -o /w/007.elf /w/007.o -T /w/007.ld --defsym g=0x102534 2>/dev/null || { echo '007 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/007.elf /w/007.bin 2>/dev/null || { echo '007 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/007.bin /w/target/007.bin; then ok=$((ok+1)); echo '007 MATCH call_wrapper'; else echo '007 DIFF call_wrapper'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/008.c -o /w/008.o 2>/dev/null || { echo '008 COMPILE_FAIL'; continue; }
ld -o /w/008.elf /w/008.o -T /w/008.ld --defsym g=0x1038a4 2>/dev/null || { echo '008 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/008.elf /w/008.bin 2>/dev/null || { echo '008 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/008.bin /w/target/008.bin; then ok=$((ok+1)); echo '008 MATCH call_wrapper'; else echo '008 DIFF call_wrapper'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/009.c -o /w/009.o 2>/dev/null || { echo '009 COMPILE_FAIL'; continue; }
ld -o /w/009.elf /w/009.o -T /w/009.ld --defsym ALLOC=0x113e99 --defsym EXTRACT=0x103604 --defsym memcpy=0x19c970 --defsym DEALLOC=0x113eb1 2>/dev/null || { echo '009 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/009.elf /w/009.bin 2>/dev/null || { echo '009 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/009.bin /w/target/009.bin; then ok=$((ok+1)); echo '009 MATCH fill_app_info'; else echo '009 DIFF fill_app_info'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/010.c -o /w/010.o 2>/dev/null || { echo '010 COMPILE_FAIL'; continue; }
ld -o /w/010.elf /w/010.o -T /w/010.ld --defsym h=0x103c33 2>/dev/null || { echo '010 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/010.elf /w/010.bin 2>/dev/null || { echo '010 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/010.bin /w/target/010.bin; then ok=$((ok+1)); echo '010 MATCH guard_forward6'; else echo '010 DIFF guard_forward6'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/011.c -o /w/011.o 2>/dev/null || { echo '011 COMPILE_FAIL'; continue; }
ld -o /w/011.elf /w/011.o -T /w/011.ld --defsym strlen=0x19c950 --defsym FIND=0x103965 --defsym LOAD=0x104425 2>/dev/null || { echo '011 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/011.elf /w/011.bin 2>/dev/null || { echo '011 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/011.bin /w/target/011.bin; then ok=$((ok+1)); echo '011 MATCH load_prx'; else echo '011 DIFF load_prx'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/012.c -o /w/012.o 2>/dev/null || { echo '012 COMPILE_FAIL'; continue; }
ld -o /w/012.elf /w/012.o -T /w/012.ld --defsym h0=0x19c950 --defsym h1=0x103965 --defsym h2=0x1046d5 2>/dev/null || { echo '012 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/012.elf /w/012.bin 2>/dev/null || { echo '012 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/012.bin /w/target/012.bin; then ok=$((ok+1)); echo '012 MATCH guard_map3'; else echo '012 DIFF guard_map3'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/013.c -o /w/013.o 2>/dev/null || { echo '013 COMPILE_FAIL'; continue; }
ld -o /w/013.elf /w/013.o -T /w/013.ld --defsym base=0x19c780 --defsym memset_=0x19c968 2>/dev/null || { echo '013 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/013.elf /w/013.bin 2>/dev/null || { echo '013 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/013.bin /w/target/013.bin; then ok=$((ok+1)); echo '013 MATCH array_slot_init'; else echo '013 DIFF array_slot_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/014.c -o /w/014.o 2>/dev/null || { echo '014 COMPILE_FAIL'; continue; }
ld -o /w/014.elf /w/014.o -T /w/014.ld --defsym SET=0x102410 --defsym KEXEC=0x19c760 --defsym STATE=0x19c630 --defsym H1=0x101765 --defsym H2=0x10182c --defsym H3=0x101ea9 --defsym H4=0x101956 --defsym H5=0x1021f7 --defsym H6=0x102375 2>/dev/null || { echo '014 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/014.elf /w/014.bin 2>/dev/null || { echo '014 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/014.bin /w/target/014.bin; then ok=$((ok+1)); echo '014 MATCH install_custom_syscalls'; else echo '014 DIFF install_custom_syscalls'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/015.c -o /w/015.o 2>/dev/null || { echo '015 COMPILE_FAIL'; continue; }
ld -o /w/015.elf /w/015.o -T /w/015.ld --defsym KSDK=0x113c33 --defsym pause=0x19c948 --defsym SYSCALL=0x105cc6 --defsym FAKEPKG=0x100945 --defsym FAKESELF=0x100f92 --defsym SHELLCORE=0x102a4d --defsym CUSTOM=0x10244e --defsym INSTPAT=0x103306 --defsym NOTIFY=0x113c51 --defsym KLOG=0x1032c4 --defsym FTP=0x10325a --defsym PAYLOAD=0x10328f --defsym MENU=0x1031af --defsym PRELOAD=0x1001dd --defsym printf=0x19c990 --defsym GOLD=0x19aca9 --defsym LOADED=0x19acb1 --defsym DONE=0x19acdc 2>/dev/null || { echo '015 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/015.elf /w/015.bin 2>/dev/null || { echo '015 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/015.bin /w/target/015.bin; then ok=$((ok+1)); echo '015 MATCH goldhen_init'; else echo '015 DIFF goldhen_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/016.c -o /w/016.o 2>/dev/null || { echo '016 COMPILE_FAIL'; continue; }
ld -o /w/016.elf /w/016.o -T /w/016.ld --defsym s1=0x19ad94 --defsym s2=0x113ee8 --defsym lookup=0x103965 --defsym h=0x1050a9 2>/dev/null || { echo '016 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/016.elf /w/016.bin 2>/dev/null || { echo '016 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/016.bin /w/target/016.bin; then ok=$((ok+1)); echo '016 MATCH lookup_string_pair_shift'; else echo '016 DIFF lookup_string_pair_shift'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/017.c -o /w/017.o 2>/dev/null || { echo '017 COMPILE_FAIL'; continue; }
ld -o /w/017.elf /w/017.o -T /w/017.ld --defsym s1=0x19ae4a --defsym s2=0x18c184 --defsym n=0x193e44 --defsym lookup=0x103965 --defsym h=0x104a69 2>/dev/null || { echo '017 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/017.elf /w/017.bin 2>/dev/null || { echo '017 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/017.bin /w/target/017.bin; then ok=$((ok+1)); echo '017 MATCH lookup_global_shift4d'; else echo '017 DIFF lookup_global_shift4d'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/018.c -o /w/018.o 2>/dev/null || { echo '018 COMPILE_FAIL'; continue; }
ld -o /w/018.elf /w/018.o -T /w/018.ld --defsym s1=0x19ae4a --defsym s2=0x196a94 --defsym n=0x1992e8 --defsym lookup=0x103965 --defsym h=0x104a69 2>/dev/null || { echo '018 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/018.elf /w/018.bin 2>/dev/null || { echo '018 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/018.bin /w/target/018.bin; then ok=$((ok+1)); echo '018 MATCH lookup_global_shift9b'; else echo '018 DIFF lookup_global_shift9b'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/019.c -o /w/019.o 2>/dev/null || { echo '019 COMPILE_FAIL'; continue; }
ld -o /w/019.elf /w/019.o -T /w/019.ld --defsym s1=0x19ae4a --defsym s2=0x1992ec --defsym n=0x19a4fc --defsym lookup=0x103965 --defsym h=0x104a69 2>/dev/null || { echo '019 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/019.elf /w/019.bin 2>/dev/null || { echo '019 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/019.bin /w/target/019.bin; then ok=$((ok+1)); echo '019 MATCH lookup_global_zero_pair'; else echo '019 DIFF lookup_global_zero_pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/020.c -o /w/020.o 2>/dev/null || { echo '020 COMPILE_FAIL'; continue; }
ld -o /w/020.elf /w/020.o -T /w/020.ld --defsym h=0x102eee --defsym g=0x103078 2>/dev/null || { echo '020 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/020.elf /w/020.bin 2>/dev/null || { echo '020 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/020.bin /w/target/020.bin; then ok=$((ok+1)); echo '020 MATCH unprototyped_pair'; else echo '020 DIFF unprototyped_pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/021.c -o /w/021.o 2>/dev/null || { echo '021 COMPILE_FAIL'; continue; }
ld -o /w/021.elf /w/021.o -T /w/021.ld --defsym f1=0x102695 --defsym f2=0x1032f2 --defsym g=0x1136ca --defsym cb=0x1031d9 --defsym name=0x19ae5e 2>/dev/null || { echo '021 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/021.elf /w/021.bin 2>/dev/null || { echo '021 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/021.bin /w/target/021.bin; then ok=$((ok+1)); echo '021 MATCH init_calls_then_process_exec'; else echo '021 DIFF init_calls_then_process_exec'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/022.c -o /w/022.o 2>/dev/null || { echo '022 COMPILE_FAIL'; continue; }
ld -o /w/022.elf /w/022.o -T /w/022.ld --defsym ALLOC=0x113e99 --defsym LSEEK=0x105c09 --defsym READ=0x10586a 2>/dev/null || { echo '022 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/022.elf /w/022.bin 2>/dev/null || { echo '022 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/022.bin /w/target/022.bin; then ok=$((ok+1)); echo '022 MATCH read_pkg_entry_to_buffer'; else echo '022 DIFF read_pkg_entry_to_buffer'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/023.c -o /w/023.o 2>/dev/null || { echo '023 COMPILE_FAIL'; continue; }
ld -o /w/023.elf /w/023.o -T /w/023.ld --defsym g=0x19c788 2>/dev/null || { echo '023 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/023.elf /w/023.bin 2>/dev/null || { echo '023 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/023.bin /w/target/023.bin; then ok=$((ok+1)); echo '023 MATCH node_list_find_key'; else echo '023 DIFF node_list_find_key'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/024.c -o /w/024.o 2>/dev/null || { echo '024 COMPILE_FAIL'; continue; }
ld -o /w/024.elf /w/024.o -T /w/024.ld --defsym g=0x103c33 2>/dev/null || { echo '024 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/024.elf /w/024.bin 2>/dev/null || { echo '024 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/024.bin /w/target/024.bin; then ok=$((ok+1)); echo '024 MATCH tail_zero6'; else echo '024 DIFF tail_zero6'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/025.c -o /w/025.o 2>/dev/null || { echo '025 COMPILE_FAIL'; continue; }
ld -o /w/025.elf /w/025.o -T /w/025.ld --defsym g=0x103c33 2>/dev/null || { echo '025 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/025.elf /w/025.bin 2>/dev/null || { echo '025 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/025.bin /w/target/025.bin; then ok=$((ok+1)); echo '025 MATCH tail_one6'; else echo '025 DIFF tail_one6'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/026.c -o /w/026.o 2>/dev/null || { echo '026 COMPILE_FAIL'; continue; }
ld -o /w/026.elf /w/026.o -T /w/026.ld --defsym h1=0x19c8e8 --defsym h2=0x19c908 --defsym h3=0x19c8e0 2>/dev/null || { echo '026 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/026.elf /w/026.bin 2>/dev/null || { echo '026 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/026.bin /w/target/026.bin; then ok=$((ok+1)); echo '026 MATCH locked_map3'; else echo '026 DIFF locked_map3'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/027.c -o /w/027.o 2>/dev/null || { echo '027 COMPILE_FAIL'; continue; }
ld -o /w/027.elf /w/027.o -T /w/027.ld --defsym h=0x19c900 2>/dev/null || { echo '027 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/027.elf /w/027.bin 2>/dev/null || { echo '027 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/027.bin /w/target/027.bin; then ok=$((ok+1)); echo '027 MATCH locked_map_retry'; else echo '027 DIFF locked_map_retry'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/028.c -o /w/028.o 2>/dev/null || { echo '028 COMPILE_FAIL'; continue; }
ld -o /w/028.elf /w/028.o -T /w/028.ld  2>/dev/null || { echo '028 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/028.elf /w/028.bin 2>/dev/null || { echo '028 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/028.bin /w/target/028.bin; then ok=$((ok+1)); echo '028 MATCH payload_classify'; else echo '028 DIFF payload_classify'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/029.c -o /w/029.o 2>/dev/null || { echo '029 COMPILE_FAIL'; continue; }
ld -o /w/029.elf /w/029.o -T /w/029.ld --defsym g=0x10497c 2>/dev/null || { echo '029 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/029.elf /w/029.bin 2>/dev/null || { echo '029 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/029.bin /w/target/029.bin; then ok=$((ok+1)); echo '029 MATCH tail_zero5'; else echo '029 DIFF tail_zero5'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/030.c -o /w/030.o 2>/dev/null || { echo '030 COMPILE_FAIL'; continue; }
ld -o /w/030.elf /w/030.o -T /w/030.ld --defsym g=0x105178 2>/dev/null || { echo '030 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/030.elf /w/030.bin 2>/dev/null || { echo '030 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/030.bin /w/target/030.bin; then ok=$((ok+1)); echo '030 MATCH tail_void'; else echo '030 DIFF tail_void'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/031.c -o /w/031.o 2>/dev/null || { echo '031 COMPILE_FAIL'; continue; }
ld -o /w/031.elf /w/031.o -T /w/031.ld --defsym fn=0x19c6f0 2>/dev/null || { echo '031 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/031.elf /w/031.bin 2>/dev/null || { echo '031 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/031.bin /w/target/031.bin; then ok=$((ok+1)); echo '031 MATCH syscall_wrapper_tls'; else echo '031 DIFF syscall_wrapper_tls'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/032.c -o /w/032.o 2>/dev/null || { echo '032 COMPILE_FAIL'; continue; }
ld -o /w/032.elf /w/032.o -T /w/032.ld --defsym fn=0x19c718 2>/dev/null || { echo '032 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/032.elf /w/032.bin 2>/dev/null || { echo '032 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/032.bin /w/target/032.bin; then ok=$((ok+1)); echo '032 MATCH syscall_wrapper_tls'; else echo '032 DIFF syscall_wrapper_tls'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/033.c -o /w/033.o 2>/dev/null || { echo '033 COMPILE_FAIL'; continue; }
ld -o /w/033.elf /w/033.o -T /w/033.ld --defsym fn=0x19c708 2>/dev/null || { echo '033 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/033.elf /w/033.bin 2>/dev/null || { echo '033 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/033.bin /w/target/033.bin; then ok=$((ok+1)); echo '033 MATCH syscall_wrapper_tls'; else echo '033 DIFF syscall_wrapper_tls'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/034.c -o /w/034.o 2>/dev/null || { echo '034 COMPILE_FAIL'; continue; }
ld -o /w/034.elf /w/034.o -T /w/034.ld --defsym src=0x19c780 --defsym g0=0x19c6f0 --defsym g1=0x19c718 --defsym g2=0x19c708 --defsym g3=0x19c6d0 --defsym g4=0x19c6e8 --defsym g5=0x19c6f8 --defsym g6=0x19c700 --defsym g7=0x19c710 --defsym g8=0x19c6c8 --defsym g9=0x19c720 --defsym g10=0x19c6e0 --defsym g11=0x19c6d8 2>/dev/null || { echo '034 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/034.elf /w/034.bin 2>/dev/null || { echo '034 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/034.bin /w/target/034.bin; then ok=$((ok+1)); echo '034 MATCH copy_global_fields'; else echo '034 DIFF copy_global_fields'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/035.c -o /w/035.o 2>/dev/null || { echo '035 COMPILE_FAIL'; continue; }
ld -o /w/035.elf /w/035.o -T /w/035.ld  2>/dev/null || { echo '035 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/035.elf /w/035.bin 2>/dev/null || { echo '035 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/035.bin /w/target/035.bin; then ok=$((ok+1)); echo '035 MATCH init_packed'; else echo '035 DIFF init_packed'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/036.c -o /w/036.o 2>/dev/null || { echo '036 COMPILE_FAIL'; continue; }
ld -o /w/036.elf /w/036.o -T /w/036.ld  2>/dev/null || { echo '036 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/036.elf /w/036.bin 2>/dev/null || { echo '036 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/036.bin /w/target/036.bin; then ok=$((ok+1)); echo '036 MATCH strrchr_loop'; else echo '036 DIFF strrchr_loop'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/037.c -o /w/037.o 2>/dev/null || { echo '037 COMPILE_FAIL'; continue; }
ld -o /w/037.elf /w/037.o -T /w/037.ld  2>/dev/null || { echo '037 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/037.elf /w/037.bin 2>/dev/null || { echo '037 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/037.bin /w/target/037.bin; then ok=$((ok+1)); echo '037 MATCH basename_after_last_slash'; else echo '037 DIFF basename_after_last_slash'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/038.c -o /w/038.o 2>/dev/null || { echo '038 COMPILE_FAIL'; continue; }
ld -o /w/038.elf /w/038.o -T /w/038.ld --defsym c10=0x19afc8 --defsym f10=0x19afd0 2>/dev/null || { echo '038 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/038.elf /w/038.bin 2>/dev/null || { echo '038 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/038.bin /w/target/038.bin; then ok=$((ok+1)); echo '038 MATCH parse_fixed_decimal'; else echo '038 DIFF parse_fixed_decimal'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/039.c -o /w/039.o 2>/dev/null || { echo '039 COMPILE_FAIL'; continue; }
ld -o /w/039.elf /w/039.o -T /w/039.ld  2>/dev/null || { echo '039 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/039.elf /w/039.bin 2>/dev/null || { echo '039 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/039.bin /w/target/039.bin; then ok=$((ok+1)); echo '039 MATCH memcpy_loop'; else echo '039 DIFF memcpy_loop'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/040.c -o /w/040.o 2>/dev/null || { echo '040 COMPILE_FAIL'; continue; }
ld -o /w/040.elf /w/040.o -T /w/040.ld  2>/dev/null || { echo '040 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/040.elf /w/040.bin 2>/dev/null || { echo '040 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/040.bin /w/target/040.bin; then ok=$((ok+1)); echo '040 MATCH const_table'; else echo '040 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/041.c -o /w/041.o 2>/dev/null || { echo '041 COMPILE_FAIL'; continue; }
ld -o /w/041.elf /w/041.o -T /w/041.ld  2>/dev/null || { echo '041 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/041.elf /w/041.bin 2>/dev/null || { echo '041 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/041.bin /w/target/041.bin; then ok=$((ok+1)); echo '041 MATCH pair'; else echo '041 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/042.c -o /w/042.o 2>/dev/null || { echo '042 COMPILE_FAIL'; continue; }
ld -o /w/042.elf /w/042.o -T /w/042.ld --defsym copy=0x105fe7 --defsym s0=0x19a988 --defsym s1=0x19a98e 2>/dev/null || { echo '042 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/042.elf /w/042.bin 2>/dev/null || { echo '042 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/042.bin /w/target/042.bin; then ok=$((ok+1)); echo '042 MATCH constructor'; else echo '042 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/043.c -o /w/043.o 2>/dev/null || { echo '043 COMPILE_FAIL'; continue; }
ld -o /w/043.elf /w/043.o -T /w/043.ld  2>/dev/null || { echo '043 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/043.elf /w/043.bin 2>/dev/null || { echo '043 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/043.bin /w/target/043.bin; then ok=$((ok+1)); echo '043 MATCH struct_init'; else echo '043 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/044.c -o /w/044.o 2>/dev/null || { echo '044 COMPILE_FAIL'; continue; }
ld -o /w/044.elf /w/044.o -T /w/044.ld  2>/dev/null || { echo '044 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/044.elf /w/044.bin 2>/dev/null || { echo '044 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/044.bin /w/target/044.bin; then ok=$((ok+1)); echo '044 MATCH const_table'; else echo '044 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/045.c -o /w/045.o 2>/dev/null || { echo '045 COMPILE_FAIL'; continue; }
ld -o /w/045.elf /w/045.o -T /w/045.ld  2>/dev/null || { echo '045 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/045.elf /w/045.bin 2>/dev/null || { echo '045 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/045.bin /w/target/045.bin; then ok=$((ok+1)); echo '045 MATCH pair'; else echo '045 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/046.c -o /w/046.o 2>/dev/null || { echo '046 COMPILE_FAIL'; continue; }
ld -o /w/046.elf /w/046.o -T /w/046.ld --defsym copy=0x105fe7 --defsym s0=0x19a997 --defsym s1=0x19a99d 2>/dev/null || { echo '046 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/046.elf /w/046.bin 2>/dev/null || { echo '046 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/046.bin /w/target/046.bin; then ok=$((ok+1)); echo '046 MATCH constructor'; else echo '046 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/047.c -o /w/047.o 2>/dev/null || { echo '047 COMPILE_FAIL'; continue; }
ld -o /w/047.elf /w/047.o -T /w/047.ld  2>/dev/null || { echo '047 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/047.elf /w/047.bin 2>/dev/null || { echo '047 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/047.bin /w/target/047.bin; then ok=$((ok+1)); echo '047 MATCH struct_init'; else echo '047 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/048.c -o /w/048.o 2>/dev/null || { echo '048 COMPILE_FAIL'; continue; }
ld -o /w/048.elf /w/048.o -T /w/048.ld  2>/dev/null || { echo '048 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/048.elf /w/048.bin 2>/dev/null || { echo '048 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/048.bin /w/target/048.bin; then ok=$((ok+1)); echo '048 MATCH const_table'; else echo '048 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/049.c -o /w/049.o 2>/dev/null || { echo '049 COMPILE_FAIL'; continue; }
ld -o /w/049.elf /w/049.o -T /w/049.ld  2>/dev/null || { echo '049 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/049.elf /w/049.bin 2>/dev/null || { echo '049 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/049.bin /w/target/049.bin; then ok=$((ok+1)); echo '049 MATCH pair'; else echo '049 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/050.c -o /w/050.o 2>/dev/null || { echo '050 COMPILE_FAIL'; continue; }
ld -o /w/050.elf /w/050.o -T /w/050.ld --defsym copy=0x105fe7 --defsym s0=0x19a9a6 --defsym s1=0x19a9ac 2>/dev/null || { echo '050 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/050.elf /w/050.bin 2>/dev/null || { echo '050 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/050.bin /w/target/050.bin; then ok=$((ok+1)); echo '050 MATCH constructor'; else echo '050 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/051.c -o /w/051.o 2>/dev/null || { echo '051 COMPILE_FAIL'; continue; }
ld -o /w/051.elf /w/051.o -T /w/051.ld  2>/dev/null || { echo '051 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/051.elf /w/051.bin 2>/dev/null || { echo '051 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/051.bin /w/target/051.bin; then ok=$((ok+1)); echo '051 MATCH struct_init'; else echo '051 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/052.c -o /w/052.o 2>/dev/null || { echo '052 COMPILE_FAIL'; continue; }
ld -o /w/052.elf /w/052.o -T /w/052.ld  2>/dev/null || { echo '052 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/052.elf /w/052.bin 2>/dev/null || { echo '052 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/052.bin /w/target/052.bin; then ok=$((ok+1)); echo '052 MATCH const_table'; else echo '052 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/053.c -o /w/053.o 2>/dev/null || { echo '053 COMPILE_FAIL'; continue; }
ld -o /w/053.elf /w/053.o -T /w/053.ld  2>/dev/null || { echo '053 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/053.elf /w/053.bin 2>/dev/null || { echo '053 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/053.bin /w/target/053.bin; then ok=$((ok+1)); echo '053 MATCH pair'; else echo '053 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/054.c -o /w/054.o 2>/dev/null || { echo '054 COMPILE_FAIL'; continue; }
ld -o /w/054.elf /w/054.o -T /w/054.ld --defsym copy=0x105fe7 --defsym s0=0x19a9b5 --defsym s1=0x19a9bb 2>/dev/null || { echo '054 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/054.elf /w/054.bin 2>/dev/null || { echo '054 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/054.bin /w/target/054.bin; then ok=$((ok+1)); echo '054 MATCH constructor'; else echo '054 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/055.c -o /w/055.o 2>/dev/null || { echo '055 COMPILE_FAIL'; continue; }
ld -o /w/055.elf /w/055.o -T /w/055.ld  2>/dev/null || { echo '055 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/055.elf /w/055.bin 2>/dev/null || { echo '055 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/055.bin /w/target/055.bin; then ok=$((ok+1)); echo '055 MATCH struct_init'; else echo '055 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/056.c -o /w/056.o 2>/dev/null || { echo '056 COMPILE_FAIL'; continue; }
ld -o /w/056.elf /w/056.o -T /w/056.ld  2>/dev/null || { echo '056 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/056.elf /w/056.bin 2>/dev/null || { echo '056 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/056.bin /w/target/056.bin; then ok=$((ok+1)); echo '056 MATCH const_table'; else echo '056 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/057.c -o /w/057.o 2>/dev/null || { echo '057 COMPILE_FAIL'; continue; }
ld -o /w/057.elf /w/057.o -T /w/057.ld  2>/dev/null || { echo '057 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/057.elf /w/057.bin 2>/dev/null || { echo '057 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/057.bin /w/target/057.bin; then ok=$((ok+1)); echo '057 MATCH pair'; else echo '057 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/058.c -o /w/058.o 2>/dev/null || { echo '058 COMPILE_FAIL'; continue; }
ld -o /w/058.elf /w/058.o -T /w/058.ld --defsym copy=0x105fe7 --defsym s0=0x19a9c4 --defsym s1=0x19a9ca 2>/dev/null || { echo '058 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/058.elf /w/058.bin 2>/dev/null || { echo '058 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/058.bin /w/target/058.bin; then ok=$((ok+1)); echo '058 MATCH constructor'; else echo '058 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/059.c -o /w/059.o 2>/dev/null || { echo '059 COMPILE_FAIL'; continue; }
ld -o /w/059.elf /w/059.o -T /w/059.ld  2>/dev/null || { echo '059 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/059.elf /w/059.bin 2>/dev/null || { echo '059 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/059.bin /w/target/059.bin; then ok=$((ok+1)); echo '059 MATCH struct_init'; else echo '059 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/060.c -o /w/060.o 2>/dev/null || { echo '060 COMPILE_FAIL'; continue; }
ld -o /w/060.elf /w/060.o -T /w/060.ld  2>/dev/null || { echo '060 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/060.elf /w/060.bin 2>/dev/null || { echo '060 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/060.bin /w/target/060.bin; then ok=$((ok+1)); echo '060 MATCH const_table'; else echo '060 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/061.c -o /w/061.o 2>/dev/null || { echo '061 COMPILE_FAIL'; continue; }
ld -o /w/061.elf /w/061.o -T /w/061.ld  2>/dev/null || { echo '061 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/061.elf /w/061.bin 2>/dev/null || { echo '061 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/061.bin /w/target/061.bin; then ok=$((ok+1)); echo '061 MATCH pair'; else echo '061 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/062.c -o /w/062.o 2>/dev/null || { echo '062 COMPILE_FAIL'; continue; }
ld -o /w/062.elf /w/062.o -T /w/062.ld --defsym copy=0x105fe7 --defsym s0=0x19a9d3 --defsym s1=0x19a9d9 2>/dev/null || { echo '062 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/062.elf /w/062.bin 2>/dev/null || { echo '062 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/062.bin /w/target/062.bin; then ok=$((ok+1)); echo '062 MATCH constructor'; else echo '062 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/063.c -o /w/063.o 2>/dev/null || { echo '063 COMPILE_FAIL'; continue; }
ld -o /w/063.elf /w/063.o -T /w/063.ld  2>/dev/null || { echo '063 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/063.elf /w/063.bin 2>/dev/null || { echo '063 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/063.bin /w/target/063.bin; then ok=$((ok+1)); echo '063 MATCH struct_init'; else echo '063 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/064.c -o /w/064.o 2>/dev/null || { echo '064 COMPILE_FAIL'; continue; }
ld -o /w/064.elf /w/064.o -T /w/064.ld  2>/dev/null || { echo '064 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/064.elf /w/064.bin 2>/dev/null || { echo '064 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/064.bin /w/target/064.bin; then ok=$((ok+1)); echo '064 MATCH const_table'; else echo '064 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/065.c -o /w/065.o 2>/dev/null || { echo '065 COMPILE_FAIL'; continue; }
ld -o /w/065.elf /w/065.o -T /w/065.ld  2>/dev/null || { echo '065 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/065.elf /w/065.bin 2>/dev/null || { echo '065 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/065.bin /w/target/065.bin; then ok=$((ok+1)); echo '065 MATCH pair'; else echo '065 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/066.c -o /w/066.o 2>/dev/null || { echo '066 COMPILE_FAIL'; continue; }
ld -o /w/066.elf /w/066.o -T /w/066.ld --defsym copy=0x105fe7 --defsym s0=0x19a9e2 --defsym s1=0x19a9e8 2>/dev/null || { echo '066 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/066.elf /w/066.bin 2>/dev/null || { echo '066 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/066.bin /w/target/066.bin; then ok=$((ok+1)); echo '066 MATCH constructor'; else echo '066 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/067.c -o /w/067.o 2>/dev/null || { echo '067 COMPILE_FAIL'; continue; }
ld -o /w/067.elf /w/067.o -T /w/067.ld  2>/dev/null || { echo '067 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/067.elf /w/067.bin 2>/dev/null || { echo '067 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/067.bin /w/target/067.bin; then ok=$((ok+1)); echo '067 MATCH struct_init'; else echo '067 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/068.c -o /w/068.o 2>/dev/null || { echo '068 COMPILE_FAIL'; continue; }
ld -o /w/068.elf /w/068.o -T /w/068.ld  2>/dev/null || { echo '068 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/068.elf /w/068.bin 2>/dev/null || { echo '068 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/068.bin /w/target/068.bin; then ok=$((ok+1)); echo '068 MATCH const_table'; else echo '068 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/069.c -o /w/069.o 2>/dev/null || { echo '069 COMPILE_FAIL'; continue; }
ld -o /w/069.elf /w/069.o -T /w/069.ld  2>/dev/null || { echo '069 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/069.elf /w/069.bin 2>/dev/null || { echo '069 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/069.bin /w/target/069.bin; then ok=$((ok+1)); echo '069 MATCH pair'; else echo '069 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/070.c -o /w/070.o 2>/dev/null || { echo '070 COMPILE_FAIL'; continue; }
ld -o /w/070.elf /w/070.o -T /w/070.ld --defsym copy=0x105fe7 --defsym s0=0x19a9f1 --defsym s1=0x19a9f7 2>/dev/null || { echo '070 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/070.elf /w/070.bin 2>/dev/null || { echo '070 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/070.bin /w/target/070.bin; then ok=$((ok+1)); echo '070 MATCH constructor'; else echo '070 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/071.c -o /w/071.o 2>/dev/null || { echo '071 COMPILE_FAIL'; continue; }
ld -o /w/071.elf /w/071.o -T /w/071.ld  2>/dev/null || { echo '071 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/071.elf /w/071.bin 2>/dev/null || { echo '071 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/071.bin /w/target/071.bin; then ok=$((ok+1)); echo '071 MATCH struct_init'; else echo '071 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/072.c -o /w/072.o 2>/dev/null || { echo '072 COMPILE_FAIL'; continue; }
ld -o /w/072.elf /w/072.o -T /w/072.ld  2>/dev/null || { echo '072 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/072.elf /w/072.bin 2>/dev/null || { echo '072 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/072.bin /w/target/072.bin; then ok=$((ok+1)); echo '072 MATCH const_table'; else echo '072 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/073.c -o /w/073.o 2>/dev/null || { echo '073 COMPILE_FAIL'; continue; }
ld -o /w/073.elf /w/073.o -T /w/073.ld  2>/dev/null || { echo '073 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/073.elf /w/073.bin 2>/dev/null || { echo '073 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/073.bin /w/target/073.bin; then ok=$((ok+1)); echo '073 MATCH pair'; else echo '073 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/074.c -o /w/074.o 2>/dev/null || { echo '074 COMPILE_FAIL'; continue; }
ld -o /w/074.elf /w/074.o -T /w/074.ld --defsym copy=0x105fe7 --defsym s0=0x19aa00 --defsym s1=0x19aa06 2>/dev/null || { echo '074 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/074.elf /w/074.bin 2>/dev/null || { echo '074 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/074.bin /w/target/074.bin; then ok=$((ok+1)); echo '074 MATCH constructor'; else echo '074 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/075.c -o /w/075.o 2>/dev/null || { echo '075 COMPILE_FAIL'; continue; }
ld -o /w/075.elf /w/075.o -T /w/075.ld  2>/dev/null || { echo '075 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/075.elf /w/075.bin 2>/dev/null || { echo '075 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/075.bin /w/target/075.bin; then ok=$((ok+1)); echo '075 MATCH struct_init'; else echo '075 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/076.c -o /w/076.o 2>/dev/null || { echo '076 COMPILE_FAIL'; continue; }
ld -o /w/076.elf /w/076.o -T /w/076.ld  2>/dev/null || { echo '076 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/076.elf /w/076.bin 2>/dev/null || { echo '076 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/076.bin /w/target/076.bin; then ok=$((ok+1)); echo '076 MATCH const_table'; else echo '076 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/077.c -o /w/077.o 2>/dev/null || { echo '077 COMPILE_FAIL'; continue; }
ld -o /w/077.elf /w/077.o -T /w/077.ld  2>/dev/null || { echo '077 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/077.elf /w/077.bin 2>/dev/null || { echo '077 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/077.bin /w/target/077.bin; then ok=$((ok+1)); echo '077 MATCH pair'; else echo '077 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/078.c -o /w/078.o 2>/dev/null || { echo '078 COMPILE_FAIL'; continue; }
ld -o /w/078.elf /w/078.o -T /w/078.ld --defsym copy=0x105fe7 --defsym s0=0x19aa0f --defsym s1=0x19aa15 2>/dev/null || { echo '078 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/078.elf /w/078.bin 2>/dev/null || { echo '078 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/078.bin /w/target/078.bin; then ok=$((ok+1)); echo '078 MATCH constructor'; else echo '078 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/079.c -o /w/079.o 2>/dev/null || { echo '079 COMPILE_FAIL'; continue; }
ld -o /w/079.elf /w/079.o -T /w/079.ld  2>/dev/null || { echo '079 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/079.elf /w/079.bin 2>/dev/null || { echo '079 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/079.bin /w/target/079.bin; then ok=$((ok+1)); echo '079 MATCH struct_init'; else echo '079 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/080.c -o /w/080.o 2>/dev/null || { echo '080 COMPILE_FAIL'; continue; }
ld -o /w/080.elf /w/080.o -T /w/080.ld  2>/dev/null || { echo '080 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/080.elf /w/080.bin 2>/dev/null || { echo '080 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/080.bin /w/target/080.bin; then ok=$((ok+1)); echo '080 MATCH const_table'; else echo '080 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/081.c -o /w/081.o 2>/dev/null || { echo '081 COMPILE_FAIL'; continue; }
ld -o /w/081.elf /w/081.o -T /w/081.ld  2>/dev/null || { echo '081 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/081.elf /w/081.bin 2>/dev/null || { echo '081 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/081.bin /w/target/081.bin; then ok=$((ok+1)); echo '081 MATCH pair'; else echo '081 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/082.c -o /w/082.o 2>/dev/null || { echo '082 COMPILE_FAIL'; continue; }
ld -o /w/082.elf /w/082.o -T /w/082.ld --defsym copy=0x105fe7 --defsym s0=0x19aa1e --defsym s1=0x19aa24 2>/dev/null || { echo '082 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/082.elf /w/082.bin 2>/dev/null || { echo '082 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/082.bin /w/target/082.bin; then ok=$((ok+1)); echo '082 MATCH constructor'; else echo '082 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/083.c -o /w/083.o 2>/dev/null || { echo '083 COMPILE_FAIL'; continue; }
ld -o /w/083.elf /w/083.o -T /w/083.ld  2>/dev/null || { echo '083 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/083.elf /w/083.bin 2>/dev/null || { echo '083 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/083.bin /w/target/083.bin; then ok=$((ok+1)); echo '083 MATCH struct_init'; else echo '083 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/084.c -o /w/084.o 2>/dev/null || { echo '084 COMPILE_FAIL'; continue; }
ld -o /w/084.elf /w/084.o -T /w/084.ld  2>/dev/null || { echo '084 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/084.elf /w/084.bin 2>/dev/null || { echo '084 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/084.bin /w/target/084.bin; then ok=$((ok+1)); echo '084 MATCH const_table'; else echo '084 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/085.c -o /w/085.o 2>/dev/null || { echo '085 COMPILE_FAIL'; continue; }
ld -o /w/085.elf /w/085.o -T /w/085.ld  2>/dev/null || { echo '085 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/085.elf /w/085.bin 2>/dev/null || { echo '085 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/085.bin /w/target/085.bin; then ok=$((ok+1)); echo '085 MATCH pair'; else echo '085 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/086.c -o /w/086.o 2>/dev/null || { echo '086 COMPILE_FAIL'; continue; }
ld -o /w/086.elf /w/086.o -T /w/086.ld --defsym copy=0x105fe7 --defsym s0=0x19aa2d --defsym s1=0x19aa33 2>/dev/null || { echo '086 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/086.elf /w/086.bin 2>/dev/null || { echo '086 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/086.bin /w/target/086.bin; then ok=$((ok+1)); echo '086 MATCH constructor'; else echo '086 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/087.c -o /w/087.o 2>/dev/null || { echo '087 COMPILE_FAIL'; continue; }
ld -o /w/087.elf /w/087.o -T /w/087.ld  2>/dev/null || { echo '087 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/087.elf /w/087.bin 2>/dev/null || { echo '087 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/087.bin /w/target/087.bin; then ok=$((ok+1)); echo '087 MATCH struct_init'; else echo '087 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/088.c -o /w/088.o 2>/dev/null || { echo '088 COMPILE_FAIL'; continue; }
ld -o /w/088.elf /w/088.o -T /w/088.ld  2>/dev/null || { echo '088 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/088.elf /w/088.bin 2>/dev/null || { echo '088 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/088.bin /w/target/088.bin; then ok=$((ok+1)); echo '088 MATCH const_table'; else echo '088 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/089.c -o /w/089.o 2>/dev/null || { echo '089 COMPILE_FAIL'; continue; }
ld -o /w/089.elf /w/089.o -T /w/089.ld  2>/dev/null || { echo '089 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/089.elf /w/089.bin 2>/dev/null || { echo '089 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/089.bin /w/target/089.bin; then ok=$((ok+1)); echo '089 MATCH pair'; else echo '089 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/090.c -o /w/090.o 2>/dev/null || { echo '090 COMPILE_FAIL'; continue; }
ld -o /w/090.elf /w/090.o -T /w/090.ld --defsym copy=0x105fe7 --defsym s0=0x19aa3c --defsym s1=0x19aa42 2>/dev/null || { echo '090 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/090.elf /w/090.bin 2>/dev/null || { echo '090 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/090.bin /w/target/090.bin; then ok=$((ok+1)); echo '090 MATCH constructor'; else echo '090 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/091.c -o /w/091.o 2>/dev/null || { echo '091 COMPILE_FAIL'; continue; }
ld -o /w/091.elf /w/091.o -T /w/091.ld  2>/dev/null || { echo '091 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/091.elf /w/091.bin 2>/dev/null || { echo '091 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/091.bin /w/target/091.bin; then ok=$((ok+1)); echo '091 MATCH struct_init'; else echo '091 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/092.c -o /w/092.o 2>/dev/null || { echo '092 COMPILE_FAIL'; continue; }
ld -o /w/092.elf /w/092.o -T /w/092.ld  2>/dev/null || { echo '092 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/092.elf /w/092.bin 2>/dev/null || { echo '092 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/092.bin /w/target/092.bin; then ok=$((ok+1)); echo '092 MATCH const_table'; else echo '092 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/093.c -o /w/093.o 2>/dev/null || { echo '093 COMPILE_FAIL'; continue; }
ld -o /w/093.elf /w/093.o -T /w/093.ld  2>/dev/null || { echo '093 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/093.elf /w/093.bin 2>/dev/null || { echo '093 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/093.bin /w/target/093.bin; then ok=$((ok+1)); echo '093 MATCH pair'; else echo '093 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/094.c -o /w/094.o 2>/dev/null || { echo '094 COMPILE_FAIL'; continue; }
ld -o /w/094.elf /w/094.o -T /w/094.ld --defsym copy=0x105fe7 --defsym s0=0x19aa4b --defsym s1=0x19aa51 2>/dev/null || { echo '094 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/094.elf /w/094.bin 2>/dev/null || { echo '094 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/094.bin /w/target/094.bin; then ok=$((ok+1)); echo '094 MATCH constructor'; else echo '094 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/095.c -o /w/095.o 2>/dev/null || { echo '095 COMPILE_FAIL'; continue; }
ld -o /w/095.elf /w/095.o -T /w/095.ld  2>/dev/null || { echo '095 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/095.elf /w/095.bin 2>/dev/null || { echo '095 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/095.bin /w/target/095.bin; then ok=$((ok+1)); echo '095 MATCH struct_init'; else echo '095 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/096.c -o /w/096.o 2>/dev/null || { echo '096 COMPILE_FAIL'; continue; }
ld -o /w/096.elf /w/096.o -T /w/096.ld  2>/dev/null || { echo '096 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/096.elf /w/096.bin 2>/dev/null || { echo '096 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/096.bin /w/target/096.bin; then ok=$((ok+1)); echo '096 MATCH const_table'; else echo '096 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/097.c -o /w/097.o 2>/dev/null || { echo '097 COMPILE_FAIL'; continue; }
ld -o /w/097.elf /w/097.o -T /w/097.ld  2>/dev/null || { echo '097 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/097.elf /w/097.bin 2>/dev/null || { echo '097 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/097.bin /w/target/097.bin; then ok=$((ok+1)); echo '097 MATCH pair'; else echo '097 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/098.c -o /w/098.o 2>/dev/null || { echo '098 COMPILE_FAIL'; continue; }
ld -o /w/098.elf /w/098.o -T /w/098.ld --defsym copy=0x105fe7 --defsym s0=0x19aa5a --defsym s1=0x19aa60 2>/dev/null || { echo '098 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/098.elf /w/098.bin 2>/dev/null || { echo '098 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/098.bin /w/target/098.bin; then ok=$((ok+1)); echo '098 MATCH constructor'; else echo '098 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/099.c -o /w/099.o 2>/dev/null || { echo '099 COMPILE_FAIL'; continue; }
ld -o /w/099.elf /w/099.o -T /w/099.ld  2>/dev/null || { echo '099 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/099.elf /w/099.bin 2>/dev/null || { echo '099 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/099.bin /w/target/099.bin; then ok=$((ok+1)); echo '099 MATCH struct_init'; else echo '099 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/100.c -o /w/100.o 2>/dev/null || { echo '100 COMPILE_FAIL'; continue; }
ld -o /w/100.elf /w/100.o -T /w/100.ld  2>/dev/null || { echo '100 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/100.elf /w/100.bin 2>/dev/null || { echo '100 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/100.bin /w/target/100.bin; then ok=$((ok+1)); echo '100 MATCH const_table'; else echo '100 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/101.c -o /w/101.o 2>/dev/null || { echo '101 COMPILE_FAIL'; continue; }
ld -o /w/101.elf /w/101.o -T /w/101.ld  2>/dev/null || { echo '101 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/101.elf /w/101.bin 2>/dev/null || { echo '101 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/101.bin /w/target/101.bin; then ok=$((ok+1)); echo '101 MATCH pair'; else echo '101 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/102.c -o /w/102.o 2>/dev/null || { echo '102 COMPILE_FAIL'; continue; }
ld -o /w/102.elf /w/102.o -T /w/102.ld --defsym copy=0x105fe7 --defsym s0=0x19aa69 --defsym s1=0x19aa6f 2>/dev/null || { echo '102 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/102.elf /w/102.bin 2>/dev/null || { echo '102 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/102.bin /w/target/102.bin; then ok=$((ok+1)); echo '102 MATCH constructor'; else echo '102 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/103.c -o /w/103.o 2>/dev/null || { echo '103 COMPILE_FAIL'; continue; }
ld -o /w/103.elf /w/103.o -T /w/103.ld  2>/dev/null || { echo '103 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/103.elf /w/103.bin 2>/dev/null || { echo '103 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/103.bin /w/target/103.bin; then ok=$((ok+1)); echo '103 MATCH struct_init'; else echo '103 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/104.c -o /w/104.o 2>/dev/null || { echo '104 COMPILE_FAIL'; continue; }
ld -o /w/104.elf /w/104.o -T /w/104.ld  2>/dev/null || { echo '104 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/104.elf /w/104.bin 2>/dev/null || { echo '104 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/104.bin /w/target/104.bin; then ok=$((ok+1)); echo '104 MATCH const_table'; else echo '104 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/105.c -o /w/105.o 2>/dev/null || { echo '105 COMPILE_FAIL'; continue; }
ld -o /w/105.elf /w/105.o -T /w/105.ld  2>/dev/null || { echo '105 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/105.elf /w/105.bin 2>/dev/null || { echo '105 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/105.bin /w/target/105.bin; then ok=$((ok+1)); echo '105 MATCH pair'; else echo '105 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/106.c -o /w/106.o 2>/dev/null || { echo '106 COMPILE_FAIL'; continue; }
ld -o /w/106.elf /w/106.o -T /w/106.ld --defsym copy=0x105fe7 --defsym s0=0x19aa78 --defsym s1=0x19aa7e 2>/dev/null || { echo '106 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/106.elf /w/106.bin 2>/dev/null || { echo '106 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/106.bin /w/target/106.bin; then ok=$((ok+1)); echo '106 MATCH constructor'; else echo '106 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/107.c -o /w/107.o 2>/dev/null || { echo '107 COMPILE_FAIL'; continue; }
ld -o /w/107.elf /w/107.o -T /w/107.ld  2>/dev/null || { echo '107 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/107.elf /w/107.bin 2>/dev/null || { echo '107 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/107.bin /w/target/107.bin; then ok=$((ok+1)); echo '107 MATCH struct_init'; else echo '107 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/108.c -o /w/108.o 2>/dev/null || { echo '108 COMPILE_FAIL'; continue; }
ld -o /w/108.elf /w/108.o -T /w/108.ld  2>/dev/null || { echo '108 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/108.elf /w/108.bin 2>/dev/null || { echo '108 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/108.bin /w/target/108.bin; then ok=$((ok+1)); echo '108 MATCH const_table'; else echo '108 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/109.c -o /w/109.o 2>/dev/null || { echo '109 COMPILE_FAIL'; continue; }
ld -o /w/109.elf /w/109.o -T /w/109.ld  2>/dev/null || { echo '109 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/109.elf /w/109.bin 2>/dev/null || { echo '109 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/109.bin /w/target/109.bin; then ok=$((ok+1)); echo '109 MATCH pair'; else echo '109 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/110.c -o /w/110.o 2>/dev/null || { echo '110 COMPILE_FAIL'; continue; }
ld -o /w/110.elf /w/110.o -T /w/110.ld --defsym copy=0x105fe7 --defsym s0=0x19aa87 --defsym s1=0x19aa8d 2>/dev/null || { echo '110 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/110.elf /w/110.bin 2>/dev/null || { echo '110 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/110.bin /w/target/110.bin; then ok=$((ok+1)); echo '110 MATCH constructor'; else echo '110 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/111.c -o /w/111.o 2>/dev/null || { echo '111 COMPILE_FAIL'; continue; }
ld -o /w/111.elf /w/111.o -T /w/111.ld  2>/dev/null || { echo '111 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/111.elf /w/111.bin 2>/dev/null || { echo '111 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/111.bin /w/target/111.bin; then ok=$((ok+1)); echo '111 MATCH struct_init'; else echo '111 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/112.c -o /w/112.o 2>/dev/null || { echo '112 COMPILE_FAIL'; continue; }
ld -o /w/112.elf /w/112.o -T /w/112.ld  2>/dev/null || { echo '112 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/112.elf /w/112.bin 2>/dev/null || { echo '112 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/112.bin /w/target/112.bin; then ok=$((ok+1)); echo '112 MATCH const_table'; else echo '112 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/113.c -o /w/113.o 2>/dev/null || { echo '113 COMPILE_FAIL'; continue; }
ld -o /w/113.elf /w/113.o -T /w/113.ld  2>/dev/null || { echo '113 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/113.elf /w/113.bin 2>/dev/null || { echo '113 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/113.bin /w/target/113.bin; then ok=$((ok+1)); echo '113 MATCH pair'; else echo '113 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/114.c -o /w/114.o 2>/dev/null || { echo '114 COMPILE_FAIL'; continue; }
ld -o /w/114.elf /w/114.o -T /w/114.ld --defsym copy=0x105fe7 --defsym s0=0x19aa96 --defsym s1=0x19aa9c 2>/dev/null || { echo '114 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/114.elf /w/114.bin 2>/dev/null || { echo '114 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/114.bin /w/target/114.bin; then ok=$((ok+1)); echo '114 MATCH constructor'; else echo '114 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/115.c -o /w/115.o 2>/dev/null || { echo '115 COMPILE_FAIL'; continue; }
ld -o /w/115.elf /w/115.o -T /w/115.ld  2>/dev/null || { echo '115 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/115.elf /w/115.bin 2>/dev/null || { echo '115 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/115.bin /w/target/115.bin; then ok=$((ok+1)); echo '115 MATCH struct_init'; else echo '115 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/116.c -o /w/116.o 2>/dev/null || { echo '116 COMPILE_FAIL'; continue; }
ld -o /w/116.elf /w/116.o -T /w/116.ld  2>/dev/null || { echo '116 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/116.elf /w/116.bin 2>/dev/null || { echo '116 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/116.bin /w/target/116.bin; then ok=$((ok+1)); echo '116 MATCH const_table'; else echo '116 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/117.c -o /w/117.o 2>/dev/null || { echo '117 COMPILE_FAIL'; continue; }
ld -o /w/117.elf /w/117.o -T /w/117.ld  2>/dev/null || { echo '117 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/117.elf /w/117.bin 2>/dev/null || { echo '117 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/117.bin /w/target/117.bin; then ok=$((ok+1)); echo '117 MATCH pair'; else echo '117 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/118.c -o /w/118.o 2>/dev/null || { echo '118 COMPILE_FAIL'; continue; }
ld -o /w/118.elf /w/118.o -T /w/118.ld --defsym copy=0x105fe7 --defsym s0=0x19aaa5 --defsym s1=0x19aaab 2>/dev/null || { echo '118 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/118.elf /w/118.bin 2>/dev/null || { echo '118 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/118.bin /w/target/118.bin; then ok=$((ok+1)); echo '118 MATCH constructor'; else echo '118 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/119.c -o /w/119.o 2>/dev/null || { echo '119 COMPILE_FAIL'; continue; }
ld -o /w/119.elf /w/119.o -T /w/119.ld  2>/dev/null || { echo '119 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/119.elf /w/119.bin 2>/dev/null || { echo '119 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/119.bin /w/target/119.bin; then ok=$((ok+1)); echo '119 MATCH struct_init'; else echo '119 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/120.c -o /w/120.o 2>/dev/null || { echo '120 COMPILE_FAIL'; continue; }
ld -o /w/120.elf /w/120.o -T /w/120.ld  2>/dev/null || { echo '120 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/120.elf /w/120.bin 2>/dev/null || { echo '120 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/120.bin /w/target/120.bin; then ok=$((ok+1)); echo '120 MATCH const_table'; else echo '120 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/121.c -o /w/121.o 2>/dev/null || { echo '121 COMPILE_FAIL'; continue; }
ld -o /w/121.elf /w/121.o -T /w/121.ld  2>/dev/null || { echo '121 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/121.elf /w/121.bin 2>/dev/null || { echo '121 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/121.bin /w/target/121.bin; then ok=$((ok+1)); echo '121 MATCH pair'; else echo '121 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/122.c -o /w/122.o 2>/dev/null || { echo '122 COMPILE_FAIL'; continue; }
ld -o /w/122.elf /w/122.o -T /w/122.ld --defsym copy=0x105fe7 --defsym s0=0x19aab4 --defsym s1=0x19aaba 2>/dev/null || { echo '122 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/122.elf /w/122.bin 2>/dev/null || { echo '122 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/122.bin /w/target/122.bin; then ok=$((ok+1)); echo '122 MATCH constructor'; else echo '122 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/123.c -o /w/123.o 2>/dev/null || { echo '123 COMPILE_FAIL'; continue; }
ld -o /w/123.elf /w/123.o -T /w/123.ld  2>/dev/null || { echo '123 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/123.elf /w/123.bin 2>/dev/null || { echo '123 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/123.bin /w/target/123.bin; then ok=$((ok+1)); echo '123 MATCH struct_init'; else echo '123 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/124.c -o /w/124.o 2>/dev/null || { echo '124 COMPILE_FAIL'; continue; }
ld -o /w/124.elf /w/124.o -T /w/124.ld  2>/dev/null || { echo '124 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/124.elf /w/124.bin 2>/dev/null || { echo '124 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/124.bin /w/target/124.bin; then ok=$((ok+1)); echo '124 MATCH const_table'; else echo '124 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/125.c -o /w/125.o 2>/dev/null || { echo '125 COMPILE_FAIL'; continue; }
ld -o /w/125.elf /w/125.o -T /w/125.ld  2>/dev/null || { echo '125 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/125.elf /w/125.bin 2>/dev/null || { echo '125 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/125.bin /w/target/125.bin; then ok=$((ok+1)); echo '125 MATCH pair'; else echo '125 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/126.c -o /w/126.o 2>/dev/null || { echo '126 COMPILE_FAIL'; continue; }
ld -o /w/126.elf /w/126.o -T /w/126.ld --defsym copy=0x105fe7 --defsym s0=0x19aac3 --defsym s1=0x19aac9 2>/dev/null || { echo '126 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/126.elf /w/126.bin 2>/dev/null || { echo '126 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/126.bin /w/target/126.bin; then ok=$((ok+1)); echo '126 MATCH constructor'; else echo '126 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/127.c -o /w/127.o 2>/dev/null || { echo '127 COMPILE_FAIL'; continue; }
ld -o /w/127.elf /w/127.o -T /w/127.ld  2>/dev/null || { echo '127 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/127.elf /w/127.bin 2>/dev/null || { echo '127 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/127.bin /w/target/127.bin; then ok=$((ok+1)); echo '127 MATCH struct_init'; else echo '127 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/128.c -o /w/128.o 2>/dev/null || { echo '128 COMPILE_FAIL'; continue; }
ld -o /w/128.elf /w/128.o -T /w/128.ld  2>/dev/null || { echo '128 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/128.elf /w/128.bin 2>/dev/null || { echo '128 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/128.bin /w/target/128.bin; then ok=$((ok+1)); echo '128 MATCH const_table'; else echo '128 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/129.c -o /w/129.o 2>/dev/null || { echo '129 COMPILE_FAIL'; continue; }
ld -o /w/129.elf /w/129.o -T /w/129.ld  2>/dev/null || { echo '129 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/129.elf /w/129.bin 2>/dev/null || { echo '129 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/129.bin /w/target/129.bin; then ok=$((ok+1)); echo '129 MATCH pair'; else echo '129 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/130.c -o /w/130.o 2>/dev/null || { echo '130 COMPILE_FAIL'; continue; }
ld -o /w/130.elf /w/130.o -T /w/130.ld --defsym copy=0x105fe7 --defsym s0=0x19aad2 --defsym s1=0x19aad8 2>/dev/null || { echo '130 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/130.elf /w/130.bin 2>/dev/null || { echo '130 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/130.bin /w/target/130.bin; then ok=$((ok+1)); echo '130 MATCH constructor'; else echo '130 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/131.c -o /w/131.o 2>/dev/null || { echo '131 COMPILE_FAIL'; continue; }
ld -o /w/131.elf /w/131.o -T /w/131.ld  2>/dev/null || { echo '131 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/131.elf /w/131.bin 2>/dev/null || { echo '131 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/131.bin /w/target/131.bin; then ok=$((ok+1)); echo '131 MATCH struct_init'; else echo '131 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/132.c -o /w/132.o 2>/dev/null || { echo '132 COMPILE_FAIL'; continue; }
ld -o /w/132.elf /w/132.o -T /w/132.ld  2>/dev/null || { echo '132 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/132.elf /w/132.bin 2>/dev/null || { echo '132 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/132.bin /w/target/132.bin; then ok=$((ok+1)); echo '132 MATCH const_table'; else echo '132 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/133.c -o /w/133.o 2>/dev/null || { echo '133 COMPILE_FAIL'; continue; }
ld -o /w/133.elf /w/133.o -T /w/133.ld  2>/dev/null || { echo '133 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/133.elf /w/133.bin 2>/dev/null || { echo '133 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/133.bin /w/target/133.bin; then ok=$((ok+1)); echo '133 MATCH pair'; else echo '133 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/134.c -o /w/134.o 2>/dev/null || { echo '134 COMPILE_FAIL'; continue; }
ld -o /w/134.elf /w/134.o -T /w/134.ld --defsym copy=0x105fe7 --defsym s0=0x19aae1 --defsym s1=0x19aae7 2>/dev/null || { echo '134 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/134.elf /w/134.bin 2>/dev/null || { echo '134 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/134.bin /w/target/134.bin; then ok=$((ok+1)); echo '134 MATCH constructor'; else echo '134 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/135.c -o /w/135.o 2>/dev/null || { echo '135 COMPILE_FAIL'; continue; }
ld -o /w/135.elf /w/135.o -T /w/135.ld  2>/dev/null || { echo '135 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/135.elf /w/135.bin 2>/dev/null || { echo '135 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/135.bin /w/target/135.bin; then ok=$((ok+1)); echo '135 MATCH struct_init'; else echo '135 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/136.c -o /w/136.o 2>/dev/null || { echo '136 COMPILE_FAIL'; continue; }
ld -o /w/136.elf /w/136.o -T /w/136.ld  2>/dev/null || { echo '136 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/136.elf /w/136.bin 2>/dev/null || { echo '136 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/136.bin /w/target/136.bin; then ok=$((ok+1)); echo '136 MATCH const_table'; else echo '136 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/137.c -o /w/137.o 2>/dev/null || { echo '137 COMPILE_FAIL'; continue; }
ld -o /w/137.elf /w/137.o -T /w/137.ld  2>/dev/null || { echo '137 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/137.elf /w/137.bin 2>/dev/null || { echo '137 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/137.bin /w/target/137.bin; then ok=$((ok+1)); echo '137 MATCH pair'; else echo '137 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/138.c -o /w/138.o 2>/dev/null || { echo '138 COMPILE_FAIL'; continue; }
ld -o /w/138.elf /w/138.o -T /w/138.ld --defsym copy=0x105fe7 --defsym s0=0x19aaf0 --defsym s1=0x19aaf6 2>/dev/null || { echo '138 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/138.elf /w/138.bin 2>/dev/null || { echo '138 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/138.bin /w/target/138.bin; then ok=$((ok+1)); echo '138 MATCH constructor'; else echo '138 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/139.c -o /w/139.o 2>/dev/null || { echo '139 COMPILE_FAIL'; continue; }
ld -o /w/139.elf /w/139.o -T /w/139.ld  2>/dev/null || { echo '139 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/139.elf /w/139.bin 2>/dev/null || { echo '139 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/139.bin /w/target/139.bin; then ok=$((ok+1)); echo '139 MATCH struct_init'; else echo '139 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/140.c -o /w/140.o 2>/dev/null || { echo '140 COMPILE_FAIL'; continue; }
ld -o /w/140.elf /w/140.o -T /w/140.ld  2>/dev/null || { echo '140 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/140.elf /w/140.bin 2>/dev/null || { echo '140 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/140.bin /w/target/140.bin; then ok=$((ok+1)); echo '140 MATCH const_table'; else echo '140 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/141.c -o /w/141.o 2>/dev/null || { echo '141 COMPILE_FAIL'; continue; }
ld -o /w/141.elf /w/141.o -T /w/141.ld  2>/dev/null || { echo '141 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/141.elf /w/141.bin 2>/dev/null || { echo '141 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/141.bin /w/target/141.bin; then ok=$((ok+1)); echo '141 MATCH pair'; else echo '141 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/142.c -o /w/142.o 2>/dev/null || { echo '142 COMPILE_FAIL'; continue; }
ld -o /w/142.elf /w/142.o -T /w/142.ld --defsym copy=0x105fe7 --defsym s0=0x19aaff --defsym s1=0x19ab05 2>/dev/null || { echo '142 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/142.elf /w/142.bin 2>/dev/null || { echo '142 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/142.bin /w/target/142.bin; then ok=$((ok+1)); echo '142 MATCH constructor'; else echo '142 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/143.c -o /w/143.o 2>/dev/null || { echo '143 COMPILE_FAIL'; continue; }
ld -o /w/143.elf /w/143.o -T /w/143.ld  2>/dev/null || { echo '143 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/143.elf /w/143.bin 2>/dev/null || { echo '143 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/143.bin /w/target/143.bin; then ok=$((ok+1)); echo '143 MATCH struct_init'; else echo '143 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/144.c -o /w/144.o 2>/dev/null || { echo '144 COMPILE_FAIL'; continue; }
ld -o /w/144.elf /w/144.o -T /w/144.ld  2>/dev/null || { echo '144 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/144.elf /w/144.bin 2>/dev/null || { echo '144 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/144.bin /w/target/144.bin; then ok=$((ok+1)); echo '144 MATCH const_table'; else echo '144 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/145.c -o /w/145.o 2>/dev/null || { echo '145 COMPILE_FAIL'; continue; }
ld -o /w/145.elf /w/145.o -T /w/145.ld  2>/dev/null || { echo '145 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/145.elf /w/145.bin 2>/dev/null || { echo '145 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/145.bin /w/target/145.bin; then ok=$((ok+1)); echo '145 MATCH pair'; else echo '145 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/146.c -o /w/146.o 2>/dev/null || { echo '146 COMPILE_FAIL'; continue; }
ld -o /w/146.elf /w/146.o -T /w/146.ld --defsym copy=0x105fe7 --defsym s0=0x19ab0e --defsym s1=0x19ab14 2>/dev/null || { echo '146 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/146.elf /w/146.bin 2>/dev/null || { echo '146 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/146.bin /w/target/146.bin; then ok=$((ok+1)); echo '146 MATCH constructor'; else echo '146 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/147.c -o /w/147.o 2>/dev/null || { echo '147 COMPILE_FAIL'; continue; }
ld -o /w/147.elf /w/147.o -T /w/147.ld  2>/dev/null || { echo '147 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/147.elf /w/147.bin 2>/dev/null || { echo '147 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/147.bin /w/target/147.bin; then ok=$((ok+1)); echo '147 MATCH struct_init'; else echo '147 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/148.c -o /w/148.o 2>/dev/null || { echo '148 COMPILE_FAIL'; continue; }
ld -o /w/148.elf /w/148.o -T /w/148.ld  2>/dev/null || { echo '148 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/148.elf /w/148.bin 2>/dev/null || { echo '148 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/148.bin /w/target/148.bin; then ok=$((ok+1)); echo '148 MATCH const_table'; else echo '148 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/149.c -o /w/149.o 2>/dev/null || { echo '149 COMPILE_FAIL'; continue; }
ld -o /w/149.elf /w/149.o -T /w/149.ld  2>/dev/null || { echo '149 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/149.elf /w/149.bin 2>/dev/null || { echo '149 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/149.bin /w/target/149.bin; then ok=$((ok+1)); echo '149 MATCH pair'; else echo '149 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/150.c -o /w/150.o 2>/dev/null || { echo '150 COMPILE_FAIL'; continue; }
ld -o /w/150.elf /w/150.o -T /w/150.ld --defsym copy=0x105fe7 --defsym s0=0x19ab1d --defsym s1=0x19ab23 2>/dev/null || { echo '150 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/150.elf /w/150.bin 2>/dev/null || { echo '150 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/150.bin /w/target/150.bin; then ok=$((ok+1)); echo '150 MATCH constructor'; else echo '150 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/151.c -o /w/151.o 2>/dev/null || { echo '151 COMPILE_FAIL'; continue; }
ld -o /w/151.elf /w/151.o -T /w/151.ld  2>/dev/null || { echo '151 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/151.elf /w/151.bin 2>/dev/null || { echo '151 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/151.bin /w/target/151.bin; then ok=$((ok+1)); echo '151 MATCH struct_init'; else echo '151 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/152.c -o /w/152.o 2>/dev/null || { echo '152 COMPILE_FAIL'; continue; }
ld -o /w/152.elf /w/152.o -T /w/152.ld  2>/dev/null || { echo '152 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/152.elf /w/152.bin 2>/dev/null || { echo '152 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/152.bin /w/target/152.bin; then ok=$((ok+1)); echo '152 MATCH const_table'; else echo '152 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/153.c -o /w/153.o 2>/dev/null || { echo '153 COMPILE_FAIL'; continue; }
ld -o /w/153.elf /w/153.o -T /w/153.ld  2>/dev/null || { echo '153 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/153.elf /w/153.bin 2>/dev/null || { echo '153 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/153.bin /w/target/153.bin; then ok=$((ok+1)); echo '153 MATCH pair'; else echo '153 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/154.c -o /w/154.o 2>/dev/null || { echo '154 COMPILE_FAIL'; continue; }
ld -o /w/154.elf /w/154.o -T /w/154.ld --defsym copy=0x105fe7 --defsym s0=0x19ab2c --defsym s1=0x19ab32 2>/dev/null || { echo '154 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/154.elf /w/154.bin 2>/dev/null || { echo '154 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/154.bin /w/target/154.bin; then ok=$((ok+1)); echo '154 MATCH constructor'; else echo '154 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/155.c -o /w/155.o 2>/dev/null || { echo '155 COMPILE_FAIL'; continue; }
ld -o /w/155.elf /w/155.o -T /w/155.ld  2>/dev/null || { echo '155 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/155.elf /w/155.bin 2>/dev/null || { echo '155 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/155.bin /w/target/155.bin; then ok=$((ok+1)); echo '155 MATCH struct_init'; else echo '155 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/156.c -o /w/156.o 2>/dev/null || { echo '156 COMPILE_FAIL'; continue; }
ld -o /w/156.elf /w/156.o -T /w/156.ld  2>/dev/null || { echo '156 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/156.elf /w/156.bin 2>/dev/null || { echo '156 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/156.bin /w/target/156.bin; then ok=$((ok+1)); echo '156 MATCH const_table'; else echo '156 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/157.c -o /w/157.o 2>/dev/null || { echo '157 COMPILE_FAIL'; continue; }
ld -o /w/157.elf /w/157.o -T /w/157.ld  2>/dev/null || { echo '157 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/157.elf /w/157.bin 2>/dev/null || { echo '157 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/157.bin /w/target/157.bin; then ok=$((ok+1)); echo '157 MATCH pair'; else echo '157 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/158.c -o /w/158.o 2>/dev/null || { echo '158 COMPILE_FAIL'; continue; }
ld -o /w/158.elf /w/158.o -T /w/158.ld --defsym copy=0x105fe7 --defsym s0=0x19ab3b --defsym s1=0x19ab41 2>/dev/null || { echo '158 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/158.elf /w/158.bin 2>/dev/null || { echo '158 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/158.bin /w/target/158.bin; then ok=$((ok+1)); echo '158 MATCH constructor'; else echo '158 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/159.c -o /w/159.o 2>/dev/null || { echo '159 COMPILE_FAIL'; continue; }
ld -o /w/159.elf /w/159.o -T /w/159.ld  2>/dev/null || { echo '159 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/159.elf /w/159.bin 2>/dev/null || { echo '159 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/159.bin /w/target/159.bin; then ok=$((ok+1)); echo '159 MATCH struct_init'; else echo '159 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/160.c -o /w/160.o 2>/dev/null || { echo '160 COMPILE_FAIL'; continue; }
ld -o /w/160.elf /w/160.o -T /w/160.ld  2>/dev/null || { echo '160 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/160.elf /w/160.bin 2>/dev/null || { echo '160 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/160.bin /w/target/160.bin; then ok=$((ok+1)); echo '160 MATCH const_table'; else echo '160 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/161.c -o /w/161.o 2>/dev/null || { echo '161 COMPILE_FAIL'; continue; }
ld -o /w/161.elf /w/161.o -T /w/161.ld  2>/dev/null || { echo '161 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/161.elf /w/161.bin 2>/dev/null || { echo '161 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/161.bin /w/target/161.bin; then ok=$((ok+1)); echo '161 MATCH pair'; else echo '161 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/162.c -o /w/162.o 2>/dev/null || { echo '162 COMPILE_FAIL'; continue; }
ld -o /w/162.elf /w/162.o -T /w/162.ld --defsym copy=0x105fe7 --defsym s0=0x19ab4a --defsym s1=0x19ab50 2>/dev/null || { echo '162 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/162.elf /w/162.bin 2>/dev/null || { echo '162 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/162.bin /w/target/162.bin; then ok=$((ok+1)); echo '162 MATCH constructor'; else echo '162 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/163.c -o /w/163.o 2>/dev/null || { echo '163 COMPILE_FAIL'; continue; }
ld -o /w/163.elf /w/163.o -T /w/163.ld  2>/dev/null || { echo '163 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/163.elf /w/163.bin 2>/dev/null || { echo '163 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/163.bin /w/target/163.bin; then ok=$((ok+1)); echo '163 MATCH struct_init'; else echo '163 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/164.c -o /w/164.o 2>/dev/null || { echo '164 COMPILE_FAIL'; continue; }
ld -o /w/164.elf /w/164.o -T /w/164.ld  2>/dev/null || { echo '164 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/164.elf /w/164.bin 2>/dev/null || { echo '164 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/164.bin /w/target/164.bin; then ok=$((ok+1)); echo '164 MATCH const_table'; else echo '164 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/165.c -o /w/165.o 2>/dev/null || { echo '165 COMPILE_FAIL'; continue; }
ld -o /w/165.elf /w/165.o -T /w/165.ld  2>/dev/null || { echo '165 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/165.elf /w/165.bin 2>/dev/null || { echo '165 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/165.bin /w/target/165.bin; then ok=$((ok+1)); echo '165 MATCH pair'; else echo '165 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/166.c -o /w/166.o 2>/dev/null || { echo '166 COMPILE_FAIL'; continue; }
ld -o /w/166.elf /w/166.o -T /w/166.ld --defsym copy=0x105fe7 --defsym s0=0x19ab59 --defsym s1=0x19ab5f 2>/dev/null || { echo '166 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/166.elf /w/166.bin 2>/dev/null || { echo '166 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/166.bin /w/target/166.bin; then ok=$((ok+1)); echo '166 MATCH constructor'; else echo '166 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/167.c -o /w/167.o 2>/dev/null || { echo '167 COMPILE_FAIL'; continue; }
ld -o /w/167.elf /w/167.o -T /w/167.ld  2>/dev/null || { echo '167 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/167.elf /w/167.bin 2>/dev/null || { echo '167 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/167.bin /w/target/167.bin; then ok=$((ok+1)); echo '167 MATCH struct_init'; else echo '167 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/168.c -o /w/168.o 2>/dev/null || { echo '168 COMPILE_FAIL'; continue; }
ld -o /w/168.elf /w/168.o -T /w/168.ld  2>/dev/null || { echo '168 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/168.elf /w/168.bin 2>/dev/null || { echo '168 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/168.bin /w/target/168.bin; then ok=$((ok+1)); echo '168 MATCH const_table'; else echo '168 DIFF const_table'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/169.c -o /w/169.o 2>/dev/null || { echo '169 COMPILE_FAIL'; continue; }
ld -o /w/169.elf /w/169.o -T /w/169.ld  2>/dev/null || { echo '169 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/169.elf /w/169.bin 2>/dev/null || { echo '169 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/169.bin /w/target/169.bin; then ok=$((ok+1)); echo '169 MATCH pair'; else echo '169 DIFF pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/170.c -o /w/170.o 2>/dev/null || { echo '170 COMPILE_FAIL'; continue; }
ld -o /w/170.elf /w/170.o -T /w/170.ld --defsym copy=0x105fe7 --defsym s0=0x19ab68 --defsym s1=0x19ab6e 2>/dev/null || { echo '170 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/170.elf /w/170.bin 2>/dev/null || { echo '170 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/170.bin /w/target/170.bin; then ok=$((ok+1)); echo '170 MATCH constructor'; else echo '170 DIFF constructor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/171.c -o /w/171.o 2>/dev/null || { echo '171 COMPILE_FAIL'; continue; }
ld -o /w/171.elf /w/171.o -T /w/171.ld  2>/dev/null || { echo '171 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/171.elf /w/171.bin 2>/dev/null || { echo '171 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/171.bin /w/target/171.bin; then ok=$((ok+1)); echo '171 MATCH struct_init'; else echo '171 DIFF struct_init'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/172.c -o /w/172.o 2>/dev/null || { echo '172 COMPILE_FAIL'; continue; }
ld -o /w/172.elf /w/172.o -T /w/172.ld  2>/dev/null || { echo '172 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/172.elf /w/172.bin 2>/dev/null || { echo '172 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/172.bin /w/target/172.bin; then ok=$((ok+1)); echo '172 MATCH rdmsr_lstar'; else echo '172 DIFF rdmsr_lstar'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/173.c -o /w/173.o 2>/dev/null || { echo '173 COMPILE_FAIL'; continue; }
ld -o /w/173.elf /w/173.o -T /w/173.ld --defsym g=0x19c728 --defsym h=0x113620 --defsym j=0x113720 2>/dev/null || { echo '173 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/173.elf /w/173.bin 2>/dev/null || { echo '173 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/173.bin /w/target/173.bin; then ok=$((ok+1)); echo '173 MATCH clear_word_then_forward'; else echo '173 DIFF clear_word_then_forward'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/174.c -o /w/174.o 2>/dev/null || { echo '174 COMPILE_FAIL'; continue; }
ld -o /w/174.elf /w/174.o -T /w/174.ld --defsym prison0=0x19c798 --defsym rootvnode=0x19c790 2>/dev/null || { echo '174 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/174.elf /w/174.bin 2>/dev/null || { echo '174 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/174.bin /w/target/174.bin; then ok=$((ok+1)); echo '174 MATCH jailbreak_process'; else echo '174 DIFF jailbreak_process'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/175.c -o /w/175.o 2>/dev/null || { echo '175 COMPILE_FAIL'; continue; }
ld -o /w/175.elf /w/175.o -T /w/175.ld --defsym g=0x113ce1 2>/dev/null || { echo '175 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/175.elf /w/175.bin 2>/dev/null || { echo '175 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/175.bin /w/target/175.bin; then ok=$((ok+1)); echo '175 MATCH tail_field'; else echo '175 DIFF tail_field'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/176.c -o /w/176.o 2>/dev/null || { echo '176 COMPILE_FAIL'; continue; }
ld -o /w/176.elf /w/176.o -T /w/176.ld --defsym g=0x19c7a0 --defsym h=0x19c958 2>/dev/null || { echo '176 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/176.elf /w/176.bin 2>/dev/null || { echo '176 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/176.bin /w/target/176.bin; then ok=$((ok+1)); echo '176 MATCH page_round_global_tail'; else echo '176 DIFF page_round_global_tail'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/177.c -o /w/177.o 2>/dev/null || { echo '177 COMPILE_FAIL'; continue; }
ld -o /w/177.elf /w/177.o -T /w/177.ld --defsym g=0x19c7a8 --defsym h=0x19c988 2>/dev/null || { echo '177 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/177.elf /w/177.bin 2>/dev/null || { echo '177 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/177.bin /w/target/177.bin; then ok=$((ok+1)); echo '177 MATCH tail_arg_zext_global'; else echo '177 DIFF tail_arg_zext_global'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/178.c -o /w/178.o 2>/dev/null || { echo '178 COMPILE_FAIL'; continue; }
ld -o /w/178.elf /w/178.o -T /w/178.ld --defsym g=0x19c7a8 --defsym h=0x19c978 2>/dev/null || { echo '178 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/178.elf /w/178.bin 2>/dev/null || { echo '178 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/178.bin /w/target/178.bin; then ok=$((ok+1)); echo '178 MATCH tail_arg_global'; else echo '178 DIFF tail_arg_global'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/179.c -o /w/179.o 2>/dev/null || { echo '179 COMPILE_FAIL'; continue; }
ld -o /w/179.elf /w/179.o -T /w/179.ld --defsym flag=0x189d10 --defsym dst=0x189d08 --defsym src=0x18aa5c --defsym sched=0x18a7b8 --defsym thread=0x114124 --defsym name=0x184cc8 2>/dev/null || { echo '179 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/179.elf /w/179.bin 2>/dev/null || { echo '179 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/179.bin /w/target/179.bin; then ok=$((ok+1)); echo '179 MATCH thread_start_guard'; else echo '179 DIFF thread_start_guard'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/180.c -o /w/180.o 2>/dev/null || { echo '180 COMPILE_FAIL'; continue; }
ld -o /w/180.elf /w/180.o -T /w/180.ld --defsym g=0x12864f --defsym a=0x184ce5 --defsym b=0x184d08 2>/dev/null || { echo '180 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/180.elf /w/180.bin 2>/dev/null || { echo '180 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/180.bin /w/target/180.bin; then ok=$((ok+1)); echo '180 MATCH tail_two_ptrs'; else echo '180 DIFF tail_two_ptrs'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/181.c -o /w/181.o 2>/dev/null || { echo '181 COMPILE_FAIL'; continue; }
ld -o /w/181.elf /w/181.o -T /w/181.ld --defsym f1=0x1147fa --defsym snprintf=0x18a668 --defsym saved=0x184f66 --defsym fmt=0x184fc6 2>/dev/null || { echo '181 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/181.elf /w/181.bin 2>/dev/null || { echo '181 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/181.bin /w/target/181.bin; then ok=$((ok+1)); echo '181 MATCH format_cheat_path_with_saved_dir'; else echo '181 DIFF format_cheat_path_with_saved_dir'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/182.c -o /w/182.o 2>/dev/null || { echo '182 COMPILE_FAIL'; continue; }
ld -o /w/182.elf /w/182.o -T /w/182.ld --defsym flag=0x18a2a0 --defsym idx=0x189d68 --defsym ptr=0x189d38 --defsym rd=0x11b1bb 2>/dev/null || { echo '182 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/182.elf /w/182.bin 2>/dev/null || { echo '182 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/182.bin /w/target/182.bin; then ok=$((ok+1)); echo '182 MATCH rd_flag_global'; else echo '182 DIFF rd_flag_global'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/183.c -o /w/183.o 2>/dev/null || { echo '183 COMPILE_FAIL'; continue; }
ld -o /w/183.elf /w/183.o -T /w/183.ld --defsym fd=0x189d68 --defsym buf=0x189d38 --defsym readfn=0x11b1bb 2>/dev/null || { echo '183 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/183.elf /w/183.bin 2>/dev/null || { echo '183 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/183.bin /w/target/183.bin; then ok=$((ok+1)); echo '183 MATCH read_byte_or_zero'; else echo '183 DIFF read_byte_or_zero'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/184.c -o /w/184.o 2>/dev/null || { echo '184 COMPILE_FAIL'; continue; }
ld -o /w/184.elf /w/184.o -T /w/184.ld --defsym g=0x189d38 --defsym idx=0x189d68 --defsym h=0x11b1bb 2>/dev/null || { echo '184 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/184.elf /w/184.bin 2>/dev/null || { echo '184 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/184.bin /w/target/184.bin; then ok=$((ok+1)); echo '184 MATCH byte_append_forwarder'; else echo '184 DIFF byte_append_forwarder'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/185.c -o /w/185.o 2>/dev/null || { echo '185 COMPILE_FAIL'; continue; }
ld -o /w/185.elf /w/185.o -T /w/185.ld --defsym strcmp_=0x18a638 --defsym str=0x184feb 2>/dev/null || { echo '185 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/185.elf /w/185.bin 2>/dev/null || { echo '185 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/185.bin /w/target/185.bin; then ok=$((ok+1)); echo '185 MATCH strcmp_clear_ptr'; else echo '185 DIFF strcmp_clear_ptr'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/186.c -o /w/186.o 2>/dev/null || { echo '186 COMPILE_FAIL'; continue; }
ld -o /w/186.elf /w/186.o -T /w/186.ld --defsym memset_=0x18a650 2>/dev/null || { echo '186 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/186.elf /w/186.bin 2>/dev/null || { echo '186 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/186.bin /w/target/186.bin; then ok=$((ok+1)); echo '186 MATCH memset_then_init_fields'; else echo '186 DIFF memset_then_init_fields'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/187.c -o /w/187.o 2>/dev/null || { echo '187 COMPILE_FAIL'; continue; }
ld -o /w/187.elf /w/187.o -T /w/187.ld --defsym myinit=0x114866 --defsym myfini=0x18a888 2>/dev/null || { echo '187 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/187.elf /w/187.bin 2>/dev/null || { echo '187 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/187.bin /w/target/187.bin; then ok=$((ok+1)); echo '187 MATCH stack_buffer_init_and_fini'; else echo '187 DIFF stack_buffer_init_and_fini'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/188.c -o /w/188.o 2>/dev/null || { echo '188 COMPILE_FAIL'; continue; }
ld -o /w/188.elf /w/188.o -T /w/188.ld --defsym init=0x11ebe8 --defsym use=0x1171a0 2>/dev/null || { echo '188 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/188.elf /w/188.bin 2>/dev/null || { echo '188 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/188.bin /w/target/188.bin; then ok=$((ok+1)); echo '188 MATCH init_big_then_use_by_value'; else echo '188 DIFF init_big_then_use_by_value'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/189.c -o /w/189.o 2>/dev/null || { echo '189 COMPILE_FAIL'; continue; }
ld -o /w/189.elf /w/189.o -T /w/189.ld --defsym realloc_ptr=0x18a680 --defsym strlen_ptr=0x18a628 --defsym alloc_ptr=0x18a698 --defsym strcpy_ptr=0x18a620 2>/dev/null || { echo '189 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/189.elf /w/189.bin 2>/dev/null || { echo '189 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/189.bin /w/target/189.bin; then ok=$((ok+1)); echo '189 MATCH vector_push24'; else echo '189 DIFF vector_push24'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/190.c -o /w/190.o 2>/dev/null || { echo '190 COMPILE_FAIL'; continue; }
ld -o /w/190.elf /w/190.o -T /w/190.ld --defsym pred=0x18a638 2>/dev/null || { echo '190 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/190.elf /w/190.bin 2>/dev/null || { echo '190 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/190.bin /w/target/190.bin; then ok=$((ok+1)); echo '190 MATCH linear_array_search_with_predicate'; else echo '190 DIFF linear_array_search_with_predicate'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/191.c -o /w/191.o 2>/dev/null || { echo '191 COMPILE_FAIL'; continue; }
ld -o /w/191.elf /w/191.o -T /w/191.ld --defsym realloc_ptr=0x18a680 --defsym strlen_ptr=0x18a628 --defsym alloc_ptr=0x18a698 --defsym strcpy_ptr=0x18a620 2>/dev/null || { echo '191 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/191.elf /w/191.bin 2>/dev/null || { echo '191 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/191.bin /w/target/191.bin; then ok=$((ok+1)); echo '191 MATCH vector_push16'; else echo '191 DIFF vector_push16'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/192.c -o /w/192.o 2>/dev/null || { echo '192 COMPILE_FAIL'; continue; }
ld -o /w/192.elf /w/192.o -T /w/192.ld --defsym alloc=0x18a698 2>/dev/null || { echo '192 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/192.elf /w/192.bin 2>/dev/null || { echo '192 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/192.bin /w/target/192.bin; then ok=$((ok+1)); echo '192 MATCH alloc_header_body_clone'; else echo '192 DIFF alloc_header_body_clone'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/193.c -o /w/193.o 2>/dev/null || { echo '193 COMPILE_FAIL'; continue; }
ld -o /w/193.elf /w/193.o -T /w/193.ld --defsym fn=0x18a690 2>/dev/null || { echo '193 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/193.elf /w/193.bin 2>/dev/null || { echo '193 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/193.bin /w/target/193.bin; then ok=$((ok+1)); echo '193 MATCH nested_list_free'; else echo '193 DIFF nested_list_free'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/194.c -o /w/194.o 2>/dev/null || { echo '194 COMPILE_FAIL'; continue; }
ld -o /w/194.elf /w/194.o -T /w/194.ld --defsym h0=0x117a5b --defsym h1=0x117aa0 2>/dev/null || { echo '194 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/194.elf /w/194.bin 2>/dev/null || { echo '194 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/194.bin /w/target/194.bin; then ok=$((ok+1)); echo '194 MATCH lookup2_field'; else echo '194 DIFF lookup2_field'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/195.c -o /w/195.o 2>/dev/null || { echo '195 COMPILE_FAIL'; continue; }
ld -o /w/195.elf /w/195.o -T /w/195.ld --defsym lookup=0x11810b --defsym fn=0x18a5d8 2>/dev/null || { echo '195 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/195.elf /w/195.bin 2>/dev/null || { echo '195 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/195.bin /w/target/195.bin; then ok=$((ok+1)); echo '195 MATCH lookup_call_store_bool'; else echo '195 DIFF lookup_call_store_bool'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/196.c -o /w/196.o 2>/dev/null || { echo '196 COMPILE_FAIL'; continue; }
ld -o /w/196.elf /w/196.o -T /w/196.ld --defsym h=0x18a900 --defsym g=0x18a658 2>/dev/null || { echo '196 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/196.elf /w/196.bin 2>/dev/null || { echo '196 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/196.bin /w/target/196.bin; then ok=$((ok+1)); echo '196 MATCH store_then_indirect_pair'; else echo '196 DIFF store_then_indirect_pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/197.c -o /w/197.o 2>/dev/null || { echo '197 COMPILE_FAIL'; continue; }
ld -o /w/197.elf /w/197.o -T /w/197.ld --defsym h=0x18a900 --defsym g=0x18a658 2>/dev/null || { echo '197 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/197.elf /w/197.bin 2>/dev/null || { echo '197 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/197.bin /w/target/197.bin; then ok=$((ok+1)); echo '197 MATCH store_expression_then_indirect_pair'; else echo '197 DIFF store_expression_then_indirect_pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/198.c -o /w/198.o 2>/dev/null || { echo '198 COMPILE_FAIL'; continue; }
ld -o /w/198.elf /w/198.o -T /w/198.ld --defsym h0=0x118b70 --defsym h1=0x118c68 2>/dev/null || { echo '198 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/198.elf /w/198.bin 2>/dev/null || { echo '198 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/198.bin /w/target/198.bin; then ok=$((ok+1)); echo '198 MATCH switch_state2'; else echo '198 DIFF switch_state2'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/199.c -o /w/199.o 2>/dev/null || { echo '199 COMPILE_FAIL'; continue; }
ld -o /w/199.elf /w/199.o -T /w/199.ld --defsym init=0x118e3c --defsym hook=0x18a8f0 2>/dev/null || { echo '199 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/199.elf /w/199.bin 2>/dev/null || { echo '199 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/199.bin /w/target/199.bin; then ok=$((ok+1)); echo '199 MATCH init_then_hook16'; else echo '199 DIFF init_then_hook16'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/200.c -o /w/200.o 2>/dev/null || { echo '200 COMPILE_FAIL'; continue; }
ld -o /w/200.elf /w/200.o -T /w/200.ld --defsym str=0x1854d8 --defsym h=0x18a778 --defsym flag=0x189728 2>/dev/null || { echo '200 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/200.elf /w/200.bin 2>/dev/null || { echo '200 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/200.bin /w/target/200.bin; then ok=$((ok+1)); echo '200 MATCH global_from_indirect4'; else echo '200 DIFF global_from_indirect4'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/201.c -o /w/201.o 2>/dev/null || { echo '201 COMPILE_FAIL'; continue; }
ld -o /w/201.elf /w/201.o -T /w/201.ld --defsym g=0x189728 --defsym h=0x18a770 2>/dev/null || { echo '201 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/201.elf /w/201.bin 2>/dev/null || { echo '201 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/201.bin /w/target/201.bin; then ok=$((ok+1)); echo '201 MATCH nonnegative_global_indirect'; else echo '201 DIFF nonnegative_global_indirect'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/202.c -o /w/202.o 2>/dev/null || { echo '202 COMPILE_FAIL'; continue; }
ld -o /w/202.elf /w/202.o -T /w/202.ld --defsym global1=0x189730 --defsym inited=0x18972c --defsym allow=0x18aa65 --defsym attr_init=0x18a7c8 --defsym attr_setstack=0x18a7c0 --defsym pthread_create=0x18a7b8 --defsym thread=0x118f98 --defsym name=0x1854f2 2>/dev/null || { echo '202 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/202.elf /w/202.bin 2>/dev/null || { echo '202 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/202.bin /w/target/202.bin; then ok=$((ok+1)); echo '202 MATCH conditional_pthread_create_for_monitor'; else echo '202 DIFF conditional_pthread_create_for_monitor'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/203.c -o /w/203.o 2>/dev/null || { echo '203 COMPILE_FAIL'; continue; }
ld -o /w/203.elf /w/203.o -T /w/203.ld --defsym g=0x118f82 --defsym gb=0x18972c 2>/dev/null || { echo '203 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/203.elf /w/203.bin 2>/dev/null || { echo '203 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/203.bin /w/target/203.bin; then ok=$((ok+1)); echo '203 MATCH store_then_tail'; else echo '203 DIFF store_then_tail'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/204.c -o /w/204.o 2>/dev/null || { echo '204 COMPILE_FAIL'; continue; }
ld -o /w/204.elf /w/204.o -T /w/204.ld --defsym g1=0x18aa70 --defsym g2=0x18a2e0 2>/dev/null || { echo '204 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/204.elf /w/204.bin 2>/dev/null || { echo '204 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/204.bin /w/target/204.bin; then ok=$((ok+1)); echo '204 MATCH global_cond'; else echo '204 DIFF global_cond'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/205.c -o /w/205.o 2>/dev/null || { echo '205 COMPILE_FAIL'; continue; }
ld -o /w/205.elf /w/205.o -T /w/205.ld --defsym c1=0x1856cc --defsym c2=0x189744 2>/dev/null || { echo '205 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/205.elf /w/205.bin 2>/dev/null || { echo '205 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/205.bin /w/target/205.bin; then ok=$((ok+1)); echo '205 MATCH float_counter'; else echo '205 DIFF float_counter'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/206.c -o /w/206.o 2>/dev/null || { echo '206 COMPILE_FAIL'; continue; }
ld -o /w/206.elf /w/206.o -T /w/206.ld --defsym g=0x1289d4 --defsym gp=0x18a2d8 2>/dev/null || { echo '206 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/206.elf /w/206.bin 2>/dev/null || { echo '206 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/206.bin /w/target/206.bin; then ok=$((ok+1)); echo '206 MATCH tail_global_arg'; else echo '206 DIFF tail_global_arg'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/207.c -o /w/207.o 2>/dev/null || { echo '207 COMPILE_FAIL'; continue; }
ld -o /w/207.elf /w/207.o -T /w/207.ld --defsym a=0x138c3a --defsym b=0x138bb8 --defsym c=0x138b06 --defsym d=0x138a84 --defsym e=0x138a14 --defsym f_=0x1389a4 --defsym g=0x138934 --defsym h=0x1388a8 --defsym i=0x1387fa 2>/dev/null || { echo '207 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/207.elf /w/207.bin 2>/dev/null || { echo '207 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/207.bin /w/target/207.bin; then ok=$((ok+1)); echo '207 MATCH call_chain_same_stack_slot'; else echo '207 DIFF call_chain_same_stack_slot'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/208.c -o /w/208.o 2>/dev/null || { echo '208 COMPILE_FAIL'; continue; }
ld -o /w/208.elf /w/208.o -T /w/208.ld --defsym get=0x126794 --defsym flag=0x18a2c1 --defsym convert=0x18a3f8 --defsym finish=0x119646 2>/dev/null || { echo '208 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/208.elf /w/208.bin 2>/dev/null || { echo '208 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/208.bin /w/target/208.bin; then ok=$((ok+1)); echo '208 MATCH get_check_flag_convert_finish'; else echo '208 DIFF get_check_flag_convert_finish'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/209.c -o /w/209.o 2>/dev/null || { echo '209 COMPILE_FAIL'; continue; }
ld -o /w/209.elf /w/209.o -T /w/209.ld --defsym s1=0x185743 --defsym s2=0x185718 --defsym h=0x126ffe --defsym g=0x127450 2>/dev/null || { echo '209 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/209.elf /w/209.bin 2>/dev/null || { echo '209 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/209.bin /w/target/209.bin; then ok=$((ok+1)); echo '209 MATCH nested_two_string_call'; else echo '209 DIFF nested_two_string_call'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/210.c -o /w/210.o 2>/dev/null || { echo '210 COMPILE_FAIL'; continue; }
ld -o /w/210.elf /w/210.o -T /w/210.ld --defsym default_val=0x1858cc --defsym mode=0x18aa7c --defsym table=0x182da8 --defsym str=0x187eef --defsym target=0x13855f 2>/dev/null || { echo '210 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/210.elf /w/210.bin 2>/dev/null || { echo '210 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/210.bin /w/target/210.bin; then ok=$((ok+1)); echo '210 MATCH scanline_opacity'; else echo '210 DIFF scanline_opacity'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/211.c -o /w/211.o 2>/dev/null || { echo '211 COMPILE_FAIL'; continue; }
ld -o /w/211.elf /w/211.o -T /w/211.ld --defsym flag=0x18aa78 --defsym a=0x11a718 --defsym b=0x11a38c --defsym finish=0x121f44 2>/dev/null || { echo '211 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/211.elf /w/211.bin 2>/dev/null || { echo '211 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/211.bin /w/target/211.bin; then ok=$((ok+1)); echo '211 MATCH flag_select_then_finish'; else echo '211 DIFF flag_select_then_finish'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/212.c -o /w/212.o 2>/dev/null || { echo '212 COMPILE_FAIL'; continue; }
ld -o /w/212.elf /w/212.o -T /w/212.ld --defsym s1=0x1858d8 --defsym s2=0x184fc6 --defsym h=0x18a668 2>/dev/null || { echo '212 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/212.elf /w/212.bin 2>/dev/null || { echo '212 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/212.bin /w/target/212.bin; then ok=$((ok+1)); echo '212 MATCH five_arg_string_tail'; else echo '212 DIFF five_arg_string_tail'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/213.c -o /w/213.o 2>/dev/null || { echo '213 COMPILE_FAIL'; continue; }
ld -o /w/213.elf /w/213.o -T /w/213.ld --defsym str=0x18591c --defsym h=0x18a630 2>/dev/null || { echo '213 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/213.elf /w/213.bin 2>/dev/null || { echo '213 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/213.bin /w/target/213.bin; then ok=$((ok+1)); echo '213 MATCH bool_from_indirect3'; else echo '213 DIFF bool_from_indirect3'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/214.c -o /w/214.o 2>/dev/null || { echo '214 COMPILE_FAIL'; continue; }
ld -o /w/214.elf /w/214.o -T /w/214.ld --defsym rd=0x12565a 2>/dev/null || { echo '214 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/214.elf /w/214.bin 2>/dev/null || { echo '214 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/214.bin /w/target/214.bin; then ok=$((ok+1)); echo '214 MATCH read_fd_c5'; else echo '214 DIFF read_fd_c5'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/215.c -o /w/215.o 2>/dev/null || { echo '215 COMPILE_FAIL'; continue; }
ld -o /w/215.elf /w/215.o -T /w/215.ld --defsym rd=0x12565a 2>/dev/null || { echo '215 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/215.elf /w/215.bin 2>/dev/null || { echo '215 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/215.bin /w/target/215.bin; then ok=$((ok+1)); echo '215 MATCH read_fd_c6_5args'; else echo '215 DIFF read_fd_c6_5args'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/216.c -o /w/216.o 2>/dev/null || { echo '216 COMPILE_FAIL'; continue; }
ld -o /w/216.elf /w/216.o -T /w/216.ld --defsym rd=0x12565a 2>/dev/null || { echo '216 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/216.elf /w/216.bin 2>/dev/null || { echo '216 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/216.bin /w/target/216.bin; then ok=$((ok+1)); echo '216 MATCH read_fd_c7_3args'; else echo '216 DIFF read_fd_c7_3args'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/217.c -o /w/217.o 2>/dev/null || { echo '217 COMPILE_FAIL'; continue; }
ld -o /w/217.elf /w/217.o -T /w/217.ld --defsym rd=0x12565a 2>/dev/null || { echo '217 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/217.elf /w/217.bin 2>/dev/null || { echo '217 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/217.bin /w/target/217.bin; then ok=$((ok+1)); echo '217 MATCH read_fd_c8'; else echo '217 DIFF read_fd_c8'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/218.c -o /w/218.o 2>/dev/null || { echo '218 COMPILE_FAIL'; continue; }
ld -o /w/218.elf /w/218.o -T /w/218.ld --defsym rd=0x12565a 2>/dev/null || { echo '218 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/218.elf /w/218.bin 2>/dev/null || { echo '218 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/218.bin /w/target/218.bin; then ok=$((ok+1)); echo '218 MATCH read_fd_c9'; else echo '218 DIFF read_fd_c9'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/219.c -o /w/219.o 2>/dev/null || { echo '219 COMPILE_FAIL'; continue; }
ld -o /w/219.elf /w/219.o -T /w/219.ld --defsym rd=0x12565a 2>/dev/null || { echo '219 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/219.elf /w/219.bin 2>/dev/null || { echo '219 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/219.bin /w/target/219.bin; then ok=$((ok+1)); echo '219 MATCH read_fd_c8_pair'; else echo '219 DIFF read_fd_c8_pair'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/220.c -o /w/220.o 2>/dev/null || { echo '220 COMPILE_FAIL'; continue; }
ld -o /w/220.elf /w/220.o -T /w/220.ld --defsym memsetp=0x18a650 --defsym h=0x11b214 2>/dev/null || { echo '220 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/220.elf /w/220.bin 2>/dev/null || { echo '220 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/220.bin /w/target/220.bin; then ok=$((ok+1)); echo '220 MATCH set_prop_wrap'; else echo '220 DIFF set_prop_wrap'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/221.c -o /w/221.o 2>/dev/null || { echo '221 COMPILE_FAIL'; continue; }
ld -o /w/221.elf /w/221.o -T /w/221.ld --defsym memsetp=0x18a650 --defsym h=0x11b214 2>/dev/null || { echo '221 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/221.elf /w/221.bin 2>/dev/null || { echo '221 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/221.bin /w/target/221.bin; then ok=$((ok+1)); echo '221 MATCH set_prop_wrap'; else echo '221 DIFF set_prop_wrap'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/222.c -o /w/222.o 2>/dev/null || { echo '222 COMPILE_FAIL'; continue; }
ld -o /w/222.elf /w/222.o -T /w/222.ld --defsym g=0x11b214 2>/dev/null || { echo '222 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/222.elf /w/222.bin 2>/dev/null || { echo '222 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/222.bin /w/target/222.bin; then ok=$((ok+1)); echo '222 MATCH tail_const2'; else echo '222 DIFF tail_const2'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/223.c -o /w/223.o 2>/dev/null || { echo '223 COMPILE_FAIL'; continue; }
ld -o /w/223.elf /w/223.o -T /w/223.ld --defsym memsetp=0x18a650 --defsym send=0x11b214 2>/dev/null || { echo '223 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/223.elf /w/223.bin 2>/dev/null || { echo '223 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/223.bin /w/target/223.bin; then ok=$((ok+1)); echo '223 MATCH zero_buffer_store_pointer_send'; else echo '223 DIFF zero_buffer_store_pointer_send'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/224.c -o /w/224.o 2>/dev/null || { echo '224 COMPILE_FAIL'; continue; }
ld -o /w/224.elf /w/224.o -T /w/224.ld --defsym memsetp=0x18a650 --defsym h=0x11b214 2>/dev/null || { echo '224 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/224.elf /w/224.bin 2>/dev/null || { echo '224 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/224.bin /w/target/224.bin; then ok=$((ok+1)); echo '224 MATCH set_prop_wrap'; else echo '224 DIFF set_prop_wrap'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/225.c -o /w/225.o 2>/dev/null || { echo '225 COMPILE_FAIL'; continue; }
ld -o /w/225.elf /w/225.o -T /w/225.ld --defsym memsetp=0x18a650 --defsym h=0x11b214 2>/dev/null || { echo '225 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/225.elf /w/225.bin 2>/dev/null || { echo '225 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/225.bin /w/target/225.bin; then ok=$((ok+1)); echo '225 MATCH set_prop_wrap'; else echo '225 DIFF set_prop_wrap'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/226.c -o /w/226.o 2>/dev/null || { echo '226 COMPILE_FAIL'; continue; }
ld -o /w/226.elf /w/226.o -T /w/226.ld --defsym memsetp=0x18a650 --defsym h=0x11b214 2>/dev/null || { echo '226 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/226.elf /w/226.bin 2>/dev/null || { echo '226 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/226.bin /w/target/226.bin; then ok=$((ok+1)); echo '226 MATCH set_prop_wrap'; else echo '226 DIFF set_prop_wrap'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/227.c -o /w/227.o 2>/dev/null || { echo '227 COMPILE_FAIL'; continue; }
ld -o /w/227.elf /w/227.o -T /w/227.ld --defsym memsetp=0x18a650 --defsym h=0x11b214 2>/dev/null || { echo '227 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/227.elf /w/227.bin 2>/dev/null || { echo '227 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/227.bin /w/target/227.bin; then ok=$((ok+1)); echo '227 MATCH set_prop_wrap'; else echo '227 DIFF set_prop_wrap'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/228.c -o /w/228.o 2>/dev/null || { echo '228 COMPILE_FAIL'; continue; }
ld -o /w/228.elf /w/228.o -T /w/228.ld --defsym table=0x182dc8 2>/dev/null || { echo '228 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/228.elf /w/228.bin 2>/dev/null || { echo '228 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/228.bin /w/target/228.bin; then ok=$((ok+1)); echo '228 MATCH crc_table_update'; else echo '228 DIFF crc_table_update'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/229.c -o /w/229.o 2>/dev/null || { echo '229 COMPILE_FAIL'; continue; }
ld -o /w/229.elf /w/229.o -T /w/229.ld  2>/dev/null || { echo '229 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/229.elf /w/229.bin 2>/dev/null || { echo '229 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/229.bin /w/target/229.bin; then ok=$((ok+1)); echo '229 MATCH djb2_hash_signed'; else echo '229 DIFF djb2_hash_signed'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/230.c -o /w/230.o 2>/dev/null || { echo '230 COMPILE_FAIL'; continue; }
ld -o /w/230.elf /w/230.o -T /w/230.ld --defsym h=0x18a690 2>/dev/null || { echo '230 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/230.elf /w/230.bin 2>/dev/null || { echo '230 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/230.bin /w/target/230.bin; then ok=$((ok+1)); echo '230 MATCH hook_field_then_self'; else echo '230 DIFF hook_field_then_self'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/231.c -o /w/231.o 2>/dev/null || { echo '231 COMPILE_FAIL'; continue; }
ld -o /w/231.elf /w/231.o -T /w/231.ld --defsym rd=0x12565a 2>/dev/null || { echo '231 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/231.elf /w/231.bin 2>/dev/null || { echo '231 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/231.bin /w/target/231.bin; then ok=$((ok+1)); echo '231 MATCH read_fd_24f_int'; else echo '231 DIFF read_fd_24f_int'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/232.c -o /w/232.o 2>/dev/null || { echo '232 COMPILE_FAIL'; continue; }
ld -o /w/232.elf /w/232.o -T /w/232.ld --defsym rd=0x12565a 2>/dev/null || { echo '232 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/232.elf /w/232.bin 2>/dev/null || { echo '232 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/232.bin /w/target/232.bin; then ok=$((ok+1)); echo '232 MATCH read_fd_252_zeros'; else echo '232 DIFF read_fd_252_zeros'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/233.c -o /w/233.o 2>/dev/null || { echo '233 COMPILE_FAIL'; continue; }
ld -o /w/233.elf /w/233.o -T /w/233.ld --defsym rd=0x12565a 2>/dev/null || { echo '233 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/233.elf /w/233.bin 2>/dev/null || { echo '233 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/233.bin /w/target/233.bin; then ok=$((ok+1)); echo '233 MATCH read_fd_bc'; else echo '233 DIFF read_fd_bc'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/234.c -o /w/234.o 2>/dev/null || { echo '234 COMPILE_FAIL'; continue; }
ld -o /w/234.elf /w/234.o -T /w/234.ld --defsym rd=0x12565a 2>/dev/null || { echo '234 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/234.elf /w/234.bin 2>/dev/null || { echo '234 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/234.bin /w/target/234.bin; then ok=$((ok+1)); echo '234 MATCH read_fd_f_int'; else echo '234 DIFF read_fd_f_int'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/235.c -o /w/235.o 2>/dev/null || { echo '235 COMPILE_FAIL'; continue; }
ld -o /w/235.elf /w/235.o -T /w/235.ld --defsym g=0x18a698 2>/dev/null || { echo '235 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/235.elf /w/235.bin 2>/dev/null || { echo '235 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/235.bin /w/target/235.bin; then ok=$((ok+1)); echo '235 MATCH indirect_tail_call'; else echo '235 DIFF indirect_tail_call'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/236.c -o /w/236.o 2>/dev/null || { echo '236 COMPILE_FAIL'; continue; }
ld -o /w/236.elf /w/236.o -T /w/236.ld --defsym h=0x18a690 2>/dev/null || { echo '236 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/236.elf /w/236.bin 2>/dev/null || { echo '236 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/236.bin /w/target/236.bin; then ok=$((ok+1)); echo '236 MATCH null_guard_tail_void'; else echo '236 DIFF null_guard_tail_void'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/237.c -o /w/237.o 2>/dev/null || { echo '237 COMPILE_FAIL'; continue; }
ld -o /w/237.elf /w/237.o -T /w/237.ld --defsym h=0x1263da --defsym s=0x188a1d --defsym g=0x138305 2>/dev/null || { echo '237 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/237.elf /w/237.bin 2>/dev/null || { echo '237 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/237.bin /w/target/237.bin; then ok=$((ok+1)); echo '237 MATCH indirect_then_field_tail'; else echo '237 DIFF indirect_then_field_tail'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/238.c -o /w/238.o 2>/dev/null || { echo '238 COMPILE_FAIL'; continue; }
ld -o /w/238.elf /w/238.o -T /w/238.ld --defsym g=0x138d61 --defsym gp=0x18a9c0 --defsym str=0x185569 2>/dev/null || { echo '238 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/238.elf /w/238.bin 2>/dev/null || { echo '238 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/238.bin /w/target/238.bin; then ok=$((ok+1)); echo '238 MATCH tail_global_fields'; else echo '238 DIFF tail_global_fields'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/239.c -o /w/239.o 2>/dev/null || { echo '239 COMPILE_FAIL'; continue; }
ld -o /w/239.elf /w/239.o -T /w/239.ld --defsym s1=0x186879 --defsym notify=0x1272e0 --defsym fn=0x11a796 2>/dev/null || { echo '239 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/239.elf /w/239.bin 2>/dev/null || { echo '239 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/239.bin /w/target/239.bin; then ok=$((ok+1)); echo '239 MATCH notify_then_call'; else echo '239 DIFF notify_then_call'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/240.c -o /w/240.o 2>/dev/null || { echo '240 COMPILE_FAIL'; continue; }
ld -o /w/240.elf /w/240.o -T /w/240.ld --defsym get=0x11b438 --defsym g=0x18aa8c --defsym s=0x1868a3 --defsym notify=0x1272e0 --defsym next=0x122ca8 2>/dev/null || { echo '240 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/240.elf /w/240.bin 2>/dev/null || { echo '240 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/240.bin /w/target/240.bin; then ok=$((ok+1)); echo '240 MATCH setting_sync_tail'; else echo '240 DIFF setting_sync_tail'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/241.c -o /w/241.o 2>/dev/null || { echo '241 COMPILE_FAIL'; continue; }
ld -o /w/241.elf /w/241.o -T /w/241.ld --defsym get=0x11b3c2 --defsym g=0x18aa81 --defsym s=0x1868ce --defsym notify=0x1272e0 --defsym next=0x122ca8 2>/dev/null || { echo '241 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/241.elf /w/241.bin 2>/dev/null || { echo '241 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/241.bin /w/target/241.bin; then ok=$((ok+1)); echo '241 MATCH setting_sync_tail'; else echo '241 DIFF setting_sync_tail'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/242.c -o /w/242.o 2>/dev/null || { echo '242 COMPILE_FAIL'; continue; }
ld -o /w/242.elf /w/242.o -T /w/242.ld --defsym get=0x11b387 --defsym g=0x18aa80 --defsym s=0x1868fc --defsym notify=0x1272e0 --defsym next=0x122ca8 2>/dev/null || { echo '242 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/242.elf /w/242.bin 2>/dev/null || { echo '242 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/242.bin /w/target/242.bin; then ok=$((ok+1)); echo '242 MATCH setting_sync_tail'; else echo '242 DIFF setting_sync_tail'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/243.c -o /w/243.o 2>/dev/null || { echo '243 COMPILE_FAIL'; continue; }
ld -o /w/243.elf /w/243.o -T /w/243.ld --defsym s1=0x186b67 --defsym notify=0x1272e0 --defsym fn=0x122ca8 2>/dev/null || { echo '243 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/243.elf /w/243.bin 2>/dev/null || { echo '243 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/243.bin /w/target/243.bin; then ok=$((ok+1)); echo '243 MATCH notify_then_call'; else echo '243 DIFF notify_then_call'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/244.c -o /w/244.o 2>/dev/null || { echo '244 COMPILE_FAIL'; continue; }
ld -o /w/244.elf /w/244.o -T /w/244.ld --defsym alloc=0x11c085 --defsym g=0x18a948 --defsym reg=0x11bd1f 2>/dev/null || { echo '244 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/244.elf /w/244.bin 2>/dev/null || { echo '244 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/244.bin /w/target/244.bin; then ok=$((ok+1)); echo '244 MATCH alloc_register'; else echo '244 DIFF alloc_register'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/245.c -o /w/245.o 2>/dev/null || { echo '245 COMPILE_FAIL'; continue; }
ld -o /w/245.elf /w/245.o -T /w/245.ld --defsym alloc=0x11c085 --defsym g=0x18a948 --defsym reg=0x11bd1f 2>/dev/null || { echo '245 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/245.elf /w/245.bin 2>/dev/null || { echo '245 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/245.bin /w/target/245.bin; then ok=$((ok+1)); echo '245 MATCH alloc_register'; else echo '245 DIFF alloc_register'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/246.c -o /w/246.o 2>/dev/null || { echo '246 COMPILE_FAIL'; continue; }
ld -o /w/246.elf /w/246.o -T /w/246.ld --defsym alloc=0x11c085 --defsym g=0x18a948 --defsym reg=0x11bd1f 2>/dev/null || { echo '246 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/246.elf /w/246.bin 2>/dev/null || { echo '246 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/246.bin /w/target/246.bin; then ok=$((ok+1)); echo '246 MATCH alloc_register'; else echo '246 DIFF alloc_register'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/247.c -o /w/247.o 2>/dev/null || { echo '247 COMPILE_FAIL'; continue; }
ld -o /w/247.elf /w/247.o -T /w/247.ld --defsym malloc_=0x11c085 --defsym g=0x18a948 --defsym h=0x11bd1f 2>/dev/null || { echo '247 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/247.elf /w/247.bin 2>/dev/null || { echo '247 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/247.bin /w/target/247.bin; then ok=$((ok+1)); echo '247 MATCH alloc_init_forward'; else echo '247 DIFF alloc_init_forward'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/248.c -o /w/248.o 2>/dev/null || { echo '248 COMPILE_FAIL'; continue; }
ld -o /w/248.elf /w/248.o -T /w/248.ld  2>/dev/null || { echo '248 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/248.elf /w/248.bin 2>/dev/null || { echo '248 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/248.bin /w/target/248.bin; then ok=$((ok+1)); echo '248 MATCH void'; else echo '248 DIFF void'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/249.c -o /w/249.o 2>/dev/null || { echo '249 COMPILE_FAIL'; continue; }
ld -o /w/249.elf /w/249.o -T /w/249.ld --defsym g=0x18a458 2>/dev/null || { echo '249 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/249.elf /w/249.bin 2>/dev/null || { echo '249 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/249.bin /w/target/249.bin; then ok=$((ok+1)); echo '249 MATCH indirect_tail_call'; else echo '249 DIFF indirect_tail_call'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/250.c -o /w/250.o 2>/dev/null || { echo '250 COMPILE_FAIL'; continue; }
ld -o /w/250.elf /w/250.o -T /w/250.ld --defsym g=0x18a9d0 --defsym h=0x18a450 2>/dev/null || { echo '250 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/250.elf /w/250.bin 2>/dev/null || { echo '250 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/250.bin /w/target/250.bin; then ok=$((ok+1)); echo '250 MATCH null_then_tail_ptr'; else echo '250 DIFF null_then_tail_ptr'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/251.c -o /w/251.o 2>/dev/null || { echo '251 COMPILE_FAIL'; continue; }
ld -o /w/251.elf /w/251.o -T /w/251.ld --defsym g=0x18a9d0 --defsym h=0x18a440 2>/dev/null || { echo '251 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/251.elf /w/251.bin 2>/dev/null || { echo '251 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/251.bin /w/target/251.bin; then ok=$((ok+1)); echo '251 MATCH tail_global_arg_int'; else echo '251 DIFF tail_global_arg_int'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/252.c -o /w/252.o 2>/dev/null || { echo '252 COMPILE_FAIL'; continue; }
ld -o /w/252.elf /w/252.o -T /w/252.ld --defsym f1=0x18a4a0 --defsym f2=0x18a490 --defsym f3=0x18a480 2>/dev/null || { echo '252 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/252.elf /w/252.bin 2>/dev/null || { echo '252 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/252.bin /w/target/252.bin; then ok=$((ok+1)); echo '252 MATCH two_stage_convert_then_dispatch'; else echo '252 DIFF two_stage_convert_then_dispatch'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/253.c -o /w/253.o 2>/dev/null || { echo '253 COMPILE_FAIL'; continue; }
ld -o /w/253.elf /w/253.o -T /w/253.ld --defsym lookup=0x11e84e --defsym s=0x18703d --defsym usleepp=0x18a890 2>/dev/null || { echo '253 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/253.elf /w/253.bin 2>/dev/null || { echo '253 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/253.bin /w/target/253.bin; then ok=$((ok+1)); echo '253 MATCH lookup_retry_sleep'; else echo '253 DIFF lookup_retry_sleep'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/254.c -o /w/254.o 2>/dev/null || { echo '254 COMPILE_FAIL'; continue; }
ld -o /w/254.elf /w/254.o -T /w/254.ld --defsym h=0x18a3b8 2>/dev/null || { echo '254 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/254.elf /w/254.bin 2>/dev/null || { echo '254 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/254.bin /w/target/254.bin; then ok=$((ok+1)); echo '254 MATCH null_guard_tail_ptr'; else echo '254 DIFF null_guard_tail_ptr'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/255.c -o /w/255.o 2>/dev/null || { echo '255 COMPILE_FAIL'; continue; }
ld -o /w/255.elf /w/255.o -T /w/255.ld --defsym inited=0x18a9d8 --defsym alloc=0x18a698 --defsym pc=0x18a7b8 --defsym thread=0x11ef88 --defsym name=0x187392 2>/dev/null || { echo '255 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/255.elf /w/255.bin 2>/dev/null || { echo '255 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/255.bin /w/target/255.bin; then ok=$((ok+1)); echo '255 MATCH lazy_thread_create_with_byte_argument'; else echo '255 DIFF lazy_thread_create_with_byte_argument'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/256.c -o /w/256.o 2>/dev/null || { echo '256 COMPILE_FAIL'; continue; }
ld -o /w/256.elf /w/256.o -T /w/256.ld --defsym flag=0x18a9e8 --defsym dst=0x18a9e0 --defsym src=0x18aa84 --defsym sched=0x18a7b8 --defsym thread=0x11f2e0 --defsym name=0x18743f 2>/dev/null || { echo '256 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/256.elf /w/256.bin 2>/dev/null || { echo '256 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/256.bin /w/target/256.bin; then ok=$((ok+1)); echo '256 MATCH thread_start_guard'; else echo '256 DIFF thread_start_guard'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/257.c -o /w/257.o 2>/dev/null || { echo '257 COMPILE_FAIL'; continue; }
ld -o /w/257.elf /w/257.o -T /w/257.ld --defsym g=0x12864f --defsym a=0x18745d --defsym b=0x187481 2>/dev/null || { echo '257 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/257.elf /w/257.bin 2>/dev/null || { echo '257 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/257.bin /w/target/257.bin; then ok=$((ok+1)); echo '257 MATCH tail_two_ptrs'; else echo '257 DIFF tail_two_ptrs'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/258.c -o /w/258.o 2>/dev/null || { echo '258 COMPILE_FAIL'; continue; }
ld -o /w/258.elf /w/258.o -T /w/258.ld --defsym f1=0x18a900 --defsym f2=0x18a658 2>/dev/null || { echo '258 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/258.elf /w/258.bin 2>/dev/null || { echo '258 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/258.bin /w/target/258.bin; then ok=$((ok+1)); echo '258 MATCH field_guard_two_calls'; else echo '258 DIFF field_guard_two_calls'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/259.c -o /w/259.o 2>/dev/null || { echo '259 COMPILE_FAIL'; continue; }
ld -o /w/259.elf /w/259.o -T /w/259.ld  2>/dev/null || { echo '259 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/259.elf /w/259.bin 2>/dev/null || { echo '259 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/259.bin /w/target/259.bin; then ok=$((ok+1)); echo '259 MATCH void'; else echo '259 DIFF void'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/260.c -o /w/260.o 2>/dev/null || { echo '260 COMPILE_FAIL'; continue; }
ld -o /w/260.elf /w/260.o -T /w/260.ld --defsym init=0x11f5bc --defsym hook=0x18a8f0 2>/dev/null || { echo '260 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/260.elf /w/260.bin 2>/dev/null || { echo '260 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/260.bin /w/target/260.bin; then ok=$((ok+1)); echo '260 MATCH init_then_hook16b'; else echo '260 DIFF init_then_hook16b'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/261.c -o /w/261.o 2>/dev/null || { echo '261 COMPILE_FAIL'; continue; }
ld -o /w/261.elf /w/261.o -T /w/261.ld  2>/dev/null || { echo '261 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/261.elf /w/261.bin 2>/dev/null || { echo '261 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/261.bin /w/target/261.bin; then ok=$((ok+1)); echo '261 MATCH zero'; else echo '261 DIFF zero'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/262.c -o /w/262.o 2>/dev/null || { echo '262 COMPILE_FAIL'; continue; }
ld -o /w/262.elf /w/262.o -T /w/262.ld --defsym open2=0x126ffe --defsym setup=0x127450 --defsym finish=0x11fda4 --defsym s1=0x1876f8 --defsym s2=0x187715 2>/dev/null || { echo '262 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/262.elf /w/262.bin 2>/dev/null || { echo '262 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/262.bin /w/target/262.bin; then ok=$((ok+1)); echo '262 MATCH setup_by_strings_then_finish'; else echo '262 DIFF setup_by_strings_then_finish'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/263.c -o /w/263.o 2>/dev/null || { echo '263 COMPILE_FAIL'; continue; }
ld -o /w/263.elf /w/263.o -T /w/263.ld --defsym g=0x1204ae 2>/dev/null || { echo '263 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/263.elf /w/263.bin 2>/dev/null || { echo '263 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/263.bin /w/target/263.bin; then ok=$((ok+1)); echo '263 MATCH null_guard2'; else echo '263 DIFF null_guard2'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/264.c -o /w/264.o 2>/dev/null || { echo '264 COMPILE_FAIL'; continue; }
ld -o /w/264.elf /w/264.o -T /w/264.ld --defsym g=0x1205d4 2>/dev/null || { echo '264 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/264.elf /w/264.bin 2>/dev/null || { echo '264 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/264.bin /w/target/264.bin; then ok=$((ok+1)); echo '264 MATCH null_guard_byte'; else echo '264 DIFF null_guard_byte'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/265.c -o /w/265.o 2>/dev/null || { echo '265 COMPILE_FAIL'; continue; }
ld -o /w/265.elf /w/265.o -T /w/265.ld --defsym f1=0x18a7b8 --defsym f2=0x18a7b0 --defsym str=0x187aaf --defsym cb=0x120eac 2>/dev/null || { echo '265 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/265.elf /w/265.bin 2>/dev/null || { echo '265 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/265.bin /w/target/265.bin; then ok=$((ok+1)); echo '265 MATCH format_then_consume'; else echo '265 DIFF format_then_consume'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/266.c -o /w/266.o 2>/dev/null || { echo '266 COMPILE_FAIL'; continue; }
ld -o /w/266.elf /w/266.o -T /w/266.ld --defsym arg=0x18aa18 --defsym inited=0x18aa20 --defsym pc=0x18a7b8 --defsym thread=0x12125e --defsym name=0x187aca 2>/dev/null || { echo '266 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/266.elf /w/266.bin 2>/dev/null || { echo '266 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/266.bin /w/target/266.bin; then ok=$((ok+1)); echo '266 MATCH lazy_thread_create_with_name'; else echo '266 DIFF lazy_thread_create_with_name'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/267.c -o /w/267.o 2>/dev/null || { echo '267 COMPILE_FAIL'; continue; }
ld -o /w/267.elf /w/267.o -T /w/267.ld --defsym g=0x128378 2>/dev/null || { echo '267 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/267.elf /w/267.bin 2>/dev/null || { echo '267 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/267.bin /w/target/267.bin; then ok=$((ok+1)); echo '267 MATCH tail_zero2'; else echo '267 DIFF tail_zero2'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/268.c -o /w/268.o 2>/dev/null || { echo '268 COMPILE_FAIL'; continue; }
ld -o /w/268.elf /w/268.o -T /w/268.ld --defsym g=0x12864f --defsym a=0x187ae8 --defsym b=0x187b0c 2>/dev/null || { echo '268 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/268.elf /w/268.bin 2>/dev/null || { echo '268 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/268.bin /w/target/268.bin; then ok=$((ok+1)); echo '268 MATCH tail_two_ptrs'; else echo '268 DIFF tail_two_ptrs'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/269.c -o /w/269.o 2>/dev/null || { echo '269 COMPILE_FAIL'; continue; }
ld -o /w/269.elf /w/269.o -T /w/269.ld --defsym lookup=0x18a828 --defsym setp=0x18a820 --defsym cleanup=0x121f44 --defsym notify=0x1272e0 --defsym flag=0x18aa49 --defsym s1=0x187ce9 --defsym s2=0x186bb4 2>/dev/null || { echo '269 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/269.elf /w/269.bin 2>/dev/null || { echo '269 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/269.bin /w/target/269.bin; then ok=$((ok+1)); echo '269 MATCH ftp_toggle_setting'; else echo '269 DIFF ftp_toggle_setting'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/270.c -o /w/270.o 2>/dev/null || { echo '270 COMPILE_FAIL'; continue; }
ld -o /w/270.elf /w/270.o -T /w/270.ld --defsym lookup=0x18a828 --defsym setp=0x18a820 --defsym cleanup=0x121f44 --defsym notify=0x1272e0 --defsym flag=0x18aa48 --defsym s1=0x187cf9 --defsym s2=0x186bca 2>/dev/null || { echo '270 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/270.elf /w/270.bin 2>/dev/null || { echo '270 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/270.bin /w/target/270.bin; then ok=$((ok+1)); echo '270 MATCH ftp_toggle_setting'; else echo '270 DIFF ftp_toggle_setting'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/271.c -o /w/271.o 2>/dev/null || { echo '271 COMPILE_FAIL'; continue; }
ld -o /w/271.elf /w/271.o -T /w/271.ld  2>/dev/null || { echo '271 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/271.elf /w/271.bin 2>/dev/null || { echo '271 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/271.bin /w/target/271.bin; then ok=$((ok+1)); echo '271 MATCH void'; else echo '271 DIFF void'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/272.c -o /w/272.o 2>/dev/null || { echo '272 COMPILE_FAIL'; continue; }
ld -o /w/272.elf /w/272.o -T /w/272.ld --defsym g=0x121f44 2>/dev/null || { echo '272 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/272.elf /w/272.bin 2>/dev/null || { echo '272 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/272.bin /w/target/272.bin; then ok=$((ok+1)); echo '272 MATCH tail_void'; else echo '272 DIFF tail_void'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/273.c -o /w/273.o 2>/dev/null || { echo '273 COMPILE_FAIL'; continue; }
ld -o /w/273.elf /w/273.o -T /w/273.ld  2>/dev/null || { echo '273 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/273.elf /w/273.bin 2>/dev/null || { echo '273 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/273.bin /w/target/273.bin; then ok=$((ok+1)); echo '273 MATCH dispatch2'; else echo '273 DIFF dispatch2'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/274.c -o /w/274.o 2>/dev/null || { echo '274 COMPILE_FAIL'; continue; }
ld -o /w/274.elf /w/274.o -T /w/274.ld  2>/dev/null || { echo '274 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/274.elf /w/274.bin 2>/dev/null || { echo '274 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/274.bin /w/target/274.bin; then ok=$((ok+1)); echo '274 MATCH dispatch3'; else echo '274 DIFF dispatch3'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/275.c -o /w/275.o 2>/dev/null || { echo '275 COMPILE_FAIL'; continue; }
ld -o /w/275.elf /w/275.o -T /w/275.ld  2>/dev/null || { echo '275 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/275.elf /w/275.bin 2>/dev/null || { echo '275 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/275.bin /w/target/275.bin; then ok=$((ok+1)); echo '275 MATCH syscall_stub'; else echo '275 DIFF syscall_stub'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/276.c -o /w/276.o 2>/dev/null || { echo '276 COMPILE_FAIL'; continue; }
ld -o /w/276.elf /w/276.o -T /w/276.ld --defsym pthread_attr_init=0x18a7c8 --defsym pthread_attr_setstacksize=0x18a7c0 --defsym pthread_create=0x18a7b8 --defsym thread=0x125866 --defsym name=0x188795 2>/dev/null || { echo '276 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/276.elf /w/276.bin 2>/dev/null || { echo '276 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/276.bin /w/target/276.bin; then ok=$((ok+1)); echo '276 MATCH pthread_create_with_stack_size'; else echo '276 DIFF pthread_create_with_stack_size'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/277.c -o /w/277.o 2>/dev/null || { echo '277 COMPILE_FAIL'; continue; }
ld -o /w/277.elf /w/277.o -T /w/277.ld --defsym s=0x1e4be8 --defsym h=0x18a6f8 2>/dev/null || { echo '277 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/277.elf /w/277.bin 2>/dev/null || { echo '277 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/277.bin /w/target/277.bin; then ok=$((ok+1)); echo '277 MATCH tail_const14_string'; else echo '277 DIFF tail_const14_string'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/278.c -o /w/278.o 2>/dev/null || { echo '278 COMPILE_FAIL'; continue; }
ld -o /w/278.elf /w/278.o -T /w/278.ld --defsym init=0x125b58 --defsym reg=0x18a6f0 --defsym cb=0x125b6e --defsym dso=0x1e4ce8 --defsym flag1=0x18974c --defsym flag2=0x1899b0 2>/dev/null || { echo '278 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/278.elf /w/278.bin 2>/dev/null || { echo '278 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/278.bin /w/target/278.bin; then ok=$((ok+1)); echo '278 MATCH register_atexit_after_flag_check'; else echo '278 DIFF register_atexit_after_flag_check'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/279.c -o /w/279.o 2>/dev/null || { echo '279 COMPILE_FAIL'; continue; }
ld -o /w/279.elf /w/279.o -T /w/279.ld --defsym g=0x18aa67 2>/dev/null || { echo '279 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/279.elf /w/279.bin 2>/dev/null || { echo '279 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/279.bin /w/target/279.bin; then ok=$((ok+1)); echo '279 MATCH conditional_two_calls'; else echo '279 DIFF conditional_two_calls'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/280.c -o /w/280.o 2>/dev/null || { echo '280 COMPILE_FAIL'; continue; }
ld -o /w/280.elf /w/280.o -T /w/280.ld --defsym g=0x1899b0 2>/dev/null || { echo '280 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/280.elf /w/280.bin 2>/dev/null || { echo '280 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/280.bin /w/target/280.bin; then ok=$((ok+1)); echo '280 MATCH set_global8'; else echo '280 DIFF set_global8'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/281.c -o /w/281.o 2>/dev/null || { echo '281 COMPILE_FAIL'; continue; }
ld -o /w/281.elf /w/281.o -T /w/281.ld --defsym g1=0x1e4d98 --defsym g2=0x1e4d90 --defsym g3=0x1e4d88 --defsym h=0x118f40 --defsym k=0x11c095 2>/dev/null || { echo '281 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/281.elf /w/281.bin 2>/dev/null || { echo '281 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/281.bin /w/target/281.bin; then ok=$((ok+1)); echo '281 MATCH cleanup_three_globals'; else echo '281 DIFF cleanup_three_globals'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/282.c -o /w/282.o 2>/dev/null || { echo '282 COMPILE_FAIL'; continue; }
ld -o /w/282.elf /w/282.o -T /w/282.ld --defsym alloc=0x11e562 --defsym handler=0x139098 --defsym slot=0x18a9c0 --defsym s1=0x185585 --defsym s2=0x188a78 --defsym s3=0x188bd4 2>/dev/null || { echo '282 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/282.elf /w/282.bin 2>/dev/null || { echo '282 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/282.bin /w/target/282.bin; then ok=$((ok+1)); echo '282 MATCH alloc_and_dispatch'; else echo '282 DIFF alloc_and_dispatch'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/283.c -o /w/283.o 2>/dev/null || { echo '283 COMPILE_FAIL'; continue; }
ld -o /w/283.elf /w/283.o -T /w/283.ld --defsym DAT=0x18a9c0 --defsym s1=0x1876b9 --defsym s2=0x187768 --defsym s3=0x18703d --defsym s4=0x188c0b --defsym fn1=0x11e562 --defsym fn2=0x11e84e --defsym fmt=0x11e5a2 --defsym fn5=0x1390bf 2>/dev/null || { echo '283 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/283.elf /w/283.bin 2>/dev/null || { echo '283 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/283.bin /w/target/283.bin; then ok=$((ok+1)); echo '283 MATCH vsh_menu_notify'; else echo '283 DIFF vsh_menu_notify'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/284.c -o /w/284.o 2>/dev/null || { echo '284 COMPILE_FAIL'; continue; }
ld -o /w/284.elf /w/284.o -T /w/284.ld --defsym DAT=0x18a9c0 --defsym s1=0x1876b9 --defsym s2=0x187768 --defsym s3=0x18703d --defsym s4=0x187772 --defsym fn1=0x11e562 --defsym fn2=0x11e84e --defsym fmt=0x11e5a2 --defsym fn5=0x1390bf 2>/dev/null || { echo '284 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/284.elf /w/284.bin 2>/dev/null || { echo '284 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/284.bin /w/target/284.bin; then ok=$((ok+1)); echo '284 MATCH vsh_menu_notify'; else echo '284 DIFF vsh_menu_notify'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/285.c -o /w/285.o 2>/dev/null || { echo '285 COMPILE_FAIL'; continue; }
ld -o /w/285.elf /w/285.o -T /w/285.ld --defsym DAT=0x18a9c0 --defsym s1=0x1876b9 --defsym s2=0x187768 --defsym s3=0x18703d --defsym s4=0x187790 --defsym s5=0x188e82 --defsym fn1=0x11e562 --defsym fn2=0x11e84e --defsym fmt=0x11e5a2 --defsym fn3=0x138fb3 2>/dev/null || { echo '285 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/285.elf /w/285.bin 2>/dev/null || { echo '285 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/285.bin /w/target/285.bin; then ok=$((ok+1)); echo '285 MATCH vsh_menu_add_item'; else echo '285 DIFF vsh_menu_add_item'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/286.c -o /w/286.o 2>/dev/null || { echo '286 COMPILE_FAIL'; continue; }
ld -o /w/286.elf /w/286.o -T /w/286.ld --defsym g=0x1273c4 --defsym str=0x188e82 2>/dev/null || { echo '286 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/286.elf /w/286.bin 2>/dev/null || { echo '286 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/286.bin /w/target/286.bin; then ok=$((ok+1)); echo '286 MATCH tail_string_a'; else echo '286 DIFF tail_string_a'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/287.c -o /w/287.o 2>/dev/null || { echo '287 COMPILE_FAIL'; continue; }
ld -o /w/287.elf /w/287.o -T /w/287.ld --defsym DAT=0x18a9c0 --defsym s1=0x1876b9 --defsym s2=0x187768 --defsym s3=0x18703d --defsym s4=0x187781 --defsym s5=0x188e82 --defsym fn1=0x11e562 --defsym fn2=0x11e84e --defsym fmt=0x11e5a2 --defsym fn3=0x138fb3 2>/dev/null || { echo '287 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/287.elf /w/287.bin 2>/dev/null || { echo '287 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/287.bin /w/target/287.bin; then ok=$((ok+1)); echo '287 MATCH vsh_menu_add_item'; else echo '287 DIFF vsh_menu_add_item'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/288.c -o /w/288.o 2>/dev/null || { echo '288 COMPILE_FAIL'; continue; }
ld -o /w/288.elf /w/288.o -T /w/288.ld --defsym g=0x127460 --defsym str=0x188e82 2>/dev/null || { echo '288 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/288.elf /w/288.bin 2>/dev/null || { echo '288 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/288.bin /w/target/288.bin; then ok=$((ok+1)); echo '288 MATCH tail_string_b'; else echo '288 DIFF tail_string_b'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/289.c -o /w/289.o 2>/dev/null || { echo '289 COMPILE_FAIL'; continue; }
ld -o /w/289.elf /w/289.o -T /w/289.ld --defsym str=0x188c7b --defsym h=0x18a910 2>/dev/null || { echo '289 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/289.elf /w/289.bin 2>/dev/null || { echo '289 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/289.bin /w/target/289.bin; then ok=$((ok+1)); echo '289 MATCH indirect_out_int_size4'; else echo '289 DIFF indirect_out_int_size4'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/290.c -o /w/290.o 2>/dev/null || { echo '290 COMPILE_FAIL'; continue; }
ld -o /w/290.elf /w/290.o -T /w/290.ld --defsym str=0x188c8f --defsym h=0x18a910 2>/dev/null || { echo '290 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/290.elf /w/290.bin 2>/dev/null || { echo '290 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/290.bin /w/target/290.bin; then ok=$((ok+1)); echo '290 MATCH indirect_out_int_size4b'; else echo '290 DIFF indirect_out_int_size4b'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/291.c -o /w/291.o 2>/dev/null || { echo '291 COMPILE_FAIL'; continue; }
ld -o /w/291.elf /w/291.o -T /w/291.ld --defsym op=0x18a8b8 --defsym cl=0x18a8a0 2>/dev/null || { echo '291 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/291.elf /w/291.bin 2>/dev/null || { echo '291 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/291.bin /w/target/291.bin; then ok=$((ok+1)); echo '291 MATCH open_close_probe'; else echo '291 DIFF open_close_probe'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/292.c -o /w/292.o 2>/dev/null || { echo '292 COMPILE_FAIL'; continue; }
ld -o /w/292.elf /w/292.o -T /w/292.ld --defsym len=0x18a628 2>/dev/null || { echo '292 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/292.elf /w/292.bin 2>/dev/null || { echo '292 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/292.bin /w/target/292.bin; then ok=$((ok+1)); echo '292 MATCH remove_char_in_place'; else echo '292 DIFF remove_char_in_place'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/293.c -o /w/293.o 2>/dev/null || { echo '293 COMPILE_FAIL'; continue; }
ld -o /w/293.elf /w/293.o -T /w/293.ld --defsym s1=0x185656 --defsym s2=0x185657 --defsym s3=0x188ca0 --defsym s4=0x188ca1 --defsym h=0x127ef8 2>/dev/null || { echo '293 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/293.elf /w/293.bin 2>/dev/null || { echo '293 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/293.bin /w/target/293.bin; then ok=$((ok+1)); echo '293 MATCH two_string_calls'; else echo '293 DIFF two_string_calls'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/294.c -o /w/294.o 2>/dev/null || { echo '294 COMPILE_FAIL'; continue; }
ld -o /w/294.elf /w/294.o -T /w/294.ld  2>/dev/null || { echo '294 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/294.elf /w/294.bin 2>/dev/null || { echo '294 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/294.bin /w/target/294.bin; then ok=$((ok+1)); echo '294 MATCH ror8'; else echo '294 DIFF ror8'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/295.c -o /w/295.o 2>/dev/null || { echo '295 COMPILE_FAIL'; continue; }
ld -o /w/295.elf /w/295.o -T /w/295.ld  2>/dev/null || { echo '295 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/295.elf /w/295.bin 2>/dev/null || { echo '295 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/295.bin /w/target/295.bin; then ok=$((ok+1)); echo '295 MATCH rol8'; else echo '295 DIFF rol8'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/296.c -o /w/296.o 2>/dev/null || { echo '296 COMPILE_FAIL'; continue; }
ld -o /w/296.elf /w/296.o -T /w/296.ld --defsym lookup=0x127e37 --defsym s=0x188d78 2>/dev/null || { echo '296 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/296.elf /w/296.bin 2>/dev/null || { echo '296 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/296.bin /w/target/296.bin; then ok=$((ok+1)); echo '296 MATCH lookup_bool_or_null'; else echo '296 DIFF lookup_bool_or_null'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/297.c -o /w/297.o 2>/dev/null || { echo '297 COMPILE_FAIL'; continue; }
ld -o /w/297.elf /w/297.o -T /w/297.ld --defsym h0=0x11e562 --defsym h1=0x11bfa7 --defsym g1=0x18a9b0 --defsym g2=0x18a958 --defsym str=0x188844 2>/dev/null || { echo '297 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/297.elf /w/297.bin 2>/dev/null || { echo '297 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/297.bin /w/target/297.bin; then ok=$((ok+1)); echo '297 MATCH init_two_calls'; else echo '297 DIFF init_two_calls'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/298.c -o /w/298.o 2>/dev/null || { echo '298 COMPILE_FAIL'; continue; }
ld -o /w/298.elf /w/298.o -T /w/298.ld  2>/dev/null || { echo '298 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/298.elf /w/298.bin 2>/dev/null || { echo '298 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/298.bin /w/target/298.bin; then ok=$((ok+1)); echo '298 MATCH void'; else echo '298 DIFF void'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/299.c -o /w/299.o 2>/dev/null || { echo '299 COMPILE_FAIL'; continue; }
ld -o /w/299.elf /w/299.o -T /w/299.ld  2>/dev/null || { echo '299 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/299.elf /w/299.bin 2>/dev/null || { echo '299 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/299.bin /w/target/299.bin; then ok=$((ok+1)); echo '299 MATCH byte_mix'; else echo '299 DIFF byte_mix'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/300.c -o /w/300.o 2>/dev/null || { echo '300 COMPILE_FAIL'; continue; }
ld -o /w/300.elf /w/300.o -T /w/300.ld --defsym h=0x128a8e --defsym g=0x18a658 2>/dev/null || { echo '300 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/300.elf /w/300.bin 2>/dev/null || { echo '300 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/300.bin /w/target/300.bin; then ok=$((ok+1)); echo '300 MATCH init_then_offset_tail'; else echo '300 DIFF init_then_offset_tail'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/301.c -o /w/301.o 2>/dev/null || { echo '301 COMPILE_FAIL'; continue; }
ld -o /w/301.elf /w/301.o -T /w/301.ld  2>/dev/null || { echo '301 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/301.elf /w/301.bin 2>/dev/null || { echo '301 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/301.bin /w/target/301.bin; then ok=$((ok+1)); echo '301 MATCH memchr_bool'; else echo '301 DIFF memchr_bool'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/302.c -o /w/302.o 2>/dev/null || { echo '302 COMPILE_FAIL'; continue; }
ld -o /w/302.elf /w/302.o -T /w/302.ld --defsym pred=0x18a4e8 2>/dev/null || { echo '302 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/302.elf /w/302.bin 2>/dev/null || { echo '302 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/302.bin /w/target/302.bin; then ok=$((ok+1)); echo '302 MATCH find_first_rejected_char'; else echo '302 DIFF find_first_rejected_char'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/303.c -o /w/303.o 2>/dev/null || { echo '303 COMPILE_FAIL'; continue; }
ld -o /w/303.elf /w/303.o -T /w/303.ld --defsym str=0x188e55 2>/dev/null || { echo '303 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/303.elf /w/303.bin 2>/dev/null || { echo '303 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/303.bin /w/target/303.bin; then ok=$((ok+1)); echo '303 MATCH find_first_char_outside_set'; else echo '303 DIFF find_first_char_outside_set'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/304.c -o /w/304.o 2>/dev/null || { echo '304 COMPILE_FAIL'; continue; }
ld -o /w/304.elf /w/304.o -T /w/304.ld --defsym pred=0x18a638 2>/dev/null || { echo '304 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/304.elf /w/304.bin 2>/dev/null || { echo '304 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/304.bin /w/target/304.bin; then ok=$((ok+1)); echo '304 MATCH find_node_matching_predicate'; else echo '304 DIFF find_node_matching_predicate'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/305.c -o /w/305.o 2>/dev/null || { echo '305 COMPILE_FAIL'; continue; }
ld -o /w/305.elf /w/305.o -T /w/305.ld --defsym lookup=0x1292ba 2>/dev/null || { echo '305 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/305.elf /w/305.bin 2>/dev/null || { echo '305 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/305.bin /w/target/305.bin; then ok=$((ok+1)); echo '305 MATCH get_value_if_type_2'; else echo '305 DIFF get_value_if_type_2'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/306.c -o /w/306.o 2>/dev/null || { echo '306 COMPILE_FAIL'; continue; }
ld -o /w/306.elf /w/306.o -T /w/306.ld --defsym lookup=0x1292ba 2>/dev/null || { echo '306 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/306.elf /w/306.bin 2>/dev/null || { echo '306 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/306.bin /w/target/306.bin; then ok=$((ok+1)); echo '306 MATCH get_value_if_type_gt_1'; else echo '306 DIFF get_value_if_type_gt_1'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/307.c -o /w/307.o 2>/dev/null || { echo '307 COMPILE_FAIL'; continue; }
ld -o /w/307.elf /w/307.o -T /w/307.ld --defsym h=0x18a690 2>/dev/null || { echo '307 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/307.elf /w/307.bin 2>/dev/null || { echo '307 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/307.bin /w/target/307.bin; then ok=$((ok+1)); echo '307 MATCH null_guard_tail_no_cet'; else echo '307 DIFF null_guard_tail_no_cet'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/308.c -o /w/308.o 2>/dev/null || { echo '308 COMPILE_FAIL'; continue; }
ld -o /w/308.elf /w/308.o -T /w/308.ld --defsym pred=0x18a4e0 2>/dev/null || { echo '308 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/308.elf /w/308.bin 2>/dev/null || { echo '308 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/308.bin /w/target/308.bin; then ok=$((ok+1)); echo '308 MATCH scan_string_skipping_predicate'; else echo '308 DIFF scan_string_skipping_predicate'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/309.c -o /w/309.o 2>/dev/null || { echo '309 COMPILE_FAIL'; continue; }
ld -o /w/309.elf /w/309.o -T /w/309.ld  2>/dev/null || { echo '309 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/309.elf /w/309.bin 2>/dev/null || { echo '309 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/309.bin /w/target/309.bin; then ok=$((ok+1)); echo '309 MATCH buffer_account'; else echo '309 DIFF buffer_account'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/310.c -o /w/310.o 2>/dev/null || { echo '310 COMPILE_FAIL'; continue; }
ld -o /w/310.elf /w/310.o -T /w/310.ld --defsym pred=0x18a4e0 2>/dev/null || { echo '310 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/310.elf /w/310.bin 2>/dev/null || { echo '310 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/310.bin /w/target/310.bin; then ok=$((ok+1)); echo '310 MATCH advance_while_predicate_below_len'; else echo '310 DIFF advance_while_predicate_below_len'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/311.c -o /w/311.o 2>/dev/null || { echo '311 COMPILE_FAIL'; continue; }
ld -o /w/311.elf /w/311.o -T /w/311.ld --defsym destroy=0x129788 --defsym freep=0x18a690 2>/dev/null || { echo '311 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/311.elf /w/311.bin 2>/dev/null || { echo '311 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/311.bin /w/target/311.bin; then ok=$((ok+1)); echo '311 MATCH destroy_fields_then_free'; else echo '311 DIFF destroy_fields_then_free'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/312.c -o /w/312.o 2>/dev/null || { echo '312 COMPILE_FAIL'; continue; }
ld -o /w/312.elf /w/312.o -T /w/312.ld --defsym destroy=0x12999e --defsym freep=0x18a690 2>/dev/null || { echo '312 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/312.elf /w/312.bin 2>/dev/null || { echo '312 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/312.bin /w/target/312.bin; then ok=$((ok+1)); echo '312 MATCH destroy_optional_member_then_free'; else echo '312 DIFF destroy_optional_member_then_free'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/313.c -o /w/313.o 2>/dev/null || { echo '313 COMPILE_FAIL'; continue; }
ld -o /w/313.elf /w/313.o -T /w/313.ld  2>/dev/null || { echo '313 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/313.elf /w/313.bin 2>/dev/null || { echo '313 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/313.bin /w/target/313.bin; then ok=$((ok+1)); echo '313 MATCH get64'; else echo '313 DIFF get64'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/314.c -o /w/314.o 2>/dev/null || { echo '314 COMPILE_FAIL'; continue; }
ld -o /w/314.elf /w/314.o -T /w/314.ld  2>/dev/null || { echo '314 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/314.elf /w/314.bin 2>/dev/null || { echo '314 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/314.bin /w/target/314.bin; then ok=$((ok+1)); echo '314 MATCH get64'; else echo '314 DIFF get64'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/315.c -o /w/315.o 2>/dev/null || { echo '315 COMPILE_FAIL'; continue; }
ld -o /w/315.elf /w/315.o -T /w/315.ld  2>/dev/null || { echo '315 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/315.elf /w/315.bin 2>/dev/null || { echo '315 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/315.bin /w/target/315.bin; then ok=$((ok+1)); echo '315 MATCH count_ptrs_18'; else echo '315 DIFF count_ptrs_18'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/316.c -o /w/316.o 2>/dev/null || { echo '316 COMPILE_FAIL'; continue; }
ld -o /w/316.elf /w/316.o -T /w/316.ld  2>/dev/null || { echo '316 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/316.elf /w/316.bin 2>/dev/null || { echo '316 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/316.bin /w/target/316.bin; then ok=$((ok+1)); echo '316 MATCH bounded_array_get'; else echo '316 DIFF bounded_array_get'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/317.c -o /w/317.o 2>/dev/null || { echo '317 COMPILE_FAIL'; continue; }
ld -o /w/317.elf /w/317.o -T /w/317.ld  2>/dev/null || { echo '317 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/317.elf /w/317.bin 2>/dev/null || { echo '317 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/317.bin /w/target/317.bin; then ok=$((ok+1)); echo '317 MATCH count_ptrs_10'; else echo '317 DIFF count_ptrs_10'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/318.c -o /w/318.o 2>/dev/null || { echo '318 COMPILE_FAIL'; continue; }
ld -o /w/318.elf /w/318.o -T /w/318.ld  2>/dev/null || { echo '318 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/318.elf /w/318.bin 2>/dev/null || { echo '318 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/318.bin /w/target/318.bin; then ok=$((ok+1)); echo '318 MATCH bounded_array_get_indirect'; else echo '318 DIFF bounded_array_get_indirect'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/319.c -o /w/319.o 2>/dev/null || { echo '319 COMPILE_FAIL'; continue; }
ld -o /w/319.elf /w/319.o -T /w/319.ld  2>/dev/null || { echo '319 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/319.elf /w/319.bin 2>/dev/null || { echo '319 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/319.bin /w/target/319.bin; then ok=$((ok+1)); echo '319 MATCH bounded_array_get_member'; else echo '319 DIFF bounded_array_get_member'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/320.c -o /w/320.o 2>/dev/null || { echo '320 COMPILE_FAIL'; continue; }
ld -o /w/320.elf /w/320.o -T /w/320.ld --defsym memcpy_ptr=0x18a658 2>/dev/null || { echo '320 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/320.elf /w/320.bin 2>/dev/null || { echo '320 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/320.bin /w/target/320.bin; then ok=$((ok+1)); echo '320 MATCH bounded_memcpy'; else echo '320 DIFF bounded_memcpy'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/321.c -o /w/321.o 2>/dev/null || { echo '321 COMPILE_FAIL'; continue; }
ld -o /w/321.elf /w/321.o -T /w/321.ld --defsym alloc=0x18a688 --defsym copy=0x129be9 2>/dev/null || { echo '321 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/321.elf /w/321.bin 2>/dev/null || { echo '321 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/321.bin /w/target/321.bin; then ok=$((ok+1)); echo '321 MATCH duplicate_string_with_helper'; else echo '321 DIFF duplicate_string_with_helper'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/322.c -o /w/322.o 2>/dev/null || { echo '322 COMPILE_FAIL'; continue; }
ld -o /w/322.elf /w/322.o -T /w/322.ld --defsym alloc=0x18a698 --defsym copy=0x18a658 2>/dev/null || { echo '322 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/322.elf /w/322.bin 2>/dev/null || { echo '322 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/322.bin /w/target/322.bin; then ok=$((ok+1)); echo '322 MATCH duplicate_string_fields'; else echo '322 DIFF duplicate_string_fields'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/323.c -o /w/323.o 2>/dev/null || { echo '323 COMPILE_FAIL'; continue; }
ld -o /w/323.elf /w/323.o -T /w/323.ld --defsym lookup=0x129aea --defsym g=0x12a2e6 2>/dev/null || { echo '323 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/323.elf /w/323.bin 2>/dev/null || { echo '323 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/323.bin /w/target/323.bin; then ok=$((ok+1)); echo '323 MATCH lookup_field_then_call'; else echo '323 DIFF lookup_field_then_call'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/324.c -o /w/324.o 2>/dev/null || { echo '324 COMPILE_FAIL'; continue; }
ld -o /w/324.elf /w/324.o -T /w/324.ld --defsym h=0x18a698 2>/dev/null || { echo '324 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/324.elf /w/324.bin 2>/dev/null || { echo '324 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/324.bin /w/target/324.bin; then ok=$((ok+1)); echo '324 MATCH tail_product'; else echo '324 DIFF tail_product'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/325.c -o /w/325.o 2>/dev/null || { echo '325 COMPILE_FAIL'; continue; }
ld -o /w/325.elf /w/325.o -T /w/325.ld  2>/dev/null || { echo '325 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/325.elf /w/325.bin 2>/dev/null || { echo '325 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/325.bin /w/target/325.bin; then ok=$((ok+1)); echo '325 MATCH pack_optional_qwords'; else echo '325 DIFF pack_optional_qwords'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/326.c -o /w/326.o 2>/dev/null || { echo '326 COMPILE_FAIL'; continue; }
ld -o /w/326.elf /w/326.o -T /w/326.ld  2>/dev/null || { echo '326 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/326.elf /w/326.bin 2>/dev/null || { echo '326 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/326.bin /w/target/326.bin; then ok=$((ok+1)); echo '326 MATCH align_mask'; else echo '326 DIFF align_mask'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/327.c -o /w/327.o 2>/dev/null || { echo '327 COMPILE_FAIL'; continue; }
ld -o /w/327.elf /w/327.o -T /w/327.ld --defsym alloc=0x18a688 2>/dev/null || { echo '327 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/327.elf /w/327.bin 2>/dev/null || { echo '327 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/327.bin /w/target/327.bin; then ok=$((ok+1)); echo '327 MATCH copy_string_bounded_no_terminator'; else echo '327 DIFF copy_string_bounded_no_terminator'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/328.c -o /w/328.o 2>/dev/null || { echo '328 COMPILE_FAIL'; continue; }
ld -o /w/328.elf /w/328.o -T /w/328.ld --defsym one=0x18a540 --defsym two=0x18a878 --defsym cb=0x12baf6 2>/dev/null || { echo '328 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/328.elf /w/328.bin 2>/dev/null || { echo '328 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/328.bin /w/target/328.bin; then ok=$((ok+1)); echo '328 MATCH conditional_two_stage_with_got_targets'; else echo '328 DIFF conditional_two_stage_with_got_targets'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/329.c -o /w/329.o 2>/dev/null || { echo '329 COMPILE_FAIL'; continue; }
ld -o /w/329.elf /w/329.o -T /w/329.ld  2>/dev/null || { echo '329 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/329.elf /w/329.bin 2>/dev/null || { echo '329 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/329.bin /w/target/329.bin; then ok=$((ok+1)); echo '329 MATCH teardown_cb'; else echo '329 DIFF teardown_cb'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/330.c -o /w/330.o 2>/dev/null || { echo '330 COMPILE_FAIL'; continue; }
ld -o /w/330.elf /w/330.o -T /w/330.ld --defsym g=0x12d7b6 2>/dev/null || { echo '330 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/330.elf /w/330.bin 2>/dev/null || { echo '330 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/330.bin /w/target/330.bin; then ok=$((ok+1)); echo '330 MATCH tail_const2b'; else echo '330 DIFF tail_const2b'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/331.c -o /w/331.o 2>/dev/null || { echo '331 COMPILE_FAIL'; continue; }
ld -o /w/331.elf /w/331.o -T /w/331.ld --defsym h=0x12d93f 2>/dev/null || { echo '331 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/331.elf /w/331.bin 2>/dev/null || { echo '331 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/331.bin /w/target/331.bin; then ok=$((ok+1)); echo '331 MATCH stack_long_forward'; else echo '331 DIFF stack_long_forward'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/332.c -o /w/332.o 2>/dev/null || { echo '332 COMPILE_FAIL'; continue; }
ld -o /w/332.elf /w/332.o -T /w/332.ld --defsym g=0x12e858 2>/dev/null || { echo '332 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/332.elf /w/332.bin 2>/dev/null || { echo '332 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/332.bin /w/target/332.bin; then ok=$((ok+1)); echo '332 MATCH tail_const4'; else echo '332 DIFF tail_const4'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/333.c -o /w/333.o 2>/dev/null || { echo '333 COMPILE_FAIL'; continue; }
ld -o /w/333.elf /w/333.o -T /w/333.ld --defsym h=0x18a650 2>/dev/null || { echo '333 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/333.elf /w/333.bin 2>/dev/null || { echo '333 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/333.bin /w/target/333.bin; then ok=$((ok+1)); echo '333 MATCH zero_guard_tail70'; else echo '333 DIFF zero_guard_tail70'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/334.c -o /w/334.o 2>/dev/null || { echo '334 COMPILE_FAIL'; continue; }
ld -o /w/334.elf /w/334.o -T /w/334.ld --defsym g=0x12b92b 2>/dev/null || { echo '334 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/334.elf /w/334.bin 2>/dev/null || { echo '334 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/334.bin /w/target/334.bin; then ok=$((ok+1)); echo '334 MATCH tail_one2'; else echo '334 DIFF tail_one2'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/335.c -o /w/335.o 2>/dev/null || { echo '335 COMPILE_FAIL'; continue; }
ld -o /w/335.elf /w/335.o -T /w/335.ld --defsym g=0x130b22 2>/dev/null || { echo '335 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/335.elf /w/335.bin 2>/dev/null || { echo '335 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/335.bin /w/target/335.bin; then ok=$((ok+1)); echo '335 MATCH tail_zero5b'; else echo '335 DIFF tail_zero5b'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/336.c -o /w/336.o 2>/dev/null || { echo '336 COMPILE_FAIL'; continue; }
ld -o /w/336.elf /w/336.o -T /w/336.ld --defsym h=0x131239 2>/dev/null || { echo '336 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/336.elf /w/336.bin 2>/dev/null || { echo '336 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/336.bin /w/target/336.bin; then ok=$((ok+1)); echo '336 MATCH status_out5'; else echo '336 DIFF status_out5'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/337.c -o /w/337.o 2>/dev/null || { echo '337 COMPILE_FAIL'; continue; }
ld -o /w/337.elf /w/337.o -T /w/337.ld --defsym g=0x131a4a 2>/dev/null || { echo '337 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/337.elf /w/337.bin 2>/dev/null || { echo '337 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/337.bin /w/target/337.bin; then ok=$((ok+1)); echo '337 MATCH tail_zero4'; else echo '337 DIFF tail_zero4'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/338.c -o /w/338.o 2>/dev/null || { echo '338 COMPILE_FAIL'; continue; }
ld -o /w/338.elf /w/338.o -T /w/338.ld --defsym handler=0x131de4 2>/dev/null || { echo '338 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/338.elf /w/338.bin 2>/dev/null || { echo '338 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/338.bin /w/target/338.bin; then ok=$((ok+1)); echo '338 MATCH dispatch_with_five_default_args'; else echo '338 DIFF dispatch_with_five_default_args'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/339.c -o /w/339.o 2>/dev/null || { echo '339 COMPILE_FAIL'; continue; }
ld -o /w/339.elf /w/339.o -T /w/339.ld --defsym handler=0x132683 --defsym cb=0x12bea8 2>/dev/null || { echo '339 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/339.elf /w/339.bin 2>/dev/null || { echo '339 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/339.bin /w/target/339.bin; then ok=$((ok+1)); echo '339 MATCH dispatch_with_callback_and_shifted_args'; else echo '339 DIFF dispatch_with_callback_and_shifted_args'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/340.c -o /w/340.o 2>/dev/null || { echo '340 COMPILE_FAIL'; continue; }
ld -o /w/340.elf /w/340.o -T /w/340.ld --defsym g=0x12bbc5 2>/dev/null || { echo '340 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/340.elf /w/340.bin 2>/dev/null || { echo '340 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/340.bin /w/target/340.bin; then ok=$((ok+1)); echo '340 MATCH tail_one2b'; else echo '340 DIFF tail_one2b'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/341.c -o /w/341.o 2>/dev/null || { echo '341 COMPILE_FAIL'; continue; }
ld -o /w/341.elf /w/341.o -T /w/341.ld --defsym g=0x133f7a 2>/dev/null || { echo '341 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/341.elf /w/341.bin 2>/dev/null || { echo '341 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/341.bin /w/target/341.bin; then ok=$((ok+1)); echo '341 MATCH tail_zero4b'; else echo '341 DIFF tail_zero4b'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/342.c -o /w/342.o 2>/dev/null || { echo '342 COMPILE_FAIL'; continue; }
ld -o /w/342.elf /w/342.o -T /w/342.ld --defsym h=0x1345c0 2>/dev/null || { echo '342 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/342.elf /w/342.bin 2>/dev/null || { echo '342 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/342.bin /w/target/342.bin; then ok=$((ok+1)); echo '342 MATCH eight_arg_forward'; else echo '342 DIFF eight_arg_forward'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/343.c -o /w/343.o 2>/dev/null || { echo '343 COMPILE_FAIL'; continue; }
ld -o /w/343.elf /w/343.o -T /w/343.ld --defsym h=0x134c41 2>/dev/null || { echo '343 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/343.elf /w/343.bin 2>/dev/null || { echo '343 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/343.bin /w/target/343.bin; then ok=$((ok+1)); echo '343 MATCH state_guard'; else echo '343 DIFF state_guard'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/344.c -o /w/344.o 2>/dev/null || { echo '344 COMPILE_FAIL'; continue; }
ld -o /w/344.elf /w/344.o -T /w/344.ld --defsym f1=0x136100 --defsym f2=0x1309f9 2>/dev/null || { echo '344 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/344.elf /w/344.bin 2>/dev/null || { echo '344 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/344.bin /w/target/344.bin; then ok=$((ok+1)); echo '344 MATCH zeroed_context_call_then_check'; else echo '344 DIFF zeroed_context_call_then_check'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/345.c -o /w/345.o 2>/dev/null || { echo '345 COMPILE_FAIL'; continue; }
ld -o /w/345.elf /w/345.o -T /w/345.ld --defsym alloc=0x11c085 2>/dev/null || { echo '345 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/345.elf /w/345.bin 2>/dev/null || { echo '345 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/345.bin /w/target/345.bin; then ok=$((ok+1)); echo '345 MATCH linked_list_add'; else echo '345 DIFF linked_list_add'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/346.c -o /w/346.o 2>/dev/null || { echo '346 COMPILE_FAIL'; continue; }
ld -o /w/346.elf /w/346.o -T /w/346.ld --defsym a=0x18a4a0 --defsym b=0x18a490 --defsym c=0x18a4c8 --defsym g=0x18a9d0 2>/dev/null || { echo '346 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/346.elf /w/346.bin 2>/dev/null || { echo '346 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/346.bin /w/target/346.bin; then ok=$((ok+1)); echo '346 MATCH guard_chain_dispatch'; else echo '346 DIFF guard_chain_dispatch'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/347.c -o /w/347.o 2>/dev/null || { echo '347 COMPILE_FAIL'; continue; }
ld -o /w/347.elf /w/347.o -T /w/347.ld --defsym a=0x18a4a0 --defsym b=0x18a490 --defsym c=0x18a4c8 --defsym g=0x18a9d0 2>/dev/null || { echo '347 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/347.elf /w/347.bin 2>/dev/null || { echo '347 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/347.bin /w/target/347.bin; then ok=$((ok+1)); echo '347 MATCH guard_chain_dispatch'; else echo '347 DIFF guard_chain_dispatch'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/348.c -o /w/348.o 2>/dev/null || { echo '348 COMPILE_FAIL'; continue; }
ld -o /w/348.elf /w/348.o -T /w/348.ld --defsym lookup=0x11e7be 2>/dev/null || { echo '348 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/348.elf /w/348.bin 2>/dev/null || { echo '348 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/348.bin /w/target/348.bin; then ok=$((ok+1)); echo '348 MATCH lookup_dispatch_two_args'; else echo '348 DIFF lookup_dispatch_two_args'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/349.c -o /w/349.o 2>/dev/null || { echo '349 COMPILE_FAIL'; continue; }
ld -o /w/349.elf /w/349.o -T /w/349.ld --defsym fn1=0x18a4a0 --defsym fn2=0x18a488 --defsym fn3=0x18a4c8 --defsym g=0x18a9d0 2>/dev/null || { echo '349 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/349.elf /w/349.bin 2>/dev/null || { echo '349 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/349.bin /w/target/349.bin; then ok=$((ok+1)); echo '349 MATCH void_guard_chain_ptr'; else echo '349 DIFF void_guard_chain_ptr'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/350.c -o /w/350.o 2>/dev/null || { echo '350 COMPILE_FAIL'; continue; }
ld -o /w/350.elf /w/350.o -T /w/350.ld --defsym a=0x18a4a0 --defsym b=0x18a490 --defsym c=0x18a4c8 --defsym g=0x18a9d0 2>/dev/null || { echo '350 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/350.elf /w/350.bin 2>/dev/null || { echo '350 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/350.bin /w/target/350.bin; then ok=$((ok+1)); echo '350 MATCH guard_chain_dispatch'; else echo '350 DIFF guard_chain_dispatch'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/351.c -o /w/351.o 2>/dev/null || { echo '351 COMPILE_FAIL'; continue; }
ld -o /w/351.elf /w/351.o -T /w/351.ld --defsym a=0x18a4a0 --defsym b=0x18a490 --defsym c=0x18a4c8 --defsym g=0x18a9d0 2>/dev/null || { echo '351 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/351.elf /w/351.bin 2>/dev/null || { echo '351 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/351.bin /w/target/351.bin; then ok=$((ok+1)); echo '351 MATCH guard_chain_dispatch_f'; else echo '351 DIFF guard_chain_dispatch_f'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/352.c -o /w/352.o 2>/dev/null || { echo '352 COMPILE_FAIL'; continue; }
ld -o /w/352.elf /w/352.o -T /w/352.ld --defsym lookup=0x11e7be 2>/dev/null || { echo '352 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/352.elf /w/352.bin 2>/dev/null || { echo '352 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/352.bin /w/target/352.bin; then ok=$((ok+1)); echo '352 MATCH lookup_dispatch_return_arg'; else echo '352 DIFF lookup_dispatch_return_arg'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/353.c -o /w/353.o 2>/dev/null || { echo '353 COMPILE_FAIL'; continue; }
ld -o /w/353.elf /w/353.o -T /w/353.ld --defsym lookup=0x11e7be 2>/dev/null || { echo '353 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/353.elf /w/353.bin 2>/dev/null || { echo '353 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/353.bin /w/target/353.bin; then ok=$((ok+1)); echo '353 MATCH lookup_dispatch_return_arg'; else echo '353 DIFF lookup_dispatch_return_arg'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/354.c -o /w/354.o 2>/dev/null || { echo '354 COMPILE_FAIL'; continue; }
ld -o /w/354.elf /w/354.o -T /w/354.ld --defsym a=0x18a4a0 --defsym b=0x18a490 --defsym c=0x18a4c8 --defsym g=0x18a9d0 2>/dev/null || { echo '354 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/354.elf /w/354.bin 2>/dev/null || { echo '354 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/354.bin /w/target/354.bin; then ok=$((ok+1)); echo '354 MATCH guard_chain_dispatch'; else echo '354 DIFF guard_chain_dispatch'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/355.c -o /w/355.o 2>/dev/null || { echo '355 COMPILE_FAIL'; continue; }
ld -o /w/355.elf /w/355.o -T /w/355.ld --defsym lookup=0x11e7be 2>/dev/null || { echo '355 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/355.elf /w/355.bin 2>/dev/null || { echo '355 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/355.bin /w/target/355.bin; then ok=$((ok+1)); echo '355 MATCH lookup_dispatch_return_null'; else echo '355 DIFF lookup_dispatch_return_null'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/356.c -o /w/356.o 2>/dev/null || { echo '356 COMPILE_FAIL'; continue; }
ld -o /w/356.elf /w/356.o -T /w/356.ld --defsym target=0x1384c3 2>/dev/null || { echo '356 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/356.elf /w/356.bin 2>/dev/null || { echo '356 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/356.bin /w/target/356.bin; then ok=$((ok+1)); echo '356 MATCH list_second_node'; else echo '356 DIFF list_second_node'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/357.c -o /w/357.o 2>/dev/null || { echo '357 COMPILE_FAIL'; continue; }
ld -o /w/357.elf /w/357.o -T /w/357.ld --defsym h=0x1381ec 2>/dev/null || { echo '357 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/357.elf /w/357.bin 2>/dev/null || { echo '357 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/357.bin /w/target/357.bin; then ok=$((ok+1)); echo '357 MATCH guard_deref4'; else echo '357 DIFF guard_deref4'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/358.c -o /w/358.o 2>/dev/null || { echo '358 COMPILE_FAIL'; continue; }
ld -o /w/358.elf /w/358.o -T /w/358.ld --defsym h=0x13855f 2>/dev/null || { echo '358 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/358.elf /w/358.bin 2>/dev/null || { echo '358 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/358.bin /w/target/358.bin; then ok=$((ok+1)); echo '358 MATCH guard_deref3'; else echo '358 DIFF guard_deref3'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/359.c -o /w/359.o 2>/dev/null || { echo '359 COMPILE_FAIL'; continue; }
ld -o /w/359.elf /w/359.o -T /w/359.ld --defsym fn1=0x18a4a0 --defsym fn2=0x18a488 --defsym fn3=0x18a4c8 --defsym g=0x18a9d0 2>/dev/null || { echo '359 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/359.elf /w/359.bin 2>/dev/null || { echo '359 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/359.bin /w/target/359.bin; then ok=$((ok+1)); echo '359 MATCH void_guard_chain_ptr'; else echo '359 DIFF void_guard_chain_ptr'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/360.c -o /w/360.o 2>/dev/null || { echo '360 COMPILE_FAIL'; continue; }
ld -o /w/360.elf /w/360.o -T /w/360.ld --defsym h=0x1385f1 2>/dev/null || { echo '360 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/360.elf /w/360.bin 2>/dev/null || { echo '360 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/360.bin /w/target/360.bin; then ok=$((ok+1)); echo '360 MATCH guard_deref4'; else echo '360 DIFF guard_deref4'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/361.c -o /w/361.o 2>/dev/null || { echo '361 COMPILE_FAIL'; continue; }
ld -o /w/361.elf /w/361.o -T /w/361.ld --defsym h=0x138681 2>/dev/null || { echo '361 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/361.elf /w/361.bin 2>/dev/null || { echo '361 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/361.bin /w/target/361.bin; then ok=$((ok+1)); echo '361 MATCH guard_deref4b'; else echo '361 DIFF guard_deref4b'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/362.c -o /w/362.o 2>/dev/null || { echo '362 COMPILE_FAIL'; continue; }
ld -o /w/362.elf /w/362.o -T /w/362.ld --defsym fn1=0x18a4a0 --defsym fn2=0x18a488 --defsym fn3=0x18a4c8 --defsym g=0x18a9d0 2>/dev/null || { echo '362 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/362.elf /w/362.bin 2>/dev/null || { echo '362 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/362.bin /w/target/362.bin; then ok=$((ok+1)); echo '362 MATCH void_guard_chain'; else echo '362 DIFF void_guard_chain'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/363.c -o /w/363.o 2>/dev/null || { echo '363 COMPILE_FAIL'; continue; }
ld -o /w/363.elf /w/363.o -T /w/363.ld --defsym target=0x13870b 2>/dev/null || { echo '363 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/363.elf /w/363.bin 2>/dev/null || { echo '363 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/363.bin /w/target/363.bin; then ok=$((ok+1)); echo '363 MATCH list_second_node_arg'; else echo '363 DIFF list_second_node_arg'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/364.c -o /w/364.o 2>/dev/null || { echo '364 COMPILE_FAIL'; continue; }
ld -o /w/364.elf /w/364.o -T /w/364.ld --defsym fn1=0x18a4a0 --defsym fn2=0x18a488 --defsym fn3=0x18a4c8 --defsym g=0x18a9d0 2>/dev/null || { echo '364 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/364.elf /w/364.bin 2>/dev/null || { echo '364 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/364.bin /w/target/364.bin; then ok=$((ok+1)); echo '364 MATCH void_guard_chain'; else echo '364 DIFF void_guard_chain'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/365.c -o /w/365.o 2>/dev/null || { echo '365 COMPILE_FAIL'; continue; }
ld -o /w/365.elf /w/365.o -T /w/365.ld --defsym getf=0x119118 --defsym fmt=0x11e5a2 --defsym set=0x119392 --defsym enabled=0x18a2eb --defsym value=0x18a2e4 --defsym override_flag=0x18aa67 --defsym override_val=0x18aa6e --defsym fmtstr=0x1855e2 --defsym tag=0x185551 --defsym temp=0x1e4d48 2>/dev/null || { echo '365 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/365.elf /w/365.bin 2>/dev/null || { echo '365 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/365.bin /w/target/365.bin; then ok=$((ok+1)); echo '365 MATCH overlay_stat_update'; else echo '365 DIFF overlay_stat_update'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/366.c -o /w/366.o 2>/dev/null || { echo '366 COMPILE_FAIL'; continue; }
ld -o /w/366.elf /w/366.o -T /w/366.ld --defsym getf=0x119118 --defsym fmt=0x11e5a2 --defsym set=0x119392 --defsym enabled=0x18a2eb --defsym value=0x18a2e5 --defsym override_flag=0x18aa67 --defsym override_val=0x18aa6d --defsym fmtstr=0x1855f3 --defsym tag=0x185548 --defsym temp=0x1e4d18 2>/dev/null || { echo '366 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/366.elf /w/366.bin 2>/dev/null || { echo '366 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/366.bin /w/target/366.bin; then ok=$((ok+1)); echo '366 MATCH overlay_stat_update'; else echo '366 DIFF overlay_stat_update'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/367.c -o /w/367.o 2>/dev/null || { echo '367 COMPILE_FAIL'; continue; }
ld -o /w/367.elf /w/367.o -T /w/367.ld --defsym getf=0x119118 --defsym fmt=0x11e5a2 --defsym set=0x119392 --defsym enabled=0x18a2eb --defsym value=0x18a2e6 --defsym override_flag=0x18aa67 --defsym override_val=0x18aa6c --defsym fmtstr=0x185604 --defsym tag=0x18553f --defsym temp=0x1e4d1c 2>/dev/null || { echo '367 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/367.elf /w/367.bin 2>/dev/null || { echo '367 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/367.bin /w/target/367.bin; then ok=$((ok+1)); echo '367 MATCH overlay_stat_update'; else echo '367 DIFF overlay_stat_update'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/368.c -o /w/368.o 2>/dev/null || { echo '368 COMPILE_FAIL'; continue; }
ld -o /w/368.elf /w/368.o -T /w/368.ld --defsym lookup=0x11e7be 2>/dev/null || { echo '368 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/368.elf /w/368.bin 2>/dev/null || { echo '368 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/368.bin /w/target/368.bin; then ok=$((ok+1)); echo '368 MATCH lookup_dispatch_return_null'; else echo '368 DIFF lookup_dispatch_return_null'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/369.c -o /w/369.o 2>/dev/null || { echo '369 COMPILE_FAIL'; continue; }
ld -o /w/369.elf /w/369.o -T /w/369.ld --defsym lookup=0x11e7be 2>/dev/null || { echo '369 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/369.elf /w/369.bin 2>/dev/null || { echo '369 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/369.bin /w/target/369.bin; then ok=$((ok+1)); echo '369 MATCH lookup_then_float_context_or_default'; else echo '369 DIFF lookup_then_float_context_or_default'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/370.c -o /w/370.o 2>/dev/null || { echo '370 COMPILE_FAIL'; continue; }
ld -o /w/370.elf /w/370.o -T /w/370.ld --defsym fn1=0x18a4a0 --defsym fn2=0x18a488 --defsym fn3=0x18a4c8 --defsym g=0x18a9d0 2>/dev/null || { echo '370 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/370.elf /w/370.bin 2>/dev/null || { echo '370 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/370.bin /w/target/370.bin; then ok=$((ok+1)); echo '370 MATCH void_guard_chain'; else echo '370 DIFF void_guard_chain'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/371.c -o /w/371.o 2>/dev/null || { echo '371 COMPILE_FAIL'; continue; }
ld -o /w/371.elf /w/371.o -T /w/371.ld --defsym alloc=0x11c085 2>/dev/null || { echo '371 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/371.elf /w/371.bin 2>/dev/null || { echo '371 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/371.bin /w/target/371.bin; then ok=$((ok+1)); echo '371 MATCH linked_list_add'; else echo '371 DIFF linked_list_add'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/372.c -o /w/372.o 2>/dev/null || { echo '372 COMPILE_FAIL'; continue; }
ld -o /w/372.elf /w/372.o -T /w/372.ld --defsym lookup=0x11e7be 2>/dev/null || { echo '372 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/372.elf /w/372.bin 2>/dev/null || { echo '372 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/372.bin /w/target/372.bin; then ok=$((ok+1)); echo '372 MATCH lookup_then_context_or_default_ptr'; else echo '372 DIFF lookup_then_context_or_default_ptr'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/373.c -o /w/373.o 2>/dev/null || { echo '373 COMPILE_FAIL'; continue; }
ld -o /w/373.elf /w/373.o -T /w/373.ld --defsym lookup=0x11e7be 2>/dev/null || { echo '373 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/373.elf /w/373.bin 2>/dev/null || { echo '373 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/373.bin /w/target/373.bin; then ok=$((ok+1)); echo '373 MATCH lookup_dispatch_two_args'; else echo '373 DIFF lookup_dispatch_two_args'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/374.c -o /w/374.o 2>/dev/null || { echo '374 COMPILE_FAIL'; continue; }
ld -o /w/374.elf /w/374.o -T /w/374.ld --defsym lookup=0x11e7be 2>/dev/null || { echo '374 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/374.elf /w/374.bin 2>/dev/null || { echo '374 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/374.bin /w/target/374.bin; then ok=$((ok+1)); echo '374 MATCH lookup_then_context_or_default'; else echo '374 DIFF lookup_then_context_or_default'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/375.c -o /w/375.o 2>/dev/null || { echo '375 COMPILE_FAIL'; continue; }
ld -o /w/375.elf /w/375.o -T /w/375.ld --defsym lookup=0x11e7be 2>/dev/null || { echo '375 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/375.elf /w/375.bin 2>/dev/null || { echo '375 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/375.bin /w/target/375.bin; then ok=$((ok+1)); echo '375 MATCH lookup_dispatch_return_arg'; else echo '375 DIFF lookup_dispatch_return_arg'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/376.c -o /w/376.o 2>/dev/null || { echo '376 COMPILE_FAIL'; continue; }
ld -o /w/376.elf /w/376.o -T /w/376.ld --defsym fn1=0x18a4a0 --defsym fn2=0x18a488 --defsym fn3=0x18a4c8 --defsym g=0x18a9d0 2>/dev/null || { echo '376 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/376.elf /w/376.bin 2>/dev/null || { echo '376 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/376.bin /w/target/376.bin; then ok=$((ok+1)); echo '376 MATCH void_guard_chain'; else echo '376 DIFF void_guard_chain'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/377.c -o /w/377.o 2>/dev/null || { echo '377 COMPILE_FAIL'; continue; }
ld -o /w/377.elf /w/377.o -T /w/377.ld --defsym FUN_00192e0e=0x192e0e 2>/dev/null || { echo '377 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/377.elf /w/377.bin 2>/dev/null || { echo '377 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/377.bin /w/target/377.bin; then ok=$((ok+1)); echo '377 MATCH tail_call_immediate_0x3'; else echo '377 DIFF tail_call_immediate_0x3'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/378.c -o /w/378.o 2>/dev/null || { echo '378 COMPILE_FAIL'; continue; }
ld -o /w/378.elf /w/378.o -T /w/378.ld --defsym FUN_00192e0e=0x192e0e 2>/dev/null || { echo '378 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/378.elf /w/378.bin 2>/dev/null || { echo '378 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/378.bin /w/target/378.bin; then ok=$((ok+1)); echo '378 MATCH tail_call_immediate_0x4'; else echo '378 DIFF tail_call_immediate_0x4'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/379.c -o /w/379.o 2>/dev/null || { echo '379 COMPILE_FAIL'; continue; }
ld -o /w/379.elf /w/379.o -T /w/379.ld --defsym FUN_00192e0e=0x192e0e 2>/dev/null || { echo '379 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/379.elf /w/379.bin 2>/dev/null || { echo '379 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/379.bin /w/target/379.bin; then ok=$((ok+1)); echo '379 MATCH tail_call_immediate_0x5'; else echo '379 DIFF tail_call_immediate_0x5'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/380.c -o /w/380.o 2>/dev/null || { echo '380 COMPILE_FAIL'; continue; }
ld -o /w/380.elf /w/380.o -T /w/380.ld --defsym FUN_00192e0e=0x192e0e 2>/dev/null || { echo '380 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/380.elf /w/380.bin 2>/dev/null || { echo '380 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/380.bin /w/target/380.bin; then ok=$((ok+1)); echo '380 MATCH tail_call_immediate_0x6'; else echo '380 DIFF tail_call_immediate_0x6'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/381.c -o /w/381.o 2>/dev/null || { echo '381 COMPILE_FAIL'; continue; }
ld -o /w/381.elf /w/381.o -T /w/381.ld --defsym FUN_00192e0e=0x192e0e 2>/dev/null || { echo '381 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/381.elf /w/381.bin 2>/dev/null || { echo '381 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/381.bin /w/target/381.bin; then ok=$((ok+1)); echo '381 MATCH tail_call_immediate_0xa'; else echo '381 DIFF tail_call_immediate_0xa'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/382.c -o /w/382.o 2>/dev/null || { echo '382 COMPILE_FAIL'; continue; }
ld -o /w/382.elf /w/382.o -T /w/382.ld --defsym FUN_00192e0e=0x192e0e 2>/dev/null || { echo '382 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/382.elf /w/382.bin 2>/dev/null || { echo '382 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/382.bin /w/target/382.bin; then ok=$((ok+1)); echo '382 MATCH tail_call_immediate_0x3a'; else echo '382 DIFF tail_call_immediate_0x3a'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/383.c -o /w/383.o 2>/dev/null || { echo '383 COMPILE_FAIL'; continue; }
ld -o /w/383.elf /w/383.o -T /w/383.ld --defsym FUN_00192e0e=0x192e0e 2>/dev/null || { echo '383 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/383.elf /w/383.bin 2>/dev/null || { echo '383 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/383.bin /w/target/383.bin; then ok=$((ok+1)); echo '383 MATCH tail_call_immediate_0x15'; else echo '383 DIFF tail_call_immediate_0x15'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/384.c -o /w/384.o 2>/dev/null || { echo '384 COMPILE_FAIL'; continue; }
ld -o /w/384.elf /w/384.o -T /w/384.ld --defsym FUN_00192e0e=0x192e0e 2>/dev/null || { echo '384 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/384.elf /w/384.bin 2>/dev/null || { echo '384 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/384.bin /w/target/384.bin; then ok=$((ok+1)); echo '384 MATCH tail_call_immediate_0x17a'; else echo '384 DIFF tail_call_immediate_0x17a'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/385.c -o /w/385.o 2>/dev/null || { echo '385 COMPILE_FAIL'; continue; }
ld -o /w/385.elf /w/385.o -T /w/385.ld --defsym FUN_00192e0e=0x192e0e 2>/dev/null || { echo '385 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/385.elf /w/385.bin 2>/dev/null || { echo '385 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/385.bin /w/target/385.bin; then ok=$((ok+1)); echo '385 MATCH tail_call_immediate_0x80'; else echo '385 DIFF tail_call_immediate_0x80'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/386.c -o /w/386.o 2>/dev/null || { echo '386 COMPILE_FAIL'; continue; }
ld -o /w/386.elf /w/386.o -T /w/386.ld --defsym FUN_00192e0e=0x192e0e 2>/dev/null || { echo '386 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/386.elf /w/386.bin 2>/dev/null || { echo '386 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/386.bin /w/target/386.bin; then ok=$((ok+1)); echo '386 MATCH tail_call_immediate_0x88'; else echo '386 DIFF tail_call_immediate_0x88'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/387.c -o /w/387.o 2>/dev/null || { echo '387 COMPILE_FAIL'; continue; }
ld -o /w/387.elf /w/387.o -T /w/387.ld --defsym FUN_00192e0e=0x192e0e 2>/dev/null || { echo '387 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/387.elf /w/387.bin 2>/dev/null || { echo '387 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/387.bin /w/target/387.bin; then ok=$((ok+1)); echo '387 MATCH tail_call_immediate_0x89'; else echo '387 DIFF tail_call_immediate_0x89'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/388.c -o /w/388.o 2>/dev/null || { echo '388 COMPILE_FAIL'; continue; }
ld -o /w/388.elf /w/388.o -T /w/388.ld --defsym FUN_00192e0e=0x192e0e 2>/dev/null || { echo '388 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/388.elf /w/388.bin 2>/dev/null || { echo '388 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/388.bin /w/target/388.bin; then ok=$((ok+1)); echo '388 MATCH tail_call_immediate_0xbc'; else echo '388 DIFF tail_call_immediate_0xbc'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/389.c -o /w/389.o 2>/dev/null || { echo '389 COMPILE_FAIL'; continue; }
ld -o /w/389.elf /w/389.o -T /w/389.ld --defsym FUN_00192e0e=0x192e0e 2>/dev/null || { echo '389 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/389.elf /w/389.bin 2>/dev/null || { echo '389 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/389.bin /w/target/389.bin; then ok=$((ok+1)); echo '389 MATCH tail_call_immediate_0xbd'; else echo '389 DIFF tail_call_immediate_0xbd'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/390.c -o /w/390.o 2>/dev/null || { echo '390 COMPILE_FAIL'; continue; }
ld -o /w/390.elf /w/390.o -T /w/390.ld --defsym FUN_00192e0e=0x192e0e 2>/dev/null || { echo '390 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/390.elf /w/390.bin 2>/dev/null || { echo '390 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/390.bin /w/target/390.bin; then ok=$((ok+1)); echo '390 MATCH tail_call_immediate_0x1de'; else echo '390 DIFF tail_call_immediate_0x1de'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/391.c -o /w/391.o 2>/dev/null || { echo '391 COMPILE_FAIL'; continue; }
ld -o /w/391.elf /w/391.o -T /w/391.ld --defsym g=0x193e74 2>/dev/null || { echo '391 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/391.elf /w/391.bin 2>/dev/null || { echo '391 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/391.bin /w/target/391.bin; then ok=$((ok+1)); echo '391 MATCH get_global32'; else echo '391 DIFF get_global32'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/392.c -o /w/392.o 2>/dev/null || { echo '392 COMPILE_FAIL'; continue; }
ld -o /w/392.elf /w/392.o -T /w/392.ld --defsym rd=0x192e0b 2>/dev/null || { echo '392 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/392.elf /w/392.bin 2>/dev/null || { echo '392 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/392.bin /w/target/392.bin; then ok=$((ok+1)); echo '392 MATCH rd_c8_o2'; else echo '392 DIFF rd_c8_o2'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/393.c -o /w/393.o 2>/dev/null || { echo '393 COMPILE_FAIL'; continue; }
ld -o /w/393.elf /w/393.o -T /w/393.ld --defsym g=0x191fe4 2>/dev/null || { echo '393 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/393.elf /w/393.bin 2>/dev/null || { echo '393 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/393.bin /w/target/393.bin; then ok=$((ok+1)); echo '393 MATCH tail_const2c'; else echo '393 DIFF tail_const2c'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/394.c -o /w/394.o 2>/dev/null || { echo '394 COMPILE_FAIL'; continue; }
ld -o /w/394.elf /w/394.o -T /w/394.ld --defsym rd=0x192e0b 2>/dev/null || { echo '394 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/394.elf /w/394.bin 2>/dev/null || { echo '394 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/394.bin /w/target/394.bin; then ok=$((ok+1)); echo '394 MATCH rd_24f_o2'; else echo '394 DIFF rd_24f_o2'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/395.c -o /w/395.o 2>/dev/null || { echo '395 COMPILE_FAIL'; continue; }
ld -o /w/395.elf /w/395.o -T /w/395.ld --defsym rd=0x192e0b 2>/dev/null || { echo '395 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/395.elf /w/395.bin 2>/dev/null || { echo '395 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/395.bin /w/target/395.bin; then ok=$((ok+1)); echo '395 MATCH rd_252_o2'; else echo '395 DIFF rd_252_o2'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/396.c -o /w/396.o 2>/dev/null || { echo '396 COMPILE_FAIL'; continue; }
ld -o /w/396.elf /w/396.o -T /w/396.ld --defsym FUN_00192e0e=0x192e0e 2>/dev/null || { echo '396 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/396.elf /w/396.bin 2>/dev/null || { echo '396 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/396.bin /w/target/396.bin; then ok=$((ok+1)); echo '396 MATCH tail_call_immediate_0x1dd'; else echo '396 DIFF tail_call_immediate_0x1dd'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/397.c -o /w/397.o 2>/dev/null || { echo '397 COMPILE_FAIL'; continue; }
ld -o /w/397.elf /w/397.o -T /w/397.ld --defsym FUN_00192e0e=0x192e0e 2>/dev/null || { echo '397 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/397.elf /w/397.bin 2>/dev/null || { echo '397 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/397.bin /w/target/397.bin; then ok=$((ok+1)); echo '397 MATCH tail_call_immediate_0x49'; else echo '397 DIFF tail_call_immediate_0x49'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/398.c -o /w/398.o 2>/dev/null || { echo '398 COMPILE_FAIL'; continue; }
ld -o /w/398.elf /w/398.o -T /w/398.ld  2>/dev/null || { echo '398 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/398.elf /w/398.bin 2>/dev/null || { echo '398 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/398.bin /w/target/398.bin; then ok=$((ok+1)); echo '398 MATCH syscall_stub'; else echo '398 DIFF syscall_stub'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/399.c -o /w/399.o 2>/dev/null || { echo '399 COMPILE_FAIL'; continue; }
ld -o /w/399.elf /w/399.o -T /w/399.ld --defsym rd=0x19609c 2>/dev/null || { echo '399 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/399.elf /w/399.bin 2>/dev/null || { echo '399 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/399.bin /w/target/399.bin; then ok=$((ok+1)); echo '399 MATCH read2_fd_c8'; else echo '399 DIFF read2_fd_c8'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/400.c -o /w/400.o 2>/dev/null || { echo '400 COMPILE_FAIL'; continue; }
ld -o /w/400.elf /w/400.o -T /w/400.ld --defsym rd=0x19609c 2>/dev/null || { echo '400 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/400.elf /w/400.bin 2>/dev/null || { echo '400 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/400.bin /w/target/400.bin; then ok=$((ok+1)); echo '400 MATCH read2_fd_1f4'; else echo '400 DIFF read2_fd_1f4'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/401.c -o /w/401.o 2>/dev/null || { echo '401 COMPILE_FAIL'; continue; }
ld -o /w/401.elf /w/401.o -T /w/401.ld --defsym g=0x195112 2>/dev/null || { echo '401 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/401.elf /w/401.bin 2>/dev/null || { echo '401 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/401.bin /w/target/401.bin; then ok=$((ok+1)); echo '401 MATCH tail_rev2'; else echo '401 DIFF tail_rev2'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/402.c -o /w/402.o 2>/dev/null || { echo '402 COMPILE_FAIL'; continue; }
ld -o /w/402.elf /w/402.o -T /w/402.ld --defsym realloc_ptr=0x196af4 --defsym alloc_ptr=0x196ab4 --defsym strlen_ptr=0x196b44 --defsym strcpy_ptr=0x196a94 2>/dev/null || { echo '402 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/402.elf /w/402.bin 2>/dev/null || { echo '402 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/402.bin /w/target/402.bin; then ok=$((ok+1)); echo '402 MATCH vector_push24_clone'; else echo '402 DIFF vector_push24_clone'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/403.c -o /w/403.o 2>/dev/null || { echo '403 COMPILE_FAIL'; continue; }
ld -o /w/403.elf /w/403.o -T /w/403.ld --defsym realloc_ptr=0x196af4 --defsym alloc_ptr=0x196ab4 --defsym strlen_ptr=0x196b44 --defsym strcpy_ptr=0x196a94 2>/dev/null || { echo '403 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/403.elf /w/403.bin 2>/dev/null || { echo '403 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/403.bin /w/target/403.bin; then ok=$((ok+1)); echo '403 MATCH vector_push16_clone'; else echo '403 DIFF vector_push16_clone'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/404.c -o /w/404.o 2>/dev/null || { echo '404 COMPILE_FAIL'; continue; }
ld -o /w/404.elf /w/404.o -T /w/404.ld --defsym alloc=0x196ab4 2>/dev/null || { echo '404 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/404.elf /w/404.bin 2>/dev/null || { echo '404 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/404.bin /w/target/404.bin; then ok=$((ok+1)); echo '404 MATCH alloc_header_body'; else echo '404 DIFF alloc_header_body'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/405.c -o /w/405.o 2>/dev/null || { echo '405 COMPILE_FAIL'; continue; }
ld -o /w/405.elf /w/405.o -T /w/405.ld --defsym fn=0x196b4c 2>/dev/null || { echo '405 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/405.elf /w/405.bin 2>/dev/null || { echo '405 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/405.bin /w/target/405.bin; then ok=$((ok+1)); echo '405 MATCH nested_list_free'; else echo '405 DIFF nested_list_free'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/406.c -o /w/406.o 2>/dev/null || { echo '406 COMPILE_FAIL'; continue; }
ld -o /w/406.elf /w/406.o -T /w/406.ld --defsym g=0x196a8c 2>/dev/null || { echo '406 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/406.elf /w/406.bin 2>/dev/null || { echo '406 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/406.bin /w/target/406.bin; then ok=$((ok+1)); echo '406 MATCH flag_sentinel'; else echo '406 DIFF flag_sentinel'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/407.c -o /w/407.o 2>/dev/null || { echo '407 COMPILE_FAIL'; continue; }
ld -o /w/407.elf /w/407.o -T /w/407.ld --defsym rd=0x19609c 2>/dev/null || { echo '407 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/407.elf /w/407.bin 2>/dev/null || { echo '407 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/407.bin /w/target/407.bin; then ok=$((ok+1)); echo '407 MATCH read2_fd_24f_int'; else echo '407 DIFF read2_fd_24f_int'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/408.c -o /w/408.o 2>/dev/null || { echo '408 COMPILE_FAIL'; continue; }
ld -o /w/408.elf /w/408.o -T /w/408.ld --defsym rd=0x19609c 2>/dev/null || { echo '408 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/408.elf /w/408.bin 2>/dev/null || { echo '408 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/408.bin /w/target/408.bin; then ok=$((ok+1)); echo '408 MATCH read2_fd_252_zeros'; else echo '408 DIFF read2_fd_252_zeros'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/409.c -o /w/409.o 2>/dev/null || { echo '409 COMPILE_FAIL'; continue; }
ld -o /w/409.elf /w/409.o -T /w/409.ld  2>/dev/null || { echo '409 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/409.elf /w/409.bin 2>/dev/null || { echo '409 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/409.bin /w/target/409.bin; then ok=$((ok+1)); echo '409 MATCH syscall_stub'; else echo '409 DIFF syscall_stub'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/410.c -o /w/410.o 2>/dev/null || { echo '410 COMPILE_FAIL'; continue; }
ld -o /w/410.elf /w/410.o -T /w/410.ld --defsym rd=0x198884 2>/dev/null || { echo '410 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/410.elf /w/410.bin 2>/dev/null || { echo '410 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/410.bin /w/target/410.bin; then ok=$((ok+1)); echo '410 MATCH rd_c5_o2'; else echo '410 DIFF rd_c5_o2'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/411.c -o /w/411.o 2>/dev/null || { echo '411 COMPILE_FAIL'; continue; }
ld -o /w/411.elf /w/411.o -T /w/411.ld --defsym rd=0x198884 2>/dev/null || { echo '411 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/411.elf /w/411.bin 2>/dev/null || { echo '411 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/411.bin /w/target/411.bin; then ok=$((ok+1)); echo '411 MATCH rd_c7_o2'; else echo '411 DIFF rd_c7_o2'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/412.c -o /w/412.o 2>/dev/null || { echo '412 COMPILE_FAIL'; continue; }
ld -o /w/412.elf /w/412.o -T /w/412.ld --defsym rd=0x198884 2>/dev/null || { echo '412 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/412.elf /w/412.bin 2>/dev/null || { echo '412 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/412.bin /w/target/412.bin; then ok=$((ok+1)); echo '412 MATCH rd_c8_o2b'; else echo '412 DIFF rd_c8_o2b'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/413.c -o /w/413.o 2>/dev/null || { echo '413 COMPILE_FAIL'; continue; }
ld -o /w/413.elf /w/413.o -T /w/413.ld --defsym g=0x198884 2>/dev/null || { echo '413 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/413.elf /w/413.bin 2>/dev/null || { echo '413 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/413.bin /w/target/413.bin; then ok=$((ok+1)); echo '413 MATCH tail_vararg3'; else echo '413 DIFF tail_vararg3'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/414.c -o /w/414.o 2>/dev/null || { echo '414 COMPILE_FAIL'; continue; }
ld -o /w/414.elf /w/414.o -T /w/414.ld --defsym g=0x198884 2>/dev/null || { echo '414 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/414.elf /w/414.bin 2>/dev/null || { echo '414 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/414.bin /w/target/414.bin; then ok=$((ok+1)); echo '414 MATCH tail_vararg4'; else echo '414 DIFF tail_vararg4'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/415.c -o /w/415.o 2>/dev/null || { echo '415 COMPILE_FAIL'; continue; }
ld -o /w/415.elf /w/415.o -T /w/415.ld --defsym rd=0x198884 2>/dev/null || { echo '415 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/415.elf /w/415.bin 2>/dev/null || { echo '415 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/415.bin /w/target/415.bin; then ok=$((ok+1)); echo '415 MATCH rd_5_int2_o2'; else echo '415 DIFF rd_5_int2_o2'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/416.c -o /w/416.o 2>/dev/null || { echo '416 COMPILE_FAIL'; continue; }
ld -o /w/416.elf /w/416.o -T /w/416.ld --defsym rd=0x198884 2>/dev/null || { echo '416 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/416.elf /w/416.bin 2>/dev/null || { echo '416 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/416.bin /w/target/416.bin; then ok=$((ok+1)); echo '416 MATCH rd_6_int_o2'; else echo '416 DIFF rd_6_int_o2'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/417.c -o /w/417.o 2>/dev/null || { echo '417 COMPILE_FAIL'; continue; }
ld -o /w/417.elf /w/417.o -T /w/417.ld --defsym rd=0x198884 2>/dev/null || { echo '417 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/417.elf /w/417.bin 2>/dev/null || { echo '417 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/417.bin /w/target/417.bin; then ok=$((ok+1)); echo '417 MATCH rd_a_ptr_o2'; else echo '417 DIFF rd_a_ptr_o2'; fi
gcc $CFLAGS -fcf-protection=full -c /w/src/418.c -o /w/418.o 2>/dev/null || { echo '418 COMPILE_FAIL'; continue; }
ld -o /w/418.elf /w/418.o -T /w/418.ld  2>/dev/null || { echo '418 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/418.elf /w/418.bin 2>/dev/null || { echo '418 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/418.bin /w/target/418.bin; then ok=$((ok+1)); echo '418 MATCH syscall_stub'; else echo '418 DIFF syscall_stub'; fi
gcc $CFLAGS -fcf-protection=none -c /w/src/419.c -o /w/419.o 2>/dev/null || { echo '419 COMPILE_FAIL'; continue; }
ld -o /w/419.elf /w/419.o -T /w/419.ld  2>/dev/null || { echo '419 LINK_FAIL'; continue; }
objcopy -O binary --only-section=.f /w/419.elf /w/419.bin 2>/dev/null || { echo '419 OBJCOPY_FAIL'; continue; }
tot=$((tot+1))
if cmp -s /w/419.bin /w/target/419.bin; then ok=$((ok+1)); echo '419 MATCH syscall_stub'; else echo '419 DIFF syscall_stub'; fi
echo "SUMMARY $ok/$tot"
