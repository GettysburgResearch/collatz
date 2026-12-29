# The inverse-word supply needed for all escape speeds

**Explore · PROPOSED, source-qualified.** The analytic input for the
lower bounds in [Lags](Lags.md) is the supplied-state theorem of
[Weaver 127 v1, Theorems 1 and 5][weaver], used through the finite
policy argument of [Tilted entropy transfer, through (4)][tilt].
This note checks the absolute continuity condition on the entire
closed parameter range needed here. The proof uses [Leen’s
carry and trit information method][leen] and the carry length
calculation in [PR 248, Fourier §5][fourier]. No novelty is claimed
for the interval of absolute continuity. Compare also
[rStation 422 v1, Theorem 2][buffered], which reports a wider
interval by a different calculation.

## 1. Required assertion

For $2\le a\le3$, use independent gaps of probabilities
$p(g)=\theta(1-\theta)^{g-1}$, $\theta=1/a$. Use natural logarithms
for entropy in this note, so
$$
           H=a\log a-(a-1)\log(a-1)
$$
is the entropy of one gap. From any odd positive unit $y$, a legal
inverse letter takes $y$ to the unit $(2^g y-1)/3$. For each
$\varepsilon>0$ and all sufficiently large $d$, **every** supplied
odd positive unit admits at least
$$
                     \exp\big(d(H-\log3-\varepsilon)\big)         \tag{1}
$$
legal words of length $d$ with $|S_d/d-a|\le\varepsilon$,
where $S_d$ is the total of the gaps. Distinct words give distinct
odd starts by determinism of the odd return and its valuations.
We need no exact-total adjustment, initial real-offset restriction
or positive central row floor.

## 2. A trit comparison

For a probability $P$ on one trit put
$J(P)=|\sum P(l)e^{2\pi i l/3}|^2$, $D(P)=\log3-H(P)$.
Then
$$
      \tfrac89 J(P)\le D(P)\le2J(P),\qquad J(P*Q)=J(P)J(Q).      \tag{2}
$$
The upper bound follows from $\log x\le x-1$ and Parseval. For
the lower bound write $3P(l)=1+2r\cos(\phi+2\pi l/3)$ with
$r^2=J(P)$. Along the segment from the uniform law to $P$ with
parameter $0\le t<1$, the second derivative of $D$ is
$$
 \frac{2r^2(1-rt\cos(3\phi))}
      {1-3r^2t^2+2r^3t^3\cos(3\phi)}
 \ge\frac{2r^2}{1+rt-2r^2t^2}\ge\frac{16}{9}r^2.
$$
Indeed the denominator is the product of the three scaled
probabilities, and the fraction is minimized at $\cos(3\phi)=1$.
Integration proves (2), by continuity also on the boundary.

Let $Y=\sum_{i\ge1}3^{i-1}2^{-S_i}$ in $\mathbb Z_3$. Write $I_j$
for the expected $J$ of the conditional law of trit $j$ given
its preceding trits, starting with $j=1$. Giving more information
can only increase this expectation, by convexity. Translations
and multiplication by fixed ternary units preserve it, since at each
prefix the induced permutation of one trit preserves $J$. Conditioning
on the first gap in $Y=2^{-g}(1+3Y')$ with $Y'$ an independent
copy shows $I_{j+1}\le I_j$.

## 3. Entropy of a carry

Use $\gamma=\log_2 3$ and $\kappa=a/\gamma-1>0$. Fix small
$\xi>0$ and $m=\lceil(\kappa+\xi)d\rceil$. For
$Z_d=\sum_{i\le d}3^{i-1}2^{-S_i}$, take
$u=S_d$, $r=Z_d\bmod3^d$ with an integer representative, and
$$
                C=2^u(Z_d-r)/3^d .
$$
This is an integer. With $Y'$ given by the independent suffix,
$(Y-r)/3^d=2^{-u}(C+Y')$. We have
$$
         H(C\bmod3^m\mid u,r)\ge d(H-\log3)-o(d).               \tag{3}
$$
Indeed $2^uZ_d<3^{d+m}$ with probability tending to one. Here
$S_d/d\to a$, and the real $Z_d$ stay bounded almost surely
since $a>\gamma$. On that event the triple
$(u,r,C\bmod3^m)$ determines the positive integer $2^u Z_d$ and
then the word by binary valuations at fixed total, as in
[Cone §2](Cone.md). The omitted event costs $o(d)$ entropy.
The word information has second moment $O(d^2)$ by independence
and the geometric tails, so its expectation on that event is
$o(d)$ by Cauchy–Schwarz. The event indicator costs at most
$\log2$. Finally $H(u)=O(\log d)$ by comparison with a geometric
law of the same mean, and $H(r)\le d\log3$.

Let $e_j$ be the expected deficit $D$ of the conditional law of
trit $j$ of $C$, given $(u,r)$ and the preceding carry trits.
By (3) and the entropy chain rule,
$$
       \frac1m\sum_{j=1}^m e_j
       \le\log3-\frac{H-\log3}{\kappa+\xi}+o(1).
$$
Condition on $(u,r)$ and, for the next $j$ digits, on the two
separate preceding trit strings of $C$ and $Y'$. They determine
all lower trits of $Y$ and the addition carry. Independence and
(2) give
$$
                 I_{d+j}\le \tfrac98 e_j I_j.                   \tag{4}
$$

## 4. A summable exponent throughout the required interval

At $\xi=0$ the mean deficit bound is $g(a)/\kappa$ with
$g(a)=a\log2-H$. The key numerical slack is
$$
   \frac{g(a)a\gamma}{(a-\gamma)^2}\le
   \frac{(5\log2-3\log3)3\gamma}{(3-\gamma)^2}
       <0.42<4/9 .                                               \tag{5}
$$
For monotonicity use $g(2)=g'(2)=0$ and
$1/6\le g''(a)=1/(a(a-1))\le1/2$. Consequently
$g(a)\le(a-2)g'(a)-(a-2)^2/12\le(5/6)(a-2)g'(a)$.
Differentiating the left side of (5) now uses
$6a(a-\gamma)-5(a+\gamma)(a-2)>0$ on $[2,3]$,
as is seen by expanding the quadratic. The numerical bound follows
already from $\gamma<1.585$, $\log2<0.694$, $\log3>1.098$.

Equivalently, $(9/8)g(a)/\kappa$ is strictly below
$\kappa/(2(1+\kappa))$. This last quantity is the limiting average
of $j/(d+m)$ over $1\le j\le m$ as $\xi\downarrow0$. Thus for
sufficiently small fixed $\xi,\eta>0$ and some $\tau>1$, the
average bound for $(9/8)e_j$ is strictly below
$$
 \frac1m\sum_{\eta m\le j\le m}
                    \left(\frac{j}{d+m}\right)^\tau
$$
for all sufficiently large $d$, by continuity of the limiting
integral at $(\xi,\eta,\tau)=(0,0,1)$. For at least one
$j\in[\eta m,m]$, (4) and monotonicity then give
$I_{d+m}\le(j/(d+m))^\tau I_j$.

Since the successive $d+m$ have bounded gaps, for any
$1<\tau'<\tau$ and every sufficiently large $N$ we have
$I_N\le(j/N)^{\tau'} I_j$ for some $j<N$. Use the last $d+m\le N$
and that $m/(d+m)$ is bounded away from one. Induction yields
$I_N=O(N^{-\tau'})$. The relative entropies of the finite trit
projections against Haar are therefore bounded by
$2\sum I_j<\infty$ by (2). The cylinder densities form a uniformly
integrable martingale, proving absolute continuity. The strict
slack also persists in a neighborhood of each endpoint by continuity.

## 5. The supplied-state input

For precision, here is how [Tilted entropy transfer][tilt] uses
absolute continuity. We give its argument up to the needed
conclusion and identify where [Weaver][weaver] enters.

Write $\rho$ for the density of $Y$ relative to normalized Haar
on the units. The law equation gives
$\rho(z)=3\sum_{g\text{ legal at }z}p(g)\rho((2^g z-1)/3)$
almost everywhere. Thus its zero set is absorbing up to Haar null
sets under uniform legal choices through gap six. Weaver Theorem 1
gives Haar as the unique stationary law for that chain. If the zero
set had positive Haar measure, Haar conditioned there would be
stationary as well, a contradiction. Hence the two laws are
equivalent.

Given $Y=z$, a length-$k$ word $w$ of its code has conditional
probability
$$
            3^k p(w)\rho(I_wz)/\rho(z)
$$
on legal paths, where $I_w$ is the iterated inverse. This follows
by changing variables along the coding maps, simultaneously for
the countably many words. In a sampled code the starting and
ending states have the same marginal law, so the log density ratio
divided by $k$ tends to zero in probability. The ordinary law of
large numbers on the gaps therefore gives limiting mean cost $a$
and information per letter $H-\log3$ in probability. For any
small $\eta>0$, outside a set of source states of measure tending
to zero, at least half the conditional mass consists of words
within $\eta$ of the mean cost and of individual probability at
most $\exp(-k(H-\log3-\eta))$. This count conclusion transfers
to Haar by equivalence. The count test uses just the first $k+1$
trits. Both first-trit classes have good Haar probability tending
to one.

For large fixed $k$, at a good state choose uniformly among the
words in the count test, defined by cost and legality. Else choose
a legal length-$k$ word of gaps at most six. The rule has a finite
gap cap $R\ge6$ and reads $k+1$ trits at block entry. From either
first-trit Haar class, conditioning on that entry window and the
chosen word leaves a fresh Haar tail at block exit beyond the first
trit, since the slope is a unit divided by $3^k$. Use a stationary
mixture of the two entry classes for the resulting two-state matrix.
The mean cost per letter is within $O(\eta)$ of $a$, and the
word entropy given the entry window is at least
$k(H-\log3-O(\eta))$.

Take the mean occupation masses on pairs of the current $k+1$
trit window and action over the block. They satisfy stationary
flow equations with the next free trit uniform, because the
undisclosed tail is independent of the selected word and the
boundary distributions agree. Conditional entropy of an action
given just the current window is at least its entropy given the
entry window and prior actions. Indeed the current window is
then determined by additionally revealing fresh Haar digits
independent of the word. The chain rule and concavity for the
averaged flow therefore preserve the lower entropy rate.
Mix a sufficiently small positive proportion of the stationary
flow of a full-support capped finite rule into this flow and
divide by the state marginal. This gives strictly positive
legal action probabilities while changing the cost and entropy
bounds by $O(\eta)$. The stationary window distribution with
a Haar tail is stationary for the actual inverse rule by the
same fresh-trit calculation.

Here we use Weaver Theorem 5, including positivity for the auxiliary
flow and uniqueness of the stationary law for the resulting
finite-precision rule. The empirical averages of one-step cost
and negative log action probability converge in probability
**uniformly over supplied states** to their stationary means.
Indeed for the conditional means, which are continuous, the
Cesàro expectations converge uniformly by compactness and
uniqueness for a Feller kernel. Divide time into large fixed
blocks with uniformly close expected averages. Bounded martingale
differences of the block totals from their conditional expectations
give concentration over many blocks. This also handles the random
actions themselves.

Choose $\eta$ small compared with $\varepsilon$ and then $d$ large.
From every supplied unit, at least half of the mass is now on
legal length-$d$ words in the desired cost interval, each of
probability at most $\exp(-d(H-\log3-\varepsilon/2))$.
This proves (1), subject to those supplied-state inputs.

[leen]: https://doi.org/10.5281/zenodo.23268832
[weaver]: https://rstation.ai/problems/collatz/papers/127/v1
[buffered]: https://rstation.ai/problems/collatz/papers/422/v1
[tilt]: https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/machinery/phase4/TILTED_ENTROPY_TRANSFER.md
[fourier]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/strike/FOURIER.md
