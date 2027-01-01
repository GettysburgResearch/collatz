# Relative cancellation in complete clock columns at zero drift

**Explore · PROPOSED.** This elementary argument uses the two-way coding method of [PR 251, Trace][trace], detailed here in its dual form. It gives a relative estimate for **unweighted** ordinary launches conditional on the whole raw clock. Extending the cancellation to harmonic weights down to fixed launches remains **OPEN**.

## 1. Statement and comparison

Write $\gamma=\log_2 3$. For positive integers $n\le s$ let
$$
      E_{n,s}=\{1\le x<2^{s+1}:x\text{ odd},\ B_n(x)=s\},
       \qquad L_{n,s}=\binom{s-1}{n-1}.
$$
Here $B_n(x)$ is the total gap over $n$ odd steps, equivalently the date of the $(n+1)$st odd departure in the shortcut process with first departure at zero. We have $|E_{n,s}|=L_{n,s}$. Take $x$ uniformly from this set.

Fix $0<\epsilon<1/2$. For $\epsilon\le n/s\le1-\epsilon$ there is $c=c_\epsilon>0$ such that with $\Delta=n^{-c}$ we have
$$
 \boxed{\displaystyle
 \Pr\{y/2^{s+1}\in I,\ y\equiv a\bmod d\}
   =\frac{|I|+O_\epsilon(\Delta)}d.}                              \tag{1}
$$
This holds for all intervals $I\subset[0,1]$, odd moduli $1\le d\le 1/\Delta$ and all residues $a$. Use the following choices of $y$.

* Always take $y=x$.
* On the expanding side $(n-1)/(s-1)\ge1/\gamma$ one may instead take the least nonnegative residue $y=[ux+v]_{2^{s+1}}$ for **every odd multiplier $u$ and every translation $v$**, uniformly.

If the ratio $n/s$ stays a fixed positive distance from $1/\gamma$, one can use $\Delta=\exp(-c(\log n)^2)$ with constants also depending on that distance. The ratio $1/\gamma$ is the zero-drift threshold $3^n=2^s$ on a logarithmic scale.

[PR 251, Fourier][fourier] gives a much larger range of digits for the trits and leading bits of the original launch using the Subspace Theorem. Its uniform bias and retained total allow conditioning on an exact interior count, paying a polynomial factor. Our result applies to general odd moduli and gives the odd affine freedom on the expanding side. Its main estimate at the threshold uses the **fluctuation of a centered walk** to force a transition inside a long block, without arithmetic separation of frequencies or any Subspace Theorem. We include the coding and the probability argument to specify which parts still work with these different centers.

For [Clock](Clock.md), (1) gives an unweighted signed sum of $\chi(x)=(x\bmod3)-1$ of size $O(L_{n,s}\Delta)$ on every interval within the period. Partial summation yields
$$
        \left|\sum_{x\in E_{n,s},\,x\ge X}\frac{\chi(x)}x\right|
          \ll \frac{L_{n,s}}X\Delta .                            \tag{2}
$$
At $X=1$ the factor $L_{n,s}$ is too large. The uniform estimate over odd affine maps concerns the reduced representative after applying the map. It does not assert uniformity at a single launch.

## 2. A dyadic phase for the actual launch

Take $b_0=1$ and choose $b_1,\ldots,b_{s-1}$ uniformly with exactly $n-1$ ones. Prescribe a further one at $s$. Each word represents one launch in $E_{n,s}$ by parity lifting. Write $R_i=\sum_{j<i}b_j$. The affine formula for the $s$-th shortcut state, which is odd, gives
$$
       x\equiv 2^s-\sum_{i<s} b_i 2^i3^{-R_{i+1}}\pmod {2^{s+1}} .
$$
Write $e(z)=\exp(2\pi i z)$. At any integer frequency $h$, put $\alpha=h/2^{s+1}$ and $\theta_q=-h[3^{-q}]_{2^{s+1}}/2^{s+1}$ on the circle. Then $3\theta_{q+1}=\theta_q$ and
$$
        e(\alpha x)=(-1)^h e\left(\sum_{i<s} b_i2^i\theta_{R_{i+1}}\right).
$$

Put $p=(n-1)/(s-1)$ and $H=\exp((\log n)^2)$. We will bound this phase in expectation, with a power saving, in the two cases
$$
\begin{array}{ll}
\text{(a)} & 0<|h|\le H,\\
\text{(b)} & |h-2^{s+1}a/d|\le H,\quad 0<a<d,\quad d\text{ odd},\quad d\le H.
\end{array}
$$
In (b) the fraction need not be reduced. When $p\ge1/\gamma$ we allow **any** $h$ with $v_2(h)\le 2\log_2 H$. Both (a) and (b) satisfy this requirement. In (b) use the nonzero difference $dh-2^{s+1}a$ of absolute value at most $H^2$.

Take $J=\lceil(\log n)^4\rceil$, $N=\lfloor s/8\rfloor$. Read $N$ adjacent pairs in the direction giving nonnegative drift, each between cuts $u_t$ and $u_{t+1}$, $0\le t<N$,
$$
 \begin{array}{c|cc}
  & u_t & b_*\\\hline
  \text{forward if }p<1/\gamma & J+2t & 0\\
  \text{reverse if }p\ge1/\gamma & s-J-2t & s-\gamma n.
 \end{array}
$$
Between cuts $u<v$ the bits are those at $u,\ldots,v-1$. Use $r_t=R_{u_t}$, including at $t=N$. In reverse compute it as $n$ minus the number of ones on $[u_t,s)$. With centered representatives set
$$
    P_t=2^{u_t}\theta_{r_t}\pmod1,\qquad
    A_t=2^{-u_t}3^{r_t}P_t,\qquad X_t=u_t-\gamma r_t-b_* .
$$
The integer centers we use below are $2^{s+1} A_t$. To compare their sizes put $D_t=-\log_2|A_t|-b_*$. With the extra proviso $r_0>\log_3 H$ in the forward case, all $A_t$ are nonzero and
$$
                   X_t+1\le D_t\le 2(J+2t)+1+\log_2 H .          \tag{3}
$$
The lower bound follows from $|P_t|\le1/2$. For the forward upper bound note $A_t\in 2^{-u_t}\mathbb Z-\alpha$. In (b) the distance of $a/d$ to any dyadic rational of denominator $2^{u_t}$ is at least $1/(d2^{u_t})$. The perturbation $H/2^{s+1}$ is negligible throughout this chosen portion of the word. In (a), $A_t=-\alpha$ would force $3^{r_t}\mid h$ since $2^{s+1-u_t}P_t$ is integral. Thus $|A_t|\ge2^{-u_t}-H/2^{s+1}$.

For reverse reading the valuation restriction makes $P_t$ a nonzero dyadic fraction with denominator dividing $2^{s+1-u_t}$. This gives $D_t\le1+\gamma(n-r_t)\le1+\gamma(J+2t)$. Both directions keep $P_t$ strictly between $-1/2$ and $1/2$ for large $n$.

## 3. A short code for changes of the center

Consider a block of $\ell$ pairs. For this coding step always index its cuts in **increasing bit position**, even for reverse reading. Thus $a_i=s+1-\text{position}_i$ decreases by two each time, and $q_i$ is the number of earlier ones at this position, increasing by the pair total each time. For $0\le i\le\ell$ write $U_i$ for the corresponding integer center. We have
$$
      U_i\equiv-h\pmod {2^{a_i}},\qquad 3^{q_i}\mid U_i,\qquad
      |U_i|<2^{a_i}3^{q_i}/2 .
$$
Indeed $U_i$ is $3^{q_i}$ times the centered representative of $-h3^{-q_i}$ modulo $2^{a_i}$. The roles of the zero and nonzero residues are exchanged compared with [Trace][trace]. For transitions,
$$
        U_{i+1}-U_i=2^{a_{i+1}}3^{q_i} z_i,\qquad |z_i|\le6,       \tag{4}
$$
where $z_i$ is integral. If both corresponding $P$ values have absolute value at most $1/20$, $z_i=0$, since $(9+4)/20<1$.

Erase loops as follows. Starting at $U_0$, stop if at $U_\ell$. Otherwise retain the departure at the **last** date with the current value and proceed from its destination. Denote the retained dates by $t_1<\cdots<t_m$ and their distinct successive centers by $V_0=U_0,\ldots,V_m=U_\ell$. Consecutive retained transitions satisfy $U_{t_j+1}=U_{t_{j+1}}$ even if there are intervening excursions. Put
$$
              S=\sum_{j<m}\log_2(1+t_{j+1}-t_j).
$$
Given $h$, the block locations and both endpoint counts, the list of triples $(t_j,q_{t_j},z_{t_j})$ has a binary prefix code of length
$$
                         C_\nu m+\nu S                           \tag{5}
$$
for every fixed $\nu>0$ when $m>0$. Here is the argument to check that the changed congruences do not affect it.

Take any consecutive portion of the retained list with known bounding centers, nonzero difference $D$ and span $w$ between first and last retained dates of the portion. For one transition its signed $z_i$ gives $a_{i+1},q_i$ by taking valuations of $D/z_i$ and thus recovers the triple. Otherwise split at a gap $d=t_{j+1}-t_j$. The intermediate center $V_j$ satisfies, with $a=a_{t_j+1}$ and $q=q_{t_{j+1}}$,
$$
 V_j\equiv-h\pmod {2^a},\qquad 3^q\mid V_j,\qquad
             |V_j|<2^{a-2(d-1)}3^q/2 .
$$
Both $a,q$ are within $O(w+1)$ of $v_2(D),v_3(D)$ respectively. Indeed $2^{a_{\rm last+1}}3^{q_{\rm first}}$ divides $D$ by (4), and the endpoint size bounds give at most $36^{w+1}$ times that divisor for $|D|$.

Send $l=\lfloor\log_2 d\rfloor$ and round $a,q$ down to multiples of $M=2^{\max(0,l-3)}$. Send the rounded quotients as differences from the corresponding rounded valuations of $D$. When $M>1$ the log size lost in the combined modulus is less than $(1+\gamma)d/8<2(d-1)$. So the rounded congruences and centered interval still determine $V_j$ uniquely. When $M=1$ there is no loss. Signed integer codes giving the bit length in unary before the digits cost in total
$$
                 O(1+\log(1+\log d)+\log(w/d))
$$
per split.

To choose splits use the randomly shifted grid of [Trace §3][trace]. Give each integer date $u$ the level $\max\{j\le k:2^j\mid u+\omega\}$ for uniform $\omega\bmod2^k$ with $2^k>\ell$. Split each portion at the gap containing the unique highest level in its half-open range from the first to the last date, excluding the first. For the level $l'$ of the chosen gap the span is below $2^{l'+1}$, since otherwise a higher level occurs. For each gap $\Pr(l'\ge r)\le\min(1,d2^{-r})$ by the union bound. Thus the expected sum of $\log(w/d)$ is $O(m)$. Use one good choice. No grid data need to be sent. Send a bit distinguishing a split from a leaf at each recursive call and decode from the supplied intermediate centers. Since every $O(\log(1+\log d))$ term costs at most $C_\nu+\nu\log_2(1+d)$, this proves (5).

## 4. A probability bound for a middle transition

Generate the free bits independently with probability $p$ for one. Compute $r_t$ from the chosen end, using the same reverse convention even before imposing the total. All these indices are nonnegative since in reverse $n\ge s/\gamma$ and $J+2N<s/2$ for large $s$. Given the data read before a block of $\ell$ pairs, the endpoint count on the entry side is known. The following estimate is uniform in this past.

Call a retained transition middle if its date lies in $[\ell^{1/3},\ell-\ell^{1/3}]$. For each pair, keep the pair total but average its phase over the two possible orientations when mixed. Let $F$ denote the product of the resulting moduli in this block. We claim
$$
           \mathbb E\, F\,1_{\{\text{a middle transition exists}\}}
                         \ll \ell^{-c_0}                           \tag{6}
$$
for some $c_0>0$ depending only on the bias range.

First fix the exit count at the far end of the block and a particular list with a middle transition. That event specifies counts at dates $0,t_1,\ldots,t_m,\ell$. By the binomial point bound on disjoint intervals, the **unconditional-on-exit** probability is at most
$$
 C^{m+1}\left((1+t_1)(1+\ell-t_m)\prod_{j<m}(1+t_{j+1}-t_j)\right)^{-1/2}.
$$
This argument works also reading backwards. It only tests specified counts at fixed dates after fixing the whole list. The quantity in parentheses is at least $2^S$. Grouping the factors on the two sides of the middle transition also gives a lower bound $\gg\ell^{4/3}$, by multiplying one plus the lengths. Splitting the exponent $1/2=7/16+1/16$ gives an upper bound
$$
                        C^{m+1}\ell^{-7/12}2^{-S/16}.
$$
Use (5) with $\nu=1/16$. The sum of $2^{-C_\nu m-\nu S}$ over the lists for one exit count is at most one by prefix freeness. Thus the expectation of $2^{-C_*m}$ on the middle event with that exit count is $O(\ell^{-7/12})$ for a fixed sufficiently large $C_*$. The exit count is within $\sqrt\ell\log\ell$ of its mean off a superpolynomially small event. Summing over these counts gives
$$
           \mathbb E\, 2^{-C_*m}1_{\{\text{middle}\}}\ll \ell^{-1/14}.
$$

A pair read at cut $u_t$ is called active if $|P_t|>1/20$. Its activity is known before reading the pair. A mixed pair's modulus is
$$
        |\cos(\pi 2^{u_t}\theta_{r_t+1})|\quad\text{forward},\qquad
        |\cos(\pi 2^{u_t-2}\theta_{r_t})|\quad\text{in reverse}.
$$
At an active date this is at most $\cos(\pi/80)$, since three or four times the argument before the factor $\pi$ gives $P_t$ modulo one. The conditional probability of a mixed pair is bounded below. With $A$ the number of active pair starts in the block, $\mathbb E(F\lambda^{-A})\le1$ by successive conditioning for a fixed $\lambda<1$. At most $2A+1$ transitions have nonzero $z_i$ by (4), including the possible last endpoint. In particular $m\le2A+1$. Use the preceding count bound for $m\le c_1\log\ell$, taking $c_1$ sufficiently small, and the product bound for larger $m$. This proves (6).

## 5. Forcing the transition

We work first in the independent experiment. The forward proviso of §2 fails with probability $O(e^{-cJ})$ by the binomial bound. The walk $X_t$ has increments $2-\gamma g_t$ in the forward case and $\gamma g_t-2$ in reverse, where $g_t$ is the pair total. In both cases these stochastically dominate the centered increments in that direction at $p=1/\gamma$ by coupling the bits.

Choose $0<\kappa<\min(.01,c_0/10)$ and put $R=N^{1/2-\kappa}$. Except with probability $O(N^{-\kappa/2})$, some $t\le N$ has $X_t\ge R$. Indeed $|X_0|=O(J)$. Start the centered walk of increments at zero and stop on crossing $2R$ or $-N^{1/2-\kappa/2}$. The overshoot is bounded. The expected time is $O(N^{1-\kappa})$ by stopping the square minus time times the positive variance, first with a bounded time cutoff. The probability the lower barrier comes first is $O(N^{-\kappa/2})$ by stopping the centered walk itself. Markov's inequality handles failure to exit by $N$.

Use a grid of possible endpoints $\ell$, the positive multiples of $d=\lceil N^{1-3\kappa}\rceil$ up to $N$, and $N$ itself. Except with probability $O(N^2e^{-cN^\kappa})$, no increment over at most $d$ pairs is below $-R/4$ by the bounded-increment concentration bound and nonnegative drift. Thus some grid point has $X_\ell\ge3R/4$ off the indicated exceptions. On the block from zero to $\ell$, the two ends have disjoint center sets even allowing $\ell^{1/3}+2$ pairs at either end. Indeed near the beginning $D_t\ll J+\ell^{1/3}=o(R)$ by (3). Near the end $D_t\ge X_t+1\ge R/2$ by bounded increments. This forces a middle transition in the retained list. Otherwise two of these end centers would agree, using the last retained arrival in the first end and the next retained departure in the other end, or the block endpoints themselves when needed.

The product of the moduli over all $N$ pairs is bounded by the product for any of these blocks. Sum (6) over $O(N^{3\kappa})$ grid points, each with $\ell\ge N^{1-3\kappa}$. Including the exceptions gives $O(n^{-c_2})$ for some $c_2>0$.

**Away from zero drift.** If $n/s$ stays a fixed positive distance from $1/\gamma$, the increments have mean bounded below by some $\delta>0$. Choose an integer $K$ with $K\delta>100$ and take blocks from $L$ to $KL$ for powers $L$ of $K$ in $[\sqrt N,N/K]$. Given any past, $X_L\ge-O(J)-2L$. With conditional failure probability $O(e^{-cL})$ we have $X_{KL}\ge20L$ by concentration. As above this forces a middle transition since at the earlier end $D_t\le 5L$ for large $N$. This holds on the forward proviso when applicable. The expectation of the product within each block is $O(L^{-c_0})$ by (6), uniformly in that past. Successive conditioning over the disjoint blocks gives $O(\exp(-c_2(\log n)^2))$ including the probability of failure of the proviso.

**Returning to fixed counts.** Expectations of nonnegative functions of the chosen portion of the word cost at most a constant times the independent expectation. The remaining binomial has maximal point mass $O(s^{-1/2})$ while the whole prescribed count has probability $\gg s^{-1/2}$. Given all bits outside the chosen pairs and all pair totals the mixed orientations are still independent and equiprobable. Their phase factors separate since every later count uses only the total of an earlier pair. Thus the product bound just proved bounds $|\mathbb E e(\alpha x)|$ in the prescribed word experiment.

## 6. Odd moduli and intervals

Write $z=y/2^{s+1}$. For $y=[ux+v]_{2^{s+1}}$, a Fourier mode $h$ of $z$ tests frequency $uh$ on $x$, up to a constant phase. For odd $u$ the valuation at two is unchanged, so the same estimates hold on the expanding side.

Let $E$ denote the phase upper bound of §5, increasing it by a constant as needed and decreasing its exponent constant to at most $1/2$. For $0<a<d$ choose $h_0$ nearest to $2^{s+1}a/d$ and put $\delta=2^{s+1}a/d-h_0$. Then
$$
                     e(ay/d)=e(h_0 z)e(\delta z).
$$
Put $P=\lfloor E^{-1/4}\rfloor$. The case (a) estimate gives discrepancy $O(P^{-1/2}+P E)$ on arcs for the unweighted probability law of $z$. Indeed convolve the indicator of the arc enlarged by $P^{-1/2}$ on both sides with the Fejér kernel of order $P$ and use the same argument for the complement. The kernel is nonnegative of mass one, has modes $|j|<P$ with coefficients at most one in magnitude, and mass $O(P^{-1/2})$ outside distance $P^{-1/2}$ of zero by its sine formula.

Apply the same convolution, without enlargement, to $1_I(z)e(\delta z)$ viewed on the circle, counting the seam at zero as a possible endpoint. Away from $P^{-1/2}$ neighborhoods of the endpoints and seam, the approximation error is $O(P^{-1/2})$ by the kernel tail and $|\delta|\le1/2$. The omitted neighborhoods have probability $O(P^{-1/2}+P E)$ by the discrepancy just proved. Multiplying the convolution by $e(h_0z)$ costs $O(P E)$ in expectation by (b), since $P+1\le H$. Thus for any nonzero residue frequency the interval sum, normalized by $L_{n,s}$, is $O(E^{1/8})$. Fourier inversion modulo $d$ proves (1) after decreasing $c$. This works for intervals with any endpoint convention.

## 7. Bounded checks

Run `python3 -B check_edge.py` here. It checks the launch formula, the mixed-pair phases, the integer centers, loop erasure and reconstruction of intermediate centers from rounded valuations. These checks do not prove the estimates.

[trace]: https://github.com/GettysburgResearch/collatz/blob/d78dda3d0145b3c4ed37572f47dfcb0df11d27d3/research/inverse-circuits-20261220/mixing/TRACE.md
[fourier]: https://github.com/GettysburgResearch/collatz/blob/d78dda3d0145b3c4ed37572f47dfcb0df11d27d3/research/inverse-circuits-20261220/mixing/FOURIER.md

