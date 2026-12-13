# Splitting a known binary interval into independently computed contributions

**Proposed written results with cited inputs.** Suppose a
physical word of length L takes an integer in a translated
interval of length \(2^L\) to a state y. Partition the word
into any fixed number of pieces with prescribed grades.
We show that y is the sum of one function per piece and
a bounded-choice correction. The function for a piece W
encodes W up to \(2^{o(L)}\) possibilities even after
retaining only its m low bits, whenever the numerator
\(D_W\le \min(3^r,2^m)2^{o(L)}\), where r counts the ones
through the end of W and m is comparable to L.
This applies to pieces at arbitrary positions, with any
other pieces already known. It gives an alternative to
the special arrangement of cuts in
[TRIANGLE](TRIANGLE.md) and in
[PR 234, KERNEL](https://github.com/GettysburgResearch/collatz/blob/1aec311038e8e896d6873e11f5689331ed4f4aeb/research/integer-fibres-20261212/bands/KERNEL.md).

All logs in this note are **binary**. Put
\(\gamma=\log 3,\ \alpha=1/\gamma\), and use h for binary
entropy in bits. We give two applications.

* At the critical flat slope, the exponent in (2) of
  TRIANGLE, measured against interval length, is at most
  \(0.93413140\). A two-point hypercontractivity argument
  in §2 gives \(0.93462396\) without the signed estimate.
* Let \(\varepsilon=10^{-7}\). For any interval I of length
  \(2^L\) and any sufficiently large integer L,
  \[
    \#\{x\in I\cap\mathbb N_{>0}:
         \gamma Q_i(x)\ge i-\varepsilon L,\
         0\le i\le\lceil 1.8 L\rceil\}
                    \ll 2^{(1-\eta)L},\qquad
                           \eta=0.0650237 .                      \tag{1}
  \]
  This shortens the test from \(2L\) and improves the
  exponent .06500 of
  [BIAS](https://github.com/GettysburgResearch/collatz/blob/88e89e1291d5dfb5d6bf8dc8f60e327bd98e9431/research/delayed-parity-20261212/slopes/BIAS.md).
  Hence, **conditional on the transfer in**
  [FLOOR](https://github.com/GettysburgResearch/collatz/blob/88e89e1291d5dfb5d6bf8dc8f60e327bd98e9431/research/delayed-parity-20261212/slopes/FLOOR.md)
  **and its inputs**, the same \(\eta\) can be used for the
  conclusions there. For instance
  \(\#\{x\le X:\min_{j\ge0}T^j x\ge r\}\ll X r^{-\eta}\),
  and a simple forward path has
  \(O(Y^{1-\eta})\) states in any interval of length Y.
  Indeed the only input changed in FLOOR §1 is the
  translated interval estimate for the same barrier.

Both applications use the Subspace Theorem with finite
places in [TRIANGLE §1](TRIANGLE.md). The stronger bound
in the first and estimate (1) in the second use the
signed matrix estimate of BIAS §§1–2 together with
[PR 234, CARRY_MARGIN §§1–4](https://github.com/GettysburgResearch/collatz/blob/1aec311038e8e896d6873e11f5689331ed4f4aeb/research/integer-fibres-20261212/bands/CARRY_MARGIN.md).
The argument below does not make the thresholds effective.

## 1. Separating a piece at any position

Write q for the total number of ones. For a piece W starting
at date s, let r count all the ones through its end, including
those in the preceding pieces. Define
\[
  V_W=[-3^{-r}D_W]_{2^{L-s}},\qquad
  A_W=3^{q-r}\frac{3^r V_W+D_W}{2^{L-s}} .                         \tag{2}
\]
These are integers depending only on W and the prescribed
calendar of lengths and grades. The concatenation formula
for numerators in BINARY gives exactly
\[
        x=\sum_W 2^s V_W+2^L k,\qquad
        y=T^L x=\sum_W A_W+3^q k .                                \tag{3}
\]
The first identity follows by congruence modulo \(2^L\),
the second by substitution. If x belongs to one given
interval of length \(2^{L+o(L)}\), there are only
\(2^{o(L)}\) possible k, since each summand in the first
sum is below \(2^L\). At length \(2^L\) the number is
bounded by a constant for a fixed number of pieces.

Fix \(m\asymp L\). For any residue of \(A_W\) modulo
\(2^m\), if \(0\le D_W\le\min(3^r,2^m)2^{e+o(L)}\), the number of
possible W is at most
\[
                               2^{e+o(L)}                         \tag{4}
\]
for \(e\ge0\). To prove this, compare two such words. Write
\(N=2^{L-s}\). The odd factor \(3^{q-r}\) can be cancelled.
The difference of the numerators is
\[
                \Delta D_W=J-K,\quad
                2^m N\mid J,\quad K=3^r\Delta V_W .
\]
It is nonzero for distinct words by binary triangularity.
For each fixed \(\delta>0\), consider
\(|J-K|\le \min(3^r,2^m)2^{-\delta L}\).
Neither coordinate can vanish by the two divisibilities.
Then \(K/J\to1\), and \(|J|\le 2\cdot3^r N\) for large L.
The product of the two forms \(J,J-K\) at infinity and
the coordinate forms at 2 and 3 is at most
\[
                \frac{|J|\,|J-K|}{2^m N\,3^r}
                        \le 2^{1-\delta L}.
\]
Their height is \(2^{O(L)}\), so the same Subspace Theorem
argument as for TRIANGLE (6)–(7) makes this impossible.

Partition the possible \(D_W\) into intervals of length
\(\min(3^r,2^m)2^{-\delta L}\). There are at most
\(2^{e+\delta L+o(L)}\) such intervals. Within each, the
collision has been excluded. Send \(\delta\) to zero.
The minimum in (4) is important if a word has few ones
before its end. At critical flat slope the restriction by
\(3^r\) is automatic, and the barrier in §3 ensures it
with a small loss.

## 2. The entropy form of the weighted estimate

Use signs \(2b_i-1\) of output bits. For a parameter
\(0<\rho<1\) set
\[
  d=\frac{1+\rho}{1-\rho},\qquad
  \Lambda=2^{2-2\lambda}/(1-\rho).
\]
If the output B consists of the m parity bits of
\(a_1+a_2+K\bmod 2^m\) with K fixed, the needed inequality
for nonnegative functions on m-bit integers is
\[
  \sum_{a_1,a_2} f(a_1)g(a_2)d^{q_B}
    \le C\Lambda^m
     \left(\sum f^{1/\lambda}\right)^\lambda
     \left(\sum g^{1/\lambda}\right)^\lambda .                  \tag{5}
\]
We can take either

* \(\lambda=1/(1+\rho),\ C=1\), for all \(\rho\) as above,
  or
* \(\rho=.18795,\ \lambda=.85745,\ C=2\), using the signed
  estimate in BIAS and CARRY_MARGIN, where the matrix
  estimate is stated in the function form.

For the first claim we give the short argument.
At each position the output sign is the product of
the two fresh signs times a known sign from the lower
prefixes. Rewrite (5) using independent uniform inputs,
with weight \(\prod_i(1+\rho(2b_i-1))\) and uniform
\(p=1+\rho\) norms on the right. Induct on the depth by
splitting each input according to its first bit. After
applying the inductive bound to subtrees, the norms of
each of the two children can be written as
\(F(1\pm X)\) and \(G(1\pm Y)\), respectively,
where \(|X|,|Y|\le1\). The needed inequality is
\[
  1+\rho |X Y|\le
   \left(\tfrac12[(1+X)^p+(1-X)^p]\right)^{1/p}
   \left(\tfrac12[(1+Y)^p+(1-Y)^p]\right)^{1/p}.
\]
Each factor squared is at least \(1+\rho X^2\) or
\(1+\rho Y^2\), by keeping the quadratic term of the
binomial series, whose even coefficients are nonnegative,
and using the tangent bound for the power \(2/p\ge1\).
Cauchy–Schwarz finishes the induction. This is the
two-point hypercontractivity bound.

For any joint law of the two inputs \(A_1,A_2\), substitute
their marginal probabilities to the power \(\lambda\)
for f and g. The entropy variational inequality, equivalently
nonnegativity of relative entropy against the normalized
weights, gives
\[
 H(A_1,A_2)\le \lambda[H(A_1)+H(A_2)]+m\log\Lambda
                   -\mathbb E(q_B)\log d+\log C .                \tag{6}
\]
It is valid with auxiliary conditioning specifying K.
In the setting of §1 fix all pieces except two, say U and
V, and fix k. Take the inputs to be their respective
contributions (2) modulo \(2^m\). With losses \(e_U,e_V\)
in (4), the result is
\[
 H(U,V)\le\lambda[H(U)+H(V)]+(1-\lambda)(e_U+e_V)
                +m\log\Lambda-\mathbb E(q_B)\log d+o(L),         \tag{7}
\]
where B is the next m bits after the full word.
Indeed the joint entropy differs from that of the two
contributions by at most the sum of the two individual
conditional entropies given their own contributions, each
at most the loss from (4) up to \(o(L)\). A coefficient
\(\lambda\) of those same entropies is saved in (6).

In the critical flat case of TRIANGLE, take \(L=2m\)
up to rounding and two consecutive words of length m.
Condition on the grades and k at a cost of \(o(L)\).
The two losses are \(o(L)\), and the words together
specify the starting point modulo \(2^{2m}\).
The resulting rate bound in bits is
\[
       \lambda h(\alpha)+\tfrac12(\log\Lambda-\alpha\log d).
                                                                    \tag{8}
\]
Use \(\rho=.218\) in the first choice above or the specific
signed estimate in the second to get the stated numbers.
More generally (7) can be applied conditionally to any two
disjoint equal-length intervals in the first L letters of a
critical flat word. Hold all remaining letters fixed. Only
the multiplicity condition for the individual pieces matters.
Their distance apart has no separate cost.

## 3. Balancing the two actual numerator bounds

We prove (1). For a sequence of accepted starts, restrict
to a subfamily with common limiting grade profile
\(Q_{\lfloor tL\rfloor}/L\to q(t)\) uniformly on
\([0,1.8]\), at cost \(2^{o(L)}\) and passage to a
subsequence. This uses a mesh of order \(\sqrt L\) as
in [RECORDS §1](RECORDS.md). Define
\(\Delta(t)=\gamma q(t)-t\ge-\varepsilon\).
Choose a cut \(s\in[0,1]\) satisfying
\[
         m_*=\gamma q(s)
             = 1-s+\Delta(1)-\min_{s\le t\le1}\Delta(t).          \tag{9}
\]
This is possible by continuity and the endpoint values.
The right side is at most \(\gamma(1-s)\), by the
1-Lipschitz bound on q, and at least \(1-s\).
Thus \(m_*\le\gamma/2<.8\), and \(m_*\ge(1-\varepsilon)/2\)
since \(\gamma q(s)\ge s-\varepsilon\).
In the latter inequality use the maximum of
\(1-s\) and \(s-\varepsilon\).
The test through \(L+\lfloor m_* L\rfloor\) is available.

Use as the two pieces the parts of the first L bits on
either side of s, rounded down. Set \(m=\lfloor m_* L\rfloor\).
The first numerator has logarithm bounded by
\[
      L(\gamma q(s)-\min_{0\le t\le s}\Delta(t))+o(L)
                       \le L(m_*+\varepsilon)+o(L)
\]
by the sum defining the numerator, interpreting a zero
numerator as harmless. The second has logarithm at most
\[
       L(1-s+\Delta(1)-\min_{s\le t\le1}\Delta(t))+o(L)
                           =Lm_*+o(L).
\]
The additional comparison with \(3^r\) in §1 uses
\(\gamma q(s)=m_*\) and \(\gamma q(1)\ge1-\varepsilon>.8\).
Thus the two losses in (7) are respectively
\(\varepsilon L,0\), up to \(o(L)\). This is the reason
for selecting the cut by (9).

Let t be one point attaining the minimum in (9), and put
\[
 \begin{gathered}
    \delta=\Delta(t),\qquad y=\Delta(s)-\delta,\qquad
    z=\Delta(1)-\delta,\qquad j=1-t,\\
    s=(1+z-\delta-y)/2,\qquad m_*=(1+z+\delta+y)/2 .
 \end{gathered}
\]
Here \(y,z,j\ge0,\ \delta\ge-\varepsilon\).
Conditioning on the relevant grades and k costs only
\(o(L)\) in (7). The three consecutive intervals of lengths
\(s,1-s-j,j\) have one counts per L of
\[
       \alpha(s+\delta+y),\qquad\alpha(1-s-j-y),\qquad
       \alpha(j+z)
\]
in the limit. Use binomial counting on them, with entropy
majorants \(h(r)\le a_i-b_i r\) at the respective biases
\[
     x_1=.6490007,\qquad x_2=.613362,\qquad x_3=.646,\qquad
     a_i=-\log(1-x_i),\qquad b_i=\log(x_i/(1-x_i)).
\]
The next m bits have at least
\(\alpha(m_*-\delta-z-\varepsilon)L-o(L)\) ones by the
barrier. Since the first L bits specify the start up to a
bounded choice, (7) now bounds the limiting rate by
\[
       C_0+C_j j+C_y y+C_\delta\delta+C_z z
                         +(1-\lambda+D)\varepsilon,              \tag{10}
\]
where \(D=\alpha\log d,\ K=\log\Lambda-D,\)
\(l_i=a_i-\alpha b_i,\ J=\lambda(l_1-l_2)\) and
\[
 \begin{array}{ll}
 C_0=(\lambda(l_1+l_2)+K)/2,&C_j=\lambda(l_3-l_2),\\
 C_y=(K-J)/2-\lambda\alpha(b_1-b_2),&
 C_\delta=(K-J)/2-\lambda\alpha b_1+D,\\
 C_z=(K+J)/2-\lambda\alpha b_3+D .&
 \end{array}
\]
All four variable coefficients are strictly negative for
the signed estimate. In particular (10) is at most
\[
                C_0+(1-\lambda+D-C_\delta)\varepsilon
                                  <.93497630 .
\]
The strict slack absorbs the subexponential losses. This
proves (1) uniformly by contradiction along sequences.
[check_transfers.py](check_transfers.py) uses rational
interval arithmetic to verify the comparisons. The
ineffectivity comes from (4), so the result supplies no
concrete integer cutoff for pointwise descent.

[Transfers.lean](Transfers.lean) proves the inductive assembly
of (2)–(3), including the equality of the two integer
corrections after removing their respective multipliers.
