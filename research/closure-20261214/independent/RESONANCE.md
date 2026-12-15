# What survives of the entropy gap at zero drift

**PROPOSED written theorem.** Use the stationary process of [GAP §1](GAP.md), with the same shortcut, labels and bits, and require that the possible slopes are in a **single** set $a_* 3^{\mathbb Z}$. This is automatic in the affine hit construction from a fixed anchor. In this note $a_*>0$ is rational of binary valuation zero. Allow $p$ anywhere in a compact interval $I\subset(1/2,1)$, including $p=\log_3 2$.

There is an $\eta(I)>0$ such that
$$
                     h(P)>H_2(p)-\eta(I)
            \quad\Longrightarrow\quad a_*\in3^{\mathbb Z}.         \tag{1}
$$
For the original rational affine formula $y_t=a x_j+b$ this forces $a=2^k3^l$, $k,l\in\mathbb Z$. Indeed the normalization to binary valuation zero uses powers of two and three only. Thus even at critical drift the density of disjoint hits must be zero for every other slope under the timing hypotheses of [INCIDENCE §5](INCIDENCE.md), for instance when the matched input dates are increasing and bounded by a constant times the sample size. The conclusion concerns positive-density samples subject to that timing restriction.

More precisely, take **any sequence** of these stationary label processes with $H_2(p)-h(P)\to0$. Require the ordinary disjointness condition $u=1\Rightarrow v\in\mathbb Z\setminus\{0\}$. Then

* $\Pr(u_0=1)\to1$.
* For every fixed $l\ge1$, $\Pr(u_0=1,\ v_0\in6^l\mathbb Z\setminus\{0\})\to1$.
* For every fixed $C>1$,
  $$
             \sup_{B>0}\Pr(u_0=1,\ B\le |v_0|\le CB)\longrightarrow0. \tag{2}
  $$

The proof of [GAP](GAP.md) excludes such a sequence when $I\subset(\log_3 2,1)$. Here we give restrictions which persist without the real-series convergence. In a putative sequence at zero drift the labels would have to spend nearly all their time as integer translations with unbounded variation in their sizes on a logarithmic scale.

## 1. Reverse information

Keep (2) of GAP. Pass to $p\to p_*\in I$. As in GAP §2 the mismatch rate $\rho=\Pr(E_0\ne F_0)$ tends to zero and the future input converges on each fixed window to independent Bernoulli bits of mean $p_*$, asymptotically independent of $L_0$.

We need the analogous independence for the **past**. Write $Z_i=(E_i,F_i)$. Given $Z_i$ and $L_{i+1}$, equations (2) of GAP recover $L_i$ exactly, since the slope update and affine intercept update both invert. For each fixed positive integer $l$ in each stationary process,
$$
                    H(Z_{-l},\ldots,Z_{-1}\mid L_0)\ge l h(P).
$$
In fact take a past block of length $ml$. Its entropy given $L_0$ is at least $ml h(P)-o(ml)$ as $m\to\infty$, by countable truncation as in GAP §3 on an alphabet of size four. Expand from right to left in blocks of length $l$. Each term is bounded above by the displayed conditional entropy by reverse recovery and stationarity. Dividing by $m$ proves the claim. Thus
$$
         H(E_{-l},\ldots,E_{-1}\mid L_0)\ge l(h(P)-H_2(\rho))
$$
by encoding $F$ given $E$ with the mismatch bits. As in GAP §2 this gives the required asymptotic independence in total variation.

## 2. An exact three-adic intercept

For a tape $D$ define the three-adic series
$$
   N(D)=\sum_{i<0}2^i D_i\,3^{\sum_{i<j<0}D_j}
                     \quad\text{in }\mathbb Z_3 .
$$
For the two tapes $E,F$ the past averages both converge almost surely to $p$ by the stationary ergodic theorem and the tight difference in odd counts from the slope equation, as in GAP §2. Thus both series converge. Unroll the intercept update from time $-n$ through time zero. The initial intercept contributes $2^{-n}3^{\sum_{-n\le j<0} F_j}v_{-n}$, which goes to zero in three-adic probability by stationarity. This yields
$$
                        v_0=N(F)-u_0 N(E).                         \tag{3}
$$
For each fixed precision the two series agree with probability tending to one along our sequence. To see this, a fixed window suffices for the first $k$ trits if it contains $k$ ones in each tape, and one may take the window arbitrarily long after $k$ is fixed. The limiting Bernoulli tape almost surely has arbitrarily many ones in its past.

Normalize $c=1$ if $|u_0|_3\le1$, otherwise $c=1/u_0$. Put $A=c u_0,B=c,V=c v_0$. They belong to $\mathbb Z_3$ by (3), with $A=1$ or $B=1$. In any subsequential limiting law of these three variables and the two series, the latter agree and their common value $N$ is independent of $(A,B,V)$ by §1 and finite-precision approximation. Also $V=(B-A)N$. The law of $N$ is nonconstant. Modulo three it is $2^{-r}$ if the most recent one lies $r$ dates in the past, and the independent limit gives positive probability to both parities of $r$. Consequently $A=B=1,V=0$ almost surely in the limit. Thus
$$
          u_0\longrightarrow1,\quad v_0\longrightarrow0
                         \quad\text{in three-adic probability}.    \tag{4}
$$

In each process there is just one possible slope of three-adic valuation zero. If this slope is different from one on a subsequence, encode the input exactly as in GAP §3 taking as good sites those with $\nu_3(u_i)=0$ and $F_i=E_i$. All good sites have one common slope differing from one, which is the only slope property used in the decoding. By (4) the bad proportion goes to zero. The resulting entropy bound forces $h(P)\to0$, impossible. This proves (1) as well as $\Pr(u_0=1)\to1$. This argument up to (1) does not need the integrality condition.

## 3. Large translations and absence of a preferred scale

On the event $u_0=1$ with no mismatch at times $0,\ldots,l-1$,
$$
                v_l=3^{Q_l(E)}v_0/2^l,\qquad u_l=1.
$$
Thus $v_0$ is divisible by $2^l$ by ordinary integrality. Combining with (4) proves the second bullet.

For (2), suppose some moving $B$ and fixed $C$ give a probability bounded below. Define $W=\log(|v_0|/B)$ on $u_0=1$ and $W=+\infty$ otherwise. Pass to a weak limiting probability on the compactified real line $[-\infty,\infty]$. It gives positive mass to $[0,\log C]$ by closedness. By stationarity, the near independence of $E_0$ and $L_0$, and the vanishing probability of $u_0\ne1$ or a mismatch, this law is invariant under addition of an independent variable equal to $\log(3/2)$ with probability $p_*$ and $-\log2$ otherwise. Translations fix the two ends of the compactification. Restrict to the real line and renormalize to obtain a stationary probability for this random walk. Its characteristic function is nonzero near zero by continuity, so stationarity would force the characteristic function of the increment to equal one throughout that neighborhood, impossible. This proves (2).

## 4. Why ordinary integrality matters

There is a simple obstruction to discarding it. Fix a large $n$ and choose $0<q<n$. Take $n$ free input bits with precisely $q$ ones followed by input $01$. Give the output the same free bits followed by $10$. Start at slope one with
$$
                          v=\frac{2^n}{3^{q+1}-2^{n+2}}.
$$
This binary-integral rational has $\nu_2(v)=n$. Hence the free bits agree by (2) of GAP. The last two offset numerators on the input and output are 2 and 1 respectively. The full intercept update at the end is $(3^{q+1}v-2^n)/2^{n+2}=v$, with slope one. The last two parities are forced as claimed, since the first has odd starting intercept after the free block and the cleared second equation gives the required next parity. In detail, at the first mismatch let $w=3^q v/2^n$. Then $3w-1=4v$, and the next intercept is $(3w+1)/2=2v+1$, also odd.

Concatenate independent uniform choices of the free block and randomize the phase uniformly. This is stationary ergodic since the return to each phase is an independent block shift and the phases cycle transitively. It has input mean $(q+1)/(n+2)$ and entropy $\log_2\binom nq/(n+2)$, by conditioning on the finite phase. Taking $q/n\to p_*\in(1/2,1)$ approaches Bernoulli entropy. For instance with $p_*>\log_3 2$ the displayed $v$ is strictly between zero and one for large $n$. These stationary labels cannot then be realized by differences of ordinary integers. This construction is a symbolic boundary example and leaves the critical ordinary case open.
