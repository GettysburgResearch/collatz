# Fourier pressure of the two Collatz laws from exact rational sums

**PROPOSED theorem and written proof.** Fix an even Fourier moment.
Its exponential rate, summed over all frequencies at depth n, is
determined by the exact rational additive energies at a single
common grade. This includes all the overlaps among the summands.
It gives convergent two-sided bounds on the rate. It does **not**
by itself give summability when the rate is one.

## 1. Two orientations

Write d for a prime, and use rationals of denominator prime to d.
A unit also has numerator prime to d. Each letter i specifies a map

\[
                  f_i(x)=a_i+d u_i x,
\]

where \(u_i\) is a unit. For words w in chronological order, use
the first map outermost and write
\(f_w(x)=V(w)+d^{|w|}U(w)x\). The grade is the unit \(U(w)\).
The letters are independent with a common probability law.

* **Dyadic.** Take d=2 and a bit b of success probability p,
  \(a_b=b/3,\ u_b=3^{-b}\). The grade is \(3^{-Q}\) for a
  word with Q ones. The residue \(-V(w)\bmod 2^n\) gives the
  ordinary shortcut starting class for w.
* **Ternary.** Take d=3 and a positive gap g of probability
  \(p(1-p)^{g-1}\), \(a_g=u_g=2^{-g}\). The grade is
  \(2^{-D}\) at total gap D. Here
  \(V(w)=\sum_{j=1}^n 3^{j-1}2^{-D_j}\), where \(D_j\)
  is the j-th partial gap sum. These are the Syracuse residues
  in reverse time.

For either choice take \(0<p<1\). For the more general statement
assume there are fixed B and, for each sufficiently large n, sets
of good n-words such that

1. bad words have probability \(O(d^{-2n})\),
2. the good words have \(d^{o(n)}\) distinct grades,
3. the reduction of **sums of m good word values** modulo
   \(d^{Bn}\) is injective on the set of distinct rational sums.

Here m is any fixed positive integer, and B is an integer at least
two. In the dyadic case all words are good. Clearing \(3^n\)
leaves each value between 0 and \(6^n\), so B=4 suffices.
In the ternary case keep \(D_n\le Cn\) for a sufficiently
large positive integer C. Exponential Markov applies since
\(\mathbb E e^{t g}<\infty\) for small positive t. Clearing
\(2^{Cn}\) leaves each value between 0 and \(3^n2^{Cn}\).
Take \(B>1+C\log_3 2\).

## 2. Matching exponential bounds

Let \(\mu_n\) be the distribution of \(V(w)\bmod d^n\).
For independent n-words \(w_1,\ldots,w_{2m}\), let \(\Delta V\)
be the sum of the first m values minus the sum of the last m.
Define

\[
\begin{split}
 A_n&=\Pr(\Delta V\equiv0\bmod d^n)
   =d^{-n}\sum_{k\bmod d^n}|\widehat\mu_n(k)|^{2m},\\
 E_n&=\Pr(\Delta V=0\text{ in }\mathbb Q,
                         \ U(w_1)=\cdots=U(w_{2m})).
\end{split}
\]

Use unnormalized Fourier transforms of measures, so
\(\widehat\mu_n(0)=1\). The proposed identity is

\[
 \boxed{\displaystyle
  \lim_n A_n^{1/n}=\inf_n A_n^{1/n}
        =\max\{d^{-1},\ \sup_n E_n^{1/n}\}.}                 \tag{1}
\]

In particular strictly exponential growth of the Fourier sum has
a **finite witness** at one exact grade constraint. The infimum
and supremum give a terminating approximation algorithm to any
positive tolerance for either Collatz law at computable p.
For the geometric law one can truncate all gaps with an explicit
union bound at each finite depth.

Write \(S(\lambda)=\sum_x\lambda(x)^2\) on a finite cyclic group.
For any m units \(c_i\), the law of
\(\sum_{i\le m} c_i V(w_i)\bmod d^n\) has S at most \(A_n\).
Indeed Plancherel and Hölder apply with m factors, since each
unit permutes frequencies. This remains true for any mixture of
translates by convexity. Conditional on any first t lower digits
of such a sum, the next l digits are exactly such a mixture at
precision l. Reveal the t-letter prefixes in every arm, leaving
independent suffixes with new coefficients \(c_i U(w_i|_t)\).
In particular \(A_{n+l}\le A_n A_l\) by splitting S at depth n.
Let \(A=\inf_n A_n^{1/n}\), so \(A_n=A^{n+o(n)}\) by
submultiplicativity, and \(A\ge d^{-1}\) by the zero frequency.
Common grades and exact equations concatenate, so
\(E_{n+l}\ge E_n E_l\). Thus \(E=\sup_n E_n^{1/n}\le A\).

## 3. Uniform convolution gain below full dimension

The following step adapts the digit argument in
[PR 230, §§2–3](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/noether/PADIC.md).
Uniformity over different coefficients in the m arms is essential.

Use base-d logarithms, collision entropy \(H_2=-\log S\),
Shannon entropy H, relative entropy D and mutual information I.
Set \(\alpha=-\log A\). Suppose \(\alpha<1\), and fix
\(0<\sigma<1\). For all large l, all laws \(\lambda\) of
the m-arm unit sums at precision l, and any probability \(\nu\)
on the same group with \(H_2(\nu)\ge\sigma l\), there is a
uniform \(\epsilon>0\) such that

\[
                  H_2(\lambda*\nu)\ge(\alpha+\epsilon)l.       \tag{2}
\]

For completeness, suppose otherwise along a sequence, so the left
side is \(\alpha l+o(l)\) by the S bound in §2. For \(Z=X+Y\),
use the identity

\[
 H_2(\lambda*\nu)=\min_P\{H_P(Z)+2D(P\Vert\lambda\times\nu)\}.
\]

Indeed reference conditionals given Z minimize the cost for fixed
output law, and the excess for output law R is its relative entropy
from the normalized square of \(\lambda*\nu\). The same holds
with only one input. Under a minimizing P, the objective equals

\[
 H(X)+2D(P_X\Vert\lambda)+2D(P_Y\Vert\nu)+I(X;Y)+I(Z;Y).
\]

This uses \(H(Z\mid Y)=H(X\mid Y)\). The first two terms total
at least \(-\log A_l\), so the last three are \(o(l)\) and
\(H(Y)\ge H_2(\nu)-2D(P_Y\Vert\nu)\ge\sigma l-o(l)\).

Partition the digits consecutively from least significant upward.
For block j write \(W_j=(X_{<j},Y_{<j})\), equivalent to
\((Z_{<j},Y_{<j})\). Let \(L_j\) be the reference conditional
law of \(X_j\) given \(X_{<j}\) and put, at each history,

\[
 F_j=H(P_{X_j\mid W_j})+2D(P_{X_j\mid W_j}\Vert L_j).
\]

The chain rules give \(\sum_j\mathbb E F_j\) at most the
objective. In fact changing the conditioning from \(X_{<j}\)
to \(W_j\) in the first two terms adds precisely
\(\sum_j I(X_j;Y_{<j}\mid X_{<j})\le I(X;Y)\).
For a block of length h we have \(F_j\ge-\log A_h\)
by the conditional bound in §2. Also the sums over j of
\(I(X_j;Y_j\mid W_j)\) and \(I(Z_j;Y_j\mid W_j)\)
are at most \(I(X;Y)\) and \(I(Z;Y)\), respectively.

Fix a large h with
\(-h^{-1}\log A_h>\alpha-\sigma(1-\alpha)/32\).
The sum of the individual digit entropies of Y conditioned on
both lower prefixes is at least \(H(Y)-I(X;Y)\).
Averaging the h offsets of an h-digit partition gives one with
mean first-digit entropy of Y given both lower prefixes on full
blocks at least \(\sigma-o(1)\). At most h end positions are
lost. Thus at least a fraction \(\sigma/3\) of full blocks
and histories have this entropy at least \(\sigma/2\).

For a joint law of two blocks C and D, if the first digit of D
has positive entropy, and C and C+D are each independent of D,
the law of C is invariant by a unit difference of support points
of D, hence uniform. By compactness, when that entropy is at
least \(\sigma/2\) and both mutual informations are sufficiently
small, \(H(C)\ge(1+\alpha)h/2\). This applies conditionally
since the carry in \(Z_j\) is fixed by \(W_j\). The mean
local mutual informations are \(o(1)\) for fixed h, so for at
least a fraction \(\sigma/4\) of the full blocks and histories
we have \(F_j\ge(1+\alpha)h/2\). With the general bound on
all others this contradicts the supposed objective. This proves
(2).

## 4. Removing the individual grades

Assume \(A>\max(d^{-1},E)\). In the first n letters of m
arms restrict to good words. Group the tuples by their vector
of grades \(\mathbf u\) and low residue \(0\le z<d^n\) of
their sum. Write \(b_{\mathbf u,z}\) for the unnormalized
group probability, and \(\nu_{\mathbf u,z}\) for the conditional
law of \((\sum V_i-z)/d^n\bmod d^l\), where \(l=(B-1)n\).
For nonempty groups,

\[
 \sum b_{\mathbf u,z}^2\le A_n,\qquad
 \sum b_{\mathbf u,z}^2 S(\nu_{\mathbf u,z})\le d^{o(n)} E_n.  \tag{3}
\]

For the second inequality the left side counts exact collisions
of good tuple sums with **paired** grades, by injectivity at
precision Bn. On that cyclic group let \(\tau_u\) be the
subprobability distribution of a good n-word value of grade u.
For each vector its collision contribution is

\[
 S(\tau_{u_1}*\cdots*\tau_{u_m})\le
                  \prod_{i=1}^m S(\tau_{u_i}^{*m})^{1/m}
\]

by Fourier Hölder. If there are G good grades, summing the
right side gives at most \(G^{m-1}\sum_u S(\tau_u^{*m})\).
This is bounded by \(G^{m-1}E_n\), as required.

Choose \(0<\sigma<1\) so small that \(d^{\sigma(B-1)}E<A\).
By (3), groups with \(H_2(\nu_{\mathbf u,z})<\sigma l\)
have total squared mass exponentially smaller than \(A_n\).
After independent suffixes of length l, each group's high digits
are a convolution of its conditional law with an m-arm unit sum.
Its S is at most \(A_l\) in all cases and exponentially smaller
by (2) for all other groups. Thus the sum of squared norms of
the separate group measures is at most
\(d^{-\Omega(n)} A_n A_l\). Distinct z give disjoint supports,
and combining grades costs only \(G^m=d^{o(n)}\) by Cauchy.
The bad tuples have total mass \(O(m d^{-2n})\) at depth n.
**Keeping their suffixes**, their norm at depth Bn is bounded
by \(O(m d^{-2n})\sqrt{A_l}\) by the triangle inequality and §2.
Consequently \(A_{Bn}\le d^{-\Omega(n)} A_n A_l\),
contradicting the rate limit. This proves (1).

For the fourth moment, (1) turns any strict exponential excess over
the uniform rate into one finite inequality on integer carries at
one common grade per term. It makes no equidistribution claim for
a fixed ordinary trajectory.
