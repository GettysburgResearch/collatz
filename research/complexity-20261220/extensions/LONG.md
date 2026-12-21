# A polynomial least-period gap at a prescribed reduced denominator

**PROPOSED, conditional on the polynomial closed switch template of [Close §§1–2](../programs/CLOSE.md), including its switch and pair hypotheses.** We use [Cyclic §3](../programs/CYCLIC.md) for a finite-field estimate proved there. One more input for the reduced-denominator conclusion is Iwaniec's theorem on gaps between numbers coprime to a given modulus.

For even $K$ put $d_K=2^K-3^{K/2}$. Use $T_d(x)=x/2$ at even inputs and $(3x+d)/2$ at odd inputs. For some absolute $\delta>0$ the following promise is $\mathrm L$-hard under nonuniform $\mathrm{TC}^0$ many-one reductions.

* The input gives positive binary integers $N,d_K$, with $\gcd(N,d_K)=1$. The clock $K$ may also be given explicitly.
* $N$ is periodic from the start under $T_{d_K}$. Distinguish least period $K$ from least period at least $K^{1+\delta}$.

In the reduction the second period is an exact multiple $mK$, with both $m$ and $K$ independent of the input bits at a given length. Equivalently the starting point $N/d_K$ for the rational shortcut has **exactly** the prescribed reduced denominator. The result concerns a varying additive constant, and gives no long positive orbit for $d=1$.

[Close](../programs/CLOSE.md) gives a factor two without requiring primitivity. [Cyclic](../programs/CYCLIC.md) gives primitive denominators for all fixed-width permutations at sufficiently large prime repetition lengths. Here the repetition length is polynomial even as the width grows. The [short rational period gap](PERIOD.md) is independent of this argument and does not guarantee periodicity of no instances.

## 1. Amplifying the permutation

Use the reversible walk of [Reduction §1](../programs/REDUCTION.md). On two designated states with the initial vertex and counter, the program acts as identity on acceptance and swaps the two on rejection. Starting with either value of the output flag works since the rest of the computation does not read that flag.

Take $m$ marked slots numbered $0,\ldots,m-1$, plus a pool of work slots and two spare neighboring slots. For each successive edge $(i,i+1)$ of this path, run a copy of the reversible program, relabeling its two designated states as the endpoints and its remaining states in the work pool. Fix all other slots in that copy. Relabeling uses just a different expansion into adjacent switches. Each completed copy preserves the pair and the pool separately, so the pool can be reused. Their product acts on the marked slots as

* identity on acceptance,
* one $m$-cycle on rejection, since transposing along the successive edges splices in one new point each time.

Begin the list with a full reversal of the marked slots and its inverse by adjacent swaps, choosing the reversal that swaps every pair of occupants once. Include one spare switch on the two spare slots. Apply [Close §§1–2](../programs/CLOSE.md) to this list. The resulting template has even duration $h$, polynomial in the source length and $m$. Its repeated lists may be set individually. In every list perform the reversal and its inverse, and run the actual program in only the last list of the last template. Set inactive program switches off. In each template we will use only one designated occurrence of the spare switch. Its setting has no effect on marked occupants.

## 2. Closing and reading

Take $\ell$ copies of the template, $K=h\ell$, $r=2^h3^{-h/2}$. As in [Close §3](../programs/CLOSE.md) the input relation per template is $Z=\alpha(\omega)+r Z'$, with $\alpha$ affine in switch settings over $\mathbb Z[1/3]$. Flipping the chosen spare bit changes it by a nonzero signed product of powers of two and three. Close this list periodically by the rational fixed point. At slot zero this gives
$$
           N=d_K Z=-3^{K/2}\sum_{j=0}^{\ell-1} r^j\alpha(\omega_j).
$$
All slot values return to themselves after some number of whole traversals. At the boundaries the odd count on a path from slot $i$ to slot $j$ in time $K$ is $K/2+p_j-p_i$, with the template's positions $p_i$, by [Streams §1](../programs/STREAMS.md) and [Close §1](../programs/CLOSE.md). Thus a returning lap has odd frequency one half. Its affine constant is positive and the return denominator is coprime to six. All slot values are therefore positive rationals with denominators coprime to six. The expression above puts $N$ in $\mathbb Z[1/3]$, hence $N$ is a positive integer. All marked values are distinct because equality would persist until their forced active exchange in the first reversal, where their residues must differ.

Suppose now $\gcd(N,d_K)=1$. Let $p$ be the least physical period of slot zero. Its odd frequency is one half too, by repeating the minimal lap up to the known return. So $p$ is even and $d_K\mid d_p$ by the affine formula. The identity
$$
                   \gcd(d_K,d_p)=d_{\gcd(K,p)}
$$
follows by Euclid applied to $4^a-3^a$ as in [Close §4](../programs/CLOSE.md). Since $d_j$ increases strictly on positive even $j$, we have $K\mid p$. Distinctness of the marked values and the amplified permutation now give exactly $K$ or $mK$.

## 3. Ensuring primitivity in polynomial length

Here is a separate arithmetic fact. Choose $\ell$ prime in $[h^8,2h^8]$ for sufficiently large even $h$, possible by Bertrand's postulate. Given *arbitrary* residues $A,\gamma$ modulo $d_K$, with $\gamma$ a unit, choose independent fair bits $b_j$ for $0\le j<\ell$. Then
$$
 \Pr\left[\gcd\left(A+\gamma\sum_{j=0}^{\ell-1}r^j b_j,d_K\right)=1\right]
                         \gg 1/h^2.                                     \tag{1}
$$
Powers of three in denominators in this expression are interpreted modulo $d_K$. In §2 this is precisely the dependence of $N$ on the spare switches, since we use the same bit position in every template. The two spare occupants can end interchanged.

**Old primes.** Write $D=d_h$. Modulo $D$ the sum is just a binomial variable, since $r=1$. By [Iwaniec, *On the problem of Jacobsthal*](https://doi.org/10.1515/dema-1978-0121), every interval of $O((\log D)^2)=O(h^2)$ consecutive integers contains one coprime to $D$, taking the implied length constant sufficiently large. See also [the statement of the bound](https://ntrg.math.unideb.hu/Moshchevitin2024Talk.pdf#page=4). Apply this to the translated binomial variable $\gamma^{-1}A+\sum b_j$ modulo $D$. For integers within $\sqrt\ell$ of $\ell/2$ each point mass is $\gg1/\sqrt\ell$ by Stirling's bounds. Splitting this range into disjoint intervals of the prescribed length shows the probability of avoiding all primes dividing $D$ is $\gg1/h^2$.

**New primes.** For $p\mid d_K$, $p\nmid D$, the order of $r$ modulo $p$ is exactly $\ell$. In particular $p\equiv1\pmod\ell$ and the coefficients $\gamma r^j$ are pairwise distinct. The distinct-coefficient estimate of [Cyclic §3](../programs/CYCLIC.md#the-distinct-coefficient-estimate) bounds the probability of hitting zero by $1/p+O(\ell^{-3/2})$ with an absolute constant. There are at most $K$ such primes. In increasing order the $i$th is at least $1+i\ell$, so the sum of **all** these failure probabilities is
$$
             O\left(\frac{1+\log K}{\ell}+\frac{h}{\sqrt\ell}\right)
                               =o(h^{-2}).
$$
Subtracting proves (1). No independence between distinct prime tests was assumed.

## 4. Nonuniformity and size

There are fewer than $2^{2K}$ pairs $(A,\gamma)$ to cover. Independent sampling and a union bound give a single hardwired list of $O(h^2 K)$ bit strings with a success for every such pair. Hardwire also the distinct prime divisors of $d_K$. For each string evaluate the numerator and test divisibility by every listed prime in parallel, then select the first success. The formula for $N$ is affine in the switch bits with rational coefficients of polynomial bit size and denominators powers of three. Clear one common denominator, then use the [parallel integer arithmetic](https://doi.org/10.1016/S0022-0000(02)00025-9) of [Close §5](../programs/CLOSE.md). We claim neither efficient generation of the advice nor a uniform factorization algorithm.

For size, the marked positions satisfy $p_0<\cdots<p_{m-1}$ by the switch construction. In one copy of the template, enable just the very first reversal, leaving even its inverse off, as a separate check on the positions. The template allows these settings with unchanged duration and final records. The transfer from the first to the last marked slot has odd count $h/2+p_{m-1}-p_0\le h$, hence $p_{m-1}-p_0\le h/2$. For large $\ell$ every marked $K$-step real multiplier is thus at most $3^{K/2+h/2}2^{-K}<1/2$. If $M$ is the maximum marked value, their permutation gives $M\le M/2+(3/2)^K$ by the all-odd bound on the additive term. Consequently $N\le 2\cdot3^K$ and $O(K)$ bits suffice.

Use a fixed $\mathrm L$-complete source of length $s$, for instance reachability of a target in a functional graph, and $m=s+2$. Such reachability is in logspace by walking for at most the number of vertices, and the configuration graph of any deterministic logspace decider gives a projection by replacing a transition depending on one bit with its literal choices. Take the target accepting and absorbing. Then $K\le s^C$ for some fixed $C$ at sufficiently large lengths, giving $m\ge K^{1/C}$. Finite exceptional lengths can be hardwired. This supplies an absolute exponent for the hardness claim. The construction always maintains a denominator growing exponentially in $K$.

[check_long.py](check_long.py) checks the marked permutation, the return-denominator gcd identity, and the split into old and new primes on small arithmetic examples. It does not synthesize the conditional switch templates.

## Appendix. A larger polynomial with an elementary sieve

One can omit Iwaniec's theorem by taking $\ell$ prime in $[h^{224},2h^{224}]$. We include the weaker elementary argument to separate the period conclusion from the quantitative input on gaps. Put $L=h^{110}$. For every positive integer $D<2^h$, every interval of $L$ consecutive integers contains a proportion at least $(\log h)^{-O(1)}$ coprime to $D$, for sufficiently large $h$. This suffices for (1) by splitting the same central binomial range into intervals of length $L$.

To prove this, take $H=2^{2^s}$ minimal with $H\ge h^2$, so $H<h^4$. Partition the primes dividing $D$ up to $H$ into blocks
$$
       H^{2^{-j-1}}<p\le H^{2^{-j}}\quad(0\le j<s),
$$
with one more block $j=s$ for the prime two if present. Each block has reciprocal sum at most two. Indeed a block $(2^a,2^{2a}]$ splits into intervals $(2^b,2^{b+1}]$, $a\le b<2a$. Primes in such an interval divide $\binom{2^{b+1}}{2^b}\le2^{2^{b+1}}$, so their reciprocal sum is at most $2/b$. The product $v_j=\prod_{p\text{ in block }j}(1-1/p)$ is at least $e^{-4}$ by $\log(1-u)\ge-2u$ for $0\le u\le1/2$.

Write $I_j$ for the indicator that no prime in block $j$ divides the chosen integer. For $k_j=10+2j$, take $U_j$ to be inclusion-exclusion through degree $k_j$ on that block. Let $E_j$ be the unsigned term of degree $k_j+1$. The alternating binomial identity gives $0\le I_j\le U_j$ and $U_j-I_j\le E_j$. Telescoping products gives the pointwise lower bound
$$
       \prod I_j\ge \prod U_j-\sum_j E_j\prod_{i\ne j}U_i.
$$
First evaluate the right side in the model of independent divisibility events of probabilities $1/p$. In this model $\mathbb E U_j\ge v_j$, and
$$
 \sum_j\frac{\mathbb E E_j}{\mathbb E U_j}
 \le e^4\sum_{j\ge0}\frac{2^{11+2j}}{(11+2j)!}<1/2.
$$
Thus the expected lower bound is at least $\tfrac12 e^{-4(s+1)}$.

On an actual interval, every monomial in the expansion tests divisibility by a squarefree product of size at most
$$
           H^{\sum_{j\ge0}(11+2j)2^{-j}}=H^{26}.
$$
In each of the $s+2$ expanded products, a given divisor occurs at most once by unique factorization. Its actual average differs from the independent model's reciprocal divisor by at most $1/L$. Hence the total discrepancy is at most $(s+2)H^{26}/L$. Primes above $H$ cost at most $h(1/H+1/L)$ by a union bound, since $D$ has at most $h$ distinct prime divisors. Both errors are $o(e^{-4(s+1)})$, proving the stated proportion. The larger choice of $\ell$ only improves the new-prime estimate. No optimization of this alternative degree is intended.
