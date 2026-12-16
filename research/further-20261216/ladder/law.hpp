#pragma once
#define ESTIMATORS_ONLY
// Conditional probabilities for successive one positions.
// Build g++ -O3 -std=c++17 -fopenmp split.cpp -lgmpxx -lgmp -o split
#include "estimate.cpp"
#include <array>
#include <gmpxx.h>
#include <random>
#include <omp.h>
#include <chrono>

namespace {
constexpr int G=48;
struct Dist {
    double mass[3]={};
    double cdf[G]={};
    int first{};
};
using Law=vector<vector<Dist>>;
Law gaps(int depth,int horizon,double terminal) {
    int limit=int(ceil(depth/theta))+int(15*sqrt(depth))+100;
    int cut=limit+G;
    auto H=htable(horizon,cut,depth,terminal);
    Law res(depth);
    for(int i=0;i<depth;i++) {
        res[i].resize(limit+1);
        for(int t=0;t<=limit;t++) {
            auto &D=res[i][t];
            if(!H[t][i])continue;
            double s=1;
            D.first=G;
            for(int g=1;g<=G;g++){
                double p=s*theta*H[t+g][i+1]/H[t][i];
                if(p>0)D.first=std::min(D.first,g);
                int r=(g%2)+1;
                D.mass[r]+=3*p;
                D.cdf[g-1]=D.mass[r];
                s*=1-theta;
            }
        }
    }
    return res;
}
}
