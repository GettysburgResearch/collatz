# Word frequencies from one shared high part

**PROPOSED written proof.** Use the notation and elementary bounds in
[Residence](RESIDENCE.md). Fix an observation length $n$.
For a Haar binary $X$ and $Y=aX+c$, with a unit $a$, put
$\tau=\inf\{t:a3^{s_t}=1\}$ and $N=\min(n,\tau)$.
The two affine arms can have identical slopes at $\tau$ even
if their values differ. All observations before $\tau$ are included.
For a positive integer $h\le n$ let $P_h$ be the empirical law of the
pairs of length-$h$ parity words starting at dates $0\le t\le N-h$.
Define it arbitrarily when $N<h$.
Write $U_h$ for uniform probability on the $4^h$ possible pairs.

For fixed $\alpha,\epsilon>0$ and fixed $h$, assuming the largest
finite valuation $V=o(n)$, we have
$$
 \Pr\{N\ge\alpha n,\ \|P_h-U_h\|_{\rm TV}>\epsilon\}
          \le\exp(-c_{\alpha,\epsilon,h} n/(1+\log^*n)).             \tag{1}
$$
The estimate is uniform as soon as $V\le c'_{\alpha,\epsilon,h} n$
for a sufficiently small constant. The meaning of TV is the
supremum of event differences.

There is also a growing-word version. If $V=O(\log n)$, then
for $h\le b=\lfloor(\log_2 n)/8\rfloor$,
$$
 \Pr\left\{N\ge\alpha n,\
 \|P_h-U_h\|_{\rm TV}>
 C_\alpha\sqrt{h\log(2b)/b}\right\}\le\exp(-n^{2/3})                \tag{2}
$$
for all sufficiently large $n$. Thus $h=o(\log n/\log\log n)$
is allowed for a vanishing error. The implied onset can depend on
the constant controlling $V$.

In (1) and (2) the fixed arithmetic pair can be chosen before
the draw but cannot be selected on seeing the new bits unless
one pays for that selection. The rate in (1) is useful for this
purpose.

## 1. A finite mixture of lines

Let $b\ge 2h$ be a large fixed integer for (1). For (2) use the
displayed $b$ and consider $h\le b/2$, as the other case is trivial.
Fix a small $\eta>0$ for (1), say $\eta<\alpha\epsilon/20$,
and put $\eta=1/b$ for (2).

In (1) retain dates $t<N$ with $v_t<b$, choosing $b$ sufficiently
large in terms of $\eta$ and using Residence (1). In (2) retain
all dates $t<N$. Except for the allowed errors, at most $\eta n$
dates are discarded. Denote the retained set by $D$. Its membership
at t is predictable from the first t bits of $X$. On $N\ge\alpha n$
we have $|D|\ge\alpha n/2$.

The empirical distribution of $s_t$ on $D$ puts mass at most
$$
                C_\alpha b\,2^{-j}                                 \tag{3}
$$
on each class modulo $2^j$ for $0\le j\le b$. For (2) the
constant in this display may also depend on the bound on $V/\log n$,
which affects only the onset after taking logs below. To prove (3),
use (2) of Residence for the first n visits of the embedded jump
walk with $u=2^{-b}$. The $O(2^b)$ endpoint error is smaller than
$n2^{-b}$ for large n. Sum the bounds over the fewer than $2^{b+1}$
classes. Add the lengths of their visits, using at most $b+1$
plus a geometric variable per retained visit in (1) and $V+1$
plus a geometric variable in (2). Membership in a class and the
valuation cutoff are fixed by the sign tape. The exponential
moment bound on each sum gives an exception of order
$O(2^b\exp(-c n 2^{-2b}))$, even using a common upper bound
$C n2^{-j}$ for the number of terms. This fits (1) or (2).

For each $t\in D$ take the chart expressing the current second
state as $A_t$ times the first plus an offset, with $A_t=a3^{s_t}$.
Average the length-b pair laws obtained by supplying **fresh**
Haar to these charts with equal weights. Call the mixture $M_b$.
We must still compare this random mixture with actual observations.

For two independent draws of chart and input from the realized
mixture, the chance of agreeing on the first arm is $2^{-b}$.
Conditional on that event the common residue is uniform, and
agreement on the second arm costs at most
$2^{-b}2^{\min(b,v_2(A_t-A_u))}$. For different levels the
valuation is at most $2+v_2(s_t-s_u)$, with infinity allowed
for equal levels. By (3) and the tail sum, the collision
probability is at most $C_\alpha b^2 4^{-b}$. Parity coding is
bijective on each arm. Thus in natural units
$$
                  D_{\rm KL}(M_b\Vert U_b)\le \log(C_\alpha b^2).
                                                                    \tag{4}
$$
This uses Jensen's inequality for the logarithm, as in
[PR 231, CLOCK §2](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/CLOCK.md).

## 2. The actual overlapping blocks

The actual b-word pair distribution on $D$ differs from $M_b$
in TV by at most $2\eta/\alpha$ except with probability at most
$$
                  2 b\,2^{4^b}\exp(-c\eta^2 n/b).                  \tag{5}
$$
For a fixed event on b-word pairs, subtract from its indicator
the conditional probability given the first t bits and multiply
by $1_{t\in D}$. The conditional probability is exactly that from
the chart. Each summand becomes known after b more bits. On each
of the b time classes modulo b use bounded martingale differences
and Azuma at threshold $\eta n/b$, then take a union over events.
We may supply $b-1$ more random bits at the end for this calculation.
The final statistic uses only n. In (2), $4^b\le n^{1/4}$, so (5)
is far smaller than required.

Use $l=\lfloor b/h\rfloor$ disjoint h-subblocks of a b-word pair.
Relative entropy against the product uniform measure dominates
the sum of the relative entropies on these subblocks by the
chain rule and convexity. The law of a uniformly selected one
therefore has TV distance at most
$\sqrt{\log(C_\alpha b^2)/(2l)}$ from $U_h$, by (4) and Pinsker.
On the actual sample, first replacing $D$ by the whole prefix
$[0,N)$ costs at most $\eta/\alpha$. Translating the starting
index on that prefix by any of the block offsets and comparing
with the allowed range $[0,N-h]$ costs $O(b/N)$. TV contracts
under taking the subblocks and mixing them. Altogether the error is
$$
             3\eta/\alpha+O(b/N)+\sqrt{\log(C_\alpha b^2)/(2l)}.
$$
Choose b sufficiently large for (1). For (2), after increasing
the onset, the logarithm absorbs every fixed factor in (3).
This proves both assertions.

## 3. Delayed separation for ordinary integers

Use $d=24m$, choose z uniformly in $[2^m,2^{m+1})$, and compare
$$
           2^d z+1,\qquad 2^d z+x,\qquad 1\le x\le2^m .
$$
Read m parities after the first d steps. On the first arm the
state then is $X=3^{12m}z+1$. On the second it is
$3^{Q_d(x)}z+T^dx$. In particular $X$ is uniform modulo $2^m$.
If $T^dx>2$, then $Q_d(x)-12m>m$, since
$2^{4d}\le 2^{7Q_d(x)}x^4$ by $2Ty\le (10/3)y$ on odd
inputs avoiding 1 and $(10/3)^4<2^7$. Thus the initial slope is
$3^k$ with $m<k\le12m$. No equality of slopes occurs during the
readout, and $V\le2+\log_2(13m)$.

It follows from (1) that **all** such x through
$2^{c_{\epsilon,h}m/(1+\log^*m)}$ have their joint h-word
distribution within $\epsilon$ of uniform for a single common z,
except with probability $\exp(-c'_{\epsilon,h}m/(1+\log^*m))$.
For (2) the simultaneous range may be taken through
$2^{m^{2/3}/2}$. These are one-sided tests for late starts.
In particular the normalized Hamming count is near **one half**.
The lower separation $4/13$ at probability cost
$\exp(-c m/\log^2(2m))$ in
[PR 234, LATE_HAMMING](https://github.com/GettysburgResearch/collatz/blob/a2a9f86386104868e86467ff9da79f3a6c3ed86f/research/integer-fibres-20261212/translates/LATE_HAMMING.md)
uses an elementary two-branch bound. Here the estimate is two-sided
on late starts and allows joint word tests. The mechanism detecting
a missed input and the choice of the clock are from that source.

For a fixed x reaching 1 the readout has normalized Hamming
count tending to zero in mean, by the coupling argument of the
same source. For every fixed positive x this gives a limit of
exactly zero or one half. A long finite delay still gives the
second signal before the arrival. No upper bound eliminating that
signal at all fixed starts has been obtained here.
