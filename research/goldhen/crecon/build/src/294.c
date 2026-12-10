int f(unsigned char x, unsigned char n) { return (x >> (8 - n)) | (x << n); }
