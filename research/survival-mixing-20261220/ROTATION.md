# How far through a log octave does one orbit label persist?

**PROPOSED.** This combines the affine coupling in [Threshold](THRESHOLD.md) with the angular estimate of [PR 248, Single (3)][single]. We use the latter as a qualitative input and identify the limiting distribution, including the constant in the finest band. The ordinary progression and angular results of [PR 230, Flow][flow] and [Spectrum][oldspec] are relevant predecessors. We use the written inputs specified in Threshold and Single. Nothing here assumes Collatz or a critical count law after arrival.

## 1. Exact covariance on the circle

Let $f$ be a Boolean mark on the positive integers with ordinary mean $p$ such that $f(Tx)=f(x)$ above a fixed cutoff. One example is visiting a fixed positive target, another is failing to visit 1. Write
$$
 \gamma=\log_2 3,\qquad \rho=1-\gamma/2,\qquad c=\rho^{3/2},
 \qquad Rv=\{v+\gamma\},\qquad
 F_n(v)=f(\lfloor 2^{n+v}\rfloor)-p,\quad 0\le v<1 .
$$
For every sequence of integer shifts with $d/\sqrt n\to s\in\mathbb R$ we have
$$
 \boxed{\displaystyle
    \int_0^1 F_n(v)F_n(R^d v)\,dv\longrightarrow
      p(1-p)\,\operatorname{erfc}(c|s|).}                          \tag{1}
$$
Here $\operatorname{erfc}(x)=2\int_x^\infty e^{-u^2}\,du/\sqrt\pi$.
Use the **same octave** on both arms. The wrap count of the rotation matters to the factor $c$. We also prove a smoothing statement at intermediate scales used in [Spectrum](SPECTRUM.md).

If $f$ indicates reaching 1, the uncentered probability of a disagreement is thus asymptotic, in the sense of vanishing additive error, to $2p(1-p)\operatorname{erf}(c|s|)$. For $s\ne0$ its vanishing along a subsequence is equivalent to all positive integers reaching 1 under the density and positivity inputs in [Renewal §§6–7][renew]. This tests two unpadded launches of the same length at an arbitrary prescribed positive separation on the square root scale. At $s=0$ disagreement tends to zero for **every** mark here.

## 2. The unequal clocks

Take $d\ge0$ by symmetry and $v$ uniform. Set $X=\lfloor 2^{n+v}\rfloor$, $r=\lfloor v+d\gamma\rfloor$ and $Y=\lfloor 2^{n+R^dv}\rfloor$. At absolute date $j\ge r$ use
$$
       T^j X,\quad T^{j-r}Y,\qquad
       G_0(j)=Q_j(X),\quad G_1(j)=d+Q_{j-r}(Y).
$$
For $0<\lambda<1$ put $B=\lfloor\lambda n\rfloor$,
$L=n/\rho$, $t_*=(n-B)/\rho$, and use integer parts for dates. At $t_*$ the centered grades
$$
      Z_i=(G_i(t_*)-\lfloor t_*\rfloor/2)/\sqrt L
$$
have the limiting law of two Brownian motions of variance rate $1/4$ started at $0,cs$, independent up to meeting and identical thereafter, at time $1-\lambda$. This holds in mean conditional law over a partition into $v$-cells of width $2^{-B-n^{2/3}}$ (arbitrary origin, discarding end fragments). The common real predictor for both arms is $3^{G_i(j)}2^{-j}2^{n+v}$, with polynomial absolute residuals at dates in a fixed small proportional neighborhood of $t_*$ except for arbitrarily small limiting error. In particular all states up to this region stay above the cutoff with probability tending to one, if the neighborhood is small enough.

We detail the changes to [Threshold §§2–3](THRESHOLD.md). Partition first at the wrap, which has at most two possible values. On either interval write $2^{n+v}=2^r W+D+u$ with integers $0\le D<2^r$, $W\ge0$ and $0\le u<1$. Conditional on the low part $D+u$ the two states at date $r$ are
$$
                3^{Q_r(D)}W+T^r D,\qquad
                3^d W+\lfloor3^d(D+u)/2^r\rfloor.                \tag{2}
$$
On samples with smooth log weight one may equivalently first take a uniform real interval inside $[2^n,2^{n+1})$ and use step approximation. On a full cell, converting from a log interval gives a density of relative variation $o(1)$. Discard incomplete periods of $2^r$ at cost $o(1)$ both macroscopically and on the stated cells since $r=O(\sqrt n)$. Then $D+u$ is uniform independent of the uniform consecutive $W$. By the parity bijection $Q_r(D)=r/2+o_{\Pr}(\sqrt n)$ including bounded $r$. Conditional on typical low parts, (2) is the two-slope comparison of Threshold, with binary offsets of $O(\sqrt n)$ bits and common sample length of log size $n+o(n)$ before conditioning on cells. Both initial slopes are allowed to differ from one. The proof there uses only oddness, the adjusted grade range, and exponential suppression of the offsets at any positive scaled time. Here the initial scaled grades after centering by $r/2$ converge to
$$
               0,\qquad (d-r/2)/\sqrt L\ \longrightarrow\ cs .
$$
This explains the third half-power of $\rho$. Replacing $W$ in the predictor by $2^{n+v-r}$ costs an exponentially small amount at the positive scaled dates considered. The same holds for the low part in the second arm. At early dates use the trivial halving bound. Through any fixed shorter scaled horizon the cell lengths have the strict slack of [Reference (2)][ref], even after splitting at $r$. The freezing estimate of Reference §6 then gives mean conditional convergence up to the indicated horizon using full-sample tightness. Cells containing the wrap contribute negligible measure. If a wrap interval shrinks to zero in a subsequence discard it. This justifies all comparisons by subsequences, including conditioning on the low part before averaging.

For clarity, the joint law on the long binary tape follows from the clock in [Collisions §3](COLLISIONS.md). Until a tie, at unequal parities the difference moves by a fair sign and the average stays constant. At equal parities the average moves by a fair half-sign and the difference stays constant. These use independent queues of fair signs because selection is predictable. Up to the tie each clock has asymptotic speed $1/2$ by (6) there. The difference is then absorbed up to a negligible scaled error and the average runs at full speed after the negligible joining delay. The first Brownian zero is a continuity time of the hitting operation almost surely when the initial gap is positive, and initial gap $o(\sqrt n)$ is covered by Pair (P). Applying the independent walk invariance principles gives the claimed joint law, with meeting probability
$$
                         H(cs/\sqrt{1-\lambda}),\qquad
                        H(x)=\operatorname{erfc}(x).               \tag{3}
$$
Off the diagonal the limiting vector has a density. For $s>0$ it is the product normal transition density from $0,cs$ minus the density with starts exchanged, on the ordered half-plane, by reflection. For $s=0$ all mass is diagonal.

## 3. Reading the marks at an earlier octave

Use the first date $j$ that $n+v+\gamma G_i(j)-j<B+1$. With probability tending to one it lies within $O_{\Pr}(\sqrt n)$ of $t_*$ by tightness and linear drift. Before the first positive scaled cut one can use the deterministic bound $G_i\ge0$. At the crossing the height is exactly $B+\{v+\gamma k\}$ with $k=G_i(j)$ since the downward step is one. The physical integer there is within a polynomial of $\lfloor2^{B+R^k v}\rfloor$ outside the residual exceptions of §2. Substituting $j=n-B+\gamma k+O(1)$ and using path tightness gives
$$
           (k-t_*/2)/\sqrt L= Z_i/\rho+o_{\Pr}(1).
$$

Let $(Z_0^*,Z_1^*)$ have the limiting law in §2 independently of $v$ and set
$$
                     k_i^*=\lfloor t_*/2+\sqrt L Z_i^*/\rho\rfloor .
$$
For products of the two marks, averaging over $v$, we can replace the actual values by $F_B(R^{k_i^*}v)$ with error tending to zero in the expectation of the product. For one mark the error in expectation tends to zero **even after multiplication by any cell-constant factor bounded by one**.

This is the cell rounding in [Single §3][single]. To specify the applicability, bin $(k-t_*/2)/\sqrt L$ in fixed small bins of width $\xi$ on a large compact interval. In a bin with least grade $l$, take $j_0$ the largest possible crossing date in the bin over the whole circle. Anchor at $\lfloor3^l2^{-j_0}2^{n+v}\rfloor$. Every candidate over the whole cell and bin is
$$
               2^e 3^{k-l}\,\text{anchor}+h,\qquad
        0\le e=j_0-j=O(\xi\sqrt n+1),\quad
        \log(2+|h|)=O(\xi\sqrt n+\log n).
$$
Indeed the unrounded anchor is of size $2^{B+O(\xi\sqrt n+1)}$ and varies by $o(1)$ in a cell. Include the rounded representatives, enlarging each bin by one grade on either side. After $e$ steps all candidates are in the affine family of Single (6). Its uniform joining bound (7) over $\lfloor B/3\rfloor$ further steps gives a bad-cell fraction $O(\xi/\sqrt\lambda)+o(1)$ per bin. The unrestricted anchor has bounded density cost on low $B/3$ bits by its range and log weight. Every candidate of interest stays above the cutoff during this comparison. The mean conditional convergence of the bin probabilities weights the bad-cell bounds by the selection probabilities, as in Threshold §4. Taking the compact and residual exceptions arbitrarily small and sending $\xi$ to zero proves the replacements. No claim of independence of actual grades from all input bits is used.

## 4. The two limits

On the diagonal the replacements coincide and give $\int F_B^2\to p(1-p)$ by ordinary density. As $\lambda\downarrow0$ the off-diagonal density converges in $L^1$ to its time-one version by the reflected normal formula. Approximate it by a finite linear combination of rectangle indicators with positive side lengths. In each rectangle one averages $F_B(R^k v)$ independently over two intervals of consecutive $k$ of lengths comparable to $\sqrt n$ up to endpoint errors $O(n^{-1/2})$. By [Single (3)][single] each centered average tends to zero in circle $L^2$ in the successive limits $n\to\infty$, $\lambda\downarrow0$, uniformly in the interval origins. Changing the lower octave by one in the input formula is harmless by using its fine-band estimate [Angular (1)][angular] directly at $B$. Cauchy–Schwarz handles the products. This proves (1) using (3).

A second consequence, now at **fixed** $\lambda$, uses just one arm. Write $A_{n,B}$ for circular convolution with the triangular probability kernel of width parameter $\delta=2^{-B-n^{2/3}}$, obtained as the difference of two independent uniforms on $[0,\delta]$. If
$$
                 W=\lfloor t_*/2+N(0,(n-B)/(4c^2))\rfloor,
$$
then
$$
        \left\|A_{n,B}F_n-\mathbb E_W F_B(R^W\cdot)\right\|_2\to0 . \tag{4}
$$
Indeed the single-arm cell test says the conditional cell averages of $F_n$ and of the right-hand function differ by $o(1)$ in $L^1$, uniformly in the partition origin by the same proof. The latter function differs from its cell averages in $L^1$ by $O(2^B\delta)$ by total variation of each translate. Average over a random partition origin. On the line this gives triangular convolution exactly. On the circle discard the two end fragments and their $\delta$ neighborhoods at cost $O(\delta)$. Boundedness upgrades the estimate to $L^2$. The variance in $W$ uses $\operatorname{Var}Z_0^*=(1-\lambda)/4$.

[flow]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[oldspec]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/SPECTRUM.md
[ref]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/REFERENCE.md
[single]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/SINGLE.md
[angular]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/ANGULAR.md
[renew]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/RENEWAL.md
