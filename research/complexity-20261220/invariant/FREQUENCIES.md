# Square-root frequency lists for the entire critical landing

**PROPOSED, source-qualified.** This sharpens the list in [RECODING §4](RECODING.md). We adapt [PR 237, ENTROPY §§2–3][E], written for a weighted terminal parity, to an arbitrary function of the **integer landing** and the count. A new issue is that a translation on a suffix after rescaling by the current slope can wrap the actual real interval, even though it is correct in the binary residues. At critical depth, the cost of excluding the prefixes that cause this problem is summable on the scale needed for the code. A lower bound uses the actual unused digits at first crossing. The only joining input is [PR 222 (1)][M], as in RECODING.

## 1. Upper and lower list bounds

Use the notation of [TRANSITION §1](TRANSITION.md) for integers
$$
        n=2d+s\sqrt{2d}+o(\sqrt d),\quad N=2^n,\qquad
        U(m)=(Y_d(m),Q_n(m/3^d)),\qquad N\le m<2N .
$$
The Fourier transform is on $m-N\bmod N$, with probability normalization. For a table G on the output pair, taking values of norm at most one in a Hilbert space, put
$$
       p_G(k)=\|\widehat{G(U)}(k)\|^2 .
$$
We use the complexification for real-valued spaces. Write $\Phi$ for the standard normal cdf.

**Upper.** For every $\epsilon>0$ there is one list of size at most $2^{O_s(\sqrt n/\epsilon)}$ with
$$
                       \sum_{k\text{ off list}} p_G(k)\le\epsilon    \tag{1}
$$
simultaneously for all G. If G has pointwise norm one, its frequency law has Shannon entropy $O_s(\sqrt n)$ bits. Only $|n-2d|\le C\sqrt n$ is needed for these bounds, with constants depending on C.

**Lower.** For the vector-valued table $G(U)=\mathbf e_{Y_d}$ of distinct orthonormal vectors indexed by the landing, for each $c\ge0$,
$$
          \limsup_{n\to\infty}\,
                 \sup_{|L|\le 2^{c\sqrt n+o(\sqrt n)}}
                       \sum_{k\in L}p_G(k)\le\Phi(c-s).              \tag{2}
$$
The same holds for the full pair vectors $\mathbf e_U$. Here an arbitrary deterministic error sequence $o(\sqrt n)$ in the size bound can be fixed in advance. There also exists a single choice of scalar signs $g(y)\in\{-1,1\}$ depending only on the odd landing y with (2) for $G(U)=g(Y_d)$ along the specified sequence. Thus (1) has the right exponent even among scalar tables at fixed error $\epsilon<\Phi(s)$. This last lower bound allows arbitrary signs, with **no invariance imposed**.

In particular for these examples, writing $Z\sim N(0,1)$,
$$
         \liminf_{n\to\infty}\frac{\mathsf H(p_G)}{\sqrt n}
                              \ \ge\ \mathbb E (s+Z)_+ .           \tag{3}
$$
Indeed, for a frequency drawn from $p_G$, the frequencies of surprise $-\log_2 p_G(k)\le c\sqrt n$ number at most $2^{c\sqrt n}$. Integrate the complementary probabilities over $c\ge0$ and apply Fatou. At exact centering the lower bound is $1/\sqrt{2\pi}$.

## 2. The conditional frequency law

For the upper bound first augment G by one extra coordinate $\sqrt{1-\|G\|^2}$ so its pointwise norm is one. At any frequency the squared norm can only increase. For each $0\le i\le n$ condition on the low $t=n-i$ bits a of $m-N$ and write
$$
           m=N+a+2^t v,\quad 0\le v<2^i,\quad
           q=Q_t(m/3^d),\quad u=3^{q-d}v\bmod 2^i.
$$
The count q is fixed by a. Use u as the cyclic coordinate of the conditional input. Let $p_{i,a}$ be the squared Fourier norm law in u for this table with prefix a, using centered representatives $-2^{i-1}<h\le2^{i-1}$ (at $i=0$ only zero). At $i=n$ conversion of h back to the original frequency is multiplication by $3^{-d}\bmod 2^n$.

There is a coupling of these laws, choosing a uniform prefix of length $n-i$ at each level i along the same nested prefixes and a frequency $h_i$ of conditional law $p_{i,a}$, with
$$
                    h_{i+1}\equiv 3^{b_i}h_i\pmod{2^i},\qquad
                    b_i\in\{0,1\}.                                \tag{4}
$$
Indeed from level $i+1$ to its two children expose the bit $\eta\in\{0,1\}$ of the remaining v, so $v=\eta+2v'$. If the parent's grade is q and the new departure is b, the new coordinate is $u'=3^{q+b-d}v'\bmod 2^i$. The parent coordinate is then
$$
                  u=3^{q-d}\eta+2\cdot3^{-b}u'\pmod{2^{i+1}} .
$$
The two parent coefficients above a frequency modulo $2^i$ differ by the sign on the $\eta=1$ contribution. Summing squared norms cancels cross terms, so the projected probability is the equal mixture of the child probabilities multiplied in frequency by $3^b$. This proves (4) by recursively selecting a uniform child, generating its coupled path and taking the conditional lift at the parent. This assertion conditions on the current prefix at each level, with no claim after conditioning on all the other prefixes.

## 3. Translation after the prefix

For every integer $A\ge1$ and $1\le i\le n$,
$$
   \Pr\left\{\left\|\frac{h_i}{2^i}\right\|_{\mathbb R/\mathbb Z}
                          \ge 2^{-A}\right\}
             \ll_s \sqrt{A/i}+\exp(-c_0 i^2/n)                    \tag{5}
$$
with absolute $c_0>0$. First restrict to
$$
                       .45i\le d-q\le .55i.                       \tag{6}
$$
The cost averaged over prefixes is $O_s(\exp(-c_0 i^2/n))$ since q has law $\mathrm{Bin}(n-i,1/2)$ and $|d-n/2|=O_s(\sqrt n)$. For $i\ll_s\sqrt n$ use the trivial bound, adjusting the implied constant.

On any retained prefix let $1\le a'\le2^A$ and translate u by $a'$ cyclically. This translates v by $a'3^{d-q}$ cyclically. Outside a wrapping event of cost at most
$$
               \min(1,2^{A-(1-.55\log_2 3)i})\ll\sqrt{A/i},
$$
the actual state at date t has increased by the integer $a'$. Indeed the input increment is $2^t a'3^{-q}$, and its first t departures are unchanged. The initial unshifted state at date t is uniform in its next i binary digits, by its slope $3^{q-d}$. We can therefore compare without wrapping and add the above cost, even if the wrapped points are correlated with later events.

We record the $O(\sqrt{A/i})$ probability of failing to merge with equal grades in $\lfloor i/3\rfloor$ further shortcuts. One can use the integer translation survival bound of [PR 237, ENTROPY §1][E]. Here is also a derivation from [RECODING (3)](RECODING.md). Use $H=100(A+1)$ initial steps. The case $H>i/10$ is trivial at the claimed cost. Otherwise the two counts $g_1,g_2$ over H have expected absolute difference at most $\sqrt H$. Set $e=|g_1-g_2|$ and let I denote the two intercepts. As in [RECODING (5)](RECODING.md) the higher-grade state is $3^e$ times the lower plus an integer c. Its magnitude is at most
$$
               a'3^{\max(g_1,g_2)}2^{-H}
                             +I_1+I_2+3^e(I_1+I_2).
$$
Here $\mathbb E\log(2+I_j)=O(1)$ by square-root contraction. Also
$$
  \mathbb E\log_2(1+a'3^{\max(g_1,g_2)}2^{-H})=O(\sqrt H)
$$
by $A+H(\log_2 3/2-1)<0$ and the two marginal standard deviation bounds. Consequently $\mathbb E(e+\log(2+|c|))\ll\sqrt H$. Conditional on the H-step prefixes the lower-grade state is uniform in its remaining binary digits. Apply RECODING (3) to the remaining $\lfloor i/3\rfloor-H$ steps and average. Since (6) precludes either d-th odd departure before then, merging by this date gives the same U. This proves the translation bound.

The squared difference of the two norm-one values is at most four on the exceptional set and zero elsewhere. Now use Parseval and average over $1\le a'\le 2^A$. On the frequency event in (5), the modulus of the average complex phase is at most $1/2$ by the geometric sum estimate. This gives (5).

## 4. Coding the projected path

We recall the interval code of [PR 237, ENTROPY §3][E] to check the extra error in (5). Call $[i,i+l]$ good if $h_{i+l}=3^b h_i$ as centered integers for some $0\le b\le l$. The congruence holds modulo $2^i$ by (4). If $|h_i|/2^i<2^{-2l-2}$ and $|h_{i+l}|/2^{i+l}<2^{-l-2}$ both sides have magnitude below $2^i/4$, hence agree. Thus the cost of a bad interval in probability is
$$
                 O_s\left(\sqrt{l/(i+1)}+e^{-c_0 i^2/n}\right).
$$
At $i=0$ use the trivial bound. Encode a flag for good or bad and, when good, a witnessing b in $\lceil\log_2(l+1)\rceil$ bits. When bad split into halves and recurse. On a bad singleton one can encode the exponent in (4) and the multiple of $2^i$ added, in a bounded number of bits since both representatives are centered. Start at $h_0=0$ and use dyadic intervals of decreasing lengths from the binary expansion of n. This prefix-free code determines $h_n$ without encoding the actual input prefixes.

At fixed dyadic length l the possible starts are multiples of l and the sum of bad probabilities over them is
$$
       O_s\left(1+\sqrt{n/l}+\sqrt n/l\right)
                              = O_s(\sqrt{n/l}).
$$
The number of visited intervals of length l is at most one plus twice the number of bad parents of length $2l$. Thus the expected total code length is at most a constant depending on s times
$$
                  \sum_{l\le n\ {\rm dyadic}}
                           (1+\log l)\sqrt{n/l}\ll\sqrt n .
$$
Kraft's inequality gives the entropy upper bound. Markov's inequality gives (1) by listing the decoded frequencies of all short codes, multiplied by $3^{-d}\bmod 2^n$. The list depends on the depths and error tolerance, not the table or any random choices.

## 5. The real landing uses the unspent binary digits

Take $a>0$ and let E be the event of the d-th odd departure by $n-\lceil a\sqrt n\rceil$. The fair count law gives $\Pr(E)\to\Phi(s-a)$. Conditional on stopping at date t in E and its input prefix, the state is a positive integer of the form
$$
                         v+C,\qquad 0\le v<2^{n-t}
$$
with v uniform, since the slope is exactly $3^{d-d}=1$. This is a complete interval, irrespective of the intercept C. Its odd part is $Y_d$. All possible states at such a date are at most $2^{O(n)}$ by direct iteration. For any fixed odd y there are therefore only $O(n)$ possible powers of two multiplying y. It follows that
$$
                     \sup_y\Pr(Y_d=y,E)\ll n2^{-a\sqrt n}.         \tag{7}
$$

For the orthonormal vector table, each Fourier coefficient of $1_E G$ has squared norm at most $\sum_y\Pr(Y_d=y,E)^2\ll n2^{-a\sqrt n}$ by (7). For the full pair the same proof uses the finer partition into output pairs. For $a>c$ the list in (2) therefore carries $o(1)$ squared mass of this part, and Parseval bounds the norm of the complementary part by $\sqrt{\Pr(E^c)}$. The triangle inequality and then $a\downarrow c$ prove (2).

Finally assign independent fair signs to the countable set of odd y. At any frequency the transform of $1_E g(Y_d)$ is a sum of independent signs with squared coefficient norms summing to $O(n2^{-a\sqrt n})$. The real and imaginary Hoeffding inequalities and a union bound over $2^n$ frequencies show that, except with summable probability, the largest squared modulus is $O(n^2 2^{-a\sqrt n})$. Apply Borel–Cantelli simultaneously for all positive rational a. The preceding comparison then gives (2) for a single fixed sign table for every c. This argument neither identifies the signs with a basin indicator nor supplies a nonconstant invariant labeling.

[E]: https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/trace/ENTROPY.md
[M]: https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md

For a stronger small-list lower bound specific to invariant labels and a finite check of the conditional projection identity, see [DIFFUSE §§1 and 8](DIFFUSE.md).
