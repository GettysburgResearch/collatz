# Sparse label prediction with a variable numerator or denominator

**PROPOSED auxiliary theorem.** This adapts the prediction and
covering arguments of [PR 231, CUTS](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CUTS.md)
to both time orientations. In particular the expanding multiplier
need not be fixed. The covering bounds below do not assume an
average log gap estimate. The Diophantine input is the rational
p-adic Subspace Theorem. Use natural logarithms throughout.

## 1. The clock model

Let d and e be the two primes 2 and 3, in either order. A clock t
from a finite alphabet specifies \(Q_t\) a nonnegative power of d
and \(M_t\) a nonnegative power of e, so either may equal one.
Fix a probability law p of full support on the alphabet, with
\[
       0<v=\mathbb E_p\log Q < u=\mathbb E_p\log M .
\]
Represent phases in \((-1/2,1/2]\). A lift with clocks
\(t_0,\ldots,t_{n-1}\) obeys
\[
           Q_i x_{i+1}=M_i x_i+a_i,\qquad a_i\in\mathbb Z,      \tag{1}
\]
using subscripts i for values at date i. The labels a have a
fixed finite alphabet. A jump is a nonzero label. A primitive
path starts at \(x_0=0\) with \(a_0\ne0\). Use prefix products
\(P_i=\prod_{j<i} Q_j,\ R_i=\prod_{j<i} M_j\).

Call a string of length at most \(h^4\) regular at h if on
every subinterval of length \(l\ge h^{1/4}\) both log product
averages differ from their means by at most \(h^{-1/20}\).
For product clocks the failure probability is
\(O(\exp(-c h^{1/8}))\), by bounded-increment concentration
and a union bound.

The following two assertions hold for each fixed C and all
sufficiently large h.

1. Every primitive path of length h with a regular string has
   more than \(C\log h\) jumps.
2. Consider paths over a known interval of length at most
   \(h^4\), with a common initial phase. Require regularity at h,
   at most \(C\log h\) jumps, and h terminal zero labels. At
   every date the label is determined by the past labels and
   clocks **and the current clock**. The two candidate futures
   need not have the same clocks.

## 2. Arithmetic of two continuations

For the second assertion suppose two paths first disagree at
the current label given the stated data. Restart at this date,
which has at least h dates remaining. Use primes for the second
path. Set
\[
 R_i^*=\max(R_i,R_i'),\qquad
 Y_i=P_i\frac{R_i^*}{R_i}x_i-
                      P'_i\frac{R_i^*}{R'_i}x'_i.
\]
Then \(Y_0=0,\ Y_1=a_0-a'_0\) and
\[
 Y_{i+1}=\frac{R_{i+1}^*}{R_i^*}Y_i+
     a_iP_i\frac{R_{i+1}^*}{R_{i+1}}
      -a'_iP'_i\frac{R_{i+1}^*}{R'_{i+1}}.                     \tag{2}
\]
All multipliers of Y and both ratios in the remaining terms
are nonnegative powers of e. The initial difference has
magnitude strictly between zero and \(Q_0=Q'_0\), by the
half-open interval and the common clock. Thus every later Y
is an integer nonzero modulo \(Q_0\). For assertion 1 use
\(Y_i=P_i x_i\), \(R_i^*=R_i\) and drop all primed terms,
with the same conclusion. In either case, uniformly for
\(h^{1/4}\le i\le h\),
\[
  \log R_i^*=(u+o(1))i,\qquad
  \log P_i=(v+o(1))i,\qquad
                      |Y_i|\le\exp((v+o(1))i).                 \tag{3}
\]
In the two-path case this uses regularity of each, hence
\(\log(R_i^*/R_i)=o(i)\) and similarly on the second path.

Suppose counterexamples persisted as h tends to infinity.
Take an integer \(L>1\) with \((1-1/L)u>v\). One of the
intervals \([j,k)=[L^s,L^{s+1})\) in \([\sqrt h,h]\)
has boundedly many jumps of both paths together, since there
are order \(\log h\) such intervals. Expand (2) from j
to k. Pass to subsequences so the number of terms is fixed
and every index divided by k converges. Group by limiting
ratio. Incorporate all increments of ratio \(1/L\) into
the initial term by advancing j to \(l=j+o(k)\) past them.
The initial group is
\[
            Z_0=(R_k^*/R_l^*)Y_l\ne0 .
\]
Discard vanishing groups, passing again to a fixed list of
survivors. At any remaining ratio \(\theta>1/L\) a term
has the form \(\pm a_iP_i R_k^*/R_{i+1}\) or its primed
version. The entire group Z is divisible by powers of e
and d with respective log sizes
\[
             (1-\theta)uk+o(k),\qquad \theta v k+o(k)
\]
by taking the separate minimum exponents. Its size is at most
the product of these powers times \(\exp(o(k))\), by (3).
Thus \(|Z|_\infty |Z|_e |Z|_d\le\exp(o(k))\), and
its exact e-adic order times \(\log e\) is
\((1-\theta)uk+o(k)\). The e-adic order of \(Z_0\)
times \(\log e\) is at least \((1-1/L)uk+o(k)\).

If only the initial group survived, its size would contradict
(3). Otherwise apply the rational Subspace Theorem with places
infinity, e and d, as in [Evertse–Ferretti §1.1, (1.1)](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=2).
For integer coordinates it suffices that the product of the
absolute form values be at most a fixed negative power of the
maximum coordinate magnitude. Indeed in (1.1) the product of
the selected local sup norms is at least the absolute height,
which is at most the maximum coordinate magnitude. Use all
coordinate forms except at infinity, where the first one is
replaced by the sum. These systems are independent at each
place. The product is at most
\[
 |Y_k|(R_l^*/R_k^*)\exp(o(k))
               \le\exp\big((v-(1-1/L)u+o(1))k\big),
\]
and the maximum magnitude is at most exponential in k. Hence
a fixed nonzero rational relation holds along a subsequence.
Among its participating groups the last has uniquely least
e-adic order even after multiplication by the fixed coefficients.
Cancellation is impossible. This proves both assertions.

## 3. Covering long gaps

Use any joint probability on primitive paths and clocks. Put
\(J=\#\{i:a_i\ne0\}\), \(B=\mathbb E J\),
\(D=D(\mathcal L(\mathbf t)\Vert p^n)\) in nats.
Consider a sequence with \(\log(n+1)=o(B)\). Fix a constant
\(C\ge2\), then a sufficiently large fixed integer A with
\(\log A\ge C\). The constants in the O bounds below are
independent of C and A once A is large enough for C.

An item comprises a jump and its h following zero dates up to
the next jump or the end. For each item j with \(h_j\ge A\)
mark the interval of \(b_j=\lceil C\log(1+h_j)\rceil\)
items ending at j, truncated at the beginning. Use the union.
Call other items retained. Retained items have physical length
at most A each.

Partition the marked items into pieces by the following rule.
At the first uncovered marked item s take the largest
**untruncated** length F of an original interval covering s.
Among those covering s with length at least F/2 choose the
rightmost endpoint j. Use the piece from s to j and repeat.
Each piece has at most \(2C\log h_j\) items for large A,
since it lies in the chosen interval. An intermediate gap
satisfies \(h_i\le(1+h_j)^2\exp(O(1/C))\), since an
interval of length exceeding F there would cover s.
Hence the piece has physical length at most \(h_j^4\).

For successive maxima \(F_l\) and piece lengths in items \(m_l\),
\[
             F_{l+1}\le F_l/2+m_l+m_{l+1}.
\]
Indeed the interval attaining the next maximum ends no later
than the next selected endpoint. If it covers the preceding s,
it has length less than \(F_l/2\) by the rightmost rule.
Otherwise its length is at most \(m_l+m_{l+1}\) when pieces
touch. If there is a gap between pieces, it cannot cross it
and is contained in the new piece. Summing gives
\[
 \sum_l F_l\ll J+C\log(n+1),\qquad
       \sum_{\rm pieces}\log(1+h_j)\ll J/C+\log(n+1).          \tag{4}
\]

## 4. A message that makes marked labels predictable

Let Z encode the physical intervals of all pieces and their
terminal \(h_j\). If N is their count, then
\[
 \mathbb E N\log A\ll B/C+\log(n+1),\qquad
                 H(Z)\ll B/C+o_{C,A}(B).                        \tag{5}
\]
Use a self-delimiting code of \(O(1+\log(1+m))\) bits for
an integer m, by giving the binary bit length in unary.
Lengths of pieces and terminal gaps are paid by (4). Each
retained interval of b items has length at most Ab, so costs
\(O(1+\log A+\log(1+b))\). Sum using
\(\log(1+b)\le\log C+b/C\). There are at most N+1 retained
intervals. Constants depending on fixed A at the ends are
\(o_{C,A}(B)\). This proves (5).

Append a bit for whether each piece fails regularity at its
terminal h. On failed pieces give every jump position and label,
costing \(O(C\log^2(1+h))\) per failure by §3. Call the
augmented message W. Its entropy satisfies
\[
                   H(W)\ll D+B/C+o_{C,A}(B).                  \tag{6}
\]
Indeed, given Z as a list of fixed intervals, under fresh
product clocks each failure has probability at most
\(O(\exp(-c h^{1/8}))\), independently on disjoint pieces.
For A large enough the exponential moment of the **entire**
extra cost in nats is at most \(\exp(O(N))\). The
entropy inequality \(\mathbb E_\nu F\le
D(\nu\Vert p^n)+\log\mathbb E_{p^n}e^F\) and
\[
  \mathbb E_Z D(\mathcal L(\mathbf t\mid Z)\Vert p^n)
                              \le D+H(Z)
\]
give (6). At any marked date, W, the preceding clocks and
labels, and the current clock determine its label. On good
pieces this follows from assertion 2 with constant \(2C\),
choosing A sufficiently large, since the initial phase is
known from the preceding data. On failed pieces the information
is given explicitly.

In particular \(H(\mathbf a\mid\mathbf t)\ll_{C,A} B+O(D)\)
along the sequence, since given W it suffices to send all
retained labels, at most AJ in number. The stronger use of
(6) is that the clocks after any marked date have not been
needed to decode its label.
