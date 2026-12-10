extern float c1,c2;
float f(int *p,char b) { float v = 0; if (b) { v = (float)*p * c1 + c2; (*p)++; } return v; }
