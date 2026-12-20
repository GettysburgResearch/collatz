# Relative mixing through a small linear fraction

**PROPOSED written theorem.** This improves [Predict](PREDICT.md) for growth survivors and [Long](LONG.md) for the tilted experiment. The improvement comes from paying for **where** the nonzero carries occur, using [Gaps](GAPS.md). The errors here are relative to a cell of the uniform law. In particular they can estimate the probability of a specified rare word from both sides.

## 1. Laws and quantifiers

Use $T(2u)=u,\ T(2u+1)=3u+2$, $p=\log_3 2,\ \lambda=\log_2 3,\ H=h_2(p)$. For $X\in[0,2^n)$ let $w$ be the first $n$ shortcut parities and $Y=T^nX$. Use these variables
$$
      V=\left(\lfloor 2^b X/2^n\rfloor,\ Y\bmod 2^s,\ X\bmod3^K\right),
      \qquad M=2^{b+s}3^K.
$$
The binary residue of $Y$ may equivalently be its first $s$ successive parities, by the parity bijection. Write $Z$ for the record in [Log](LOG.md), revealing all of $w$ except the orientations of mixed pairs in the middle pairing interval. In that interval keep pair sums and any unpaired letter. A positive word means $\lambda Q_i-i>0$ for each nonempty prefix, $Q_i$ its number of ones.

For every fixed $A>0$ there is a constant $\delta_A>0$ so that for all sufficiently large $n$ and $\log_2 M\le\delta_A n$,
$$
   \boxed{\quad
       \sum_z\max_v
         \big|M\Pr(Z=z,V=v)-\Pr(Z=z)\big|\ll_A n^{-A}.
    \quad}                                                       \tag{1}
$$
This holds for each of the following distributions.

1. The tilted experiment, with independent Bernoulli-$p$ parities selecting their unique $X$ below $2^n$.
2. Uniform counting on all positive length-$n$ words.
3. Uniform counting on $G_n$, the positive integers below $2^n$ satisfying $T^i X>X$ through $1\le i\le n$.

In particular (1) holds for **every** $\log M=o(n)$ with an error smaller than each fixed inverse power. The maximum is inside the sum, so a cell can be chosen after seeing the record. The estimate averages over the record, with no uniformity asserted for any single fixed record. For growth, one may use weak growth and exclude 1.

The proof uses the [Subspace Theorem cited in Scales](SCALES.md), so large-$n$ thresholds are ineffective. The boundary for a fixed error exponent is a sufficiently small **positive constant fraction**. We make no claim about the size of that fraction in practice. Parts 1–3 above do not use other research branches as unproved inputs.

## 2. A deterministic partition function

Take a band of $\gg n$ consecutive pairs in the middle interval, and suppose the number of ones when the band starts is $\ge c_0 n$, for some fixed $c_0>0$. Pair start positions are denoted $t_i$ with $t_{i+1}-t_i=2$. Fix the starting count and use independent Bernoulli-$p$ pairs in this band. The [Gaps](GAPS.md) coordinates are
$$
   a_i=n+s-t_i,\qquad b_i=1+K+Q_{t_i},\qquad
   g_i(h)=[h2^{-a_i}]_{3^{b_i}}^{\rm centered}.
$$
For fixed pair sums write $\mathcal K_h$ for the gap cost called $K$ in Gaps. The letter $K$ in this note is reserved for trit precision. For any fixed $\sigma>0$ and all $r\le c_\sigma n$ for a sufficiently small constant $c_\sigma>0$, we have
$$
               \sum_{0<|h|\le 2^r} e^{-\sigma \mathcal K_h}
                                     \ll_\sigma (n+1)^{C_\sigma}. \tag{2}
$$
Here $r$ may be taken integral. Constants can depend on $c_0$ and the minimum band length as fractions of $n$. We assume $K,s\le n$.

To prove this, put $L=r+10$. As in [Long §§2–3](LONG.md), for any fixed $J$ there are $J$ disjoint windows each of $L$ transitions where the carry list uniquely identifies $h$ in $|h|\le2^r$. We recall the uniformity needed. A bad ending $i$ admits integers $U,d$ with
$$
  0<|d|\le2^{r+1},\quad 2^{a_i+2L}\mid U,\quad
  3^{b_i}\mid U-d,\quad |U|\le 2^{a_i}3^{b_i}.
$$
Here $U=0$ is impossible by $c_\sigma$ small. On a whole bad interval $U_i/d_i$ is constant by the adjacent determinant bound in Long. From its first date $i$ to last $j$, the product of forms of Long §2 on $(U_j,d_j)$ is at most $2^{-2(j-i)-2L+2r+2}$, while height is at most $2^{O(n)}$. Thus no interval of length $\eta n$ can be entirely bad for any fixed $\eta>0$ and large enough $n$, as the exceptional lines cannot have $|U_j/d_j|\to\infty$. This permits the stated choice of windows for fixed $J$, shrinking $c_\sigma$ so they fit. Matching lists give $\Delta g_j=4^L\Delta g_{j-L}$, so two distinct frequencies sharing one list contradict goodness. These choices use only the sums and parameters.

For a list of $L$ carries encode the signs and sizes of its $l$ nonzero entries and all gap lengths including both boundary gaps, with cost
$$
      k=l+1+\sum_{\rm all\ gaps}\log(1+\text{length}).
$$
For $\nu$ sufficiently large the sum of $e^{-\nu k}$ over all finite lists is bounded. An upper bound is
$$
      \sum_{l\ge0}12^l\left(e^{-\nu}
                    \sum_{d\ge0}(1+d)^{-\nu}\right)^{l+1}<\infty .
$$
Cutting a long zero gap into many windows could multiply its cost. For the $J$ windows, ignoring their boundary gaps, all interior gap costs sum to at most the full gap sum. Including the boundary gaps gives
$$
     \sum_{u=1}^J k_{u,h}\le \mathcal K_h+J(1+2\log(n+1)).
$$
Applying Hölder with powers $J$ across the windows, using injectivity and the last geometric series with $\nu=J\sigma$, proves (2).

## 3. Summable Fourier errors

Use
$$
       F_h=\prod_{i:\ D_i=1}|\cos(\pi g_i(h)/3^{b_i})|
$$
in a band, a function of the pair sums. This is at most the factor $F$ in Gaps. Choose $\sigma=\alpha/2$ with $\alpha$ from Gaps (1). Equations (1) there and (2) here will be used with their polynomial losses.

First, for every fixed $D>0$, by restricting $r\le c_D n$ if necessary we have
$$
       \sup_{0<|h|\le2^r}\mathbf E F_h \ll_D n^{-D}.              \tag{3}
$$
This extends [Scales (1)](SCALES.md) to the needed heights. Here is the change in detail. The number of fixed macroscopic subdivisions used in Scales §4 is chosen in terms of $D$ and the desired multiple of $\log n$ active mixed pairs, before choosing $c_D$. In each frozen half the first and last long runs on a good scale have dates separated by at least $\eta_D n$ for a fixed $\eta_D>0$. They cannot have a common arithmetic center. In Scales §1 the product bound on $(U,h)$ is at most $2^{r-2\eta_D n}/100$, exponentially small after taking $c_D<\eta_D$. The height is $2^{O(n)}$ since $K,s\le n$, and $|U/h|\to\infty$ for $c_D$ small. Also $U=0$ is impossible by the starting count restriction. This is the only use there of polynomially bounded frequencies or logarithmic precision. The shift comparison, dyadic packing and binomial amplification are unchanged, uniformly over the starting count. Apply the mixed-pair bound with a sufficiently large multiple of $\log n$ for the factor $\cos(\pi/100)$. This proves (3). No union over the exponentially many frequencies is made here.

By Cauchy–Schwarz,
$$
  \mathbf E[F_h e^{\sigma\mathcal K_h}]
    \le(\mathbf E F_h)^{1/2}(\mathbf E[F_h e^{\alpha\mathcal K_h}])^{1/2}
    \ll_D n^{-D}
$$
for any fixed $D$ by increasing the exponent in (3). For **any** event $E$ on pair sums, another application gives
$$
 \sum_{0<|h|\le2^r}(\mathbf E[F_h1_E])^2
 \le\sum_{0<|h|\le2^r}\mathbf E[F_h e^{\sigma\mathcal K_h}]
                   \ \mathbf E[e^{-\sigma\mathcal K_h}]
                                \ll_D n^{-D},                    \tag{4}
$$
where we used $F_h\le1$ and summed by (2), again increasing the exponent first. Thus the single-frequency saving beats the polynomial for **the entire sum**. Choose the constants in order, first Gaps, then (2), then the desired exponent and (3), finally the small allowed frequency fraction.

Take two consecutive such bands. Fix the outer past up to their start, with sufficient count. Split by the total count of band one, so the entry count of band two is fixed. For each choice apply (4) with that count event in band one and no restriction in band two. Independence of the fresh pairs and Cauchy–Schwarz in frequency, followed by summation over at most $n+1$ counts, give
$$
       \sum_{0<|h|\le2^r} \mathbf E[F_h^{(1)} F_h^{(2)}]
                              \ll_D n^{-D}.                      \tag{5}
$$
This is conditional on the outer past, uniformly over it. If the needed count at entry fails with exponentially small probability, the crude cost of the missing paths in (5) is still exponentially small after shrinking the frequency fraction. The bound is valid for two bands of any fixed positive fractional widths inside the original pairing interval. Their widths can affect the final fraction.

## 4. Decoding a small cell

For now all symbols have the tilted law. Let $Z'$ retain every letter except mixed orientations in the two bands, retaining all pair sums. For total count $q$ and affine numerator $D(w)$ use the phase
$$
     \theta=[2^{-(n+s)}D(w)]_{3^{q+K}}/3^{q+K}\ \in[0,1).
$$
The orientation identity of [the first note §3](Collatz-Mixing-After-Survival.md) gives conditional Fourier modulus $F_h^{(1)}F_h^{(2)}$. The $M$ equal cells encode the triple in a permutation determined by $q$, up to the shift $R(w)/(M_0 2^n)$ with $M_0=2^s3^K$. Indeed $M_0\theta=(X+R(w))/2^n+d$ with $d\bmod M_0$ specified by the two residues. The universal bound $R(w)<2^{n-q}$ in Long §5 shows that the shift is exponentially small relative to $1/M$ on the good initial count event.

For clarity, to get relative rather than absolute precision, fix $D$ and take $\eta=n^{-D-3}/M$. Expand and contract each cell at its two ends by $2\eta$, then convolve with the normalized Fejér kernel of order $L=\lceil M^2n^{2D+10}\rceil$. This kernel has integral one and mass $O(1/(L\eta))$ outside circular distance $\eta$, by its elementary sine formula. Adding or subtracting this tail yields upper and lower polynomials for the actual shifted event pointwise, even though the shift may depend on the hidden orientations. Their constant coefficients differ from $1/M$ by $O(\eta)$, and nonconstant coefficients have modulus $O(1/M)$. The case $M=1$ is trivial. Choose $\delta_A$ small enough for (5) through $r=\lceil\log_2 L\rceil$. It follows that
$$
 \mathbf E\max_v |M\Pr(V=v\mid Z')-1|\ll_D n^{-D}.              \tag{6}
$$
The very small entry count exception costs at most $M$ times its probability. This proves the tilted case on forgetting information. It also proves (6) with a fixed earlier prefix, arbitrary suffix and independent critical pairs just on the bands, provided the prescribed entry count is large enough. The only needed input on the conditional orientations is that each mixed orientation is independent and fair.

## 5. The positivity restriction

A direct removal of a set of probability $n^{-D}$ can be disastrous for a cell of mass $1/M$. We include details of the disposal of this error.

Use the clean-window construction in [Log §2](LOG.md) with as many fixed windows as needed in terms of the desired accuracy. Selection depends only on $Z$. On an admitted record with a selected clean window, retain every orientation outside two consecutive bands inside the inner part of that window. For each fixed window use (6) unconditionally with that refinement of the record, then restrict to the appropriate records. Positivity for those records is independent of both bands' hidden orientations. The weight converting tilted probability to word count is $2^{Hn}\rho^{S_n/\lambda}$ with $\rho=(1-p)/p$, at most $2^{Hn}$ on positive words. Their total number is $\asymp 2^{Hn}n^{-3/2}$. These polynomial losses are harmless.

For paths with **no** clean window, the same argument requires an enlarged exceptional set readable from pair sums. Discard high terminal scores $S_n>C\log n$ by their small weight, using (6) on the whole pairing interval and the fact that $S_n$ is known. On the remaining positive paths without a clean window every fixed window has a low pair start. Impose this, $0<S_n\le C\log n$, and positivity only at the recorded dates outside the pairing interval and at all pair boundaries inside. This enlarged event is $Z$-measurable and all its paths stay above $-2$ at all dates. The ballot estimate of Log §2 with initial height increased by two gives tilted probability $O_D(n^{-D})$ for arbitrarily large fixed $D$ on taking enough windows. More explicitly, fixing one low start per window leaves segments of length $\gg n$ each with probability $O(n^{-3/2}(1+\log n)^3)$ by the ballot bound with an endpoint range of logarithmic length, and $J$ windows cost at most $n^J$ choices. Apply (6) on the whole pairing interval to this **enlarged** event. Even weighted by $M$ the sum over records of the largest joint cell masses on this event is $O_D(n^{-D})$. The same therefore holds for the original positive subset. This argument uses only an upper bound on exceptional contributions.

Finally the discrepancy between positivity and ordinary growth involves only $X<2^{0.8n}$ for all large $n$ by [the first note §2](Collatz-Mixing-After-Survival.md). Its exponentially small relative size can absorb the factor $M$. Shrink $\delta_A$ once more. This finishes (1).

## 6. Consequences

For a uniform strict survivor the next $s$ parities, the top $b$ input bits and $K$ low trits admit a single maximal coupling to **independent uniform** variables independent of the record, failing with probability $O_A(n^{-A})$ in the stated range. The stronger cell estimate remains valid when any one triple is chosen based on the record. On taking just the all-zero leading cell at length $t=n+k$ we get
$$
    |G(t;n)|=2^{-k}|G_t|(1+O_A(t^{-A}))\quad(k\le\delta_A t).
$$
Thus for diverging sublinear $k$ the extra cost is exactly $(1-H+o(1))k$ bits. At a sufficiently small fixed proportional extension the exponential rate is also exact. The same conclusion holds for any one prescribed high input cell of that length. This proof alone does not handle an unrestricted smallest-ancestor condition. The issue there is making the exceptional events small **relative** to the cell.
