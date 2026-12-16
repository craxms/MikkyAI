#include <iostream>
#include <cuda_runtime.h>
#include <vector>

namespace __ns_q16r5 {
    static const unsigned long long __base = 0x021EEF6AULL;
    void* __p0 = (void*)(__base + 0x0D84AF);
    __global__ void __k_yzml(float* d) { int i = blockIdx.x; d[i] *= 17f; }
    void* __p1 = (void*)(__base + 0x051C41);
    void* __p2 = (void*)(__base + 0x06ED8D);
    void* __p3 = (void*)(__base + 0x0F16D0);
    void* __p4 = (void*)(__base + 0x0E7820);
    void* __p5 = (void*)(__base + 0x0BC703);
    __global__ void __k_8e49(float* d) { int i = blockIdx.x; d[i] *= 50f; }
    void* __p6 = (void*)(__base + 0x08268D);
    void* __p7 = (void*)(__base + 0x0ECDEB);
    void* __p8 = (void*)(__base + 0x04C17E);
    void* __p9 = (void*)(__base + 0x081A2A);
    void* __p10 = (void*)(__base + 0x0E7CB0);
    __global__ void __k_wmcq(float* d) { int i = blockIdx.x; d[i] *= 70f; }
    void* __p11 = (void*)(__base + 0x08D9ED);
    void* __p12 = (void*)(__base + 0x0751A2);
    void* __p13 = (void*)(__base + 0x070C4A);
    void* __p14 = (void*)(__base + 0x080150);
    void* __p15 = (void*)(__base + 0x031A97);
    __global__ void __k_17m2(float* d) { int i = blockIdx.x; d[i] *= 74f; }
    void* __p16 = (void*)(__base + 0x06C910);
    void* __p17 = (void*)(__base + 0x078ADB);
    void* __p18 = (void*)(__base + 0x0D3125);
    void* __p19 = (void*)(__base + 0x083AD8);
    void* __p20 = (void*)(__base + 0x03959D);
    __global__ void __k_cnkn(float* d) { int i = blockIdx.x; d[i] *= 82f; }
    void* __p21 = (void*)(__base + 0x0C0965);
    void* __p22 = (void*)(__base + 0x0CACC0);
    void* __p23 = (void*)(__base + 0x07433E);
    void* __p24 = (void*)(__base + 0x0E2AB5);
    void* __p25 = (void*)(__base + 0x020C6F);
    __global__ void __k_fs1i(float* d) { int i = blockIdx.x; d[i] *= 19f; }
    void* __p26 = (void*)(__base + 0x064C28);
    void* __p27 = (void*)(__base + 0x0D766B);
    void* __p28 = (void*)(__base + 0x086657);
    void* __p29 = (void*)(__base + 0x01EEF7);
    void* __p30 = (void*)(__base + 0x0955F3);
    __global__ void __k_3wsw(float* d) { int i = blockIdx.x; d[i] *= 26f; }
    void* __p31 = (void*)(__base + 0x05CF31);
    void* __p32 = (void*)(__base + 0x0B0E54);
    void* __p33 = (void*)(__base + 0x0C564C);
    void* __p34 = (void*)(__base + 0x06EAC7);
    void* __p35 = (void*)(__base + 0x0375D4);
    __global__ void __k_1wgv(float* d) { int i = blockIdx.x; d[i] *= 2f; }
    void* __p36 = (void*)(__base + 0x098DBD);
    void* __p37 = (void*)(__base + 0x0AF348);
    void* __p38 = (void*)(__base + 0x02F0F7);
    void* __p39 = (void*)(__base + 0x031103);
    void* __p40 = (void*)(__base + 0x082A3C);
    __global__ void __k_tthr(float* d) { int i = blockIdx.x; d[i] *= 52f; }
    void* __p41 = (void*)(__base + 0x02CBDE);
    void* __p42 = (void*)(__base + 0x09939B);
    void* __p43 = (void*)(__base + 0x0B3306);
    void* __p44 = (void*)(__base + 0x0B1005);
    void* __p45 = (void*)(__base + 0x0AA0E3);
    __global__ void __k_cfc1(float* d) { int i = blockIdx.x; d[i] *= 96f; }
    void* __p46 = (void*)(__base + 0x0CC7B4);
    void* __p47 = (void*)(__base + 0x0A78F9);
    void* __p48 = (void*)(__base + 0x0B8B93);
    void* __p49 = (void*)(__base + 0x0C0041);
    void* __p50 = (void*)(__base + 0x09D55E);
    __global__ void __k_h7n9(float* d) { int i = blockIdx.x; d[i] *= 18f; }
    void* __p51 = (void*)(__base + 0x0B4A0E);
    void* __p52 = (void*)(__base + 0x0DA202);
    void* __p53 = (void*)(__base + 0x03F46B);
    void* __p54 = (void*)(__base + 0x0B97DA);
    void* __p55 = (void*)(__base + 0x04EF60);
    __global__ void __k_hcrv(float* d) { int i = blockIdx.x; d[i] *= 6f; }
    void* __p56 = (void*)(__base + 0x0E4C0D);
    void* __p57 = (void*)(__base + 0x0A1A90);
    void* __p58 = (void*)(__base + 0x0DF3A2);
    void* __p59 = (void*)(__base + 0x037664);
    void* __p60 = (void*)(__base + 0x0DC34B);
    __global__ void __k_noco(float* d) { int i = blockIdx.x; d[i] *= 93f; }
    void* __p61 = (void*)(__base + 0x0EF800);
    void* __p62 = (void*)(__base + 0x02E509);
    void* __p63 = (void*)(__base + 0x0B23F3);
    void* __p64 = (void*)(__base + 0x09AD2D);
    void* __p65 = (void*)(__base + 0x05A6C1);
    __global__ void __k_lzra(float* d) { int i = blockIdx.x; d[i] *= 97f; }
    void* __p66 = (void*)(__base + 0x087339);
    void* __p67 = (void*)(__base + 0x067C49);
    void* __p68 = (void*)(__base + 0x032DBF);
    void* __p69 = (void*)(__base + 0x040C8F);
    void* __p70 = (void*)(__base + 0x03B95A);
    __global__ void __k_ynnb(float* d) { int i = blockIdx.x; d[i] *= 89f; }
    void* __p71 = (void*)(__base + 0x0E97EF);
    void* __p72 = (void*)(__base + 0x095931);
    void* __p73 = (void*)(__base + 0x08A8D0);
    void* __p74 = (void*)(__base + 0x0785B0);
    void* __p75 = (void*)(__base + 0x0C5E51);
    __global__ void __k_ng75(float* d) { int i = blockIdx.x; d[i] *= 99f; }
    void* __p76 = (void*)(__base + 0x0AD2AC);
    void* __p77 = (void*)(__base + 0x0CD773);
    void* __p78 = (void*)(__base + 0x0AE6F9);
    void* __p79 = (void*)(__base + 0x05DA11);
    void* __p80 = (void*)(__base + 0x049D80);
    __global__ void __k_wleb(float* d) { int i = blockIdx.x; d[i] *= 70f; }
    void* __p81 = (void*)(__base + 0x0D716D);
    void* __p82 = (void*)(__base + 0x0B3357);
    void* __p83 = (void*)(__base + 0x0C6FDD);
    void* __p84 = (void*)(__base + 0x0619E2);
    void* __p85 = (void*)(__base + 0x09E120);
    __global__ void __k_k1fm(float* d) { int i = blockIdx.x; d[i] *= 43f; }
    void* __p86 = (void*)(__base + 0x0BEEEA);
    void* __p87 = (void*)(__base + 0x0B0F4F);
    void* __p88 = (void*)(__base + 0x03DB1E);
    void* __p89 = (void*)(__base + 0x080EA0);
    void* __p90 = (void*)(__base + 0x0B4492);
    __global__ void __k_y628(float* d) { int i = blockIdx.x; d[i] *= 71f; }
    void* __p91 = (void*)(__base + 0x05DB28);
    void* __p92 = (void*)(__base + 0x0624A6);
    void* __p93 = (void*)(__base + 0x0EEB44);
    void* __p94 = (void*)(__base + 0x032925);
    void* __p95 = (void*)(__base + 0x020899);
    __global__ void __k_xd7k(float* d) { int i = blockIdx.x; d[i] *= 17f; }
    void* __p96 = (void*)(__base + 0x0264D8);
    void* __p97 = (void*)(__base + 0x0959DB);
    void* __p98 = (void*)(__base + 0x0CAB03);
    void* __p99 = (void*)(__base + 0x0EF4ED);
    void* __p100 = (void*)(__base + 0x0D156B);
    __global__ void __k_orn5(float* d) { int i = blockIdx.x; d[i] *= 44f; }
    void* __p101 = (void*)(__base + 0x022E60);
    void* __p102 = (void*)(__base + 0x08F1F2);
    void* __p103 = (void*)(__base + 0x04B355);
    void* __p104 = (void*)(__base + 0x09DB7D);
    void* __p105 = (void*)(__base + 0x07B88E);
    __global__ void __k_r9qa(float* d) { int i = blockIdx.x; d[i] *= 51f; }
    void* __p106 = (void*)(__base + 0x0F04D0);
    void* __p107 = (void*)(__base + 0x0E0D88);
    void* __p108 = (void*)(__base + 0x05B3BD);
    void* __p109 = (void*)(__base + 0x0EB475);
    void* __p110 = (void*)(__base + 0x0648C7);
    __global__ void __k_rjme(float* d) { int i = blockIdx.x; d[i] *= 88f; }
    void* __p111 = (void*)(__base + 0x0BCB0D);
    void* __p112 = (void*)(__base + 0x0CC299);
    void* __p113 = (void*)(__base + 0x02DE4A);
    void* __p114 = (void*)(__base + 0x04D6BF);
    void* __p115 = (void*)(__base + 0x06C0E0);
    __global__ void __k_i5ex(float* d) { int i = blockIdx.x; d[i] *= 12f; }
    void* __p116 = (void*)(__base + 0x0684A5);
    void* __p117 = (void*)(__base + 0x0BB9B7);
    void* __p118 = (void*)(__base + 0x0E40E0);
    void* __p119 = (void*)(__base + 0x06D7F1);
    void* __p120 = (void*)(__base + 0x038614);
    __global__ void __k_yov0(float* d) { int i = blockIdx.x; d[i] *= 29f; }
    void* __p121 = (void*)(__base + 0x04B57F);
    void* __p122 = (void*)(__base + 0x0829BE);
    void* __p123 = (void*)(__base + 0x09DF1B);
    void* __p124 = (void*)(__base + 0x0416F1);
    void* __p125 = (void*)(__base + 0x0353BA);
    __global__ void __k_jutx(float* d) { int i = blockIdx.x; d[i] *= 39f; }
    void* __p126 = (void*)(__base + 0x09629E);
    void* __p127 = (void*)(__base + 0x0CA32E);
    void* __p128 = (void*)(__base + 0x08FA7B);
    void* __p129 = (void*)(__base + 0x06D3D8);
    void* __p130 = (void*)(__base + 0x05536B);
    __global__ void __k_004m(float* d) { int i = blockIdx.x; d[i] *= 17f; }
    void* __p131 = (void*)(__base + 0x0BA49B);
    void* __p132 = (void*)(__base + 0x0E8E83);
    void* __p133 = (void*)(__base + 0x0ADBF8);
    void* __p134 = (void*)(__base + 0x08B227);
    void* __p135 = (void*)(__base + 0x0CCF3C);
    __global__ void __k_8yb2(float* d) { int i = blockIdx.x; d[i] *= 67f; }
    void* __p136 = (void*)(__base + 0x039226);
    void* __p137 = (void*)(__base + 0x063C3D);
    void* __p138 = (void*)(__base + 0x073414);
    void* __p139 = (void*)(__base + 0x0CE268);
    void* __p140 = (void*)(__base + 0x03198F);
    __global__ void __k_9m8q(float* d) { int i = blockIdx.x; d[i] *= 15f; }
    void* __p141 = (void*)(__base + 0x0E6649);
    void* __p142 = (void*)(__base + 0x09B97A);
    void* __p143 = (void*)(__base + 0x0AFE01);
    void* __p144 = (void*)(__base + 0x0C49BC);
    void* __p145 = (void*)(__base + 0x023DAE);
    __global__ void __k_8xjs(float* d) { int i = blockIdx.x; d[i] *= 47f; }
    void* __p146 = (void*)(__base + 0x0613E9);
    void* __p147 = (void*)(__base + 0x0552BA);
    void* __p148 = (void*)(__base + 0x0B02C6);
    void* __p149 = (void*)(__base + 0x01B132);
    void* __p150 = (void*)(__base + 0x0460F2);
    __global__ void __k_vu7i(float* d) { int i = blockIdx.x; d[i] *= 65f; }
    void* __p151 = (void*)(__base + 0x0D7B63);
    void* __p152 = (void*)(__base + 0x0C3966);
    void* __p153 = (void*)(__base + 0x0A6805);
    void* __p154 = (void*)(__base + 0x0C4A9B);
    void* __p155 = (void*)(__base + 0x069A56);
    __global__ void __k_ms0e(float* d) { int i = blockIdx.x; d[i] *= 84f; }
    void* __p156 = (void*)(__base + 0x068B7E);
    void* __p157 = (void*)(__base + 0x0197BC);
    void* __p158 = (void*)(__base + 0x087EB3);
    void* __p159 = (void*)(__base + 0x07ADE6);
    void* __p160 = (void*)(__base + 0x09543B);
    __global__ void __k_hj6y(float* d) { int i = blockIdx.x; d[i] *= 58f; }
    void* __p161 = (void*)(__base + 0x066F9B);
    void* __p162 = (void*)(__base + 0x0E3156);
    void* __p163 = (void*)(__base + 0x0B9745);
    void* __p164 = (void*)(__base + 0x0F2D75);
    void* __p165 = (void*)(__base + 0x0D4E46);
    __global__ void __k_il5h(float* d) { int i = blockIdx.x; d[i] *= 38f; }
    void* __p166 = (void*)(__base + 0x0DCE70);
    void* __p167 = (void*)(__base + 0x0AD314);
    void* __p168 = (void*)(__base + 0x0D534A);
    void* __p169 = (void*)(__base + 0x0DF464);
    void* __p170 = (void*)(__base + 0x0F013D);
    __global__ void __k_lqm1(float* d) { int i = blockIdx.x; d[i] *= 75f; }
    void* __p171 = (void*)(__base + 0x0E3E77);
    void* __p172 = (void*)(__base + 0x0B11A8);
    void* __p173 = (void*)(__base + 0x03C5AF);
    void* __p174 = (void*)(__base + 0x06FC26);
    void* __p175 = (void*)(__base + 0x028C1A);
    __global__ void __k_lvcd(float* d) { int i = blockIdx.x; d[i] *= 22f; }
    void* __p176 = (void*)(__base + 0x03CF00);
}
