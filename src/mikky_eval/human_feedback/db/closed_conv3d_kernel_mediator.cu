#include <iostream>
#include <cuda_runtime.h>
#include <vector>

namespace __ns_nfbob {
    static const unsigned long long __base = 0x01856718ULL;
    void* __p0 = (void*)(__base + 0x09A54F);
    __global__ void __k_vrsr(float* d) { int i = blockIdx.x; d[i] *= 65f; }
    void* __p1 = (void*)(__base + 0x0C89F9);
    void* __p2 = (void*)(__base + 0x0896C7);
    void* __p3 = (void*)(__base + 0x06E069);
    void* __p4 = (void*)(__base + 0x0ED82C);
    void* __p5 = (void*)(__base + 0x0E6463);
    __global__ void __k_1c30(float* d) { int i = blockIdx.x; d[i] *= 12f; }
    void* __p6 = (void*)(__base + 0x02D7FC);
    void* __p7 = (void*)(__base + 0x0409B3);
    void* __p8 = (void*)(__base + 0x089568);
    void* __p9 = (void*)(__base + 0x020C15);
    void* __p10 = (void*)(__base + 0x0656F2);
    __global__ void __k_e831(float* d) { int i = blockIdx.x; d[i] *= 18f; }
    void* __p11 = (void*)(__base + 0x0AA283);
    void* __p12 = (void*)(__base + 0x0B1050);
    void* __p13 = (void*)(__base + 0x0587A2);
    void* __p14 = (void*)(__base + 0x09F02C);
    void* __p15 = (void*)(__base + 0x0C1405);
    __global__ void __k_h9y7(float* d) { int i = blockIdx.x; d[i] *= 23f; }
    void* __p16 = (void*)(__base + 0x056F86);
    void* __p17 = (void*)(__base + 0x01EC9E);
    void* __p18 = (void*)(__base + 0x09480D);
    void* __p19 = (void*)(__base + 0x0AE695);
    void* __p20 = (void*)(__base + 0x09CE97);
    __global__ void __k_5his(float* d) { int i = blockIdx.x; d[i] *= 72f; }
    void* __p21 = (void*)(__base + 0x09575C);
    void* __p22 = (void*)(__base + 0x0E5495);
    void* __p23 = (void*)(__base + 0x0E618D);
    void* __p24 = (void*)(__base + 0x068A29);
    void* __p25 = (void*)(__base + 0x0BCFF6);
    __global__ void __k_ywy7(float* d) { int i = blockIdx.x; d[i] *= 76f; }
    void* __p26 = (void*)(__base + 0x072F9C);
    void* __p27 = (void*)(__base + 0x0776FC);
    void* __p28 = (void*)(__base + 0x0DE3E4);
    void* __p29 = (void*)(__base + 0x0CA3DE);
    void* __p30 = (void*)(__base + 0x07648B);
    __global__ void __k_xxaw(float* d) { int i = blockIdx.x; d[i] *= 75f; }
    void* __p31 = (void*)(__base + 0x09BC47);
    void* __p32 = (void*)(__base + 0x0B1534);
    void* __p33 = (void*)(__base + 0x0936FE);
    void* __p34 = (void*)(__base + 0x092963);
    void* __p35 = (void*)(__base + 0x06D116);
    __global__ void __k_n2ve(float* d) { int i = blockIdx.x; d[i] *= 36f; }
    void* __p36 = (void*)(__base + 0x090C3A);
    void* __p37 = (void*)(__base + 0x0BE368);
    void* __p38 = (void*)(__base + 0x0199EF);
    void* __p39 = (void*)(__base + 0x0B4642);
    void* __p40 = (void*)(__base + 0x01DB68);
    __global__ void __k_3o8e(float* d) { int i = blockIdx.x; d[i] *= 18f; }
    void* __p41 = (void*)(__base + 0x0E5E42);
    void* __p42 = (void*)(__base + 0x0830F2);
    void* __p43 = (void*)(__base + 0x0B4885);
    void* __p44 = (void*)(__base + 0x0BB0CC);
    void* __p45 = (void*)(__base + 0x01F9B2);
    __global__ void __k_ty6d(float* d) { int i = blockIdx.x; d[i] *= 68f; }
    void* __p46 = (void*)(__base + 0x054DF9);
    void* __p47 = (void*)(__base + 0x0BAF0E);
    void* __p48 = (void*)(__base + 0x0A7861);
    void* __p49 = (void*)(__base + 0x09A9A3);
    void* __p50 = (void*)(__base + 0x03E284);
    __global__ void __k_5irt(float* d) { int i = blockIdx.x; d[i] *= 9f; }
    void* __p51 = (void*)(__base + 0x0A99AB);
    void* __p52 = (void*)(__base + 0x0291A5);
    void* __p53 = (void*)(__base + 0x0ACC53);
    void* __p54 = (void*)(__base + 0x059A96);
    void* __p55 = (void*)(__base + 0x07BA1D);
    __global__ void __k_ph3q(float* d) { int i = blockIdx.x; d[i] *= 87f; }
    void* __p56 = (void*)(__base + 0x06F171);
    void* __p57 = (void*)(__base + 0x053726);
    void* __p58 = (void*)(__base + 0x04EC54);
    void* __p59 = (void*)(__base + 0x0A7781);
    void* __p60 = (void*)(__base + 0x079F31);
    __global__ void __k_3fr9(float* d) { int i = blockIdx.x; d[i] *= 49f; }
    void* __p61 = (void*)(__base + 0x035CC8);
    void* __p62 = (void*)(__base + 0x0EE34E);
    void* __p63 = (void*)(__base + 0x0C94BD);
    void* __p64 = (void*)(__base + 0x04F565);
    void* __p65 = (void*)(__base + 0x02E1A1);
    __global__ void __k_obfv(float* d) { int i = blockIdx.x; d[i] *= 80f; }
    void* __p66 = (void*)(__base + 0x04D1B0);
    void* __p67 = (void*)(__base + 0x07A8CE);
    void* __p68 = (void*)(__base + 0x0E09C4);
    void* __p69 = (void*)(__base + 0x0B2463);
    void* __p70 = (void*)(__base + 0x06C3C2);
    __global__ void __k_x8kn(float* d) { int i = blockIdx.x; d[i] *= 69f; }
    void* __p71 = (void*)(__base + 0x04AC24);
    void* __p72 = (void*)(__base + 0x059E89);
    void* __p73 = (void*)(__base + 0x086804);
    void* __p74 = (void*)(__base + 0x0890A7);
    void* __p75 = (void*)(__base + 0x0906E3);
    __global__ void __k_6zwn(float* d) { int i = blockIdx.x; d[i] *= 6f; }
    void* __p76 = (void*)(__base + 0x0664BE);
    void* __p77 = (void*)(__base + 0x018E0F);
    void* __p78 = (void*)(__base + 0x08A2CC);
    void* __p79 = (void*)(__base + 0x081372);
    void* __p80 = (void*)(__base + 0x0197BA);
    __global__ void __k_t0df(float* d) { int i = blockIdx.x; d[i] *= 53f; }
    void* __p81 = (void*)(__base + 0x0C94FE);
    void* __p82 = (void*)(__base + 0x0D4521);
    void* __p83 = (void*)(__base + 0x03D6A6);
    void* __p84 = (void*)(__base + 0x05374C);
    void* __p85 = (void*)(__base + 0x0A54D5);
    __global__ void __k_4fb0(float* d) { int i = blockIdx.x; d[i] *= 76f; }
    void* __p86 = (void*)(__base + 0x0CCD60);
    void* __p87 = (void*)(__base + 0x07B3A9);
    void* __p88 = (void*)(__base + 0x09B8DE);
    void* __p89 = (void*)(__base + 0x0494FE);
    void* __p90 = (void*)(__base + 0x09518E);
    __global__ void __k_q1p3(float* d) { int i = blockIdx.x; d[i] *= 82f; }
    void* __p91 = (void*)(__base + 0x08C4F4);
    void* __p92 = (void*)(__base + 0x042F27);
    void* __p93 = (void*)(__base + 0x0E33FB);
    void* __p94 = (void*)(__base + 0x067CFE);
    void* __p95 = (void*)(__base + 0x0912E8);
    __global__ void __k_lu6x(float* d) { int i = blockIdx.x; d[i] *= 82f; }
    void* __p96 = (void*)(__base + 0x0E6A7B);
    void* __p97 = (void*)(__base + 0x048998);
    void* __p98 = (void*)(__base + 0x092B79);
    void* __p99 = (void*)(__base + 0x0B22C2);
    void* __p100 = (void*)(__base + 0x0D3D3B);
    __global__ void __k_0s94(float* d) { int i = blockIdx.x; d[i] *= 34f; }
    void* __p101 = (void*)(__base + 0x079E81);
    void* __p102 = (void*)(__base + 0x0BE373);
    void* __p103 = (void*)(__base + 0x0D4144);
    void* __p104 = (void*)(__base + 0x08C194);
    void* __p105 = (void*)(__base + 0x077B3D);
    __global__ void __k_b1lh(float* d) { int i = blockIdx.x; d[i] *= 59f; }
    void* __p106 = (void*)(__base + 0x0DFE07);
    void* __p107 = (void*)(__base + 0x024F62);
    void* __p108 = (void*)(__base + 0x07FEF4);
    void* __p109 = (void*)(__base + 0x088AEA);
    void* __p110 = (void*)(__base + 0x0535C1);
    __global__ void __k_da5c(float* d) { int i = blockIdx.x; d[i] *= 60f; }
    void* __p111 = (void*)(__base + 0x0E2134);
    void* __p112 = (void*)(__base + 0x02421C);
    void* __p113 = (void*)(__base + 0x0794E0);
    void* __p114 = (void*)(__base + 0x086C3B);
    void* __p115 = (void*)(__base + 0x027D4D);
    __global__ void __k_hb41(float* d) { int i = blockIdx.x; d[i] *= 80f; }
    void* __p116 = (void*)(__base + 0x091AD8);
    void* __p117 = (void*)(__base + 0x021540);
    void* __p118 = (void*)(__base + 0x0CD1DB);
    void* __p119 = (void*)(__base + 0x079B34);
    void* __p120 = (void*)(__base + 0x0D3151);
    __global__ void __k_ikxm(float* d) { int i = blockIdx.x; d[i] *= 81f; }
    void* __p121 = (void*)(__base + 0x06D302);
    void* __p122 = (void*)(__base + 0x053FF6);
    void* __p123 = (void*)(__base + 0x082481);
    void* __p124 = (void*)(__base + 0x0BC684);
    void* __p125 = (void*)(__base + 0x09B71C);
    __global__ void __k_6s0a(float* d) { int i = blockIdx.x; d[i] *= 4f; }
    void* __p126 = (void*)(__base + 0x075C10);
    void* __p127 = (void*)(__base + 0x0C7055);
    void* __p128 = (void*)(__base + 0x0AC28B);
    void* __p129 = (void*)(__base + 0x020627);
    void* __p130 = (void*)(__base + 0x073FAF);
    __global__ void __k_l9l4(float* d) { int i = blockIdx.x; d[i] *= 39f; }
    void* __p131 = (void*)(__base + 0x0CD47A);
    void* __p132 = (void*)(__base + 0x054DB7);
    void* __p133 = (void*)(__base + 0x063761);
    void* __p134 = (void*)(__base + 0x041702);
    void* __p135 = (void*)(__base + 0x0DE71E);
    __global__ void __k_ufor(float* d) { int i = blockIdx.x; d[i] *= 98f; }
    void* __p136 = (void*)(__base + 0x08BEFE);
    void* __p137 = (void*)(__base + 0x023C71);
    void* __p138 = (void*)(__base + 0x0ED66E);
    void* __p139 = (void*)(__base + 0x06368F);
    void* __p140 = (void*)(__base + 0x0DB590);
    __global__ void __k_mx8j(float* d) { int i = blockIdx.x; d[i] *= 67f; }
    void* __p141 = (void*)(__base + 0x0CF427);
    void* __p142 = (void*)(__base + 0x0BE979);
    void* __p143 = (void*)(__base + 0x0C89F0);
    void* __p144 = (void*)(__base + 0x09ABEB);
    void* __p145 = (void*)(__base + 0x01E35B);
    __global__ void __k_cfr6(float* d) { int i = blockIdx.x; d[i] *= 41f; }
    void* __p146 = (void*)(__base + 0x0D69ED);
    void* __p147 = (void*)(__base + 0x037346);
    void* __p148 = (void*)(__base + 0x0D1FFD);
    void* __p149 = (void*)(__base + 0x04C337);
    void* __p150 = (void*)(__base + 0x056DDC);
    __global__ void __k_6htv(float* d) { int i = blockIdx.x; d[i] *= 48f; }
    void* __p151 = (void*)(__base + 0x03C2F4);
    void* __p152 = (void*)(__base + 0x0498B7);
    void* __p153 = (void*)(__base + 0x0ED0EA);
    void* __p154 = (void*)(__base + 0x0814A7);
    void* __p155 = (void*)(__base + 0x05DD7E);
    __global__ void __k_89xh(float* d) { int i = blockIdx.x; d[i] *= 42f; }
    void* __p156 = (void*)(__base + 0x076AD8);
    void* __p157 = (void*)(__base + 0x0EF56F);
    void* __p158 = (void*)(__base + 0x0B3DD0);
    void* __p159 = (void*)(__base + 0x0D7F0D);
    void* __p160 = (void*)(__base + 0x0986DC);
    __global__ void __k_xz2h(float* d) { int i = blockIdx.x; d[i] *= 34f; }
    void* __p161 = (void*)(__base + 0x087C81);
    void* __p162 = (void*)(__base + 0x0CC5A3);
    void* __p163 = (void*)(__base + 0x0F0515);
    void* __p164 = (void*)(__base + 0x02A8D7);
    void* __p165 = (void*)(__base + 0x0F22FC);
    __global__ void __k_3cd8(float* d) { int i = blockIdx.x; d[i] *= 64f; }
    void* __p166 = (void*)(__base + 0x07DECA);
    void* __p167 = (void*)(__base + 0x08C5C2);
    void* __p168 = (void*)(__base + 0x095F9B);
    void* __p169 = (void*)(__base + 0x01F4A3);
    void* __p170 = (void*)(__base + 0x078262);
    __global__ void __k_1uic(float* d) { int i = blockIdx.x; d[i] *= 97f; }
    void* __p171 = (void*)(__base + 0x05EA19);
    void* __p172 = (void*)(__base + 0x06EBBF);
    void* __p173 = (void*)(__base + 0x0D18F3);
    void* __p174 = (void*)(__base + 0x07930A);
    void* __p175 = (void*)(__base + 0x082338);
    __global__ void __k_jdmn(float* d) { int i = blockIdx.x; d[i] *= 52f; }
    void* __p176 = (void*)(__base + 0x09DFBB);
    void* __p177 = (void*)(__base + 0x09B823);
    void* __p178 = (void*)(__base + 0x0F1BA9);
    void* __p179 = (void*)(__base + 0x0A8775);
    void* __p180 = (void*)(__base + 0x04F2AB);
    __global__ void __k_mc5m(float* d) { int i = blockIdx.x; d[i] *= 82f; }
    void* __p181 = (void*)(__base + 0x094D31);
}
