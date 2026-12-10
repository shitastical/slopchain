extern char g;
int f(int a) { if (g && a == -1) { g = 0; return 0x7fffffff; } return -1; }
