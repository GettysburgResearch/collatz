# Products of consecutive primes at a prescribed ordinary target

Let $T$ be the positive shortcut map and let $J_t(x)$ count odd departures before raw date $t$. Fix any positive integer $b$ coprime to three. The following are source-qualified written theorems. Their classical prime-distribution inputs are unconditional. The main Collatz inputs are the quadratic terminal-fibre method, the subgaussian scan with intercept reset, and positive common-state supply for a whole diffusive family from parallel PR225. None of those analytic theorems is claimed as a new local formalization here. [PR225 prime-square theorem, pin 5114d248](https://github.com/GettysburgResearch/collatz/blob/5114d248f2016236417183c5ee9ba790fe7dfbae/research/astra-open-range-20261130/explorer_b/PRIME_SQUARE_FIXED_TARGETS.md) · [PR225 positive all-arm supply and counted fusion](https://github.com/GettysburgResearch/collatz/blob/5114d248f2016236417183c5ee9ba790fe7dfbae/research/astra-open-range-20261130/explorer_a/ALL_ARM_POSITIVE_COMPONENT_SUPPLY.md)

* There is an absolute $C$ such that in each sufficiently large parameter octave $[P,2P]$ at least $c_b P/\log P$ primes $p$ have immediate successor prime $q$ with $q-p\le C\log P$, and **all three** $p^2,pq,q^2$ reach a common ordinary integer at one raw date with identical accumulated odd counts. Their common orbit visits $b$. The factors $p,q$ themselves have a counted merger by $O((\log\log P)^2)$ raw ticks. In particular, upper relative density one of convergence on products of consecutive primes suffices for full Collatz, even when tested only at gaps $q-p\le C'\log p$ for a fixed absolute $C'$.
* For every fixed $m\ge2$ there is a fixed $D=D(m)$ such that $\gg_{b,m}P/(\log P)^{k(m)}$ distinct strings of $m$ consecutive primes in the octave have diameter at most $D$. In each string **every product** $p_i p_j$, including every square, reaches one common physical state at the same raw date and native odd grade, and that state visits $b$. Also the primes $p_i$ counted-fuse with one another by one fixed date $s_m$ independent of $b,P$. A target can be rare. The fixed diameter and the fixed factor fusion date can be chosen independently of that target. The count here has a log-power loss and gives no positive-relative-density assertion among all bounded-gap pairs. For $m=2$ convergence of every consecutive-prime product of gap at most one fixed absolute $D$ suffices for universal convergence.

In both statements one may require the products of the **actual factor iterates** $T^i(p_a)T^j(p_c)$, for all $0\le i,j\le S$ at any prescribed fixed $S$, to reach the very same product state. These rows use $i+j$ fewer raw ticks and an initial grade credit $J_i(p_a)+J_j(p_c)$. The implied counting constants may now also depend on $S$. In the bounded-gap construction take $S\ge s_m$. If $u$ is the common physical factor state at $s_m$, its genuine square $u^2$ thereby joins every original product. No conclusion about whether $u$ and $u^2$ themselves meet is assumed.

The earlier PR224 near-equal prime products used ordinary RH and allowed gaps of size $P\exp[-(\log P)^c]$ for fixed $0<c<1$. Its fixed-target prime-grandparent clusters, using Dirichlet GRH, place the prime factors themselves at a prescribed fate. PR225 proves unconditional positive target supply for $p^2$. Our additions are the off-diagonal products of consecutive primes at logarithmic and at fixed gaps, including the joint counted product tables with true factor-prefix motion. [PR224 near-equal products](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/NEAR_EQUAL_PRIME_PREDECESSORS.md) · [PR224 bounded consecutive prime grandparents](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_b/BOUNDED_PRIME_GRANDPARENTS.md)

## Each terminal interval has enough prime candidates

Write $L=\log P$, $\nu=\log2-(\log3)/2$, $\beta=1/10$. Set
$$
 t=\lfloor(2-\beta)L/\nu\rfloor,\quad k_*=\lfloor t/2-R\sqrt L\rfloor,
 \quad \alpha_*=3^{k_*}2^{-t},\quad Y=\alpha_*P^2=P^{\beta+o(1)}.
$$
The fixed $R$ will be large. For each integer $Y\le v<2Y$ use the interval $I_v$ defined by $v+1/4\le\alpha_* n^2<v+3/4$. Its length $M\asymp P/Y=P^{.9+o(1)}$ is uniform. The intervals are disjoint, their integers are between $P$ and $(\sqrt2+o(1))P$, and shifts $O(L)$ stay below $2P$. All sufficiently large cutoffs below can depend on $R$.

In the logarithmic-gap case the short-interval PNT gives $(1+o(1))M/L$ primes on every $I_v$. The lengths of the consecutive gaps internal to that interval sum to at most $M$. For example $C=8$ leaves at least $M/(2L)$ internal consecutive pairs with gap $d\le H=\lceil C L\rceil$ for all sufficiently large $P$. Majorize any exceptional subcollection by **all** pairs $n,n+d$ prime, $d$ even, $2\le d\le H$, with $n\in I_v$; consecutiveness is needed only on the lower side. [Guth and Maynard, Corollary 1.3](https://annals.math.princeton.edu/2026/203-2/p06)

In the fixed-gap case choose $k=k(m)$ sufficiently large. Take the fixed admissible shifts $h_i=i\prod_{p\le k}p$ for $0\le i<k$, and let $D=h_{k-1}$. On every $I_v$, Alweiss and Luo give at least $c_m M/L^k$ integers $n$ with $\ge m$ primes among $n+h_i$ and with **every** $n+h_i$ free of prime factors below $P^{c_m'}$ for some fixed $c_m'>0$. Use their precise Theorem 4.1 at any fixed interval exponent between $.525$ and $.9$, reducing $c_m'$ if necessary. Its condition is on the least prime factor of the product of all $k$ forms. Take any $m$ consecutive primes inside $[n,n+D]$, allowing interlopers outside the selected tuple. We test every shift $0,\ldots,D$ on the dynamical side. Each resulting string can be counted at most $D+1$ times. [Alweiss and Luo, *Bounded gaps between primes in short intervals*, Theorem 4.1](https://arxiv.org/pdf/1707.05437)

## An upper sieve that preserves arbitrary binary tests

The upper source in a parameter interval consists of the integers for which a fixed list $n+h_i$ avoids all small **odd** primes. The list is either the fixed admissible $k$-tuple, or $(0,d)$ with even $2\le d\le H$, of dimension $k=2$. Put $S_d=\prod_{\ell\mid d,\ \ell>2}(1+1/(\ell-2))$ over primes, and use $S=1$ for a fixed tuple, $S=S_d$ for a gap. Uniformly in $H\ge2$,
$$
                     \sum_{d\le H}S_d\le H\prod_{\ell>2}(1+1/(\ell(\ell-2)))\ll H.                  \tag{1}
$$
This follows by the positive squarefree divisor expansion. Fixed-tuple constants below depend on that tuple. Gap constants are independent of $d,H,P$.

Here are details for the sieve normalization. Write $\omega(\ell)$ for the number of forbidden residues at an odd prime $\ell$, extend multiplicatively to squarefree moduli and omit the prime two. Take $D_0=P^\xi$ with sufficiently small fixed $\xi>0$, below the polynomial roughness cutoff in the fixed-tuple case. Selberg's square weight on divisors below $D_0$ has main quadratic form $1/G$, with
$$
 G=\sum_{a\le D_0\text{ odd squarefree}}\prod_{\ell\mid a}\frac{\omega(\ell)}{\ell-\omega(\ell)}.
$$
Its coefficients obey $|\lambda_a|\le\prod_{\ell\mid a}(1-\omega(\ell)/\ell)^{-1}\ll (\log P)^{O_k(1)}$. These are the scalar Selberg formulae for the multiplicative density $\omega(a)/a$. To see the needed scale of $G$, take the unrestricted Euler product over $\ell\le z=D_0^{1/u}$ for a sufficiently large fixed $u=u(k)$. In the corresponding normalized product weights the mean log divisor is $\sum_{\ell\le z}(\omega(\ell)/\ell)\log\ell\le O(k\log z)$. At least half the weight therefore has divisor $\le D_0$. In the fixed case all but finitely many $\omega(\ell)=k$ and admissibility ensures $\omega(\ell)<\ell$. In the two-shift case $\omega(\ell)=2$ except at odd divisors of $d$, where it is one. Mertens's estimate gives
$$
                            1/G\ll S L^{-k}.                              \tag{2}
$$
[Selberg upper sieve and square weights, Ford, §4, formulas (4.1)–(4.5)](https://ford126.web.illinois.edu/sieve2023.pdf)

Suppose a test $\mathcal F$ in $I_v$ has count $(M/a)(b_0+O(E))+O(1)$ on each residue class modulo every odd squarefree $a\le D_0^2$, with $0\le b_0\le1$ and $E\le\exp(-c\sqrt L)$. The analogous one-sided bound follows if one embeds the test in a test with these estimates. Expand the square weight against that larger test **before** bounding absolute coefficients. The $b_0$ main term retains $1/G$. The relative error $E$ costs $E(\log P)^{O_k(1)}$, since
$$
 \sum_{i,j\le D_0}\frac{\omega([i,j])}{[i,j]}\le\prod_{\ell\le D_0}(1+3k/\ell)\ll (\log P)^{O_k(1)}
$$
with the sum over odd squarefree sieve support. The endpoint error costs $D_0^{2+o(1)}$ using $\omega(a)\le k^{\#\{\ell\mid a\}}=a^{o(1)}$ for fixed $k$. Consequently the sifted number passing the test is at most
$$
             C S b_0 M/L^k+O_A(M L^{-A})                                \tag{3}
$$
for every fixed $A$. The same statement holds on any fixed binary residue cylinder of the parameter, with its length scale in the counts and with constants allowed to depend on its modulus. For a test depending only on $n\bmod 2^j$, $2^j\le P^{.2}$, (3) holds with $b_0$ its binary Haar rate. Indeed CRT gives the $M/a$ main term with error at most $2^j$ before taking the sieve-weight errors, which remains negligible with our small $\xi$. On a fixed initial cylinder one uses its conditional rate and parametrizes its integers by the remaining coordinate. No assumption on the distribution of prime pairs is used for the upper bounds.

## Quadratic grids on the very same parameter interval

First take the quadratic $F(n)=(n+a)(n+b')$. Here $0\le a,b'\le D$ for fixed gaps and $a,b'\in\{0,d\}$ for the logarithmic-gap upper sum. The proof below also treats the moving factor-prefix rows. On one parameter class $n\equiv r\pmod{2^S}$ put
$$
 F(n)=T^i(n+a)T^j(n+b'),\quad g=J_i(n+a)+J_j(n+b'),\quad l=i+j,
 \quad A_0=3^g 2^{-l}.
$$
The known prefix class and offsets fix both parity words for $i,j\le S$, their grades and their two affine branches. On that class $F$ is a quadratic of leading coefficient $A_0$, with lower coefficients $O_S(1+D+H)$ and $O_S((1+D+H)^2)$. As a polynomial in $u=(n-r)/2^S$ its coefficients are integral. Its leading coefficient and the valuation of twice that coefficient stay bounded in terms of $S$. The elementary identity behind the leading term is
$$
 (2^iT^i(n+a))(2^jT^j(n+b'))=(3^{g_i}(n+a)+c_i)(3^{g_j}(n+b')+c_j)
$$
with $g_i+g_j=g$ and fixed nonnegative prefix numerators $c_i,c_j$. Use the adjusted cut $t'=t-l$, $k_*'=k_*-g$, $\alpha_*'=3^{k_*'}/2^{t'}=\alpha_*/A_0$. Uniformly on this class in $I_v$,
$$
                      \alpha_*' F(n)=\alpha_* n^2+O_S((1+D+H)Y/P)=v+[1/4,3/4]+o(1).       \tag{4}
$$
The interval notation denotes membership up to the stated error. Thus the terminal base is literally the same integer $v$ for all these physical sources.

At an intermediate cut $L/5\le s\le t'$ and grade $|k-s/2|\le(3R/4)\sqrt L$, put $\alpha=3^k/2^s$, $Y'=\alpha A_0 P^2$. For $h\le c\min(L,t'-s)$ set $B=2^h$. For every set $E\subset\mathbb Z/B$, (3) holds for
$$
                   \lfloor\alpha F(n)\rfloor\bmod B\in E,
                   \qquad b_0=|E|/B,                                  \tag{5}
$$
inside the indicated fixed parameter cylinder. In particular the Haar-domination constant can be fixed independently of $R$. We verify the uniformity in the lower coefficients rather than treating a prime pair as two independent primes.

If $Y'\ge P^{.75}$, then $\alpha A_0\le P^{-\delta}$ and $M^2\alpha A_0\ge P^\delta$ for a small absolute $\delta>0$, all sufficiently large $P$. The first bound follows from $s\ge L/5$ and the stated grade band, the second from $Y'/Y^2$. On a progression of step $q=2^S a_0$ for each odd $a_0\le D_0^2$, the quadratic second-derivative estimate for $e(j\alpha F/B)$, normalized to the progression length, is
$$
 O\left(q\sqrt{j\alpha A_0/B}+\frac{1}{M\sqrt{j\alpha A_0/B}}+\frac qM\right).
$$
Translations of the progression and both lower polynomial coefficients disappear from the derivative. Take $q\le P^{\delta/32}$, $B\le P^{\delta/64}$, and Erdős–Turán frequencies $j\le P^{\delta/4}$, reducing $c,\xi$ as necessary. Summing the resulting interval discrepancy over at most $B$ cells still saves a fixed power of $P$. This proves the requisite progression counts in this regime.

If $Y'<P^{.75}$, the continuous image $\alpha F(I_v)$ has length $V\asymp_S Y'/Y$, with inverse Jacobian varying by relative $O_S(1/Y)$, since $F'(n)=2A_0n+O_S(D+H+1)>0$ there. Uniform real measure passes (5) with probability $b_0+O_S(1/Y+B/V)$ on $I_v$. In fact
$$
              \log(Y'/Y)\ge \nu(t'-s)+(R\log3)\sqrt L/4-O_S(1).
$$
This follows from $Y'/Y=3^{k-k_*'}2^{t'-s}$ and $k_*'=t'/2-R\sqrt L+O_S(1)$. With $c\log2<\nu/2$, $B/V\ll_S\exp(-c_R\sqrt L)$. The successful real preimage has $O(1+V)$ intervals, so restricting to a progression of step $q$ contributes relative discretization error $O(q(1+V)/M)=O_S(q/M+qY'/P)$. It saves a fixed power of $P$ at our sieve level. This proves (5) by (3) with errors $O_A(M L^{-A})$ throughout. Constants depending on fixed $S$ or the chosen tuple can be retained when summing the finitely many prefix classes. [Quadratic derivative and physical-grid argument in PR225, §§1–2](https://github.com/GettysburgResearch/collatz/blob/5114d248f2016236417183c5ee9ba790fe7dfbae/research/astra-open-range-20261130/explorer_b/PRIME_SQUARE_FIXED_TARGETS.md)

The initial raw tape through $s_0=\lfloor L/4\rfloor$ needs a separate check. For the integral quadratic in $u$ let $V_2=v_2(F'(u))$, with the derivative taken in this coordinate. Its affine derivative has leading valuation $w=O_S(1)$, so $\Pr(V_2\ge v)\le 2^{-(v-w)}$ for $v>w$, uniformly in the other coefficient. Remove $V_2>v_0$ for a large **fixed** $v_0$ via the binary-class form of (3). On a residue $u_0\bmod 2^{V_2+1}$ with $V_2\le v_0$, the output has $2V_2+1$ fixed low bits and then an exactly fair binary tail under Haar $u$ in the residue. Indeed after dividing the polynomial difference by $2^{2V_2+1}$ its new coefficient of degree one is odd and that of degree two is even, so the resulting map permutes residue rings of every binary order. In shortcut parity coordinates the bits after these fixed raw dates are iid fair, because the affine coefficient after the prefix is odd on the unread digits. The grade discrepancy maximum up to $s_0$ is $O_{S,v_0,\epsilon}(\sqrt L)$ outside Haar probability $\epsilon$. Conditional on the short fixed prefix the intercept $E_{s_0}$ in $T^s x=3^{J_s(x)}2^{-s}x+E_s$ has mean $O_{S,v_0}(1+L)$, by the affine intercept recursion and the fair tail. Hence it is $\le L^{D_1}/2$ outside a log-power saving for a sufficiently large fixed $D_1$. These are full tests of $u\bmod 2^{s_0}$, with $2^{S+s_0}<P^{.2}$ eventually. The initial sieve bound applies. Critical residues of $n(n+d)$ cannot be discarded as though every odd quadratic had uniformly bounded fibre multiplicity. [Full binary critical-stratum proof](POLYNOMIAL_FUSION.md)

## Retaining a positive number of candidates on every fibre

For precision, transfer the shrinking-block calculation of PR225 §§3–4 to any one of these quadratics inside its parameter class. After $s_0$, take blocks $h=\lfloor c\min(L,t'-s)\rfloor$ until at most $\sqrt L$ dates remain. At the start of a block group grades in the retained $(R/2)\sqrt L$ band in intervals of width $\lceil\sqrt h\rceil$. For the lowest grade $k$ of a group the true state lies among
$$
  3^e z+d_1,\qquad z=\lfloor 3^kF(n)/2^s\rfloor,\quad 0\le e\le\lceil\sqrt h\rceil,
  \quad 0\le d_1\le 3^{\lceil\sqrt h\rceil}+L^{D_1}+1
$$
when the current intercept is $\le L^{D_1}$. PR225's subgaussian scan bounds the Haar rate of a larger grade increment anywhere in these arms by $C_2e^{-c_1 B_j^2}$ for threshold $C_1 B_j\sqrt h$. This is one set of residues $z\bmod 2^h$, hence (5) applies **before** selection of the actual historic grade. With $J_j\ll1+R\sqrt{L/h}$ groups in block $j$, choose $B_j=C_3\sqrt{1+\log(1/\epsilon)+\log(j+1)+\log(2+J_j)}$. The summed bad Haar fractions are $O(\epsilon)$ over all groups and blocks, and $\sum_j C_1 B_j\sqrt h\le C_{\epsilon,S,c}(1+\sqrt{\log(2+R)})\sqrt L$. The initial and $\le\sqrt L$ terminal portions cost another fixed multiple of $\sqrt L$. Thus large fixed $R$ closes the grade band.

At every full block and possible grade apply the PR225 intercept reset to $z+d_1$, $0\le d_1\le L^{D_1}$ at that grade, as a second set of binary residues of $z$. Its rate can be made $O(L^{-A_1})$ for a prescribed sufficiently large $A_1$ by choosing $D_1$ large enough. The number of such tests is polynomial in $L$ and (5) allows an arbitrarily high log-power in the additive error. On their simultaneous success the physical intercept is again $\le L^{D_1}/2$ at the block end. The final unchecked $\le\sqrt L$ dates increase the intercept to at most $\exp(C_4\sqrt L)$. This uses only the Haar reset on the whole family, without a prime law conditional on any previously selected decisions. [PR225 detailed reset and scans, §§3–4](https://github.com/GettysburgResearch/collatz/blob/5114d248f2016236417183c5ee9ba790fe7dfbae/research/astra-open-range-20261130/explorer_b/PRIME_SQUARE_FIXED_TARGETS.md) · [Subgaussian scan from residual packing](https://github.com/GettysburgResearch/collatz/blob/5114d248f2016236417183c5ee9ba790fe7dfbae/research/astra-open-range-20261130/explorer_a/SUBGAUSSIAN_GRADE_SCAN.md)

After adjusting the initial critical cutoff and block tolerances, the resulting exceptional upper count for one quadratic is at most $\epsilon S_d M/L^2+O_A(M L^{-A})$ in the variable-gap case, or $\epsilon M/L^k+O_A(M L^{-A})$ in the fixed case. Here $\epsilon$ is arbitrarily small and fixed; enlarge $R$ in response, uniformly across the input fibres. For the variable-gap case there are just three seed choices per $d$ and only finitely more for fixed prefix depths. Sum in $d\le H$ using (1). Its total cost is $O_S(\epsilon) M/L+o(M/L)$. In the bounded-gap case there is a fixed finite list including all possible interloping offsets, all fixed prefix depths and all their initial binary classes. Its total cost is $O_{D,S}(\epsilon)M/L^k+o(M/L^k)$. No critical cutoff or band width grows in the scale limit.

For the physical fusion of the factors use the ordinary scalar binary nonmerger bound $O(\sqrt{(1+\log(1+d))/s_f})$ at deadline $s_f$ for $n,n+d$. This is a test of the parameter modulo $2^{s_f}$. In the logarithmic-gap case take $s_f=\lceil(\log(2+L))^2\rceil$; (1) and (3) make its total cost $o(M/L)$. In the fixed case take one sufficiently large fixed $s_f=s_m$, using a union over every $0\le a\le D$ compared with $n$. Choose it before $S$ or increase $S$ to include it. The cost can be made $< c_m M/(4 L^k)$ uniformly, where $c_m$ is the fixed prime-cluster lower count. The constants in the elementary binary sieve at this step are fixed by the prime tuple rather than by the later $S$. [Counted binary nonmerger bound](https://github.com/GettysburgResearch/collatz/blob/0410811710af2f7da71522ec67233528048adb9a/research/upper-bit-mergers/GROWING_ADDITIVE_GAPS.md)

After making $\epsilon$ small compared with the stated **per-fibre prime lower counts**, each $I_v$ retains $\gg M/L$ consecutive pairs or $\gg_m M/L^k$ fixed-diameter candidate centers respectively. On each retained row put $e=J_{t'}(F(n))-k_*'$. The band gives $0\le e\le 2R\sqrt L+O_S(1)$. Formula (4) and the intercept bound give
$$
                           T^{t'}F(n)=3^e v+d_2,
                    \qquad 0\le d_2\le 3^e+\exp(C_4\sqrt L).             \tag{6}
$$
All prior states exceed $\exp(\beta L-O_{R,S}(\sqrt L))$ by the grade band and nonnegative intercept, including the initial segment. These are uniform guarantees on each entire parameter fibre, independent of whether its terminal base is marked.

## A common true destination and its clocks

Since $\log Y\sim\beta L$, all the states in (6) are in the single rectangular family $3^e v+d_2$ with $e\le A\sqrt{\log Y}$ and $d_2\le\exp(A\sqrt{\log Y})$ for a fixed $A$. The mark $f(x)=1_{x\text{ visits }b}$ has positive lower octave density and is invariant above a fixed barrier, by the ordinary predecessor theorem in the scope specified in PR225 §5. The cited PR225 all-arm theorem supplies $\gg_{A,b}Y$ terminal bases for which the entire family counted-fuses at a common raw clock $h_*$ with initial credits $e$ and has the prescribed mark. Its proof keeps states above the fixed barrier before that fusion, and places the mark on the common endpoint. This gives an actual later visit to $b$, rather than separate earlier visits before paths joined.

On each such fibre, all selected quadratic sources reach that endpoint at raw date $t'+h_*=t+h_*-l$. Their total odd counts plus $g$ all equal the common effective suffix grade plus $k_*$ because $g+k_*'=k_*$. Thus the comparison uses the actual states and counts at the dates claimed. Multiplying the number of good fibres by their lower counts, using $YM\asymp P$, proves both theorems. In the fixed case divide by at most $D+1$ for repeated strings (and allow fewer centers within $O(D)$ of octave endpoints without affecting the count). The small-fibre absolute errors have been removed relative to the prime population **inside every fibre**. There is no subtraction of a global bad fraction from the possibly much smaller target density.

For the sufficient set, every missed orbit has an odd ternary-unit state, by taking its next odd state after a first odd departure. All the product precursors reaching that unit then miss one. In the variable-gap case the number of tested products in $(1,X]$ is at most $\pi(\sqrt X)$, since the smaller prime and its immediate successor determine the product. The supplied $\gg_b P/\log P$ missed products for every large $P$, in $[P^2,4P^2]$, force upper relative density strictly below one by taking $P=\sqrt X/2$. Enlarge the absolute gap coefficient if necessary when changing from $\log P$ to $\log p$. The fixed-gap statement needs only existence of such a missed consecutive-prime product. Its quantitative lower bound does not control its proportion inside the unrestricted bounded-gap family.

The common factor state and the common product state can still have different fates. A fixed factor-prefix budget $S$ can be made arbitrarily large, or increased slowly along a diagonal with scale-dependent constants. Every state after a fixed $S$ raw ticks from a large factor is at least $P/2^S$. Extending the common product comparison to a complete terminal factor orbit, or independently forcing the factor's own target there, remains open. None of the sufficient convergence premises above has been proved.

[Local arithmetic replay and verification boundaries](../../../reports/astra-unbounded-20261130/explorer_b/CONSECUTIVE_PRODUCT_REPLAY.md)
