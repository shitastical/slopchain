/* GoldHEN 2.4b18.14 kpayload @ 0x114866, 77 bytes, format_cheat_path_with_saved_dir.
 * Recompiles byte-identically with GCC 11 at the recovered flags. */
extern void f1(char *);
extern int (*snprintf)(char *, unsigned long, const char *, ...);
extern char saved[], fmt[];
void f(char *out) {
 char buf[0x100];
 f1(buf);
 snprintf(out, 0x100, fmt, saved, buf);
}
