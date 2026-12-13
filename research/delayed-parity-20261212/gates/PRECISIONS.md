# Extra odd departures on the entire initial ascent

**PROPOSED.** This note uses a positive integer companion, a negative
integer companion and returns close to powers of two. It addresses the
last question in [PR 228, full ascent](https://github.com/GettysburgResearch/collatz/blob/40982e3712b42f081b0a94d6fc763b48c5deb10c/research/ordinary-20261202/sibling/OPTIMAL_ANCESTORS_THROUGH_THE_FULL_ASCENT.md).
Its exact finite threshold is denoted there by \(\widehat j_h\).
Here the count of exceptional precisions is uniform in the location
of the interval. The elementary bounds below do not depend on the
proof of the exact threshold.

Use \(T(2k)=k,\ T(2k+1)=3k+2\), and \(S\) for the next odd
state after a single odd departure and all its following halvings.
Put \(\gamma=\log_2 3\), \(\kappa=\gamma-1\).
Let \(h\ge1\), and allow **all** positive odd \(x>1\) with
\(3^h\mid x-1\). A visitor is a positive \(z<x\) reaching
\(T^i x\) for some \(0\le i\le v_2(x+1)\). The visitor's
clock is unrestricted. If r counts odd departures from z to the
specified meeting, define
\[
                      j=r-i-h .
\]
PR 228 gives the bound \(j\ge1\) and an exact finite minimization
on each ring \(h=v_3(x-1)\). Here we prove the following.

* For every fixed J, the h allowing even one visitor with
  \(j\le J\) form a finite union of sets with gaps tending to infinity.
* In any N consecutive positive precisions h, the number allowing
  \(j\le J\) is
  \[
             O\!\left(2^{\kappa J}N/\log N\right)
                 \qquad(1\le J\le \log_2 N).                  \tag{1}
  \]
  Thus, outside a proportion tending to zero, *every* visitor
  has \(j>(1/\kappa-\epsilon)\log_2\log_2 N\) for any
  fixed \(\epsilon>0\).
* **Source-qualified improvement.** Assuming the irrationality
  exponent of \(\gamma\) is at most three, the count is
  \[
             \le 2^{\kappa J} N^{\gamma/(\gamma+\kappa)+o(1)}.   \tag{2}
  \]
  Consequently one may replace the preceding lower bound for j by
  \((1/(\gamma+\kappa)-\epsilon)\log_2 N\). Its coefficient
  before subtracting \(\epsilon\) is about 0.46085.
  The outside input is the statement of
  [Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11)
  cited in [PR 229, Parity rank](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/descent/PARITY_RANK.md).
  We checked the cited statement for multiplicatively independent
  positive rationals, applied here with 3 and 2. We did not verify
  its proof or run its formalization.

The order of quantifiers is important. There is one exceptional set
of h for the whole collection of starts, dates and lengths. The claim
does not exclude exceptional precisions at arbitrarily large h.

## 1. One short list of positive starting values

A trailing sequence of common edges can be deleted from the meeting,
leaving j unchanged. If \(i>0\) the final visitor departure must
now be even. As in [the signed argument](SHADOW.md), more than i
odd inversions are necessary, since reversing an odd step multiplies
the value plus one by \(2/3\). Stop just after i odd inversions, at
\[
             w=2^E(x+1)-d=b+2^E(x-1),\qquad b=2^{E+1}-d,         \tag{3}
\]
where E is the number of doublings so far. For positive i the signed
path from \(-d\) to \(-1\) is simple and has E even and i odd
departures. It starts odd. For \(i=0\) use the empty path with
\(E=0,d=1,w=x\). In either case b is odd,
\(2^E\le b<2^{E+1}\), and
\[
                    0<2-b/2^E\ll 2^{-\kappa i}                 \tag{4}
\]
by the signed product bound (2) of SHADOW.

The next h odd inverses, with any interspersed doublings, apply
integrally to the positive point b too, by (3). Up to this budget
the whole affine comparison F, from x to the current reverse state,
satisfies \(F(1)\ge1\) and \(F(-1)\le-1\). The latter uses just
real arithmetic after the signed cut. Hence its slope is at least
one, and \(F(x)\ge x\). This recovers \(j\ge1\).

Stop the second part just after its h-th odd inverse, with raw
length L. Write p for the corresponding companion starting from b.
It is a positive odd integer with
\[
                  S^h p=b,\qquad
        \text{physical value}=p+2^{E+L}(x-1)/3^h.               \tag{5}
\]
The equality for S uses that both p and b are odd, so the h
forward odd departures include their complete halving runs.
We may replace z by its odd part. Its initial halvings precede
the j remaining odd departures in forward order. Thus
\[
       x-1\ge z+1>(2/3)^j 2^{E+L}(x-1)/3^h ,
                \qquad 2^{E+L}/3^h<2^{\kappa J}.                 \tag{6}
\]
Define the increasing correction
\[
 C_t(p)=\sum_{a=0}^{t-1}\log_2(1+1/(3S^a p)).
\]
Equations (5) and (6) give
\[
             p\,2^{C_h(p)}=2^L b/3^h<2^{\kappa J+1}.             \tag{7}
\]
Consequently it suffices to use fewer than \(2^{\kappa J+1}\)
choices of p for the entire search. For one such p set
\(R=1+\kappa J\). All eligible h occur before \(C_h(p)>R\).

## 2. A second, ordinary visit at a controlled height

Let \(I\ge1\). For fixed p the number of eligible h with
\(i\le I\), over **all** positive h, is
\[
                    O((I+1)(R+I+1)3^I).                        \tag{8}
\]
Indeed b and \(-d\) agree modulo \(2^{E+1}\). Follow their first
E ordinary forward steps together. If q of them are odd, then
\[
             0<T^E b=2\cdot3^q+T^E(-d)<2\cdot3^q,\qquad q\le i .
\]
The inequality \(q\le i\) uses the full signed path length
\(E+i\). Taking the odd part yields
\(S^{h+q}p<2\cdot3^I\), also valid at \(E=i=0\).
Each such index \(h+q\) charges \(\gg3^{-I}\) to the increasing
correction. Through the charged step its value is at most
\(R+I+1\), since one summand is less than one. Each index is
used by at most \(I+1\) values of h. This proves (8), including
the case of a periodic positive orbit of p.

On all the remaining eligible h, (4) and (5) give
\[
 \left\|\log_2 p+h\gamma+C_h(p)\right\|_{\mathbb R/\mathbb Z}
                  \ll 2^{-\kappa I}.                           \tag{9}
\]
Thus the two companion paths give a choice between a charged low
visit and a narrow dyadic interval. This use of (8) is necessary.
Taking i arbitrarily large in (4) without ruling out small i would
not yield (9).

For fixed J and p, if eligible dates h are infinite then
\(C_h(p)\) has a finite limit by (7) and monotonicity.
By (8), \(i\to\infty\) along those dates. Hence two such dates
cannot have a fixed positive difference infinitely often, by
irrationality of \(\gamma\). The union uses finitely many
p. For example, in any fixed-length interval sufficiently far out
there are at most \(2^{\kappa J+1}\) eligible h, with the starting
cutoff allowed to depend on the interval length. No pairwise phase
separation for different p is needed.

## 3. Uniform quantitative estimates

Work in an arbitrary interval of N positive indices for one p.
For an integer cutoff \(Q\) and any two indices differing by
\(1\le t\le Q\),
\[
                    \|t\gamma\|\gg 3^{-Q}.
\]
This follows by comparing the distinct integers \(3^t\) and the
nearest power of two in logarithmic distance. Use
\(Q=\lfloor(\log_2 N)/(8\gamma)\rfloor\) and
\(I=\lceil (\log_2 N)/(4\kappa)\rceil\).
Partition the indices into intervals of length Q, and split also
whenever \(\lfloor N^{1/4} C_h(p)\rfloor\) changes, retaining only
\(C_h(p)\le R\). Each resulting piece has at most one date from
(9), since the total allowed phase error is \(O(N^{-1/4})\) and the
spacing is \(\gg N^{-1/8}\). The number of pieces is
\(O(N/Q+1+RN^{1/4})\). The bound (8) is
\(O((1+\log N)^2N^{\gamma/(4\kappa)})\), where
\(\gamma/(4\kappa)<1\). Summing over p proves (1).

More generally, if the irrationality exponent is bounded by
\(\mu\ge2\), the number in (1) is at most
\(2^{\kappa J} N^{1-a+o(1)}\), where
\(a=\min(\kappa/(\gamma+\kappa),1/\mu)\).
For example some fixed positive a follows from the classical
[Baker–Wüstholz bound, Theorem 5.2.3](https://webspace.science.uu.nl/~beuke106/diophantine/LinearForms.pdf)
on the nonzero form \(t\log 3-k\log 2\). This already gives
a lower bound of order \(\log N\) for j outside a set of vanishing
relative size. The value \(\mu=3\) gives (2).

Set
\(\delta=N^{-a}\), and take
\(I=\lceil a(\log_2 N)/\kappa\rceil\).
Use the first continued-fraction denominator Q of \(\gamma\)
at least \(\delta^{-1}\). The irrationality exponent assumption
gives \(Q\le\delta^{-(\mu-1)-o(1)}\), since the preceding convergent
of denominator q has error below \(1/(qQ)\) and at least
\(q^{-\mu-o(1)}\). In any Q consecutive indices the rotation samples
are within \(1/Q\) of a translated permuted Q-grid by approximation
with the current convergent. Split into such blocks and split again
at changes in \(\lfloor C_h(p)/\delta\rfloor\). Each piece has
\(O(Q\delta+1)\) possible hits of (9). Thus the total is
\[
 O\big((N/Q+1+R/\delta)(Q\delta+1)\big)
             \le N^{1-a+o(1)} .
\]
The same exponent bounds (8), since
\(a\gamma/\kappa\le1-a\). Summing over p proves (2).

## 4. Simultaneous centers on a full dyadic tower

A stronger conclusion costs no extra exponent. Fix an integer
\(A\ge1\). For **any** \(s\ge1\) use the center \(a=A2^s-1\).
Allow all odd positive starts \(x>a\) with \(3^h\mid x-a\).
Require the visitor to satisfy the stronger reduction
\[
                  z+1\le \frac{2(x-a)}{a+1}.                     \tag{10}
\]
Then the preceding bounds for the number of exceptional h hold
**simultaneously over every s**, with constants independent of A.
The common exceptional set can depend on A. The original statement
for odd visitors is the case \(A=s=1\). For an even visitor one
can strip its initial halvings without changing r.

In (3) replace b by \((a+1)2^E-d\) and \(x-1\) by \(x-a\).
The test at \(a,-1\) gives slope at least \(2/(a+1)\), so the
first h further inversions cannot suffice. In fact the result plus one
is at least \(2+2(x-a)/(a+1)\). For a visitor as in (10),
\[
       \frac{2^{E+L}}{3^h}<\frac{2}{a+1}2^{\kappa J}.
\]
Thus the same p list and (7) apply. Define \(u=\log_2(a+1)\). By
(4) with the new center, the phase of \(S^h p=b\) is within
\(O(2^{-u-\kappa i})\) of \(\log_2 A\) modulo one, since
\(u=\log_2 A+s\). This is a *single* rotation target for every s.
Where \(u+\kappa i>\kappa I\), apply (9) with this translated target.
Otherwise \(i\le I\) and the low visit satisfies
\[
    S^{h+q}p<(a+1)3^q
         \le 2^{u+\gamma i}\le 3^I .
\]
The charge in (8) is unchanged. The same proof gives (1) and (2)
for the union. For the fixed-J gap assertion, use this same split
and let I increase after excluding the finitely many low visits.
Any fixed p then has limiting phase at the same target on its
infinite set of eligible indices.

For example, take \(A=1, x=2^k-1, 1\le s<k\) and
\(2\cdot 3^{h-1}\mid k-s\). Then \(3^h\mid x-(2^s-1)\).
Every earlier Mersenne number \(2^l-1\) with \(1\le l\le k-s\)
satisfies (10). The same lower bound for a meeting anywhere on
the initial ascent applies for all such k, s and l at once.

## Scope

The argument also gives a qualitative obstruction without the
irrationality exponent input. Infinitely many precisions at fixed J
force one fixed positive odd p below \(2^{\kappa J+1}\) to escape
and visit states with normalized significands tending to 2.
Indeed a repeating orbit has unbounded \(C_h(p)\). This is a
necessary condition. It does not produce such a p or settle whether
the minimum extra count tends to infinity on *every* precision.
