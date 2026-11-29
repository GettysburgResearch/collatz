# Uniform mixing of fixed-weight cycle numerators at growing conductors

For a uniform binary word of length \(n\) and weight \(k\), put
\[
 B(w)=\sum_{j:w_j=1}2^j3^{|\{i>j:w_i=1\}|}.
\]
This is the numerator in the shortcut cycle equation
\((2^n-3^k)x=B(w)\). Fix \(0<\delta<1/2\).
There exist positive constants \(c_\delta,C_\delta\) such that for every
\(k/n\in[\delta,1-\delta]\), every \(d\ge5\) coprime to 6 and every
\(r\bmod d\), whenever
\[
 n\ \ge C_\delta\log(2d)\log\log(4d),
\]
one has
\[
 \boxed{\quad
 \left|d\,\mathbb P(B(w)\equiv r\bmod d)-1\right|
 \ \le C_\delta\exp\!\left(-c_\delta n/\log(2d)\right).
 \quad}                                                                  \tag{1}
\]
The same assertion, with adjusted constants, holds on primitive words,
on uniform positive compositions of \(n\) into \(k\) parts for their
Syracuse numerator, and on their primitive subfamily. In particular,
there is simultaneous relative equidistribution at every residue for
all conductors \(d\le\exp(c'_\delta n/\log(2n))\), with \(c'_\delta>0\)
sufficiently small. The conductor may be composite and need not divide
\(2^n-3^k\).

Konan108's [paper 245](https://rstation.ai/problems/collatz/papers/245),
November 29, 2026, proves exponential convergence at zero for each
fixed \(d\mid2^n-3^k\), including a primitive/composition transfer.
Its own §6 distinguishes that statement from a growing-modulus estimate.
Its main fixed-conductor results are reported compiled externally in
Lean/Mathlib. We give a separate written proof and use no formal result
from that paper. Adjacent swaps were used for a mean singular-factor
bound in [the prime-ray packet](PRIMES_ON_ALMOST_EVERY_INVERSE_RAY.md),
commit 2a78ef5e. The modulus-dependent arithmetic here is the count of
sparse carries along a *varying* multiplier path. Classical
Chung–Diaconis–Graham work treats a fixed multiplier with independent
additive increments; see [Eberhard–Varjú](https://arxiv.org/abs/2003.08117).

## Predictable adjacent-pair orientations

Write \(\widehat\mu(\xi)=\mathbb E\exp(2\pi i\xi B/d)\). Take the
rightmost \(M=\lfloor\delta n/8\rfloor\) adjacent disjoint pairs,
starting at raw positions \(j_0+2j,\ j=0,\ldots,M-1\).
Expose their counts \(c_j\in\{0,1,2\}\) from **right to left**. Given
all counts, the orientations of pairs with count 1 are independent fair
bits, independent of the remaining prefix. Swapping their orientation
changes \(B\) by
\[
 a_j=2^{j_0+2j}3^{\sum_{i>j}c_i}.
\]
This difference does not depend on any other orientation, since the
grades of the other pairs stay fixed. Define \(r_j\) to be the centered
integer representative of \(\xi a_j\bmod d\). It is known before the
count of pair \(j\) is exposed. With \(f_j=|\cos(\pi r_j/d)|\) when
\(c_j=1\) and \(f_j=1\) otherwise, conditioning yields
\[
 |\widehat\mu(\xi)|\ \le\mathbb E\prod_j f_j.                            \tag{2}
\]
The expectation is under the actual, unmodified exact-grade law.
Before each exposure at least \(\delta n-2M\) zeros and as many ones
remain. If \(R\) positions and \(u\) ones remain, the conditional
probability of count 1 is \(2u(R-u)/(R(R-1))\), bounded below by a
positive constant depending only on \(\delta\). This deterministic
bound is the reason to use a sufficiently short fixed fraction of the word.

Call a location large if \(|r_j|\ge d/16\). The conditional squared
factor \(\phi_j=\mathbb E(f_j^2\mid\text{previous exposures})\) is
at most \(\exp(-\eta\,1_{\{|r_j|\ge d/16\}})\), with \(\eta>0\)
depending only on \(\delta\). For \(n\) sufficiently large it is
positive, since turning up an unmixed pair has positive probability.
In exposure order the product of the factors \(f_j^2/\phi_j\) has
mean one by the tower property. Cauchy–Schwarz in (2) gives
\[
 |\widehat\mu(\xi)|^2
 \le \mathbb E\prod_j\phi_j
 \le \mathbb E\exp(-\eta N_{\rm large}(\xi)).                            \tag{3}
\]
In particular the count law in (3) is independent of \(\xi\);
tilting it separately at different frequencies would spoil the next step.

## Counting carries for any fixed count path

Set \(L=\lceil\log_4 d\rceil\). In a chunk of \(L+1\) consecutive
pair positions there are \(L\) integer relations
\[
 4r_{j-1}=3^{c_j}r_j+d\,t_j,\qquad |t_j|\le 6.                         \tag{4}
\]
Indeed the congruence follows from the \(a_j\)'s and
\((4+9)/2<7\). If neither endpoint is large then
\(|4r_{j-1}-3^{c_j}r_j|<13d/16<d\); hence \(t_j=0\).
For a fixed sequence of pair counts the carry vector in (4)
determines the rightmost residue in the chunk: telescoping gives
\(4^Lr_{\rm left}=3^{\sum c_j}r_{\rm right}+dT\), with \(T\)
determined by the carries and the counts. Reduction modulo \(4^L\)
determines \(r_{\rm right}\) modulo \(4^L\), which is at least \(d\).
There is at most one centered representative. Since \(a_j\) is a
unit modulo \(d\), this determines \(\xi\) as well, without a
primitivity condition on the frequency.

If \(b\) of the \(L+1\) places are large, there are at most \(2b\)
nonzero carries. For every fixed complete count path, at most
\((1+12L)^{2b}\) frequencies have this value of \(b\). Encode a
nonzero carry by its location and signed value, list these locations
in order, and pad the list with zeros. For \(\xi\ne0\) one always
has \(b\ge1\), since the all-zero carry vector forces
\(4^L\mid r_{\rm right}\) and therefore \(\xi=0\).

## Fourier energy and two independent halves

Divide the \(M\) positions into \(J=\lfloor M/(L+1)\rfloor\) whole
chunks and discard the leftover positions from the upper bound (3).
Let \(b_a\) be the large count in chunk \(a\). Generalized Hölder on
the **same** product space of counting measure on nonzero frequencies
and probability on complete count paths gives
\[
 \sum_{\xi\ne0}|\widehat\mu(\xi)|^2
 \le\prod_{a=1}^J
 \left(\sum_{\xi\ne0}\mathbb E e^{-\eta J b_a(\xi)}\right)^{1/J}
 \le\sum_{b\ge1}(1+12L)^{2b}e^{-\eta Jb}.                               \tag{5}
\]
No independence of the chunks is assumed. The last inequality holds
path by path, including the random unit scaling contributed by all
later chunks. If \(J\ge C_\delta\log(2L)\), this is at most
\(C_\delta e^{-\eta J/2}\). This proves the nontrivial Fourier
energy estimate with no loss depending polynomially on \(n\).

Split the original word into halves \(u,v\) with lengths
\(n_1=\lfloor n/2\rfloor,\ n_2=n-n_1\). Conditional on their grades,
both halves are independent exact-grade words and
\[
 B(uv)=3^{|v|_1}B(u)+2^{n_1}B(v).                                      \tag{6}
\]
Both local grade proportions lie in
\([\delta/2,1-\delta/2]\) except on an event of probability
\(O_\delta(e^{-c_\delta n})\) by the hypergeometric tail bound.
On the good event, Fourier inversion, Cauchy–Schwarz on nonzero
frequencies in (6), and the two estimates (5) bound the pointwise
relative error by \(C_\delta e^{-c_\delta n/\log(2d)}\), since
both multipliers permute those frequencies. On the exceptional event
the relative error is at most \(d\) in absolute value. Increasing
\(C_\delta\) in the size condition absorbs \(d e^{-c_\delta n}\).
This proves (1).

A proper word power is an \(e\)-fold repetition for some
\(e\ge2\) dividing both \(n\) and \(k\). Its probability is bounded
by \(\sum_e\binom{n/e}{k/e}/\binom nk\ll_\delta n^2e^{-c_\delta n}\)
by the elementary entropy bounds on binomial coefficients. Conditional
restriction to the primitive words therefore costs
\(O_\delta(d n^2e^{-c_\delta n})\) in the relative error. Uniform
positive compositions correspond to uniform words of this grade
beginning with a one: each part \(a\) spells \(10^{a-1}\). For
\(w=1v\), \(B(w)=3^{k-1}+2B(v)\) and \(v\) is uniform with length
\(n-1\), grade \(k-1\). Thus (1) transfers to **all** residues of the
composition numerator. The primitive exception bound transfers after
conditioning on the first one, whose probability is at least \(\delta\).

This controls all growing divisors in its stated range on the
cycle relation lattice. On the near-critical line \(\Delta=2^n-3^k\)
can have exponential size in \(n\), and a hypothetical integer
cycle selects a particular word. Equation (1) gives neither a
relative estimate at modulus \(\Delta\) nor a deterministic exclusion
of that selected word.
