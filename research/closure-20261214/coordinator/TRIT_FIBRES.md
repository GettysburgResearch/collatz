# The complementary threshold on the inverse tree of every positive unit

**Proposed written theorem with research inputs.** Condition a fair affine word at one specified ternary integer. There is a sharp threshold for how much of the word can be observed independently on the tail. At every positive ordinary integer prime to three it is
$$
                     1-\tfrac12\log_2 3
                            =0.207518\ldots
$$
bits per letter. The [real threshold](FIBRES.md) at the **same** integer is $\tfrac12\log_2 3$. They sum to one. Both statements are at individual prescribed points, and the observations can come from arbitrarily many blocks. In particular, one may condition on the complete trit expansion, then couple one out of every five **individual parity bits** on the inverse trajectory to fair independent bits, with only finitely many discrepancies almost surely.

**Scope relative to [PR 238, REMOTE_CLOCKS](https://github.com/GettysburgResearch/collatz/blob/68a0d5c036e57c43e157c8f86d32e7c326e78b4b/research/dual-trace-20261213/occupation/REMOTE_CLOCKS.md).** That note already gives both thresholds, including the equality case, and the eventual coupling for marks which determine the count and have a same-mark pair with adjacent numerators. It also covers the natural precursor law. The extension here removes **both restrictions on the mark**. For example the subset of positions to observe can be periodic with no two adjacent positions hidden. The real-side version also treats shrinking intervals uniformly. The restricted-mark proof and the threshold phenomenon should be credited to that earlier note.

For an inverse word constrained to the strict barrier there is an arbitrary power rate, uniform over all ternary units. For an unrestricted word there is a second, arithmetic term, which we isolate. We do not bound that term uniformly as the ordinary target increases. The theorem does not give a coupling at one exceptional path of probability zero.

Inputs are [PR 231, PRESSURE][p] and the orthogonality calculation in [AC §2][a], and [PR 231, TERNARY_TRACE][t] with the dependencies of those notes. The arbitrary observations use the residue refinement of [FIBRES §2](FIBRES.md). The step to a **pointwise** ternary statement uses the strict barrier to allow simultaneous averaging over all unused trits.

[p]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/PRESSURE.md
[a]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/AC.md
[t]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md

## 1. Which law on inverse paths?

Use the fair bits and affine convention of FIBRES and the ternary limit Z of the same series. At a trit integer y write
$$
  \rho_m(y)=3^m\Pr(Z\equiv y\bmod 3^m),\quad H(y)=\lim_m\rho_m(y).
$$
For $w=e_1\ldots e_t$, let $q=Q_t(w)$ be the number of ones,
$B_w=C_w/2^t$, $A_w=3^q2^{-t}$ and
$y_w=(y-B_w)/A_w$. A legal word means $y_w\in\mathbb Z_3$, a condition on q trits. At $0<H(y)<\infty$ the limiting conditional probability on cylinders is
$$
                      P_y(w)=\frac{A_w H(y_w)}{H(y)}
                                     \quad(w\text{ legal}),          \tag{1}
$$
zero otherwise. Indeed at finite depth $m>q$ the numerator before division by $\rho_m(y)$ is $A_w\rho_{m-q}(y_w)$. By [TERNARY_TRACE][t] all **positive ordinary units** have finite positive H. On such a tree the successive states are actual positive integer predecessors under $T(2v)=v,\ T(2v+1)=3v+2$.

Write $\beta=22/35,\ D_t=22t-35Q_t$, and call a word strict if $D_s>0$ at all positive prefix lengths s. At each m take the measure
$$
      3^m\mathbf1_{\{Z\equiv y\bmod 3^m,\ 
                    \text{strict through the }m\text{-th one}\}}
                       \,d\Pr .
$$
Bits after that one remain free. We will verify its cylinder limit $V_y$, whose total mass is $\Lambda(y)\asymp\mathbf1_{3\nmid y}$ by [TERNARY_TRACE (4)][t]. Denote the corresponding probability for units by $P_y^+=V_y/\Lambda(y)$.

Use the block function $\psi$ on L consecutive bits, its fair law a, and the observation tail $\mathcal O_{\ge n}$ of FIBRES. Logs are binary. Put $\gamma=\log_2 3$ and $\mu=1-\gamma/2$.

**Result.** For $H(a)<L\mu$, with $H(a)$ here denoting Shannon entropy, uniformly in trit units y,
$$
    d_{\rm TV}\big({\cal L}_{P_y^+}(\mathcal O_{\ge n}),
                   a^{\otimes\mathbb N}\big)\ll_{\psi,B}(1+n)^{-B}
                                  \qquad(B>0).                     \tag{2}
$$
Moreover, at every $0<H(y)<\infty$,
$$
 \begin{split}
 d_{\rm TV}\big({\cal L}_{P_y}(\mathcal O_{\ge n}),
                   a^{\otimes\mathbb N}\big)
   &\ll_{\psi,B}(1+n)^{-B}\\
   &\quad +\frac1{H(y)}
      \sum_{\substack{w\ \mathrm{legal},\ |w|>n/2\\
                D_{|w|}=\min_{0\le j\le |w|}D_j}}
                       A_w\Lambda(y_w) =o_y(1).
 \end{split}                                                       \tag{3}
$$
In both cases one can couple the observations with the reference product law to agree eventually, by the tail matching of [FIBRES §3](FIBRES.md). At or above the threshold $H(a)\ge L\mu$, every such observed tail is mutually singular to the product law. Equality can occur, as shown in §5.

## 2. Integrated variation with the full observation retained

For a fixed observation sequence $\omega$ let $g_{\omega,m}$ be the ternary cylinder density of Z at depth m conditioned on that sequence under fair bits. In the lower entropy case,
$$
          \mathbb E_\omega\|g_{\omega,m+1}-g_{\omega,m}\|_1
                                     \ll_{\psi,B}(1+m)^{-B}         \tag{4}
$$
for every B, using probability Haar on $\mathbb Z_3$.

Use the refinement in FIBRES §2 with the same notation $l=KL,\ M=2^l$, revealing the whole list of K labels, the total grade q and one residue modulo a **fixed** difference $\Delta$ from a shorter cell. The scaled digit lists have expected log size at least
$$
                       l-KH(a)-\log(l+1)-\log\Delta.
$$
This exceeds $l\gamma/2+2$ for sufficiently large K. When q is zero the sole digit is zero. The adjacent pair from that construction occurs in one cell. Subdivide that cell by whether the scaled digit is in the pair, retaining all other lists as before. On the pair subcell take a singleton base list consisting of its smaller element and add the independent uniform displacement in $\{0,1\}$. This costs at most two bits of mean log size in all, including the subdivision. Thus [PRESSURE (1)–(3)][p] apply. The extra squared mask on that subcell is $\cos^2(\pi x)$, which is one only at zero modulo one, and all other extra masks are one.

At the refined clocks $\xi$ the original ternary variable is a known translation of $\Delta$ times the rescaled series. For that series the change in cylinder density from $(j-1)$ blocks' total grade to j blocks' total grade has squared $L^2$ norm equal to the primitive sum with reversed clocks of [AC (3)][a]. Its $2/q_0$ moment in the norm is smaller than any inverse power of j for some fixed $q_0\ge2$, by PRESSURE and iid reversal. The $L^1$ change has the same estimate in first moment, by the bound two and interpolation. Sum from $\lfloor m/l\rfloor$ blocks onwards. The earlier approximation uses at most m trits, so contraction under projection to m trits gives (4) for the rescaled variable at the refined clocks. Undoing the scale changes precision by at most $v_3(\Delta)$ and preserves the $L^1$ distance at corresponding levels. Undoing the translation preserves the distance. Finally forget the refinements by convexity. This proves (4), also with an incomplete first block of observations, even if the remaining initial bits of that block are all exposed. Such a prefix changes the trit precision by at most L.

## 3. From an integral to a single trit address

For $m$ large choose
$$
         t=t_m=\lfloor1.588m\rfloor,\qquad \gamma<1.588<1/\beta .
$$
First impose strictness only through t bits. For a legal strict prefix w of length t put $R=2^t3^{-q}$. It satisfies
$$
         q<\beta t,\qquad m-q\gg m,\qquad
           R/3^{m+1-q}=2^t/3^{m+1}\gg1 .                         \tag{5}
$$
These inequalities have fixed positive margins asymptotically. Use one sufficiently large ordinary representative of y to compute all trits needed. At fixed $(t,q)$ the lifted values $y_w$ are distinct positive integers in an interval of length $O(R)$, since strictness gives
$0\le B_w\le \frac12\sum_{j\ge0}(3^\beta/2)^j$.
Distinctness follows from the digit formula. Thus on each residue class modulo $3^{m+1-q}$ the total weight $A_w=1/R$ of this list is $O(3^{-(m+1-q)})$ by (5).

Compare the measures on the **entire** observation sequence for trit depths m and $m+1$, with that same prefix length t and strictness only to t. Their contributions at w have residual densities $g_{\omega,m-q}(y_w)$ and $g_{\omega,m+1-q}(y_w)$ weighted by $A_w$. The full observed tape is obtained from w and the residual observations, revealing the incomplete first block if needed. Therefore their TV difference is bounded by
$$
         \sum_q\sum_{w:\ Q_t=q} A_w\,
           \mathbb E_\omega |g_{\omega,m+1-q}(y_w)
                                  -g_{\omega,m-q}(y_w)|.
$$
Here and below sums over w use the indicated legality and strictness. The residue count, (4) and $m-q\gg m$ make this $O_{\psi,B}((1+m)^{-B})$ for every B.

We verify the cost of restoring the full strict test. At a first violation s after t and by the m-th one, $-13\le D_s\le0$, $q=Q_s\le m$, $s\le m/\beta$. The last bit is one. At that $(s,q)$ the lifted values $y_w$ still lie in an interval of length $O(R)$ for $R=2^s3^{-q}$, since each proper prefix was strict. Their total weight is **exponentially small** in s. Indeed the forward path from $y_w$ has high odd count on its initial $b=\lfloor\epsilon s\rfloor$ bits, since the reverse prefix of length $s-b$ was strict and the total score is nonpositive. So this count is at least $\beta b$. At most $O(R e^{-c b}+2^b)$ integers in the interval qualify by the parity dictionary and the binomial bound. Choose fixed $\epsilon>0$ small enough that $2^b/R$ decays exponentially, using $q\le\beta s+1$.

The weights still give a bounded density over residues modulo $3^{m-q}$, since $s>t$. The required mass includes the factor $\rho_{m-q}(y_w)$, not just the weight. Hölder with the uniform $L^{1+\delta}$ estimate of [AC (1)][a] and the exponential bound on total weight still gives exponential decay. Sum over the $O(m)$ possible s and boundedly many q per s. This argument works for either depth m or $m+1$ with the same t. Therefore the original strict measures at successive depths differ on the entire observed tape by less than any inverse power. The same proof keeps any prescribed finite prefix of bits once $t_m$ exceeds its length, as that is a function of w. It gives cylinder convergence on the full bit space, and TV convergence on the observation space with the asserted power rates.

## 4. Tail independence and the arithmetic remainder

For (2) approximate the strict limit by the depth $m=\lfloor n/16\rfloor$ construction just proved. The error is smaller than every inverse power of n. Discard the event of fewer than m ones by bit n. Even after multiplying by $3^m$, its probability is exponentially small by the binomial bound. The remaining legality and strict tests depend only on the first n bits, so the observed tail has its original product law times the remaining mass. Normalize by the uniform lower bound on $\Lambda$ at units. This proves (2). The same reasoning works at any fixed offset of the blocks. One may keep the bounded initial incomplete block in the TV argument of §3, then ignore it on the tail.

By [TERNARY_TRACE (5)–(8)][t], cutting at the last minimum of D gives
$$
      H(y)=\sum_{w:\ D_{|w|}=\min_{j\le|w|}D_j} A_w\Lambda(y_w).
$$
Here only legal words are included and the empty word is allowed. The same mixture, prefixing w to the strict law at $y_w$ and dividing by $H(y)$, gives $P_y$. Indeed the finite trit test at depth m has this exact cut at or before the m-th one, with the strict part tested through the remaining grade. The total sum of the legal minimum weights $A_w$ is finite by (7) there, and strict finite masses are bounded uniformly. Pass to cylinders by dominated convergence. Alternatively, convergence of all the finite mixture weights and their sum suffices. The fixed-alignment version of (2) applies beyond each cut of length at most $n/2$. This gives (3) with the stated remainder. For arbitrary units with $H(y)=\infty$ we assert only the strict law.

## 5. A joint coupling and singularity even at equality

The strict and unrestricted lower-entropy conclusions have a useful consequence **before** proving the upper bound. For any fixed L record the histogram of all $2^L$ L-bit words in a superblock of K consecutive such words. Its entropy is at most $2^L\log(K+1)<\mu KL$ for K sufficiently large. Thus at any of the indicated targets and under either law the histograms can be coupled to the histograms of a fair tape to agree eventually. For any finite list of real functions of the L-bit words the cumulative sums along successive blocks then differ from those on that same reference tape by an almost surely bounded amount, simultaneously for all dates. In particular this applies to q and to the self-information under the proposed observation law, together. The order inside each superblock can still differ.

On any positive-mass prefix w of length t under either limit law P we have
$$
                         P(w)\gg_y 2^{-t}3^{Q_t(w)}.                \tag{6}
$$
For $P_y$ use (1) and $H(y_w)\ge\Lambda(y_w)$ on units. For $P_y^+$ require w itself to be strict and append a strict suffix from its endpoint. This gives at least $A_w\Lambda(y_w)/\Lambda(y)$ by finite truncation and passage to the limit. In both cases an endpoint divisible by three permits no further one, so has zero cylinder mass in the limit.

Let $W_i$ be successive L-bit words. The log likelihood ratio at a sampled list of observations through block j, relative to the fair observation law, is bounded **below** by
$$
           \sum_{i=1}^j\left[
               -\log a(\psi(W_i))-L+\gamma q(W_i)\right]-O_y(1).    \tag{7}
$$
This follows by retaining the actual bit cylinder in its observation event. Deleting any fixed number of initial observations changes the lower bound by a bounded amount. Under the histogram coupling the sum is within a random bounded amount of the analogous iid sum of mean $j(H(a)-L\mu)$. For strictly positive drift use the strong law. At zero drift use the law of the iterated logarithm. The variance is positive since the all-one word makes the summand strictly positive. Thus the likelihood ratio has infinite limsup almost surely under the projected limit law. Under the reference law it is a nonnegative mean-one martingale and converges to a finite limit almost surely. This proves singularity.

Equality really is needed on this side. At $L=12$ partition the 4096 bit words into cells of sizes
$$
          2187\ (1\text{ cell}),\quad729\ (2),\quad
          9\ (8),\quad 3\ (125),\quad 1\ (4).
$$
The sum of the cell sizes times their base-three logarithms is $24576=6\cdot4096$. Thus $H(a)=12-6\gamma$ exactly. The finite arithmetic is included in [fibre_check.py](fibre_check.py).

## 6. What the projections miss

Every fixed positive odd ternary unit x gives two conditional word laws, one at $R=x$ and one at $Z=x$. In **either** law all fixed-block statistics on disjoint words satisfy the fair joint limit theorems just described, by using large superblocks. This does not license using independent bits for the simultaneous constraints. For example a legal prefix w at x has
$$
                  x-B_w=A_w x_w,\qquad x_w\in\mathbb N_{>0}.
$$
A simultaneous real lift to x therefore requires the exact **remaining real coordinate** $x_w$. The conditioning is now on a moving positive integer instead of a typical residual real value. For the unrestricted trit law the duration of the initial minimum in (3) can likewise depend on the target. Neither difficulty is removed by fixing the entropy of the projection.
