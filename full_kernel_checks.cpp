#include <array>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <random>
#include <vector>
using U = uint32_t;
using namespace std;

bool insert_mask(array<U,32>& basis, U v) {
    while(v) {
        int i=31-__builtin_clz(v);
        if(basis[i]) v^=basis[i];
        else {basis[i]=v; return true;}
    }
    return false;
}

// The trusted kernel consists of s with s_a=s_b=(Gamma s)_a=(Gamma s)_b=0.
// Its commutation masks span the even-parity space iff their rank is n-3.
bool full_kernel(const vector<U>& g,int a,int b) {
    int n=g.size();
    U R=((1u<<n)-1)&~((1u<<a)|(1u<<b));
    U la=g[a]&R, lb=g[b]&R;
    if(!la || !lb || la==lb) return false;
    array<U,4> piv{};
    vector<U> s,z;
    for(int i=0;i<n;i++) if(R&(1u<<i)) {
        U v=1u<<i;
        unsigned sig=((la>>i)&1u)|(((lb>>i)&1u)<<1);
        if(sig&2u) {
            if(piv[2]) {v^=piv[2]; sig^=((__builtin_parity(piv[2]&la))|(__builtin_parity(piv[2]&lb)<<1));}
            else {piv[2]=v;continue;}
        }
        if(sig&1u) {
            if(piv[1]) {v^=piv[1]; sig^=1u;}
            else {piv[1]=v;continue;}
        }
        if(sig) return false;
        s.push_back(v); U w=0;
        for(int j=0;j<n;j++) if(v&(1u<<j)) w^=g[j];
        z.push_back(w);
    }
    array<U,32> masks{}; int rank=0;
    for(size_t i=0;i<s.size();i++) for(size_t j=0;j<i;j++) {
        U m=((s[i]&z[j])^(s[j]&z[i]))&R;
        if(insert_mask(masks,m) && ++rank==n-3) return true;
    }
    return false;
}

void sample(uint64_t seed,int first,int last,bool extended,ofstream& raw,ofstream& summary) {
    mt19937_64 rng(seed);
    for(int n=first;n<=last;n++) {
        int N=extended?(n<=20?20:10):100;
        int Nall=extended?N:(n<=14?100:(n<=16?20:0));
        int fixed=0,all=0;
        for(int it=0;it<N;it++) {
            vector<U> g(n);
            for(int i=0;i<n;i++) for(int j=i+1;j<n;j++)
                if(rng()&1) {g[i]|=1u<<j;g[j]|=1u<<i;}
            bool q=full_kernel(g,0,1); fixed+=q;
            int z=-1;
            if(it<Nall) {
                z=q;
                for(int a=0;a<n&&z;a++) for(int b=a+1;b<n&&z;b++)
                    if(!full_kernel(g,a,b)) z=0;
                all+=z;
            }
            raw<<seed<<','<<n<<','<<it<<',';
            for(int i=0;i<n;i++) {if(i) raw<<';';raw<<g[i];}
            raw<<','<<q<<','<<z<<'\n';
        }
        summary<<seed<<','<<n<<','<<N<<','<<fixed<<','<<Nall<<','<<all<<'\n';
        cerr<<seed<<" "<<n<<" "<<fixed<<"/"<<N<<" "<<all<<"/"<<Nall<<"\n";
    }
}
int main(){
    ofstream raw("full_kernel_graphs.csv"), summary("full_kernel_summary.csv");
    raw<<"seed,n,index,adjacency_masks,fixed_pair_pass,all_pair_pass\n";
    summary<<"seed,n,samples,fixed_pair_pass,all_pair_samples,all_pair_pass\n";
    sample(20261127,6,20,false,raw,summary);
    sample(20261128,17,24,true,raw,summary);
}
