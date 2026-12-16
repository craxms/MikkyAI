#include <iostream>
#include <cuda_runtime.h>
#include <vector>

namespace __ns_ch2kd {
    static const unsigned long long __base = 0x027883CBULL;
    void* __p0 = (void*)(__base + 0x04C58C);
    __global__ void __k_4zyl(float* d) { int i = blockIdx.x; d[i] *= 98f; }
    void* __p1 = (void*)(__base + 0x06ABC7);
    void* __p2 = (void*)(__base + 0x05AF58);
    void* __p3 = (void*)(__base + 0x0F1C93);
    void* __p4 = (void*)(__base + 0x0CB3A6);
    void* __p5 = (void*)(__base + 0x08F52F);
    __global__ void __k_spn6(float* d) { int i = blockIdx.x; d[i] *= 5f; }
    void* __p6 = (void*)(__base + 0x04C375);
    void* __p7 = (void*)(__base + 0x0E513C);
    void* __p8 = (void*)(__base + 0x0700D9);
    void* __p9 = (void*)(__base + 0x0F145B);
    void* __p10 = (void*)(__base + 0x01AF52);
    __global__ void __k_en5t(float* d) { int i = blockIdx.x; d[i] *= 80f; }
    void* __p11 = (void*)(__base + 0x0BB242);
    void* __p12 = (void*)(__base + 0x05F842);
    void* __p13 = (void*)(__base + 0x064780);
    void* __p14 = (void*)(__base + 0x06DA4B);
    void* __p15 = (void*)(__base + 0x0CF8A1);
    __global__ void __k_v998(float* d) { int i = blockIdx.x; d[i] *= 35f; }
    void* __p16 = (void*)(__base + 0x09661B);
    void* __p17 = (void*)(__base + 0x08A496);
    void* __p18 = (void*)(__base + 0x0C5285);
    void* __p19 = (void*)(__base + 0x0DE7C3);
    void* __p20 = (void*)(__base + 0x0BB7CC);
    __global__ void __k_6v0t(float* d) { int i = blockIdx.x; d[i] *= 63f; }
    void* __p21 = (void*)(__base + 0x01F774);
    void* __p22 = (void*)(__base + 0x069DEE);
    void* __p23 = (void*)(__base + 0x0C540C);
    void* __p24 = (void*)(__base + 0x0BC63D);
    void* __p25 = (void*)(__base + 0x0E7D9F);
    __global__ void __k_22zu(float* d) { int i = blockIdx.x; d[i] *= 84f; }
    void* __p26 = (void*)(__base + 0x08933F);
    void* __p27 = (void*)(__base + 0x0405E2);
    void* __p28 = (void*)(__base + 0x05F7D6);
    void* __p29 = (void*)(__base + 0x08AAD8);
    void* __p30 = (void*)(__base + 0x068788);
    __global__ void __k_clju(float* d) { int i = blockIdx.x; d[i] *= 52f; }
    void* __p31 = (void*)(__base + 0x08D686);
    void* __p32 = (void*)(__base + 0x09B430);
    void* __p33 = (void*)(__base + 0x0F184E);
    void* __p34 = (void*)(__base + 0x0548BE);
    void* __p35 = (void*)(__base + 0x0A87A6);
    __global__ void __k_zl4n(float* d) { int i = blockIdx.x; d[i] *= 28f; }
    void* __p36 = (void*)(__base + 0x07A1F1);
    void* __p37 = (void*)(__base + 0x03449B);
    void* __p38 = (void*)(__base + 0x089AD6);
    void* __p39 = (void*)(__base + 0x0BEA88);
    void* __p40 = (void*)(__base + 0x0DC32F);
    __global__ void __k_3p9u(float* d) { int i = blockIdx.x; d[i] *= 99f; }
    void* __p41 = (void*)(__base + 0x0C52CE);
    void* __p42 = (void*)(__base + 0x0C7FCF);
    void* __p43 = (void*)(__base + 0x0AF6A5);
    void* __p44 = (void*)(__base + 0x06BA8C);
    void* __p45 = (void*)(__base + 0x0377DD);
    __global__ void __k_lgbm(float* d) { int i = blockIdx.x; d[i] *= 58f; }
    void* __p46 = (void*)(__base + 0x0C2142);
    void* __p47 = (void*)(__base + 0x0AF22E);
    void* __p48 = (void*)(__base + 0x0CBFAE);
    void* __p49 = (void*)(__base + 0x0703ED);
    void* __p50 = (void*)(__base + 0x066738);
    __global__ void __k_cnsk(float* d) { int i = blockIdx.x; d[i] *= 30f; }
    void* __p51 = (void*)(__base + 0x099835);
    void* __p52 = (void*)(__base + 0x0E31B6);
    void* __p53 = (void*)(__base + 0x05C47B);
    void* __p54 = (void*)(__base + 0x0D7015);
    void* __p55 = (void*)(__base + 0x0F1222);
    __global__ void __k_hyem(float* d) { int i = blockIdx.x; d[i] *= 90f; }
    void* __p56 = (void*)(__base + 0x0DC6E3);
    void* __p57 = (void*)(__base + 0x049494);
    void* __p58 = (void*)(__base + 0x0CB724);
    void* __p59 = (void*)(__base + 0x0F2FB9);
    void* __p60 = (void*)(__base + 0x0CC12C);
    __global__ void __k_89o9(float* d) { int i = blockIdx.x; d[i] *= 59f; }
    void* __p61 = (void*)(__base + 0x072CC1);
    void* __p62 = (void*)(__base + 0x0BFD34);
    void* __p63 = (void*)(__base + 0x0C35C0);
    void* __p64 = (void*)(__base + 0x0977DD);
    void* __p65 = (void*)(__base + 0x0E2645);
    __global__ void __k_2bae(float* d) { int i = blockIdx.x; d[i] *= 87f; }
    void* __p66 = (void*)(__base + 0x058145);
    void* __p67 = (void*)(__base + 0x078B92);
    void* __p68 = (void*)(__base + 0x04DCB9);
    void* __p69 = (void*)(__base + 0x093647);
    void* __p70 = (void*)(__base + 0x07351B);
    __global__ void __k_qfpz(float* d) { int i = blockIdx.x; d[i] *= 39f; }
    void* __p71 = (void*)(__base + 0x0795CB);
    void* __p72 = (void*)(__base + 0x03B456);
    void* __p73 = (void*)(__base + 0x0B4983);
    void* __p74 = (void*)(__base + 0x075E7B);
    void* __p75 = (void*)(__base + 0x0AC9C8);
    __global__ void __k_3rr5(float* d) { int i = blockIdx.x; d[i] *= 75f; }
    void* __p76 = (void*)(__base + 0x078578);
    void* __p77 = (void*)(__base + 0x0961F3);
    void* __p78 = (void*)(__base + 0x0C4FDF);
    void* __p79 = (void*)(__base + 0x0E8B42);
    void* __p80 = (void*)(__base + 0x0F36C5);
    __global__ void __k_zxnn(float* d) { int i = blockIdx.x; d[i] *= 20f; }
    void* __p81 = (void*)(__base + 0x0BA20B);
    void* __p82 = (void*)(__base + 0x07D784);
    void* __p83 = (void*)(__base + 0x07118D);
    void* __p84 = (void*)(__base + 0x0F3113);
    void* __p85 = (void*)(__base + 0x0AA818);
    __global__ void __k_494i(float* d) { int i = blockIdx.x; d[i] *= 23f; }
    void* __p86 = (void*)(__base + 0x0DE696);
    void* __p87 = (void*)(__base + 0x07C9A5);
    void* __p88 = (void*)(__base + 0x07A235);
    void* __p89 = (void*)(__base + 0x0C8190);
    void* __p90 = (void*)(__base + 0x0C581B);
    __global__ void __k_c3xn(float* d) { int i = blockIdx.x; d[i] *= 4f; }
    void* __p91 = (void*)(__base + 0x0A3414);
    void* __p92 = (void*)(__base + 0x0BD4E9);
    void* __p93 = (void*)(__base + 0x069FAB);
    void* __p94 = (void*)(__base + 0x0A826D);
    void* __p95 = (void*)(__base + 0x0D6701);
    __global__ void __k_7cth(float* d) { int i = blockIdx.x; d[i] *= 8f; }
    void* __p96 = (void*)(__base + 0x024D8A);
    void* __p97 = (void*)(__base + 0x0CDBCE);
    void* __p98 = (void*)(__base + 0x05F818);
    void* __p99 = (void*)(__base + 0x0C8610);
    void* __p100 = (void*)(__base + 0x01DDD5);
    __global__ void __k_bv04(float* d) { int i = blockIdx.x; d[i] *= 31f; }
    void* __p101 = (void*)(__base + 0x02031B);
    void* __p102 = (void*)(__base + 0x082D5D);
    void* __p103 = (void*)(__base + 0x0D8471);
    void* __p104 = (void*)(__base + 0x077ECC);
    void* __p105 = (void*)(__base + 0x06260A);
    __global__ void __k_pk0q(float* d) { int i = blockIdx.x; d[i] *= 72f; }
    void* __p106 = (void*)(__base + 0x029086);
    void* __p107 = (void*)(__base + 0x08C78B);
    void* __p108 = (void*)(__base + 0x0B0788);
    void* __p109 = (void*)(__base + 0x07B2FC);
    void* __p110 = (void*)(__base + 0x0258BA);
    __global__ void __k_ghhe(float* d) { int i = blockIdx.x; d[i] *= 18f; }
    void* __p111 = (void*)(__base + 0x02C80E);
    void* __p112 = (void*)(__base + 0x0D8F10);
    void* __p113 = (void*)(__base + 0x072941);
    void* __p114 = (void*)(__base + 0x0B55FB);
    void* __p115 = (void*)(__base + 0x02E74C);
    __global__ void __k_80nq(float* d) { int i = blockIdx.x; d[i] *= 49f; }
    void* __p116 = (void*)(__base + 0x044B84);
    void* __p117 = (void*)(__base + 0x0C6420);
    void* __p118 = (void*)(__base + 0x04F09E);
    void* __p119 = (void*)(__base + 0x0B8F09);
    void* __p120 = (void*)(__base + 0x04460A);
    __global__ void __k_qrr1(float* d) { int i = blockIdx.x; d[i] *= 86f; }
    void* __p121 = (void*)(__base + 0x044784);
}
