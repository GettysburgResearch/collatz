# Two codes for a path of congruence representatives

**PROPOSED.** This is the combinatorial and probabilistic step in [the linear-range Fourier estimate](FOURIER.md). It builds on the centers, adjacent valuations and carry alphabet of [PR 252, Scales §§1–2][sc] and [Long §3][lo]. The new ingredient is to erase loops and encode the **same remaining changes** in opposite directions. No Diophantine or orbit hypothesis is used in this file.

## 1. Model

All logs in this file are base two. Fix an interval of L pair transitions, with dates $0,\ldots,L$. Let
$$
       a_i=a_0-2i\ge0,\qquad b_i=b_0+\sum_{j<i} B_j,\qquad
           b_0\ge1,\quad B_j\in\{0,1,2\}.
$$
For an integer h let $g_i$ be the centered representative of $h2^{-a_i}$ modulo $3^{b_i}$. Put
$$
 U_i=2^{a_i}g_i,\qquad z_i=(g_{i+1}-4g_i)/3^{b_i}.
$$
Thus $U_i$ is the unique integer strictly between $\pm 2^{a_i}3^{b_i}/2$ divisible by $2^{a_i}$ and congruent to h modulo $3^{b_i}$. The endpoints cannot be candidates since $3^{b_i}$ is odd. We have
$$
         U_{i+1}-U_i=2^{a_{i+1}}3^{b_i}z_i,\qquad
                 z_i\in\{-6,\ldots,6\}.                             \tag{1}
$$
Call a date active when $|g_i|>3^{b_i}/14$. If both dates are inactive then $z_i=0$, since $(9+4)/14<1$.

Erase loops from the sequence of centers. Start at $V_0=U_0$. If already at $U_L$ stop. Otherwise let $t_1$ be the last date at this center and keep its departure to $V_1=U_{t_1+1}$. Continue by the same rule, stopping on reaching $U_L$. The retained transitions $0\le t_1<\cdots<t_m<L$ have nonzero $z_{t_i}$ and the centers $V_0,\ldots,V_m$ are distinct. In particular
$$
                 U_{t_j+1}=U_{t_{j+1}}\quad (1\le j<m).            \tag{2}
$$
Nothing requires a constant center **between** those dates. Define
$$
       d_j=t_{j+1}-t_j,\qquad S=\sum_{j=1}^{m-1}\log(1+d_j),
$$
with empty sum zero. The trace consists of the list of triples $(t_j,b_{t_j},z_{t_j})$. It has $m\le2A$ where A counts active dates including both ends.

We use two bounds.

* Fix the counts, allowing h to vary. The list of $(t_j,z_{t_j})$ gives $U_L-U_0$ by summing (1), and has a binary prefix code of length at most $C(m+S)+\lceil\log(1+L)\rceil+C$. Indeed encode m in unary, the first position in fixed width, each later gap by a self-delimiting integer code and each carry in four bits. In [Fourier](FOURIER.md) the endpoint difference is injective in h over the required range.
* Fix **h**, $a_0,b_0,L$ and the **final count** $b_L$, allowing all intermediate counts to vary. For every $\eta>0$ there is a binary prefix code for the **entire trace** of length at most
$$
                               C_\eta m+\eta S                      \tag{3}
$$
when $m>0$. If $U_0=U_L$ only the empty trace is possible. Neither endpoint center costs any bits in (3), as both are known. The small coefficient of S is essential.

## 2. Decoding from two centers

Consider a consecutive nonempty portion of the trace, transitions $s$ through $t$ in the retained list, with bounding centers $V_{s-1},V_t$ known. Write $D=V_t-V_{s-1}\ne0$, $w=t_t-t_s$ (the difference of the actual dates). The indices s and t just describe the encoder's interval. They need not be supplied to the decoder. For a single transition send the signed nonzero carry z. By (1),
$$
            a_{t_s+1}=v_2(D)-v_2(z),\qquad b_{t_s}=v_3(D)-v_3(z).
$$
This determines its date and count exactly.

For a longer portion split at any intervening gap $d=d_j$, $s\le j<t$. We show how to transmit the common center $V_j$ at cost
$$
       O\!\left(1+\log(w/d)+\log(1+\log d)\right).                 \tag{4}
$$
Then recurse on the two nonempty portions. All constants in (4) are absolute.

First, all a-coordinates in the portion, including the dates just after departures, are within $C(w+1)$ of $v_2(D)$, and all b-coordinates within $C(w+1)$ of $v_3(D)$. Indeed $2^{a_{t_t+1}}3^{b_{t_s}}$ divides D by (1), while
$$
        |D|\le 2^{a_{t_s}}3^{b_{t_t+1}}
             \le 2^{a_{t_t+1}}3^{b_{t_s}}36^{w+1}.
$$
The divisibility and size bounds imply both assertions, using $0\le B_i\le2$.

Put $a=a_{t_j+1}$ and $b=b_{t_{j+1}}$. By (2) we have
$$
       2^a\mid V_j,\quad 3^b\mid V_j-h,\quad
                |V_j|<2^{a-2(d-1)}3^b/2 .                         \tag{5}
$$
Send $q=\lfloor\log d\rfloor$ in a self-delimiting code. Set $M=2^{\max(0,q-3)}$. Send the differences of $\lfloor a/M\rfloor,\lfloor b/M\rfloor$ from $\lfloor v_2(D)/M\rfloor,\lfloor v_3(D)/M\rfloor$, respectively. The magnitudes are $O(1+w/d)$, proving the cost (4), for example by unary coding the bit length before the binary digits. The decoder recovers the two rounded-down exponents $a',b'$. If $M=1$ there is no rounding loss. Otherwise
$$
              a-a'+(b-b')\log 3 < (1+\log 3)d/8 < 2(d-1).
$$
Hence (5) still places $V_j$ strictly in the centered interval of length $2^{a'}3^{b'}$. The two congruences at the rounded exponents determine it uniquely. No interior counts were used in decoding.

## 3. Choosing the splits

A bad recursion order could make the costs $\log(w/d)$ too large. Here is a choice giving total $O(m)$. For $m\ge2$, choose k with $2^k>L$. Place a uniformly shifted nested dyadic grid on the integer dates by assigning each integer u the largest level $0\le l\le k$ with $2^l\mid u+\omega$, for one uniform $\omega\bmod 2^k$. On a consecutive interval of length at most L the maximum level occurs only once. Indeed two points of the same level below k have a higher-level point between them, and there is at most one level-k point.

Assign each gap j the maximum level $\ell_j$ on $(t_j,t_{j+1}]$. Split each portion at its highest-level gap. When j is used, its parent portion has $w<2^{\ell_j+1}$, since a longer interval would have a higher level, or $\ell_j=k$ and the bound holds already. Also $\Pr(\ell_j\ge l)\le\min(1,d_j2^{-l})$ for $l\le k$ by the union bound. Thus the expected sum of $\log(w/d_j)$ over splits is $O(m)$. Fix a shift realizing this bound. No shift needs to be communicated. A bit at each tree node says whether to decode a leaf or the two recursive children. The tree has $2m-1$ nodes. Formula (4), summed over gaps, gives (3) since for any $\eta>0$ the last logarithm times its absolute constant is at most $C_\eta+\eta\log(1+d)$. For each trace choose one such code. This is prefix-free by the recursive decoding rule, even without knowing m beforehand.

## 4. Binomial cost of a trace

Now let the increments $B_i$ be independent binomials with two trials and bias p in a fixed compact subinterval of $(0,1)$. Assume for this h that **every** path starting at the specified $b_0$ has no equal centers at dates separated by at least $L/5$. For all sufficiently large L,
$$
       \mathbb E\,2^{S/32-C_* m}\ \le\ C L^{-1/8}                  \tag{6}
$$
for fixed constants depending only on the bias range. This bound is also conditional on any past fixing $b_0$ subject to the same hypothesis.

Indeed some retained transition is in $[L/4,3L/4]$. Otherwise the interval between the last retained arrival before this band and the next departure after it would have the same center at both ends, with the start or end of the whole path used when needed. This contradicts the hypothesis. For a prescribed trace and final count, the event specifies the counts at $0,t_1,\ldots,t_m,L$. The binomial point bound on each disjoint segment bounds its probability by
$$
       C^{m+1} P^{-1/2},\qquad
       P=(1+t_1)(1+L-t_m)\prod_{j<m}(1+d_j).
$$
The formula includes the case $t_1=0$. We have $P\ge 2^S$ and $P\ge L^2/16$ by grouping the lengths on either side of a middle transition and using $\prod(1+x_i)\ge1+\sum x_i$. Therefore the probability is at most $C^{m+1}L^{-3/4}2^{-S/8}$.

Take $\eta=1/32$ in (3). For **each** final count the Kraft sum of $2^{-C_\eta m-\eta S}$ over distinct traces is at most one. Consequently, taking $C_*$ large enough, for each integer v,
$$
  \mathbb E\left[2^{2(S/32-C_*m)}1_{b_L=v}\right]
                        \le C L^{-3/4}.
$$
The same bound holds with the exponent undoubled by the same sum. For $|v-b_0-2pL|\le L^{3/5}$ use the undoubled estimate and sum, giving $O(L^{-3/20})$. Over all v the doubled estimate sums to $O(L^{1/4})$. On the omitted tail apply Cauchy–Schwarz with this second moment and the binomial bound $O(\exp(-c L^{1/5}))$ on the probability of that tail. This proves (6).

The order of conditioning is important. A list selected by loop erasure need not give stopping times. The probability calculation asks for fixed counts at fixed dates for **each possible trace** and then sums with the code bound. It does not model the erased walk as a fresh binomial process.

[sc]: https://github.com/GettysburgResearch/collatz/blob/38e099e37705d8034fb46dd2f848aefb5ed1349e/research/survival-mixing-20261220/SCALES.md
[lo]: https://github.com/GettysburgResearch/collatz/blob/38e099e37705d8034fb46dd2f848aefb5ed1349e/research/survival-mixing-20261220/LONG.md
