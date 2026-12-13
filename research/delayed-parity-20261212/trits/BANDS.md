# Fourier bands of arbitrary grade functions

**PROPOSED written theorem.** Use the shortcut $T(2v)=v$,
$T(2v+1)=3v+2$ on binary Haar X and the grade $Q_n$
counting odd departures before n. We give a uniform quadratic
form for the Fourier energy of **every bounded function of the
grade**, including the cross terms between different grades.
It involves the sign of the order of two binomial bridges.
One consequence is a mixing estimate against arbitrary fixed
tests when the translation is sampled in a critical interval.
In §5 this gives a version of [CAPTURE](CAPTURE.md) conditional
on the individual seed for a proportion tending to one of
the seeds.

## 1. Formulas

Take arbitrary complex $g(0),\ldots,g(n)$ of modulus at most
one and $f(X)=g(Q_n(X))$. Write
$$
       \nu=\log 2-(\log3)/2,\qquad
       \pi_n(q)=2^{-n}\binom nq .
$$
Use the Fourier transform with uniform probability on residues
modulo $2^n$, indexing frequencies $\theta$ by the corresponding
fractions modulo one. Let $\|\theta\|$ be distance to the
nearest integer. Then for some absolute $\kappa>0$, uniformly
in all these g and $0\le w\le1$,
$$
 \boxed{\displaystyle
 \begin{split}
   \sum_{\|\theta\|> e^{-\nu nw}}|\widehat f(\theta)|^2
       =\frac12\mathbb E\left[
                 |g(Q)-g(Q')|^2
                 \operatorname{erf}\left(
                    \frac{|Q-Q'|}{\sqrt n}\sqrt{\frac w{1-w}}
                                   \right)\right]+O(n^{-\kappa}),
 \end{split}}                                                    \tag{1}
$$
where Q and $Q'$ are independent with law $\pi_n$. At $w=1$
use one for the error function with distinct counts and zero
on equality. In particular the limiting main term there is
the **full variance** with no regularity assumption on g.
The formula keeps grade differences of order $\sqrt n$.
The arcsine factor appears by averaging the weight alone.

For $0<\epsilon<1$ put $r_n=\exp(-\nu n+n^{1-\epsilon})$.
For some $\kappa_\epsilon>0$ we have the following two
consequences, still uniform in g. Center $f_0=f-\mathbb E f$.

* For every arc I of length at most $r_n$ on the frequency
  circle,
  $$
           \sum_{\theta\in I}|\widehat f_0(\theta)|^2
                                  \ll_\epsilon n^{-\kappa_\epsilon}.   \tag{2}
  $$
* Let a be uniform on **any** arithmetic progression of
  N integers of step m, with $1\le m\le\exp(n^{1-\epsilon})$
  and $N\ge 1/r_n$. For any fixed complex test H of
  Haar $L^2$ norm at most one on the binary integers,
  $$
         \boxed{\displaystyle
          \mathbb E_a\left|\mathbb E_X
                       H(X) f_0(X+a)\right|^2
                                    \ll_\epsilon n^{-\kappa_\epsilon}.} \tag{3}
  $$
  The test may vary with n but must be the same for
  all translations in the progression. No smoothness or
  short prefix restriction on H is needed.

**Inputs and comparison.** We use the prefix estimate of
[EDGE §1](../local/EDGE.md) and the pair law with the
tie-to-fusion error of [FUSION §4](../probe/FUSION.md),
including their named inputs. The translation method and
logarithmic frequency parameter are as in
[PR 232, TERMINAL_ARCSINE](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/capacity/TERMINAL_ARCSINE.md)
and [TERMINAL_PROJECTIONS](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/capacity/TERMINAL_PROJECTIONS.md).
Those laws keep the terminal sign or sum individual squared
grade coefficients. On combining the unweighted count levels
before squaring, the off-diagonal contribution matters, as seen
even at constant g.

## 2. The two-translation experiment

Take $n^{-1/20}\le w\le1-n^{-1/20}$,
$M=\lfloor e^{\nu n w}\rfloor$ and independent uniform
$i,j\in[0,M)$ independent of X. Use starts $X+i,X+j$.
Put $k=\lfloor nw-n^{2/3}\rfloor$, $l=n-k$.
At date k the two prefix grades are within
$\sqrt n\log n$ of $k/2$ except with superpolynomially
small probability by the binomial tails. At every such r,
$$
             \log(M3^r2^{-k})=\nu n^{2/3}+O(\sqrt n\log n).
$$
Thus by EDGE (5) the prefix grades have joint law
$\pi_k\otimes\pi_k$ to an error smaller than every
inverse power of n in sum norm. This uses just the
specified-width estimate in that proof, also given in
[PACKING (5)](PACKING.md) for general M. Indeed given X
the two shifts are independent and their conditional
marginal probabilities approximate the binomial in mean
absolute value.

Given i, j and the low k digits of X, the arm with larger
grade has state $3^dY+c$, where d is the nonnegative
grade gap and Y the other state, conditionally fresh
binary Haar. The offset c is an ordinary integer and
$$
     |c|/3^d \le M3^{r_*}2^{-k}+B_1+B_2
$$
with $r_*$ the smaller grade and $B_1,B_2$ the real
intercepts of the two prefix words applied to zero.
This is the affine computation of EDGE §4. By their
bounded square-root moments we may impose $B_i\le n^{20}$
except on probability $O(n^{-10})$. Thus
$\log(2+|c|/3^d)\ll n^{2/3}$ while
$l\ge n^{19/20}$. By FUSION (6), conditional on these
prefixes the ordered counts at n have the comparison
law of a pair of independent count walks coalescing on
the first grade tie **from date k on**, to sum-norm error
$O(n^{-c_0})$ for some absolute $c_0>0$. This includes
d zero. The comparison law only depends on the two
prefix grades, so we can restore the small discarded
events and use the product law for the prefix grades.

Concretely let two counts be independent through date
k, then independent until they tie at or after date k,
and identical afterwards. Denote the pair's final law
by $P_{n,k}$. Both marginals are $\pi_n$ and the law
is symmetric. By the preceding argument and Parseval,
with $D_M(\theta)=M^{-1}\sum_{j=0}^{M-1}e^{2\pi i j\theta}$,
$$
 \begin{split}
  \sum_\theta(1-|D_M(\theta)|^2)|\widehat f(\theta)|^2
     &=\tfrac12\mathbb E |f(X+i)-f(X+j)|^2\\
     &=\tfrac12\sum_{q,r}P_{n,k}(q,r)|g(q)-g(r)|^2
                              +O(n^{-c_0}).                     \tag{4}
 \end{split}
$$

## 3. Exact off-diagonal formula and its limit

At $q<r$ the independent killed determinant of the two
binomials gives
$$
   P_{n,k}(q,r)=\sum_{a<b}\pi_k(a)\pi_k(b)
       [\pi_l(q-a)\pi_l(r-b)-\pi_l(q-b)\pi_l(r-a)] .
$$
Indeed the two walks cannot switch order before hitting
equality, and interchanging them after first equality
gives the reflected term. On exchanging a and b in the
second term one obtains
$$
   \boxed{\displaystyle
       P_{n,k}(q,r)=\pi_n(q)\pi_n(r)
                         \mathbb E\,{\rm sgn}(A_r-A_q),}          \tag{5}
$$
where $A_q,A_r$ are **independent** prefix counts through
date k conditional on final grades q and r respectively.
Use sign zero at a tie. Formula (5) is an identity for the
comparison pair for all $0\le k\le n$.

For $|q-n/2|,|r-n/2|\le\sqrt n\log n$ in the indicated
interior w range,
$$
      \mathbb E\,{\rm sgn}(A_r-A_q)
             =\operatorname{erf}\left((r-q)
                              \sqrt{\frac{k}{nl}}\right)
                                   +O(n^{-c_1}).                 \tag{6}
$$
Here are details of the uniform normal approximation.
The mass of $A_q$ at a is
$\pi_k(a)\pi_l(q-a)/\pi_n(q)$. Keep
$|a-k/2|\le10\sqrt n\log n$ and
$|q-a-l/2|\le10\sqrt n\log n$. The omitted tails are
smaller than any inverse power by the binomial tail
bounds and $\pi_n(q)\ge\exp(-3\log^2 n)$ for large n.
On this range Stirling replaces all three probabilities
by the normal densities of the corresponding means
and variances with relative error $O(n^{-c_1})$.
For a binomial of length m here the quartic term in
the log expansion is $O(n^2\log^4 n/m^3)$ and
$m\gg n^{19/20}$. Their ratio gives the normal density
of mean $kq/n$ and variance $kl/(4n)$. Replacing it
at lattice points by unit-bin masses costs
$O(\sqrt{n/(kl)})$ in sum norm by the integral of its
absolute derivative. The same bounds apply at r.
Rounding these two independent normals only affects
their order within distance one, at the same cost.
This gives (6) from the normal difference. Take any
sufficiently small absolute $c_1>0$.

Replacing $k/n$ by w in (6) costs $O(n^{-c_1})$ after
decreasing $c_1$. Indeed the logarithm of the scale
factor changes by $O(n^{-1/3+1/20})$ and
$x\,\operatorname{erf}'(x)$ is bounded. Summing (5) in
(4), omitting the negligible noncentral grades, proves
the smoothed form of (1).

## 4. Sharp cutoffs, small arcs and translation

Call the main term of (1) $A_n(w)$. It is nondecreasing.
For $w$ near zero it is $O(\sqrt w)$ using the second
moment of $Q-Q'$. Near one,
$$
      0\le {\rm Var}(f)-A_n(w)
                    \ll \sqrt{1-w}+n^{-1/2}
$$
by $\operatorname{erfc}(x)\ll e^{-x^2}$ and the
$O(n^{-1/2})$ maximal atom of $Q-Q'$. On compact
subintervals of $(0,1)$, and also on the interior range
in §2, its derivative is $O(1/(w(1-w)))$ by the same
logarithmic derivative estimate as in §3.

For $2n^{-1/20}\le w\le1-2n^{-1/20}$ bracket the sharp
left side of (1) by (4) with the parameter replaced by
$w\pm n^{-1/3}$, up to exponentially small errors in
$n^{2/3}$. Indeed with the smaller parameter,
$1-|D_M|^2$ is negligible inside the band
$\|\theta\|\le e^{-\nu n w}$ by
$1-|D_M|^2\ll M^2\|\theta\|^2$. With the larger parameter
$|D_M|\le1/(2M\|\theta\|)$ is negligible outside.
The derivative bound absorbs both changes of main term.
At the ends of the w range use monotonicity and the
bounds zero and $\operatorname{Var}(f)$ on the sharp
sum, with the two endpoint estimates. This proves (1).

For the arc estimate we can replace $\epsilon$ by any
smaller positive value. Take $b>0$ so small that
$b<\min(1/20,\epsilon)$ and put $\xi=n^{-b}$. By (1)
all frequencies with $\|\theta\|>e^{-\nu n\xi}$ together
cost $O(n^{-\kappa'})$ of the energy and the same holds
for $\|\theta\|\le e^{-\nu n(1-\xi)}$ after centering,
for some $\kappa'>0$. The remaining frequencies in any
one arc of length at most $r_n$ have distances to zero
within a factor two, since $r_n=o(e^{-\nu n(1-\xi)})$.
Thus they are covered by an annulus whose two logarithmic
parameters differ by $O(1/n)$ in $[\xi/2,1-\xi/2]$.
Subtract (1) and apply the derivative bound there.
This proves (2).

For (3) expand the correlation as
$\sum_\theta b_\theta e^{2\pi i a\theta}$ with
$b_\theta=\widehat f_0(\theta)\widehat H(-\theta)$.
The sum of absolute values is at most one by Parseval.
Discard $\|\theta\|>e^{-\nu n\xi}$ at power cost even
in this absolute sum, by Cauchy–Schwarz. When squaring
and averaging, the remaining pair $(\theta,\phi)$ has
weight of magnitude $|D_N(m(\theta-\phi))|$. Since
$m e^{-\nu n\xi}=o(1)$, this is at most $1/(2n)$
when $\|\theta-\phi\|>n/(mN)$. For closer pairs use
$$
       \sup_\theta\sum_{\|\phi-\theta\|\le n/(mN)}
                           |b_\phi|\ll_\epsilon n^{-\kappa''}
$$
by (2) with $\epsilon/2$ and Cauchy–Schwarz.
This proves (3) after decreasing the power.
## 5. Arrival laws given a typical seed

In the experiment [CAPTURE §1](CAPTURE.md), write
$t=(\log M)/\nu$ and $H(a)$ for first arrival at an address
of maximal exponential trit mass. Then the following
strengthening of CAPTURE (2) holds:
$$
  \boxed{\displaystyle
     \mathcal L\big(t/H(a)\mid a\big)
               \ \longrightarrow\ {\rm Beta}(3/2,1/2)
                        \quad\text{in probability over a}.}       \tag{7}
$$
This means convergence of the conditional expectations
of bounded continuous tests in probability over the seed.
The conclusion holds also when the first bit is one
or for the geometric walk with twice the gap count
replacing $H(a)$. The conditional moments of $(H(a)/t)^p$
converge to the constants in CAPTURE for $0<p<3/2$,
and diverge in probability at $p\ge3/2$.
In particular the mean over the letters **at a given seed**
is $(2+o(1))t$ for a proportion tending to one of the
seeds. The same conditional distributional limit holds
for any fixed choice, as a function of M, of the
subexponential candidate family E in CAPTURE §2.
These claims use all the stated hypotheses on seed sampling
in CAPTURE (2), including the option of prescribed classes.

Here are the details of the change to that proof. The
cut date s in CAPTURE §5 has
$s\sim(\log M)/\nu$ and $s\le(\log J)/\nu$ for large M,
where J is the interval length there. The allowed seeds
in it have step $m\le \exp((\log M)^{1-\epsilon})$ and
number $J/m+O(1)$. Thus (3) applies with n there equal
to s and $\epsilon$ slightly decreased.
Write $X=Z+a$ as in CAPTURE. For any bounded interval
I of scaled center grades and any interval J' of scaled
arm grades use
$$
       g(r)=1_{(r-s/2)/\sqrt s\in I},\qquad
       h(Z)=1_{\text{no candidate grade in J' at }s},
$$
where scaling in the last event is as in CAPTURE (3).
The latter is a fixed test on the low s bits of Z.
By (3), outside a proportion tending to zero of a,
the joint probability differs by $o(1)$ from the
product of its marginals, given a. To impose the
first bit, split the seed list by parity, ignoring
empty classes. Multiply h by the indicator of the
appropriate low bit of Z and normalize by its mass.
The proof with (3) is unchanged. The conditioned center
grade differs in law from its unrestricted binomial by
$O(s^{-1/2})$ in sum norm.

Thus the distance law CAPTURE (7) holds conditionally
in probability over a. More explicitly, restrict the
scaled center to $[-K,K]$ and partition into finitely
many intervals of width at most $\delta$. In each
interval bracket the required void event using the two
fixed extreme endpoints for each boundary of the test
interval. Use the preceding estimate simultaneously
on this finite list, then CAPTURE (3), then let
$\delta\downarrow0$ and $K\to\infty$. The error on
short boundary intervals is $O(\delta)+o(1)$ by
CAPTURE (5). All remaining prefix exceptions in
CAPTURE §6 have small conditional probability in
probability over a by Markov; the conditional two-arm
estimates there are uniform on the retained prefixes.
Consequently the calculation of CAPTURE (8) applies
in probability over the seeds. The limiting distribution
is continuous, giving (7). The geometric clock argument
is unchanged since the gap law at a given a is the
same, and the uniform deterministic tail bound of
CAPTURE (1) gives the conditional moment claims by
truncation. For the divergent cases only bounded
truncations and (7) are needed.

## 6. Keeping a short terminal word

For an absolute $c>0$ all three estimates (1)–(3) also
have the following version. Put
$$
        f(X)=g(Q_n(X),W_b(T^n X)),\qquad
        0\le b\le c\log_2 n,\quad |g|\le1
$$
where $W_b$ is the b-letter shortcut parity word.
Here the Fourier transform uses the period $2^{n+b}$.
In (1) replace $|g(Q)-g(Q')|^2$ by
$|g(Q,W)-g(Q',W')|^2$ with W and $W'$ independent
uniform b-words, independent of the two binomials.
Use the same zero-value convention on equal counts.
In (2), (3) simply center this new f by its mean.

Indeed the comparison in FUSION (6) includes independent
uniform next words on the off-diagonal and identical
uniform words on the diagonal. Its range of b applies
here since $l\ge n^{19/20}$ at the interior parameters.
The diagonal thus contributes zero to the difference in
(4). In (5), (6) one needs no changes to the count law.
The resulting main term at $w=1$ differs from the variance
by at most $O(n^{-1/2})$ due to equal independent grades.
The rest of §4 therefore applies with the same proof.
