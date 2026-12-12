# How many starts realize each intermediate odd count?

**Proposed written theorem.** A full block has two extreme
centered odd counts at an early date. The extremes were evaluated
in [PR 231, EXTREMES](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/EXTREMES.md)
and [CONSEQUENCES §1](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/CONSEQUENCES.md).
We give the **whole exponential count profile** in between.
For the lower bound we use the conditional high-trit mixing
in [OVERSHOOT §6](../horizon/OVERSHOOT.md), with its stated
inputs from PR 231. In fact no trits beyond the natural depth
are needed. The upper bound uses only binary counting and the
first contraction argument of EXTREMES.

## 1. Limit profile

Write $T(2z)=z,\ T(2z+1)=3z+2$, and $Q_j$ for odd count
in the first j departures. Take a Haar binary anchor x and
D consecutive starts $x+i$, $0\le i<D$. Let
$$
 k=\lceil\log_2 D\rceil\to\infty,\quad
 \gamma=\log_2 3,\quad \mu=1-\gamma/2,\quad
 H(r)=-r\log_2 r-(1-r)\log_2(1-r).
$$
Use the positive solution $\theta$ of $H(\theta)=\gamma\theta$.
It lies between $1/2$ and $1/\gamma$. Define
$$
 u(r)=\frac{r-1/2}{1-\gamma r},\quad
 F(u(r))=\frac{H(r)-\gamma r}{1-\gamma r},
      \qquad 0\le r\le\theta .
$$
The function u is strictly increasing. Write
$I=[-1/2,a-1/2]$ for its range, where
$a=\mu\theta/(1-\gamma\theta)=3.65146\ldots$.
The continuous F is positive on the interior, zero at the ends,
and has unique maximum $F(0)=1$.

Take $J=C k$ for a sufficiently large fixed integer C. For
any $\epsilon>0$ and any fixed closed set K, with probability
tending to one,
$$
 \#\{i: U_i\in K\}\le 2^{k(\sup_{K\cap I} F+\epsilon)},
         \qquad U_i=(Q_J(x+i)-J/2)/k.                            \tag{1}
$$
An empty supremum gives a bound of zero. For a fixed open set O
meeting I, with probability tending to one,
$$
 \#\{i: U_i\in O\}\ge 2^{k(\sup_{O\cap I} F-\epsilon)}.            \tag{2}
$$
Thus the occupied set converges to I in Hausdorff distance in
probability. These are statements about all offsets on one
sample of x. They apply on ordinary translated anchor intervals
of length $X$ if $2^J=o(X)$.

## 2. Upper bound by a first contraction

For each arm stop at the first j with
$d_j=j-\gamma Q_j\ge k$. With probability tending to one every
arm stops by J. Indeed the probability of a failure is at most
$2^k$ times the binomial upper tail for $Q_J>(J-k)/\gamma$,
exponentially small for large C. At a stop $k\le d_j<k+1$.
For an ordinary lift of x write
$$
      T^j(x+i)=3^{Q_j}2^{-j}x+B,\qquad
      B=2^{-d_j}i+\tfrac13\sum_{l<j} e_l 2^{d_l-d_j}
                                   \le 1+j/3 ,
$$
where $e_l$ is the departure parity at l. There is at most
one possible $Q_j$ per date since $\gamma>1$. Distinct offsets
B at this grade differ by integers. Thus at most $O(k^2)$
distinct stopped arms need to be followed through J, counting
all dates. The stopped class list at j is known from the first
j bits, and each of its continued parity strings is fair.
Hoeffding and a union bound show that all centered counts
change by $o(k)$ from their stops through J in probability.

At any date $j\in[k,J]$ and count q the expected number of
starts with that count, even without the stop test, is
$$
            D\,2^{-j}{j\choose q}
                    \le 2^{k-j(1-H(q/j))}.                        \tag{3}
$$
All these bounds hold for the actual numbers after
multiplication by $2^{\sqrt k}$ with probability tending to
one, by Markov's inequality. For a stop put $r=q/j$.
Then $j/k=(1+O(1/k))/(1-\gamma r)$ and
$(q-j/2)/k=u(r)+O(1/k)$. The normalized exponent in (3)
is $F(u(r))+O(1/k)$ with the same formula extended to the
compact range $0\le r\le(1-1/C)/\gamma$. It is strictly
negative above $\theta$. Hence no sequence of occupied stops
can have a limiting r above $\theta$ on these good events.
Taking a largest contributing stop group, passing to a
subsequence in r and allowing for the polynomial number of
groups proves (1).

## 3. A typical slide of a short window

At a fixed $0<r<\theta$, fix integers $j\to\infty$ and
$q=rj+O(1)$. Take one of the $\binom jq$ parity words uniformly
and let l be its unique initial residue modulo $2^j$. With
$M=3^q$, let Z be its affine intercept, so that
$$
                 M l/2^j + Z\in\mathbb Z,\qquad
                 M l/2^j + Z\equiv Z\pmod {M}
$$
in the second formula using rationals with
denominators prime to three, here powers of two. Write z for the least nonnegative
integer congruent to Z modulo M. Then on the circle of circumference M,
$$
                       M l/2^j=z-Z \pmod M.                       \tag{4}
$$
We use Z as a real number on the right after taking the residue
z. In reverse parity order, if the ones are at
$s_1<\cdots<s_q$, then $Z=\sum_{i\le q}3^{i-1}2^{-s_i}$.

Let $2^{\delta j}\le W=M D/2^j<M$ for some fixed $\delta>0$.
For a uniform slide $s=M l_0/2^j$, $0\le l_0<2^j$, independent
of the word, we claim
$$
    \mathbb E_s\left|
       \Pr_{\rm word}(M l/2^j\in[s,s+W)\bmod M)-W/M
                \right|=o(W/M).                                  \tag{5}
$$
The relative error, even when $W/M$ is exponentially small,
uses averaging over slides.

First, except on a set of words of probability $o(1)$,
$0\le Z\le 2^{\delta j/3}$. Indeed for a Bernoulli-r word
each prefix count differs from its mean by at most $j^{2/3}$
simultaneously, with failure $\ll j\exp(-c j^{1/3})$.
Conditioning on q costs $O(\sqrt j)$. Then use $\gamma r<1$
in the formula for Z. For any point on the circle the fraction
of slides containing it is exactly $D/2^j$, by the half-open
convention. Moving a point by distance at most H changes
membership on a fraction at most $2H/M+2/2^j$ of slides.
By (4), replacing $M l/2^j$ by z therefore costs $o(W/M)$
in the left side of (5), as $D\to\infty$.

Next, for any fixed small $\eta>0$ we may retain the lowest
$\lfloor\eta j\rfloor$ trits of z and make **all** higher trits
through q uniformly random with error $o(1)$ in total variation.
This is the natural-depth part of OVERSHOOT §6. In its final
conditional projection argument choose a block prefix of any
fixed fraction small enough that its trit depth is at most
$\lfloor\eta j\rfloor$ with exponentially small failure
probability. Equivalently, in [AC §2](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/AC.md)
the tail of the conditional densities after that many blocks
is superpolynomially small in the number of blocks. The
incomplete outer block can be conditioned on. The bound
survives conditioning on q. This use of AC needs $H(r)>\gamma r$.

A coupling mismatch of probability $o(1)$ costs only $o(W/M)$
on averaging over slides, since each of the coupled points
is covered on fraction $W/M$ of the slides. In the modified
law, uniform spacing at most $3^{\eta j}$ gives absolute
error at most $3^{\eta j}/M$ for every slide. Choose
$\eta\gamma<\delta$. This proves (5). A pointwise estimate on
all slide positions is not asserted.

## 4. Lower bound and continuation past the chosen date

It suffices to take $u(r)\in O$ with $0<r<\theta$ and F
arbitrarily close to the supremum. Choose a small fixed
$\zeta>0$ and put
$$
    j=\left\lfloor\frac{(1-\zeta)k}{1-\gamma r}\right\rfloor,
            \qquad q=\lfloor rj\rfloor .
$$
Take $\zeta<\gamma r/2$, so $j>k$ for large k.
Then $W=3^qD/2^j=2^{\zeta k+O(1)}$ meets the requirements
of (5). Since words correspond bijectively to residues, the
number of starts of count q at date j is, with probability
tending to one over x,
$$
     (1+o(1)) D\,2^{-j}{j\choose q}
       =2^{k(1-(1-\zeta)(1-H(r))/(1-\gamma r)+o(1))}.             \tag{6}
$$
Here the relative formulation follows from convergence in
mean in (5). Among these starts the expected number whose
centered count changes by more than $k^{2/3}$ from j to J is
at most $2\exp(-c_C k^{1/3})$ times the exact mean in (6),
by the fair continuation on each arm. Markov's inequality
thus discards a vanishing fraction in probability. All the
retained arms have $U_i=(1-\zeta)u(r)+o(1)\in O$ for sufficiently
small $\zeta$. This gives (2).

The difference between (1) and (2) at the endpoints is useful.
An exact boundary word may be absent. Every fixed neighborhood
of an endpoint still contains exponentially many starts.
See [PALETTE](PALETTE.md) for the consequence for actual
component labels.
