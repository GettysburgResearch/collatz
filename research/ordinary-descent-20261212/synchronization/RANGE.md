# A two-sided hitting law for all the starts in a block

**Proposed written theorem.** Use [BLOCKS](BLOCKS.md).
Let \(k=\lceil\log_2 D\rceil\), \(J=C_0 k\) with a sufficiently
large fixed integer \(C_0\), and write
\[
  R_D=\max_{0\le i<D}q_i(J)-\min_{0\le i<D}q_i(J).
\]
There is a uniform relative asymptotic through the whole
transition and out into the far tail:
\[
 \boxed{\displaystyle
  \Pr(T_D>t)=(1+o_{D\to\infty}(1))\,
              \mathbb E\,\mathrm{erf}(R_D/\sqrt{t})\quad(t\ge1).}  \tag{1}
\]
The random variable on the right only needs **linear** time
in k to compute, meaning the number of Collatz steps per arm.
It is a finite distribution on \(2^J\) anchor classes.
No concentration assumption about this range is made. For
the tail capacity \(\kappa_D=\lim_{t\to\infty}\sqrt t\Pr(T_D>t)\)
of Leen, one obtains
\[
                       \kappa_D=
                 \frac{2}{\sqrt\pi}\,\mathbb E R_D+o(k).          \tag{2}
\]
The formula holds equally for the upper and lower limits
without using existence. For \(0<p<1/2\), one also gets
\[
                    \mathbb E T_D^p=
              \frac{\Gamma(1/2-p)}{\sqrt\pi}\,
                          \mathbb E R_D^{2p}+o(k^{2p}).            \tag{3}
\]
In particular every subsequential distributional limit of
\(R_D/k\) gives the corresponding limit of \(T_D/k^2\) as a
mixture of Brownian first-passage laws of variance rate \(1/2\).
See [EXTREMES](EXTREMES.md) for bounds on the mixing parameter.
This refines a Brownian lower comparison in
[Weaver 13, Theorem 10](https://rstation.ai/problems/collatz/papers/13).
The pair facts used below are proved in [PAIR](PAIR.md) and
[CLOCK](CLOCK.md), with the earlier sources indicated there.

## 1. The cost of touching a boundary and then separating

For the scalar pair let \(h\ge0\) be the initial gap and
\(U=|c|/3^h\) the normalized absolute offset. There is the
logarithmic estimate
\[
      \Pr(\sigma>u)\ll
      (h+1+\sqrt{\log(2+U)})/\sqrt{1+u}.                          \tag{4}
\]
Indeed run through \(b=\lceil C\log(2+U)\rceil\) steps.
The contraction in PAIR (3) with exponent \(1/2\) gives
bounded expected square root of the new normalized offset
for sufficiently large C. The signed count difference is a
martingale with jumps of size at most one. The expected
absolute difference is at most \(h+\sqrt b\) by the second
moment of its increments. Apply PAIR (1) for the remaining
time when \(u\ge 2b\), and use the trivial bound otherwise.

Let \(\tau\) be the first equality of counts, zero if already
equal. Then
\[
       \Pr(\sigma-\tau>u)\ll
              (1+\sqrt{\log(2+U)})/\sqrt{1+u}.                    \tag{5}
\]
In fact PAIR (4) gives
\(\mathbb E\sqrt{U_\tau}\ll 1+\sqrt U\).
Apply (4) at the stopping time and Jensen, using
\(\log(2+v)\le2\log(2+\sqrt v)\).
The numerator of (5) has **no dependence on h** other than
through U. The estimate applies conditionally on any initial
cylinder that gives the two affine arms.

## 2. A second observation date

Take \(b=\lceil k^{4/3}\rceil\) and \(J'=J+b\).
Use the notation \(S,N\) for the offset mass and the number
of distinct arms. BLOCKS (5)–(6) give
\[
    \mathbb E N_{J'}\ll 1+k^{1/3},\quad
    \mathbb E S_{J'}\ll k^{4/3},\quad
    \mathbb E N_J\ll k .
\]
By the binomial tail for each arm conditional on date J and a
union bound, the maximum absolute deviation of any arm's
additional count from \(b/2\) has expectation
\(O(\sqrt{b\log(2+k)})\). One integrates
\(\min(1,2\mathbb E N_J\,e^{-2z^2/b})\) in z.
Consequently the range \(R'\) at \(J'\) satisfies
\[
                    \mathbb E|R'-R_D|=o(k).                       \tag{6}
\]
Also with probability \(1-O_A(k^{-A})\) for every A we have
\(R'\le (C_0+1)k\). Indeed an additional deviation of at
least \(k/2\) is needed to violate this bound.

Choose two arms of smallest and largest count at \(J'\),
breaking ties measurably. Call them L and H, possibly the
same arm. Write \(\tau_*\) for the additional time until
their counts first agree. For each remaining arm use its
two comparisons with L and H, and include the L,H comparison.
The sum over this list of the numerators of (5) has expectation
\(o(k)\). To see this, each U is at most
\(B_i+B_j\le 2S_{J'}^2\), by the normalized affine formula.
There are at most \(2N_{J'}\) comparisons. On \(S_{J'}\le k^6\)
the assertion follows from the bound on \(\mathbb E N_{J'}\).
For larger S use the deterministic bound
\[
                  N_{J'}\le (J'+1)(1+S_{J'}^2)
\]
only as a spacing observation. To control the product in
expectation use the stronger estimate obtained by choosing
\(L=\lceil S^{2/3}\rceil\) in BLOCKS (4):
\[
                         N_{J'}\ll (J'+1)(1+S^{2/3}).
\]
On \(S>k^6\), \(S^{2/3}\sqrt{\log(2+S)}\ll
k^{-2}\sqrt{\log(2+k)} S\), so this contribution is
\(O(k^{2/3}\sqrt{\log(2+k)})=o(k)\).

Until the extreme counts first agree they are ordered.
Each intermediate count path starts between them and has
increments in \(\{0,1\}\). It must therefore have touched
one of the two boundary paths by \(\tau_*\), allowing an
initial touch. The count differences cannot jump across
zero. If all the listed comparisons fuse within u of their
own first touch, then **all arms** have fused by
\(J'+\tau_*+u\). Conversely they cannot all have fused
strictly after \(J'\) and before \(J'+\tau_*\), and if
fusion preceded \(J'\) then \(\tau_*=0\). Thus for \(t>J'+u\)
\[
  \Pr(\tau_*>t-J')\le\Pr(T_D>t)
    \le\Pr(\tau_*>t-J'-u)+\frac{o(k)}{\sqrt{1+u}} .              \tag{7}
\]
This uses (5) for a list fixed at \(J'\), so it does not
condition the future on which boundary gets touched first.

## 3. Asymptotics

First let \(t\ge c k^2\) for any fixed \(c>0\).
For \(s\ge t/2\), apply CLOCK (1) given the observations
through \(J'\). For \(R'=0\) the result is exact. On the
exceptional large ranges use PAIR (2) and the elementary
bound \(\mathrm{erf}(z)\le2z/\sqrt\pi\), with \(R'\le J'\).
Hence uniformly
\[
                \Pr(\tau_*>s)
                    =\mathbb E\,\mathrm{erf}(R_D/\sqrt s)
                         +o(k/\sqrt t).
\]
Replacement of the range uses Lipschitz continuity and (6).
Take \(u=\lfloor\epsilon t\rfloor\) for fixed small \(\epsilon\)
in (7) and then let \(\epsilon\downarrow0\). This proves (1)
with an additive \(o(k/\sqrt t)\) in this region.

As in BLOCKS §3, two arms have a gap at least \(k-1\) at
date \(k-1\). The change in their signed gap up to date J is
a bounded-increment martingale difference sum. In particular
\(R_D\ge k/2\) with probability tending to one. This proves
the relative form for \(t\ge c k^2\). For \(t=o(k^2)\) the
right side tends to one, and the left does too by the square
maximal inequality from date \(k-1\). This proves (1) over
all t by subsequences. For (2) take the upper and lower
limits for fixed D and then let D grow. For (3) the comparison
in (1) is uniform on integer times. It extends to real \(t>0\)
by squeezing between neighboring integers, using concavity
of the error function for large t and convergence to one for
bounded t. Integrate the tail, or condition on \(R_D\) and
substitute \(z=R_D^2/t\) into the density
\(R_D e^{-R_D^2/t}/(\sqrt\pi\,t^{3/2})\) for positive ranges,
with zero hitting time for range zero. This proves (3).
