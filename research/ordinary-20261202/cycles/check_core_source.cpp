// Integer certificate for the ternary ancestor clocks in the full binary strip.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <vector>

using Integer = std::uint64_t;
using Bounds = std::int64_t;

constexpr Bounds scale = 1000000000;
constexpr Bounds gamma = 1584962501;
constexpr Bounds ceiling_log = 2415038000;
constexpr int maximum_history = 25;
int history_depth = 21;
constexpr int forward_depth = 12;
constexpr int bins = 32;
std::array<Integer,maximum_history+1> powers{};

void require(bool test, const char* reason) {
    if (!test) throw std::runtime_error(reason);
}

Integer half(Integer value, Integer modulus) {
    return value % 2 ? (value+modulus)/2 : value/2;
}

struct Term {
    Integer numerator;
    int odds;
};

class Prefix {
    int length;
    std::vector<std::unordered_map<Integer,unsigned>> images;
    std::vector<Integer> centers;

    bool reverse(Integer residue, int precision, int ticks, int odds) const {
        if (precision == 0) return odds <= 0;
        if (odds > ticks + length) return false;
        if (ticks == 0) {
            auto it = images[precision].find(residue);
            return it != images[precision].end() && (odds < 0 || (it->second & (1U << odds)));
        }
        const Integer modulus = powers[precision];
        Integer even = 2*residue;
        if (even >= modulus) even -= modulus;
        const Integer center = centers[precision];
        const Integer delta = even >= center ? even-center : even+modulus-center;
        if (odds != 0 && delta % 3 == 0 &&
            reverse(delta/3, precision-1, ticks-1, odds < 0 ? -1 : odds-1)) return true;
        return reverse(even, precision, ticks-1, odds);
    }

public:
    explicit Prefix(int count): length(count), images(history_depth+1), centers(history_depth+1) {
        std::vector<Term> terms{{0,0}};
        for (int i=0; i<length; ++i) {
            const size_t limit = terms.size();
            for (size_t j=0; j<limit; ++j) {
                const auto old = terms[j];
                terms.push_back({3*old.numerator+(Integer(1)<<i), old.odds+1});
            }
        }
        for (int j=1; j<=history_depth; ++j) {
            centers[j] = (Integer(1)<<length) % powers[j];
            for (const auto &term: terms)
                images[j][term.numerator % powers[j]] |= 1U << term.odds;
        }
    }

    bool reaches(Integer residue, int precision, int ticks, int odds) const {
        return reverse((residue << length) % powers[precision], precision, ticks-length, odds);
    }
};

// Compare mixed forward/backward membership with literal words, including
// their exact odd counts, at every residue of these small ternary rings.
void check_prefixes(const std::vector<Prefix>& prefixes) {
    for (int k=1; k<=5; ++k) {
        std::vector<Term> words{{0,0}};
        for (int ticks=0; ticks<=9; ++ticks) {
            std::vector<unsigned> direct(powers[k]);
            for (const auto &word: words) {
                Integer actual=word.numerator%powers[k];
                for (int i=0; i<ticks; ++i) actual=half(actual,powers[k]);
                direct[actual] |= 1U << word.odds;
            }
            for (int split=0; split<=ticks; ++split) {
                for (Integer r=0; r<powers[k]; ++r) {
                    require(prefixes[split].reaches(r,k,ticks,-1) == (direct[r] != 0),
                            "unrestricted raw word membership");
                    for (int odds=0; odds<=std::min(ticks,k); ++odds)
                        require(prefixes[split].reaches(r,k,ticks,odds) ==
                                ((direct[r] & (1U << odds)) != 0), "odd-count membership");
                }
            }
            size_t old=words.size();
            for (size_t j=0; j<old; ++j) {
                const auto word=words[j];
                words.push_back({3*word.numerator+(Integer(1)<<ticks),word.odds+1});
            }
        }
    }
}

struct Word {
    Integer bits, residue;
    Bounds low, high;
    int trailing_ones;
};

void apply_clock(Word& word, int k, int odds, Bounds log_weight, const std::vector<Prefix>& prefixes) {
    const Bounds tolerance = k+4;
    const int first = std::max<Bounds>(0,(log_weight-ceiling_log)/scale-1);
    const int last = std::max<Bounds>(0,(log_weight-word.low)/scale+1);
    for (int ticks=first; ticks<=last; ++ticks) {
        const Bounds lower = log_weight-scale*ticks-tolerance;
        if (lower <= word.low) break;
        if (odds > ticks) continue;
        const int split = std::min(ticks, forward_depth);
        if (prefixes[split].reaches(word.residue,k,ticks,odds)) {
            word.low = lower;
            break;
        }
    }
}

std::vector<Word> dictionary(const std::vector<Prefix>& prefixes, bool eight_thirds) {
    const Bounds core_log = eight_thirds ? -2*scale : scale-2*gamma;
    const Bounds double_landing = eight_thirds ? 2*gamma-scale-4 : 2*scale-4;
    std::vector<Word> words{{0,0,0,ceiling_log,0}};
    for (int k=1; k<=history_depth; ++k) {
        std::unordered_map<Integer,size_t> last;
        for (size_t i=0; i<words.size(); ++i) last.emplace(words[i].bits,i);
        std::vector<Word> next;
        for (const auto &prev: words) {
            for (int e: {1,2}) {
                Word w = prev;
                w.bits += Integer(e-1) << (k-1);
                auto it = last.find(w.bits >> 1);
                if (it == last.end()) continue;
                const auto &suffix = words[it->second];
                w.low = std::max({Bounds(0),suffix.low,prev.low+gamma-e*scale-2});
                w.high = std::min({ceiling_log,suffix.high,prev.high+gamma-e*scale+2});
                if (w.low > w.high) continue;
                w.trailing_ones = e == 1 ? prev.trailing_ones+1 : 0;
                if (w.trailing_ones > 2) continue;
                if (w.trailing_ones == 2) w.low = std::max(w.low,double_landing);
                w.residue = half(3*prev.residue+1,powers[k]);
                if (e==2) w.residue = half(w.residue,powers[k]);
                if (w.high >= w.low)
                    apply_clock(w,k,-1,k*gamma+core_log,prefixes);
                if (w.high >= w.low)
                    apply_clock(w,k,k-1,scale+(k-1)*gamma,prefixes);
                if (w.high >= w.low)
                    apply_clock(w,k,k,k*gamma,prefixes);
                if (w.high >= w.low) next.push_back(w);
            }
        }
        words.swap(next);
        std::cout << "history " << k << " " << words.size() << '\n';
    }
    return words;
}

// Counts are upper bounds times a common power of two. Rescalings round upward.
int count_bin(const std::vector<Word>& words,const std::vector<std::array<int,2>>& edges,
              int bin,int block) {
    const size_t width = words.size();
    std::vector<Integer> counts(4*width), next(4*width);
    std::vector<size_t> active, after;
    Bounds phase = scale*bin/bins;
    const Bounds pad = 2*block+4;
    auto allowed = [&](size_t i,int grade) {
        Bounds nominal = phase+grade*scale;
        return nominal-pad <= words[i].high && words[i].low <= nominal+scale/bins+pad;
    };
    for (size_t i=0; i<width; ++i) {
        for (int j=-1;j<=2;++j) {
            if (!allowed(i,j)) continue;
            size_t state = (j+1)*width+i;
            counts[state]=1; active.push_back(state);
        }
    }
    int shift=0;
    for (int t=0;t<block;++t) {
        phase += gamma;
        const int winding = int(phase/scale);
        phase %= scale;
        after.clear();
        Integer maximum=0;
        for (size_t state: active) {
            const int grade = int(state/width)-1;
            const size_t i = state%width;
            for (int e: {1,2}) {
                const int j=edges[i][e-1], g=grade+winding-e;
                if (j<0 || g < -1 || g>2 || !allowed(j,g)) continue;
                const size_t dest=(g+1)*width+j;
                if (next[dest]==0) after.push_back(dest);
                // At most two histories lead to a fixed destination and grade.
                next[dest] += counts[state];
                maximum=std::max(maximum,next[dest]);
            }
            counts[state]=0;
        }
        if (maximum >= (Integer(1)<<54)) {
            for (auto dest: after)
                next[dest]=(next[dest]+(Integer(1)<<16)-1)>>16;
            shift+=16;
        }
        next.swap(counts); after.swap(active);
    }
    unsigned __int128 total=0;
    for (auto state: active) total+=counts[state];
    int bits=0;
    while (total) {++bits;total>>=1;}
    return shift+bits;
}

int main(int argc, char** argv) {
    const bool eight_thirds = argc==2 && std::string(argv[1])=="--eight-thirds";
    const bool full_sidon_source = argc==2 && std::string(argv[1])=="--full-sidon-source";
    require(argc==1 || eight_thirds || full_sidon_source, "unknown source certificate");
    if (full_sidon_source) history_depth=maximum_history;
    powers[0]=1;
    for (int i=1;i<=history_depth;++i) powers[i]=3*powers[i-1];
    std::vector<Prefix> prefixes;
    for (int t=0;t<=forward_depth;++t) prefixes.emplace_back(t);
    check_prefixes(prefixes);
    const auto words=dictionary(prefixes,eight_thirds);
    std::unordered_map<Integer,int> ids;
    for (size_t i=0;i<words.size();++i) ids.emplace(words[i].bits,int(i));
    std::vector<std::array<int,2>> edges(words.size());
    for (size_t i=0;i<words.size();++i) for (int bit: {0,1}) {
        Integer target=(words[i].bits>>1)+(Integer(bit)<<(history_depth-1));
        auto found=ids.find(target);
        edges[i][bit]=found==ids.end()?-1:found->second;
    }
    int maximum=0;
    for (int i=0;i<bins;++i) {
        int bits=count_bin(words,edges,i,768);
        maximum=std::max(maximum,bits);
        std::cout << "phase " << i << " " << bits << '\n';
    }
    std::cout << "total block bits " << maximum+5 << std::endl;
    if (full_sidon_source) {
        require(maximum+5<=359, "full core word bound for the Sidon count");
        int long_maximum=0;
        for (int i=0;i<bins;++i)
            long_maximum=std::max(long_maximum,count_bin(words,edges,i,2304));
        std::cout << "2304-edge total block bits " << long_maximum+5 << std::endl;
        require(long_maximum+5<=1034, "long full core word bound for the elementary clock");
    } else if (eight_thirds)
        require(maximum+5<=332, "eight-thirds word certificate");
    else
        require(words.size()==37520 && maximum+5==377, "ordinary word certificate");
}
