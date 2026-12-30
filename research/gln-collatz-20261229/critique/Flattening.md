# Uniform Fourier decay of the exterior array with positive entropy

**Explore · PROPOSED.** Use the binary shortcut
$T(2x)=x,T(2x+1)=3x+2$ on $\mathbb Z_2$ and the maps
$$
    \Omega(2x)=6x+1,\quad\Omega(2x+1)=2x+1,\quad U_i(y)=3y+2^i.
$$
Draw W with probability law $\mu$ and put $Y_1=\Omega(W)$.
For $1\le i<l$ take independent fair bits, also independent
of W, leaving $Y_i$ unchanged or applying $U_i$ to give
$Y_{i+1}$. Put
$$
       \phi_l(n)=\mathbb E\exp(2\pi i nY_l/2^l).
$$
Thus we take the probability normalization of the array
[Torsion (8)](../cutoff/Torsion.md). The nontrivial
frequencies on its odd coset are represented by
$1\le n<2^{l-1}$.

For any **ergodic T-invariant law with positive entropy**,
$$
      \boxed{\displaystyle
        \max_{1\le n<2^{l-1}}|\phi_l(n)|\longrightarrow0.}        \tag{C101}
$$
It also holds for any mixture of such laws, by dominated
convergence. In particular $Y_l/2^l\bmod1$ tends in law to
the uniform distribution. This is a different conclusion
from [Shape §2](../cutoff/Shape.md) for the periodic part.
There is no contradiction: each periodic law has entropy
zero. We use no information about entropy of an actual
ordinary escape and do not prove it is positive.

The motivation was the use of simultaneous doubling and
tripling in spatial windows, for instance [PR 266, Columns
§3][columns]. Here a direct finite Fourier argument gives
(C101), with no measure rigidity theorem. The exterior
multipliers spend enough time on every power of three at
about half a logarithm of extra precision. We can condition
on the lower digits before taking advantage of this.

## 1. A finite inequality

Write $D_k$ for the supremum over $r\ge0$ of
$$
  \mathbb E\sum_v
   \Pr\big(W\bmod 2^{r+k}=v\mid W\bmod2^r\big)^2 .
$$
This is the mean collision probability of k new digits given
the first r. For $l\ge256$ put $k=\lfloor(\log_2 l)/2\rfloor$.
Even **without invariance**,
$$
           \max_{1\le n<2^{l-1}} |\phi_l(n)|\ll\sqrt{D_k}.       \tag{C102}
$$
For $2\le L\le l$ use frequencies of exact order $2^L$,
writing $n=2^{l-L}a$ with a odd. The order of three modulo
$2^j$, $j\ge3$, is $2^{j-2}$ by repeated squaring. A
binomial variable of m fair trials modulo d has each
probability
$$
              1/d+O(d^{-1}\exp(-c m/d^2))\qquad(m\ge d^2).
$$
Indeed the absolute values of its Fourier coefficients
are $|\cos(\pi h/d)|^m$, bounded by
$\exp(-c m\|h/d\|^2)$ with distance to the nearest integer.
Sum over the nonzero frequencies.

Suppose first $L>k$. Condition on $W\bmod2^{L-k}$.
The high k digits at level L, written as an integer
$V\bmod2^k$, have a conditional law p. The parity is
known, so $\Omega$ uses a fixed affine formula with
slope $3^e$, $e\in\{0,1\}$. Given the exterior bits,
the modulus of the conditional characteristic function
is exactly
$$
                 |\widehat p(a3^{e+J}\bmod 2^k)|,
$$
where J counts the applications of $U_i$. All translations
contribute phases of modulus one. Since J is binomial of
$l-1$ trials and $d=2^{k-2}$, each exponent modulo d has
probability $O(1/d)$. The d sampled frequencies are
distinct. By Parseval the conditional second moment over
J is at most $C(2^k/d)\sum_v p(v)^2$. Average over the
conditioned digits and apply Cauchy–Schwarz to get (C102)
at this order. In fact, when $L>k$ this proof shows
that the expectation over all exterior bits of the squared
modulus of the Fourier coefficient **conditional on those
bits** is $O(D_k)$, by Jensen over the conditioned W digits.
This variant allows an arbitrary multiplier of modulus
one depending on the exterior word before averaging.

For $2\le L\le k$ take the last $l-L$ bits separately.
Their translations vanish modulo $2^L$, so
$$
      \phi_l(n)=\mathbb E_{J'}\phi_L(a3^{J'}),
                     \qquad J'\sim\operatorname{Bin}(l-L,1/2).
$$
The average over the full period of powers of three is zero.
For $L\ge4$ this is because the half period adds $2^{L-1}$
to every odd frequency. For $L=2$ the two frequencies are
opposites and cancel at each odd site. For $L=3$, $U_2$
sends each odd site to its negative modulo eight. Averaging
over this last bit and over multiplication by three gives
the uniform orbit of all four odd sites.

Put $d=2^{L-2}$ for $L\ge3$ and $d=2$ for $L=2$.
Thus the binomial estimate and Parseval give
$$
  |\phi_l(n)|\ll e^{-c l/4^L}
          \left(\sum_v\Pr(Y_L\equiv v\bmod2^L)^2\right)^{1/2}
        \ll e^{-c l/4^L}\sqrt{D_L}.
$$
Indeed averaging permutations does not increase the
square norm and $\Omega$ has at most two preimages per
residue. The unconditional collision probability at
level L is bounded by $D_L$. Finally $D_L\le 2^{k-L}D_k$
by Cauchy–Schwarz on the further refinements. Since
$l/4^L\ge4^{k-L}$, this proves (C102).

## 2. Why the conditional collisions vanish

Under T the parity sequence of W is a stationary binary
process. A length j prefix determines its residue modulo
$2^j$ bijectively: changing W by an odd multiple of $2^i$
first changes the parity at step i. Thus $D_k$ is also
the supremum of mean conditional collisions for the next
k symbols after a past of length r. Extend the process to
its two-sided stationary law. This can be done by using
the same finite distributions on every translated block.
Ergodicity passes to this extension since invariant events
can be approximated by cylinders, then by their translates
into the future.

The supremum is attained in the limit of infinite past
by conditional expectation and martingale convergence.
For the actual sample let $p_i$ be the probability of the
symbol at date i conditional on its whole past, evaluated
at that symbol. By the chain rule, the probability of the
actual next k symbols given the past through date $-1$
is $p_0\cdots p_{k-1}$. Its expectation is exactly $D_k$.

Here $-\log_2 p_0$ is integrable, of expectation the entropy
rate h of the parity process. Indeed finite-past conditional
entropies converge to this expectation by continuity and
boundedness of the binary entropy function, and their
Cesàro averages are the block entropies divided by length.
The parity coding is a conjugacy to the one-sided shift,
so positive entropy is precisely $h>0$. By the ergodic
theorem $-k^{-1}\log_2(p_0\cdots p_{k-1})\to h$ almost
surely. Consequently $D_k\to0$ by bounded convergence,
proving (C101). For example, independent parity bits
with fixed bias $p\in(0,1)$ give the explicit upper
$$
            O\big(l^{\log_2(p^2+(1-p)^2)/4}\big)
$$
in (C101).

## 3. Boundary

For a general invariant probability, let w be the mass
of the zero-entropy part in its ergodic decomposition.
By (C101) and linearity the limsup of the same maximum
is at most w. A persistent signal on even a **moving**
nontrivial frequency would therefore force a zero-entropy
part. At the same time (C101) is consistent with the
entropy lower bounds in [Tail](Tail.md): small individual
Fourier coefficients need not give small total variation
or a fast enough rate of convergence. The calculation
does not give a converse or an upper excluding even
one periodic component.

[columns]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/orbit-sums/Columns.md
