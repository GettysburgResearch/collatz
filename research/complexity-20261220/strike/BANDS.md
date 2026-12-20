# Erasing a positive fraction of prescribed trits

**PROPOSED.** The map is $T(2v)=v$, $T(2v+1)=3v+2$. Write $Q_l(x)$ for the number of odd departures before date l. We compare experiments on one interval, allowing arbitrary choices of the trit residue, with a power of the interval length as modulus. No rational approximation theorem or conjectural orbit estimate is used.

**Theorem.** For every fixed $A>0$ there exists $\delta_A>0$ with the following property. Take any interval of H consecutive positive integers and $l=\lfloor(\log_2 H)/4\rfloor$. Uniformly over all $a\ge0$ with $3^a\le H^{\delta_A}$ and all $b\bmod3^a$, the law of
$$
                         (Q_l(X), T^l X)                           \tag{1}
$$
for X uniform on the part of the interval in the class b is within $O_A((\log H)^{-A})$ in total variation of its law on the entire interval. The same holds for the **whole future** from l onward jointly with the count in (1), since this is a function of (1). The constants are uniform in the location of the interval, without any upper limit on that location.

In particular any union of such classes can be prescribed, even a single residue chosen adversarially at every H. The exponent here can be extremely small. We have no claim for an arbitrary fixed positive fraction, or at a single starting integer. [Applications](MEMORY.md) include the trajectory after a large inverse weight and the distribution of basin labels.

## 1. The new estimate

[Renewal §§1–2,7](../flip_audit/RENEWAL.md) uses Fourier cancellation with a ternary denominator $3^j$, $j\le l^{1/3}$, to erase $a\le l^{1/5}$ trits. In the proof in [Phase §3](../prediction/PHASE.md), each of order $\log l$ bands must have only boundedly many noncancelling exceptions on average for a large coefficient. At a linear j we may have only a fixed number of bands. The new point is that a single band with **fewer than a small constant times $\log l$ white dates** already costs a fixed negative power of l. The terminal date of a long stretch must nearly saturate both its real precision and its divisibility by three. This fixes the date and the count simultaneously.

For a word of n independent fair bits $w_i$ in forward order put
$$
   q_i=\sum_{v<i}w_v,\quad D(w)=\sum_{i<n}w_i2^i3^{q_n-q_{i+1}},
      \quad R(w)=D(w)/3^{q_n},\qquad e(t)=\exp(2\pi\mathrm i t).
$$
For every fixed $F>0$ there is $\epsilon_F>0$ such that, uniformly for $3\nmid m$, $0\le j\le\epsilon_F n$, and all integers q,
$$
   \left|\mathbb E\,\mathbf1_{\{q_n=q\}} e(m3^{-j}R(w))\right|
                      \ll_F n^{-F}.                              \tag{2}
$$
The proof also allows any real $\alpha$ in place of $m3^{-j}$ with $1/16\le|\alpha|\le1/2$, using a minor modification specified below.

First let $n=2h$, $\alpha=m3^{-j}$. Put $Q_i=q_{2i}$ for pair counts **in this proof only**, $b_i=Q_{i+1}-Q_i$, $\lambda=\log_2 3$, $d_i=2i-\lambda Q_i$ and
$$
                 z_i=\alpha\,2^{2i}/3^{1+Q_i}\quad(0\le i<h).
$$
A date is black if $\|z_i\|_{\mathbb R/\mathbb Z}\le1/100$, white otherwise. Given all pair sums $b_i$, the mixed pairs are independent fair swaps. Each mixed pair at a white date gives a factor of modulus at most $\cos(\pi/100)$, since its phase difference before applying e is $z_i$. The terminal count is fixed by the sums. Thus the absolute expectation in (2) is bounded by the expected product of these contraction factors. We will control this product on disjoint bands.

Take $L_0=\lceil(\log h)^3\rceil$. Call the counts regular if every interval of at least $L_0$ pairs has count increment in $[.9,1.1]$ times its length. The corresponding increment of d is at least a fifth of the length. Failure has probability $O(h^2e^{-cL_0})$ by a binomial tail estimate. Each single change in d has absolute value at most 2.

On consecutive black dates nearest integers $k_i$ to $z_i$ satisfy $3^{b_i}k_{i+1}=4k_i$ by rounding. Thus on each black stretch one dyadic rational
$$
       u=3^{1+Q_i}2^{-2i} k_i,\qquad
       v_3(u)\ge 1+Q_i,\qquad |\alpha-u|\le (3/100)2^{-d_i}       \tag{3}
$$
persists. These are also sufficient conditions for blackness at i when $2^{2i}u$ is integral. We always take dates $i\ge R$ with $R\ge100(j+1)$ and $R$ proportional to h. Then u is nonzero by regularity, and $u\ne\alpha$ by the valuation. A black stretch containing i cannot last through $13i$ under regularity. Indeed $|\alpha-u|\ge 3^{-j}2^{-2i}$ contradicts (3) there. For the indicated real variant, take $j=0$ in the restriction on R. A stretch lasting to $13i$ would require $3^{Q_{13i}-Q_i}\mid k_i$, impossible since $0<|k_i|\le2^{2i}+1$. If $u=\alpha$ in this variant set the real precision below equal to $+\infty$.

## 2. A stretch cannot end with a large unused margin

Fix a band $[R,50R]$ ending before h, $R\ge100(j+1)$ and $R\asymp h$. Suppose it contains at most $\xi\log h$ white dates, for a sufficiently small absolute $\xi>0$. Let i in $[2R,3R]$ start a run of at least $h^{4/5}$ black dates. Continue to the last black date s before the first white. Then $s<13i$ as above. Write
$$
        V=v_3(u)-1,\qquad P=\log_2\frac{3}{100|\alpha-u|},
                \qquad D_*=\lceil h^{1/10}\rceil .
$$
Under regularity we claim
$$
              0\le V-Q_s\le 4D_*,\qquad
              0\le P-d_s\le 4D_* .                              \tag{4}
$$

Assume one upper bound fails. Look at any following black stretch $[t,e]$ within $[s+1,s+D_*]$, truncating at the right edge when needed. Write v for its dyadic rational. First consider $v\ne u$. Both have denominator dividing $2^{2t}$. Set $g=t-s$. If $e-s\ge L_0$ then
$$
   Q_e-Q_s\ge .9(e-s),\qquad d_e-d_s\ge (e-s)/5 .
$$
If the valuation margin is large then $v_3(u)\ge1+Q_e$, so
$$
       3^{1+Q_e}2^{-2t}\le|v-u|\le(6/100)2^{-d_s}.
$$
If the real margin is large then $P\ge d_e$, and we have
$$
       3^{1+Q_s}2^{-2t}\le|v-u|\le(6/100)2^{-d_e}.
$$
Either gives $e-s\le 10g$ using the preceding increments. If $v=u$, whiteness at $s+1$ must have been caused by a violation of either the valuation or the real constraint of (3) there. The valuation cannot recover. The real constraint cannot hold again at $e\ge s+1+L_0$ by regularity. In all cases
$$
                          e-s\le 12(g+L_0).                      \tag{5}
$$
If the interval has W white dates, it consists of at most W single whites and $W+1$ black stretches. Starting at s, (5) bounds the total covered length by $30^{2W+1}(1+L_0)$. Indeed add $1+L_0$ to the distance already covered. This quantity increases by at most a factor of 30 at each stretch or single white. Thus e.g. $\xi=1/1000$ is small enough to contradict coverage of $D_*$ for large h. This proves (4). Only regularity through the band end was used.

## 3. A power from one band

Fix the history strictly before R. We need only count completions that are regular up to the end of this band. On the sparse-white event we can take i from a predetermined grid of $O(\log h)$ points in $[2R,3R]$. Indeed divide that interval into more than $\xi\log h$ disjoint subintervals of comparable length, and choose the left endpoint of one with no white date.

Fix i. Leave the first $\lfloor h^{3/5}\rfloor$ pairs starting at R random, fixing all other pair sums through the band end. Let U be the sum left random. At all possible i the value $Q_i$ varies by at most $2h^{3/5}$. Two qualifying completions have the same dyadic rational u at i. Otherwise their distance is at least $3^{1+\min Q_i}2^{-2i}$ by the common denominator, whereas (3) applied at the end of the first $h^{4/5}$ black dates gives errors smaller than half this spacing by regularity. The preceding variation $O(h^{3/5})$ is absorbed by the gain of order $h^{4/5}$ in the exponent.

Now (4) puts $2s=d_s+\lambda Q_s$ within $O(D_*)$ of $P+\lambda V$. The two possible end dates therefore differ by at most $O(D_*)$, and the two terminal counts also differ by $O(D_*)$. Since the later pair sums are fixed and bounded by two, the possible U lie in an interval of length $O(D_*)$. Its binomial probability is $O(h^{1/10-3/10})$. Union over the grid costs only a logarithm. Thus a sparse regular band has probability $O(h^{-1/6})$ conditional on **any** preceding history, with the implicit threshold allowed to depend on the fixed ratio $R/h$.

For a direct bound on the other event write W for all white dates in the band, M for its white mixed pairs, $c=\cos(\pi/100)$ and $\rho=(1+c)/2<\exp(-1/5000)$. Whiteness is decided before the fresh pair sum, so $c^M\rho^{-W}$ has conditional mean one by iteration. Thus the contribution to the expected product from $W>\xi\log h$ is at most $h^{-1/5000000}$. Together these give a conditional expectation $O(h^{-1/5000000})$ for the band product times the indicator of regularity through the band end.

Take $J=\lceil 5000000(F+1)\rceil$ disjoint bands with successive left endpoints $\lfloor h/100^J\rfloor,\ldots,\lfloor h/100\rfloor$. Take $\epsilon_F=100^{-J-3}$, so the first endpoint exceeds $100(j+1)$ for sufficiently large h. Iterated conditioning multiplies the bounds. Dropping regularity costs less than any fixed power. This proves (2). For odd n fix the last bit, whose added phase is constant given the required count. The same choice of $\epsilon_F$ leaves room for this change.

## 4. From the coefficient to the whole future

Here are the details for (1). We may use $a\le\eta l$ for a sufficiently small $\eta>0$ depending on A. Work first on a complete aligned block $3^a2^l$, taking $X=3^a U+b$ with $0\le U<2^l$ uniform and $0\le b<3^a$. Its l-bit departure word is fair by binary lifting. At fixed total q the output residue is
$$
               2^{-l}(3^q b+D(w))\bmod 3^{q+a}.                 \tag{6}
$$
Its reduction modulo $3^q$ does not depend on b. We need only smooth the **additional** a levels. Discard $q\notin[.45l,.55l]$ at exponential cost.

For $q<r\le q+a$, consider the subprobability at this q modulo $3^r$. Its difference from the uniform lift from level $r-1$ has Fourier coefficients zero except at frequencies prime to three, where they equal those of the subprobability. With coefficients in measure normalization their Euclidean norm bounds the sum of absolute mass differences by Parseval and Cauchy–Schwarz. In the coefficients the b term is a constant phase and $2^{-l}$ permutes primitive frequencies. Split the word into prefix and suffix of lengths $l-s,s$, $s=\lfloor1.75r\rfloor$. For $\eta<.001$ the prefix length is at least $.03l$. With $q_1$ the suffix count,
$$
            D(w)=3^{q_1}D(w_0)+2^{l-s}D(w_1).
$$
At fixed $q_1$ the prefix gives (2) with $j=r-q\le a$ and prescribed count $q-q_1$, uniformly in primitive frequency. Take $\eta<.03\epsilon_F$. The bound is $O_F(l^{-F})$.

In the suffix discard $D(w_1)/2^s>l^C$. This costs $O(l^{-C/2})$ since the additive correction has bounded square-root moment. Indeed after one fair bit the multiplier has square-root mean $(1+\sqrt3)/(2\sqrt2)<1$ and the additive part is bounded. At a given suffix count, the D values are distinct modulo $2^s$ by the parity bijection. Thus each residue modulo $3^r$ has retained mass at most $2^{-s}(1+2^s l^C/3^r)$. Parseval bounds the Euclidean norm of the suffix coefficients by $O(1+l^{C/2})$ since $2^s\gg3^r$. Multiplication of the independent factors, summation over $q_1$, and restoration of discarded mass on both sides give an absolute mass error at most
$$
               O_F((l+1)(1+l^{C/2})l^{-F})+O(l^{-C/2})
$$
at this level. Uniform lift preserves the sum norm. Telescope and sum over q, taking C and then F sufficiently large in terms of A. This gives the same joint law to the stated precision for all b.

The actual output is the least nonnegative representative except with probability $O_A(l^{-A})$. Indeed
$$
        \frac{T^l X}{3^{q+a}}=\frac{U+b/3^a}{2^l}
                             +\frac{D(w)/2^l}{3^{q+a}},
$$
so discard the same large-correction event and an exponentially short relative strip at the top of the U range. In any translated complete aligned block, the pair law is translated by a fixed multiple of $3^{a+q}$ at each q. Every class has the same size there. Omitting at most two partial blocks costs $O(3^a2^l/H)$ even within a specified class. This completes the proof of (1) by taking $\delta_A$ small enough and averaging over b.

For example, one conservative choice is $C=2(A+4)$, $F=A+C/2+5$, $\eta=.01\epsilon_F$ and $\delta_A=\eta/5$. This is an existence bound with an extremely long asymptotic range.
