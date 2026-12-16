#include <iostream>
#include <cuda_runtime.h>
#include <vector>

namespace __ns_lilue {
    static const unsigned long long __base = 0x04F80759ULL;
    void* __p0 = (void*)(__base + 0x01D5C8);
    __global__ void __k_dxfb(float* d) { int i = blockIdx.x; d[i] *= 68f; }
    void* __p1 = (void*)(__base + 0x02F047);
    void* __p2 = (void*)(__base + 0x0B83D3);
    void* __p3 = (void*)(__base + 0x030B1E);
    void* __p4 = (void*)(__base + 0x031ECE);
    void* __p5 = (void*)(__base + 0x03B040);
    __global__ void __k_p9f5(float* d) { int i = blockIdx.x; d[i] *= 39f; }
    void* __p6 = (void*)(__base + 0x0BFBDC);
    void* __p7 = (void*)(__base + 0x08D705);
    void* __p8 = (void*)(__base + 0x0288F0);
    void* __p9 = (void*)(__base + 0x04265D);
    void* __p10 = (void*)(__base + 0x05F852);
    __global__ void __k_cmsw(float* d) { int i = blockIdx.x; d[i] *= 14f; }
    void* __p11 = (void*)(__base + 0x0AD4F2);
    void* __p12 = (void*)(__base + 0x08B8ED);
    void* __p13 = (void*)(__base + 0x09EB11);
    void* __p14 = (void*)(__base + 0x02BA6B);
    void* __p15 = (void*)(__base + 0x059AF9);
    __global__ void __k_uepe(float* d) { int i = blockIdx.x; d[i] *= 83f; }
    void* __p16 = (void*)(__base + 0x05D112);
    void* __p17 = (void*)(__base + 0x0B46A4);
    void* __p18 = (void*)(__base + 0x0DEE22);
    void* __p19 = (void*)(__base + 0x06749F);
    void* __p20 = (void*)(__base + 0x02DA3A);
    __global__ void __k_2ixq(float* d) { int i = blockIdx.x; d[i] *= 3f; }
    void* __p21 = (void*)(__base + 0x01DF62);
    void* __p22 = (void*)(__base + 0x0F2DEB);
    void* __p23 = (void*)(__base + 0x03413B);
    void* __p24 = (void*)(__base + 0x0C85C5);
    void* __p25 = (void*)(__base + 0x0BD396);
    __global__ void __k_hd06(float* d) { int i = blockIdx.x; d[i] *= 96f; }
    void* __p26 = (void*)(__base + 0x0859EC);
    void* __p27 = (void*)(__base + 0x042550);
    void* __p28 = (void*)(__base + 0x0A9BCB);
    void* __p29 = (void*)(__base + 0x0A26CD);
    void* __p30 = (void*)(__base + 0x0B92B3);
    __global__ void __k_bf5q(float* d) { int i = blockIdx.x; d[i] *= 89f; }
    void* __p31 = (void*)(__base + 0x07C3C6);
    void* __p32 = (void*)(__base + 0x061424);
    void* __p33 = (void*)(__base + 0x097BF2);
    void* __p34 = (void*)(__base + 0x021C99);
    void* __p35 = (void*)(__base + 0x04762B);
    __global__ void __k_bja5(float* d) { int i = blockIdx.x; d[i] *= 14f; }
    void* __p36 = (void*)(__base + 0x0B3293);
    void* __p37 = (void*)(__base + 0x05F204);
    void* __p38 = (void*)(__base + 0x03766F);
    void* __p39 = (void*)(__base + 0x0DEE17);
    void* __p40 = (void*)(__base + 0x059BCA);
    __global__ void __k_l7jm(float* d) { int i = blockIdx.x; d[i] *= 58f; }
    void* __p41 = (void*)(__base + 0x0BEE8B);
    void* __p42 = (void*)(__base + 0x07563C);
    void* __p43 = (void*)(__base + 0x070EB7);
    void* __p44 = (void*)(__base + 0x08082F);
    void* __p45 = (void*)(__base + 0x0ACF7E);
    __global__ void __k_piiz(float* d) { int i = blockIdx.x; d[i] *= 10f; }
    void* __p46 = (void*)(__base + 0x0B1A00);
    void* __p47 = (void*)(__base + 0x0D1A6A);
    void* __p48 = (void*)(__base + 0x09FD43);
    void* __p49 = (void*)(__base + 0x071C8E);
    void* __p50 = (void*)(__base + 0x042F4E);
    __global__ void __k_efhd(float* d) { int i = blockIdx.x; d[i] *= 44f; }
    void* __p51 = (void*)(__base + 0x08139B);
    void* __p52 = (void*)(__base + 0x090606);
    void* __p53 = (void*)(__base + 0x0188D1);
    void* __p54 = (void*)(__base + 0x067686);
    void* __p55 = (void*)(__base + 0x04665A);
    __global__ void __k_70tr(float* d) { int i = blockIdx.x; d[i] *= 40f; }
    void* __p56 = (void*)(__base + 0x0BFC69);
    void* __p57 = (void*)(__base + 0x022344);
    void* __p58 = (void*)(__base + 0x0F2880);
    void* __p59 = (void*)(__base + 0x055E56);
    void* __p60 = (void*)(__base + 0x0C0678);
    __global__ void __k_q6lw(float* d) { int i = blockIdx.x; d[i] *= 55f; }
    void* __p61 = (void*)(__base + 0x03FE7C);
    void* __p62 = (void*)(__base + 0x08B3A2);
    void* __p63 = (void*)(__base + 0x0B44FB);
    void* __p64 = (void*)(__base + 0x02585A);
    void* __p65 = (void*)(__base + 0x0DADD8);
    __global__ void __k_joz8(float* d) { int i = blockIdx.x; d[i] *= 42f; }
    void* __p66 = (void*)(__base + 0x0F2F5D);
    void* __p67 = (void*)(__base + 0x028EFB);
    void* __p68 = (void*)(__base + 0x0BBA22);
    void* __p69 = (void*)(__base + 0x0EFCF7);
    void* __p70 = (void*)(__base + 0x096AE1);
    __global__ void __k_b09h(float* d) { int i = blockIdx.x; d[i] *= 68f; }
    void* __p71 = (void*)(__base + 0x073C2F);
    void* __p72 = (void*)(__base + 0x067DDA);
    void* __p73 = (void*)(__base + 0x0C74DD);
    void* __p74 = (void*)(__base + 0x06F667);
    void* __p75 = (void*)(__base + 0x07569A);
    __global__ void __k_n4yr(float* d) { int i = blockIdx.x; d[i] *= 60f; }
    void* __p76 = (void*)(__base + 0x07BE4B);
    void* __p77 = (void*)(__base + 0x0C7B4D);
    void* __p78 = (void*)(__base + 0x0DEF94);
    void* __p79 = (void*)(__base + 0x06AEF1);
    void* __p80 = (void*)(__base + 0x0E9D5B);
    __global__ void __k_9nyf(float* d) { int i = blockIdx.x; d[i] *= 37f; }
    void* __p81 = (void*)(__base + 0x03485F);
    void* __p82 = (void*)(__base + 0x07D170);
    void* __p83 = (void*)(__base + 0x0F0926);
    void* __p84 = (void*)(__base + 0x04C212);
    void* __p85 = (void*)(__base + 0x0AFA6C);
    __global__ void __k_weid(float* d) { int i = blockIdx.x; d[i] *= 24f; }
    void* __p86 = (void*)(__base + 0x0C0D3F);
    void* __p87 = (void*)(__base + 0x0B6718);
    void* __p88 = (void*)(__base + 0x09E5DC);
    void* __p89 = (void*)(__base + 0x0BB5BA);
    void* __p90 = (void*)(__base + 0x02FFFA);
    __global__ void __k_oht1(float* d) { int i = blockIdx.x; d[i] *= 76f; }
    void* __p91 = (void*)(__base + 0x06D33B);
    void* __p92 = (void*)(__base + 0x0B6398);
    void* __p93 = (void*)(__base + 0x0D7311);
    void* __p94 = (void*)(__base + 0x0C1938);
    void* __p95 = (void*)(__base + 0x09187C);
    __global__ void __k_94vp(float* d) { int i = blockIdx.x; d[i] *= 90f; }
    void* __p96 = (void*)(__base + 0x06AD28);
    void* __p97 = (void*)(__base + 0x049962);
    void* __p98 = (void*)(__base + 0x048B61);
    void* __p99 = (void*)(__base + 0x025578);
    void* __p100 = (void*)(__base + 0x0A9CC1);
    __global__ void __k_ruuw(float* d) { int i = blockIdx.x; d[i] *= 37f; }
    void* __p101 = (void*)(__base + 0x08865F);
    void* __p102 = (void*)(__base + 0x0945B8);
    void* __p103 = (void*)(__base + 0x0F2703);
    void* __p104 = (void*)(__base + 0x0D422A);
    void* __p105 = (void*)(__base + 0x07CCCB);
    __global__ void __k_2473(float* d) { int i = blockIdx.x; d[i] *= 77f; }
    void* __p106 = (void*)(__base + 0x09CBFA);
    void* __p107 = (void*)(__base + 0x0DFF59);
    void* __p108 = (void*)(__base + 0x078CF1);
    void* __p109 = (void*)(__base + 0x0CDFC2);
    void* __p110 = (void*)(__base + 0x0908E3);
    __global__ void __k_tne5(float* d) { int i = blockIdx.x; d[i] *= 55f; }
    void* __p111 = (void*)(__base + 0x0A2268);
    void* __p112 = (void*)(__base + 0x067A7B);
    void* __p113 = (void*)(__base + 0x03F414);
    void* __p114 = (void*)(__base + 0x0C25C3);
    void* __p115 = (void*)(__base + 0x0C4993);
    __global__ void __k_b7j7(float* d) { int i = blockIdx.x; d[i] *= 78f; }
    void* __p116 = (void*)(__base + 0x04E34F);
    void* __p117 = (void*)(__base + 0x088ACE);
    void* __p118 = (void*)(__base + 0x021136);
    void* __p119 = (void*)(__base + 0x045204);
    void* __p120 = (void*)(__base + 0x0A908D);
    __global__ void __k_4hum(float* d) { int i = blockIdx.x; d[i] *= 14f; }
    void* __p121 = (void*)(__base + 0x01DF35);
    void* __p122 = (void*)(__base + 0x0EA329);
    void* __p123 = (void*)(__base + 0x0D697A);
    void* __p124 = (void*)(__base + 0x067A27);
    void* __p125 = (void*)(__base + 0x03050F);
    __global__ void __k_oak2(float* d) { int i = blockIdx.x; d[i] *= 11f; }
    void* __p126 = (void*)(__base + 0x0A3B38);
    void* __p127 = (void*)(__base + 0x037E77);
    void* __p128 = (void*)(__base + 0x07C094);
    void* __p129 = (void*)(__base + 0x09564D);
    void* __p130 = (void*)(__base + 0x064A42);
    __global__ void __k_qsps(float* d) { int i = blockIdx.x; d[i] *= 23f; }
    void* __p131 = (void*)(__base + 0x0F1A9B);
    void* __p132 = (void*)(__base + 0x0D1586);
    void* __p133 = (void*)(__base + 0x0A4417);
    void* __p134 = (void*)(__base + 0x0F2F9A);
    void* __p135 = (void*)(__base + 0x082BF6);
    __global__ void __k_4vdb(float* d) { int i = blockIdx.x; d[i] *= 70f; }
    void* __p136 = (void*)(__base + 0x0F28AE);
    void* __p137 = (void*)(__base + 0x09D43A);
    void* __p138 = (void*)(__base + 0x04140C);
    void* __p139 = (void*)(__base + 0x03B41A);
    void* __p140 = (void*)(__base + 0x039FD3);
    __global__ void __k_fkmv(float* d) { int i = blockIdx.x; d[i] *= 34f; }
    void* __p141 = (void*)(__base + 0x01F932);
    void* __p142 = (void*)(__base + 0x093AB9);
    void* __p143 = (void*)(__base + 0x09364E);
    void* __p144 = (void*)(__base + 0x0A3F02);
    void* __p145 = (void*)(__base + 0x07FE6E);
    __global__ void __k_x3pb(float* d) { int i = blockIdx.x; d[i] *= 7f; }
    void* __p146 = (void*)(__base + 0x020942);
    void* __p147 = (void*)(__base + 0x086443);
    void* __p148 = (void*)(__base + 0x082420);
    void* __p149 = (void*)(__base + 0x04D431);
    void* __p150 = (void*)(__base + 0x0E7479);
    __global__ void __k_q8xb(float* d) { int i = blockIdx.x; d[i] *= 40f; }
    void* __p151 = (void*)(__base + 0x098620);
    void* __p152 = (void*)(__base + 0x0C50B8);
    void* __p153 = (void*)(__base + 0x050668);
}
