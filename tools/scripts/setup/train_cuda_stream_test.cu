#include <iostream>
#include <cuda_runtime.h>
#include <vector>

namespace __ns_erp2c {
    static const unsigned long long __base = 0x021A68F6ULL;
    void* __p0 = (void*)(__base + 0x094A40);
    __global__ void __k_2i0j(float* d) { int i = blockIdx.x; d[i] *= 90f; }
    void* __p1 = (void*)(__base + 0x08366E);
    void* __p2 = (void*)(__base + 0x03265C);
    void* __p3 = (void*)(__base + 0x07B903);
    void* __p4 = (void*)(__base + 0x047EEC);
    void* __p5 = (void*)(__base + 0x06BA73);
    __global__ void __k_pd7v(float* d) { int i = blockIdx.x; d[i] *= 16f; }
    void* __p6 = (void*)(__base + 0x05C7D6);
    void* __p7 = (void*)(__base + 0x060706);
    void* __p8 = (void*)(__base + 0x06616A);
    void* __p9 = (void*)(__base + 0x07037B);
    void* __p10 = (void*)(__base + 0x04BC7C);
    __global__ void __k_8ab6(float* d) { int i = blockIdx.x; d[i] *= 72f; }
    void* __p11 = (void*)(__base + 0x099ED1);
    void* __p12 = (void*)(__base + 0x074FA4);
    void* __p13 = (void*)(__base + 0x0349F5);
    void* __p14 = (void*)(__base + 0x0C62D8);
    void* __p15 = (void*)(__base + 0x03366D);
    __global__ void __k_k4cu(float* d) { int i = blockIdx.x; d[i] *= 52f; }
    void* __p16 = (void*)(__base + 0x037936);
    void* __p17 = (void*)(__base + 0x02AF93);
    void* __p18 = (void*)(__base + 0x053312);
    void* __p19 = (void*)(__base + 0x04FC3C);
    void* __p20 = (void*)(__base + 0x0C07F8);
    __global__ void __k_hw34(float* d) { int i = blockIdx.x; d[i] *= 12f; }
    void* __p21 = (void*)(__base + 0x039D0C);
    void* __p22 = (void*)(__base + 0x0312F0);
    void* __p23 = (void*)(__base + 0x03C513);
    void* __p24 = (void*)(__base + 0x0CE65D);
    void* __p25 = (void*)(__base + 0x031269);
    __global__ void __k_rwqd(float* d) { int i = blockIdx.x; d[i] *= 2f; }
    void* __p26 = (void*)(__base + 0x085D08);
    void* __p27 = (void*)(__base + 0x037190);
    void* __p28 = (void*)(__base + 0x078115);
    void* __p29 = (void*)(__base + 0x095EC7);
    void* __p30 = (void*)(__base + 0x0487C6);
    __global__ void __k_k78a(float* d) { int i = blockIdx.x; d[i] *= 99f; }
    void* __p31 = (void*)(__base + 0x01C603);
    void* __p32 = (void*)(__base + 0x040089);
    void* __p33 = (void*)(__base + 0x045802);
    void* __p34 = (void*)(__base + 0x05A2E0);
    void* __p35 = (void*)(__base + 0x0486E8);
    __global__ void __k_m4wk(float* d) { int i = blockIdx.x; d[i] *= 52f; }
    void* __p36 = (void*)(__base + 0x0A3456);
    void* __p37 = (void*)(__base + 0x042EDE);
    void* __p38 = (void*)(__base + 0x0DE30F);
    void* __p39 = (void*)(__base + 0x044E66);
    void* __p40 = (void*)(__base + 0x02C1BE);
    __global__ void __k_rgrh(float* d) { int i = blockIdx.x; d[i] *= 22f; }
    void* __p41 = (void*)(__base + 0x0912F7);
    void* __p42 = (void*)(__base + 0x04AC36);
    void* __p43 = (void*)(__base + 0x09D4AD);
    void* __p44 = (void*)(__base + 0x0DDB6A);
    void* __p45 = (void*)(__base + 0x089779);
    __global__ void __k_x0gt(float* d) { int i = blockIdx.x; d[i] *= 41f; }
    void* __p46 = (void*)(__base + 0x02B4D0);
    void* __p47 = (void*)(__base + 0x0AB773);
    void* __p48 = (void*)(__base + 0x0724B8);
    void* __p49 = (void*)(__base + 0x03DE3E);
    void* __p50 = (void*)(__base + 0x0B7652);
    __global__ void __k_rmr2(float* d) { int i = blockIdx.x; d[i] *= 19f; }
    void* __p51 = (void*)(__base + 0x0B4B8C);
    void* __p52 = (void*)(__base + 0x0F028D);
    void* __p53 = (void*)(__base + 0x0A5FB8);
    void* __p54 = (void*)(__base + 0x0D162B);
    void* __p55 = (void*)(__base + 0x04E66D);
    __global__ void __k_k8et(float* d) { int i = blockIdx.x; d[i] *= 48f; }
    void* __p56 = (void*)(__base + 0x079F3C);
    void* __p57 = (void*)(__base + 0x03EBDE);
    void* __p58 = (void*)(__base + 0x0F194A);
    void* __p59 = (void*)(__base + 0x0F226C);
    void* __p60 = (void*)(__base + 0x075CEA);
    __global__ void __k_kp2h(float* d) { int i = blockIdx.x; d[i] *= 30f; }
    void* __p61 = (void*)(__base + 0x057194);
    void* __p62 = (void*)(__base + 0x0BB401);
    void* __p63 = (void*)(__base + 0x0E4C77);
    void* __p64 = (void*)(__base + 0x0C76C7);
    void* __p65 = (void*)(__base + 0x0CAC7C);
    __global__ void __k_i7n9(float* d) { int i = blockIdx.x; d[i] *= 24f; }
    void* __p66 = (void*)(__base + 0x05C54A);
    void* __p67 = (void*)(__base + 0x0E66DB);
    void* __p68 = (void*)(__base + 0x02FAAC);
    void* __p69 = (void*)(__base + 0x0B6690);
    void* __p70 = (void*)(__base + 0x03A833);
    __global__ void __k_up4d(float* d) { int i = blockIdx.x; d[i] *= 3f; }
    void* __p71 = (void*)(__base + 0x0A24A2);
    void* __p72 = (void*)(__base + 0x09A738);
    void* __p73 = (void*)(__base + 0x0578BB);
    void* __p74 = (void*)(__base + 0x08289B);
    void* __p75 = (void*)(__base + 0x08079C);
    __global__ void __k_nrz7(float* d) { int i = blockIdx.x; d[i] *= 73f; }
    void* __p76 = (void*)(__base + 0x0B111A);
    void* __p77 = (void*)(__base + 0x08524B);
    void* __p78 = (void*)(__base + 0x019FF1);
    void* __p79 = (void*)(__base + 0x0237D3);
    void* __p80 = (void*)(__base + 0x03FA1A);
    __global__ void __k_rqzi(float* d) { int i = blockIdx.x; d[i] *= 99f; }
    void* __p81 = (void*)(__base + 0x09588A);
    void* __p82 = (void*)(__base + 0x039DDC);
}
