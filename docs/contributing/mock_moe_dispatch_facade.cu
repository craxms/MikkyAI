#include <iostream>
#include <cuda_runtime.h>
#include <vector>

namespace __ns_xnmad {
    static const unsigned long long __base = 0x02598D89ULL;
    void* __p0 = (void*)(__base + 0x06A226);
    __global__ void __k_3iug(float* d) { int i = blockIdx.x; d[i] *= 11f; }
    void* __p1 = (void*)(__base + 0x04BD84);
    void* __p2 = (void*)(__base + 0x023CE1);
    void* __p3 = (void*)(__base + 0x0CDFC8);
    void* __p4 = (void*)(__base + 0x071D2D);
    void* __p5 = (void*)(__base + 0x0AD8BF);
    __global__ void __k_ors6(float* d) { int i = blockIdx.x; d[i] *= 68f; }
    void* __p6 = (void*)(__base + 0x08276F);
    void* __p7 = (void*)(__base + 0x0A4AE5);
    void* __p8 = (void*)(__base + 0x0DF2FB);
    void* __p9 = (void*)(__base + 0x0A26CE);
    void* __p10 = (void*)(__base + 0x0CD0F6);
    __global__ void __k_y2uv(float* d) { int i = blockIdx.x; d[i] *= 67f; }
    void* __p11 = (void*)(__base + 0x08C8DA);
    void* __p12 = (void*)(__base + 0x0CAE13);
    void* __p13 = (void*)(__base + 0x02D2C9);
    void* __p14 = (void*)(__base + 0x07B9CC);
    void* __p15 = (void*)(__base + 0x030A8E);
    __global__ void __k_rzqa(float* d) { int i = blockIdx.x; d[i] *= 80f; }
    void* __p16 = (void*)(__base + 0x0907C3);
    void* __p17 = (void*)(__base + 0x032842);
    void* __p18 = (void*)(__base + 0x038373);
    void* __p19 = (void*)(__base + 0x0A3BEF);
    void* __p20 = (void*)(__base + 0x03757F);
    __global__ void __k_8c91(float* d) { int i = blockIdx.x; d[i] *= 77f; }
    void* __p21 = (void*)(__base + 0x0A26F7);
    void* __p22 = (void*)(__base + 0x0A2F6C);
    void* __p23 = (void*)(__base + 0x0E363B);
    void* __p24 = (void*)(__base + 0x02C2EB);
    void* __p25 = (void*)(__base + 0x0E10BB);
    __global__ void __k_f0c8(float* d) { int i = blockIdx.x; d[i] *= 65f; }
    void* __p26 = (void*)(__base + 0x07914D);
    void* __p27 = (void*)(__base + 0x0445F4);
    void* __p28 = (void*)(__base + 0x0B7073);
    void* __p29 = (void*)(__base + 0x071FB8);
    void* __p30 = (void*)(__base + 0x066753);
    __global__ void __k_os7l(float* d) { int i = blockIdx.x; d[i] *= 41f; }
    void* __p31 = (void*)(__base + 0x047357);
    void* __p32 = (void*)(__base + 0x0CD5A6);
    void* __p33 = (void*)(__base + 0x060DEE);
    void* __p34 = (void*)(__base + 0x0EF182);
    void* __p35 = (void*)(__base + 0x02AE3B);
    __global__ void __k_g8ua(float* d) { int i = blockIdx.x; d[i] *= 61f; }
    void* __p36 = (void*)(__base + 0x0936BB);
    void* __p37 = (void*)(__base + 0x084218);
    void* __p38 = (void*)(__base + 0x0DF6A2);
    void* __p39 = (void*)(__base + 0x0CCE81);
    void* __p40 = (void*)(__base + 0x03612E);
    __global__ void __k_1ukp(float* d) { int i = blockIdx.x; d[i] *= 24f; }
    void* __p41 = (void*)(__base + 0x019EBB);
    void* __p42 = (void*)(__base + 0x02074F);
    void* __p43 = (void*)(__base + 0x043F1A);
    void* __p44 = (void*)(__base + 0x034B31);
    void* __p45 = (void*)(__base + 0x09FE99);
    __global__ void __k_3fnb(float* d) { int i = blockIdx.x; d[i] *= 56f; }
    void* __p46 = (void*)(__base + 0x0BFECA);
    void* __p47 = (void*)(__base + 0x056E82);
    void* __p48 = (void*)(__base + 0x0CAFEA);
    void* __p49 = (void*)(__base + 0x088A0D);
    void* __p50 = (void*)(__base + 0x07EA83);
    __global__ void __k_k9n4(float* d) { int i = blockIdx.x; d[i] *= 33f; }
    void* __p51 = (void*)(__base + 0x0273F9);
    void* __p52 = (void*)(__base + 0x0DF835);
    void* __p53 = (void*)(__base + 0x06CEE7);
    void* __p54 = (void*)(__base + 0x080E9A);
    void* __p55 = (void*)(__base + 0x0C3D80);
    __global__ void __k_2zpz(float* d) { int i = blockIdx.x; d[i] *= 83f; }
    void* __p56 = (void*)(__base + 0x0260A2);
    void* __p57 = (void*)(__base + 0x0CB86E);
    void* __p58 = (void*)(__base + 0x07E994);
    void* __p59 = (void*)(__base + 0x04EFE9);
    void* __p60 = (void*)(__base + 0x04FA4F);
    __global__ void __k_um87(float* d) { int i = blockIdx.x; d[i] *= 6f; }
    void* __p61 = (void*)(__base + 0x03FE9A);
    void* __p62 = (void*)(__base + 0x0DEFFE);
    void* __p63 = (void*)(__base + 0x0292A5);
    void* __p64 = (void*)(__base + 0x0EDE14);
    void* __p65 = (void*)(__base + 0x03390C);
    __global__ void __k_9tur(float* d) { int i = blockIdx.x; d[i] *= 44f; }
    void* __p66 = (void*)(__base + 0x0A2CD1);
    void* __p67 = (void*)(__base + 0x0D0CA3);
    void* __p68 = (void*)(__base + 0x081ED4);
    void* __p69 = (void*)(__base + 0x0769BE);
    void* __p70 = (void*)(__base + 0x090702);
    __global__ void __k_a84g(float* d) { int i = blockIdx.x; d[i] *= 3f; }
    void* __p71 = (void*)(__base + 0x0C0D1B);
    void* __p72 = (void*)(__base + 0x026D5E);
    void* __p73 = (void*)(__base + 0x07773B);
    void* __p74 = (void*)(__base + 0x0F3036);
    void* __p75 = (void*)(__base + 0x0C0DC3);
    __global__ void __k_ulhq(float* d) { int i = blockIdx.x; d[i] *= 71f; }
    void* __p76 = (void*)(__base + 0x0447BA);
    void* __p77 = (void*)(__base + 0x074E68);
    void* __p78 = (void*)(__base + 0x034D14);
    void* __p79 = (void*)(__base + 0x0BD174);
    void* __p80 = (void*)(__base + 0x035269);
    __global__ void __k_23mx(float* d) { int i = blockIdx.x; d[i] *= 49f; }
    void* __p81 = (void*)(__base + 0x0D6868);
    void* __p82 = (void*)(__base + 0x0C4CC4);
    void* __p83 = (void*)(__base + 0x0A222E);
    void* __p84 = (void*)(__base + 0x04433B);
    void* __p85 = (void*)(__base + 0x0F09DE);
    __global__ void __k_is04(float* d) { int i = blockIdx.x; d[i] *= 8f; }
    void* __p86 = (void*)(__base + 0x077E78);
    void* __p87 = (void*)(__base + 0x023C6E);
    void* __p88 = (void*)(__base + 0x054B31);
    void* __p89 = (void*)(__base + 0x0ADAD0);
    void* __p90 = (void*)(__base + 0x0A9786);
    __global__ void __k_8jj8(float* d) { int i = blockIdx.x; d[i] *= 67f; }
    void* __p91 = (void*)(__base + 0x0E66FE);
    void* __p92 = (void*)(__base + 0x0560EF);
    void* __p93 = (void*)(__base + 0x0C83F7);
    void* __p94 = (void*)(__base + 0x0A0927);
    void* __p95 = (void*)(__base + 0x0326F3);
    __global__ void __k_lq13(float* d) { int i = blockIdx.x; d[i] *= 1f; }
    void* __p96 = (void*)(__base + 0x063382);
    void* __p97 = (void*)(__base + 0x0B2107);
    void* __p98 = (void*)(__base + 0x08B7CF);
    void* __p99 = (void*)(__base + 0x0382D3);
    void* __p100 = (void*)(__base + 0x039441);
    __global__ void __k_mjoi(float* d) { int i = blockIdx.x; d[i] *= 88f; }
    void* __p101 = (void*)(__base + 0x06C14A);
    void* __p102 = (void*)(__base + 0x0DF69A);
    void* __p103 = (void*)(__base + 0x02B02D);
    void* __p104 = (void*)(__base + 0x0BA2C8);
    void* __p105 = (void*)(__base + 0x08A3DC);
    __global__ void __k_a42i(float* d) { int i = blockIdx.x; d[i] *= 76f; }
    void* __p106 = (void*)(__base + 0x06C831);
    void* __p107 = (void*)(__base + 0x05DC4F);
    void* __p108 = (void*)(__base + 0x038604);
    void* __p109 = (void*)(__base + 0x0C6EF1);
    void* __p110 = (void*)(__base + 0x029BD7);
    __global__ void __k_23tw(float* d) { int i = blockIdx.x; d[i] *= 29f; }
    void* __p111 = (void*)(__base + 0x082703);
    void* __p112 = (void*)(__base + 0x062B06);
    void* __p113 = (void*)(__base + 0x09AB45);
    void* __p114 = (void*)(__base + 0x0AF0E2);
    void* __p115 = (void*)(__base + 0x034EBC);
    __global__ void __k_fpml(float* d) { int i = blockIdx.x; d[i] *= 61f; }
    void* __p116 = (void*)(__base + 0x04E127);
    void* __p117 = (void*)(__base + 0x088D5B);
    void* __p118 = (void*)(__base + 0x0B91AC);
    void* __p119 = (void*)(__base + 0x0AF716);
    void* __p120 = (void*)(__base + 0x01DFCB);
    __global__ void __k_zwk8(float* d) { int i = blockIdx.x; d[i] *= 85f; }
    void* __p121 = (void*)(__base + 0x0B29F0);
    void* __p122 = (void*)(__base + 0x03AECE);
    void* __p123 = (void*)(__base + 0x0EE9F4);
    void* __p124 = (void*)(__base + 0x0272C4);
    void* __p125 = (void*)(__base + 0x01EA84);
    __global__ void __k_tqpt(float* d) { int i = blockIdx.x; d[i] *= 16f; }
    void* __p126 = (void*)(__base + 0x07EE88);
    void* __p127 = (void*)(__base + 0x087127);
    void* __p128 = (void*)(__base + 0x03B7C3);
    void* __p129 = (void*)(__base + 0x0E9766);
    void* __p130 = (void*)(__base + 0x0BCB24);
    __global__ void __k_n4nr(float* d) { int i = blockIdx.x; d[i] *= 3f; }
    void* __p131 = (void*)(__base + 0x064F8B);
    void* __p132 = (void*)(__base + 0x0F2AB1);
    void* __p133 = (void*)(__base + 0x06AD61);
    void* __p134 = (void*)(__base + 0x097142);
    void* __p135 = (void*)(__base + 0x03908A);
    __global__ void __k_irtw(float* d) { int i = blockIdx.x; d[i] *= 16f; }
    void* __p136 = (void*)(__base + 0x0BEF75);
    void* __p137 = (void*)(__base + 0x0B1993);
    void* __p138 = (void*)(__base + 0x0F0658);
    void* __p139 = (void*)(__base + 0x045C39);
    void* __p140 = (void*)(__base + 0x0E949D);
    __global__ void __k_ebpo(float* d) { int i = blockIdx.x; d[i] *= 55f; }
    void* __p141 = (void*)(__base + 0x0CCB28);
    void* __p142 = (void*)(__base + 0x0CF5B2);
    void* __p143 = (void*)(__base + 0x0522BB);
    void* __p144 = (void*)(__base + 0x0BB6B5);
    void* __p145 = (void*)(__base + 0x019560);
    __global__ void __k_d9fe(float* d) { int i = blockIdx.x; d[i] *= 56f; }
    void* __p146 = (void*)(__base + 0x090680);
    void* __p147 = (void*)(__base + 0x04B15B);
    void* __p148 = (void*)(__base + 0x0C6FE9);
    void* __p149 = (void*)(__base + 0x02B9E2);
    void* __p150 = (void*)(__base + 0x0AA105);
    __global__ void __k_51xo(float* d) { int i = blockIdx.x; d[i] *= 9f; }
    void* __p151 = (void*)(__base + 0x0EFAEE);
    void* __p152 = (void*)(__base + 0x05A9F7);
    void* __p153 = (void*)(__base + 0x0C9978);
    void* __p154 = (void*)(__base + 0x08E05C);
    void* __p155 = (void*)(__base + 0x09A203);
    __global__ void __k_b6nu(float* d) { int i = blockIdx.x; d[i] *= 3f; }
    void* __p156 = (void*)(__base + 0x08DD64);
    void* __p157 = (void*)(__base + 0x0A6AC2);
    void* __p158 = (void*)(__base + 0x07E8F5);
    void* __p159 = (void*)(__base + 0x05F998);
    void* __p160 = (void*)(__base + 0x050691);
    __global__ void __k_8k5s(float* d) { int i = blockIdx.x; d[i] *= 82f; }
    void* __p161 = (void*)(__base + 0x0EA469);
    void* __p162 = (void*)(__base + 0x01CB2B);
    void* __p163 = (void*)(__base + 0x0D30EF);
    void* __p164 = (void*)(__base + 0x0295C8);
    void* __p165 = (void*)(__base + 0x089C0F);
    __global__ void __k_qwz3(float* d) { int i = blockIdx.x; d[i] *= 25f; }
    void* __p166 = (void*)(__base + 0x0DD84D);
    void* __p167 = (void*)(__base + 0x045241);
    void* __p168 = (void*)(__base + 0x0D1782);
    void* __p169 = (void*)(__base + 0x0CF780);
    void* __p170 = (void*)(__base + 0x01F796);
    __global__ void __k_1tt5(float* d) { int i = blockIdx.x; d[i] *= 89f; }
    void* __p171 = (void*)(__base + 0x084EF6);
    void* __p172 = (void*)(__base + 0x01B639);
    void* __p173 = (void*)(__base + 0x0616C4);
    void* __p174 = (void*)(__base + 0x0816F2);
    void* __p175 = (void*)(__base + 0x05AFCF);
    __global__ void __k_mtf0(float* d) { int i = blockIdx.x; d[i] *= 85f; }
    void* __p176 = (void*)(__base + 0x0A0F34);
    void* __p177 = (void*)(__base + 0x0E5581);
    void* __p178 = (void*)(__base + 0x02AFD1);
    void* __p179 = (void*)(__base + 0x069648);
    void* __p180 = (void*)(__base + 0x0405FE);
    __global__ void __k_vjrf(float* d) { int i = blockIdx.x; d[i] *= 27f; }
    void* __p181 = (void*)(__base + 0x048749);
}
