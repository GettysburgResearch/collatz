# Five prefix offsets modulo powers coprime to six

**Proposed written theorem, with an integer certificate.** Assume the
rational abc and rational-point truncated Vojta inputs of
[Diagonal](../offsets/DIAGONAL.md). Use its notation
\(2^{A_n}x_n=3^nX+C_n\) on the positive odd orbit from \(X=x_0\).
All logs are binary.

Outside a finite set of launches X, for every sufficiently large N
depending on X, every \(I\subset\{1,\ldots,N\}\) with
\(\max I=N,\ |I|\le5\), every \(k\ge2\) coprime to six and all
integer coefficients with \(k\nmid B_N\), we obtain
\[
 \boxed{\quad
     \sum_{\substack{q\ \mathrm{prime},\ q\nmid 6X\\
                k\nmid\sum_{n\in I}B_n v_q(C_n)}}\log q
                              \ \ge 10^{-9}N .\quad}             \tag{1}
\]
For \(k=p\ge5\) prime with all five coefficients nonzero modulo p,
the bound improves to \(10^{-7}N\).
The hypotheses concern fixed test surfaces. The finite check below
uses integers only. It does not verify the geometric deductions.
The conclusion for five labels leaves the powers of two and three
open within this first calculation. [Cubic](CUBIC.md) covers the odd moduli, including powers of three. The result of Diagonal for at most four labels covers all k.

## 1. Reduction to five nonzero coefficients in a prime field

First prove the \(10^{-7}N\) assertion. If it fails in the stated
quantifiers, infinitely many distinct launches have arbitrarily
late failures. Eventually periodic trajectories can be discarded
by [Private §2](../offsets/PRIVATE.md), for example with \(Q=2^{16}\)
in its finite estimate and at most four earlier dates. For each
remaining fixed launch pass to a sequence of failures such that
each of the five dates is either bounded or tends to infinity.
A bounded date can be dropped at cost \(O_X(1)\), when the others
have been fixed as bounded or unbounded. In this case use
[Diagonal (1)](../offsets/DIAGONAL.md) on the unbounded dates.
Since all coefficients are nonzero modulo p, a prime occurring
exactly once among their offsets violates the relation unless
it divides a dropped offset. Discard the finite exceptional set
of that theorem.

Thus all five dates tend to infinity for each launch. Use the
selection across launches in Diagonal §1. Write the five dates as
\(n_0<\cdots<n_4=N\), and put
\[
  Y_i=\frac{2^{A_{n_i}}x_{n_i}}{3^{n_i} X},\qquad
  M_i=1-Y_i=-\frac{C_{n_i}}{3^{n_i} X},\qquad
  H_*=\gamma N,\qquad \gamma=\log_2 3 .
\]
We may require \(\log X=o(N)\), genericity in the plane for every
pair of normalized coordinates, and containment of the full diagonal
in the generic locus of the five coordinates. Indeed enumerate
also all polynomials in five variables nonzero on the diagonal,
avoiding the finitely many launches per polynomial as there. Pass
to a subsequence generic on its irreducible locus. These conditions
persist under further restriction.

Use \(\operatorname{wt}\) for a limit of logs divided by \(H_*\),
or a limit of prime sums with weights \(\log q/H_*\), passing to
subsequences. Set
\[
 \begin{gathered}
 L_i=\lim n_i/N=\operatorname{wt} C_{n_i},\qquad
 K_i=\lim A_{n_i}/H_*,\qquad H_i=L_i-K_i,\qquad
 T_i=100 K_i-63 L_i\ge0,\\
 m_{ij}=\operatorname{wt}(Y_j-Y_i)^{-1}\qquad(i<j).
 \end{gathered}
\]
Here \(L_4=1\). The real \(M_i\) and their inverses have log
absolute values \(o(H_*)\). The inequalities of Diagonal §2,
weakened using \(d=37/100>1-1/\gamma\), give
\[
 \begin{aligned}
   100m_{ij}&\ge37L_i-T_j,\\
   100G_{ij}&\le100(L_j-L_i)-T_i+T_j,\\
   100E_{ij}&\le37 L_j-T_i,                                    \tag{2}
 \end{aligned}
\]
where G is the weight of the pair gcd and E that of the excess
over the radical of the pair product. At a prime q write
\(a_i=v_q(C_{n_i})\). Their local multiplicities are
\(\min(a_i,a_j)\) and \((a_i+a_j-1)_+\), respectively. The
inequalities hold with all primes included.

## 2. One exceptional monomial

No fixed relation
\[
                        M_0^2 M_4=M_1 M_2 M_3                   \tag{3}
\]
can hold on this generic sequence. At two,
\(v_2(M_i-1)=A_{n_i}\) strictly increases with i, and
\(v_2(M_0^2-1)=A_{n_0}+1\) eventually. Comparing both sides
of (3) after subtracting 1 gives \(A_{n_1}=A_{n_0}+1\),
hence \(n_1=n_0+1\) and \(L_1=L_0\). At three, comparison gives
\(2n_0+N=n_1+n_2+n_3\), so
\[
                           L_2+L_3=1+L_0 .                     \tag{4}
\]
Since the coefficients of (3) have equal total degree on both
sides, we also have \(2a_0+a_4=a_1+a_2+a_3\) at every prime.
Each prime of labels 2 or 3 therefore occurs on 0 or 4, giving
\[
             L_i\le E_{0i}+E_{i4}\le d(L_i+1),\qquad i=2,3.
\]
Indeed \(a_i\) is paid in full when the other order is positive.
Also \(1\le L_1+E_{24}+E_{34}\), since a prime on label 4
missing 2 and 3 has \(a_1\ge a_4\).
This implies \(L_0=L_1\ge1-2d\), whereas
\(L_2+L_3\le2d/(1-d)<2-2d\), contradicting (4).

## 3. Monomial support estimates

The tests use two vectors u and v in \(\{-1,0,1\}^5\) of disjoint
support, with u nonzero and v possibly zero. Put \(U=M^u,\ V=M^v\),
and denote the first nonzero index of u by i. If v is nonzero,
denote its first index by j and require \(i<j\). Write \(W(u,v)\)
for the weight, counted once, of the primes satisfying
\[
                        u\cdot a\ne0\quad\text{or}\quad
                        v\cdot a\ne0 .
\]
It equals the union weight of the prime supports of U and V,
up to the negligible primes dividing \(3X\).

If v is nonzero put \(A=\sum u_i,\ B=\sum v_i\), with at least
one of A and B nonzero, and put \(c=Bu-Av\). We use only tests
where the first nonzero entry of c is odd or c is the exceptional
vector \((2,-1,-1,-1,1)\). Then \(U,V\) are generic in the plane.
In fact the image of the locus contains the torus curve parametrized
by \((t^A,t^B)\), by the diagonal property. If the image closure
were a curve, irreducibility would force \(U^B/V^A=1\). For c
with odd leading entry this contradicts
\(v_2(M^c-1)=A_{n_h}\) at the first active index h. In the other
case it contradicts §2.

For v zero take \(c=u\). Use a flag \(r\in\{0,1\}\), requiring
\(\sum c_i=0\) when \(r=1\). Let h and l be the first and last
active indices of c. The inequality used for the test is
\[
    100 W(u,v)\ \ge\
        63 L_i+T_i+{\bf1}_{v\ne0}(63 L_j+T_j)
                     +r(37 L_h-T_l).                           \tag{5}
\]
The j term is omitted when v is zero.

Here are details of the geometric estimate. At two, U approaches
1 to exact order \(A_{n_i}\), and V does the same with \(A_{n_j}\)
when present. This follows by expansion since each leading exponent
is 1 or \(-1\). For \(r=1\) at infinity
\[
             |M^c-1|\le 2^{o(H_*)}(Y_l-Y_h).
\]
Indeed one can express \(M^c\) as a bounded product of ratios of
coordinates within that range, with the values and their inverses
of negligible real log size. For just U, the bound now follows
by rational abc, as in [Torus §3](TORUS.md).

For two coordinates take the product of the two projective lines
with boundary at \(0,1,\infty\) on each line, adding the support
of \(U^B V^{-A}=1\) on the torus if \(r=1\). Use the same resolution
and logarithmic section argument as in Torus §3. In the frame
\(d\log U\wedge d\log V\), available coefficients include
\[
              1,\quad \frac{U}{U-1},\quad \frac{V}{V-1},\quad
              \frac{UV}{(U-1)(V-1)} .
\]
For \(r=1\) one also has \(M^c/(M^c-1)\), by wedging
\(d\log(U^B V^{-A}-1)\) with one coordinate logarithmic differential
and dividing by the appropriate nonzero integer. These forms are
logarithmic on the resolution with reduced inverse boundary.
The height of their coefficient vector is at most the log canonical
height up to \(O(1)\). The constant coefficient prevents negative
contributions. Outside the support counted by W each finite contact
off fixed bad places pays its own truncated count through one of
the displayed coefficients. At two and infinity the local gains
are those just described. Rational Vojta thus gives
\(W\ge K_i+K_j+r m_{hl}\), with the last term omitted when \(r=0\).
This proves (5) by (2). Only finitely many fixed test surfaces
are used.

## 4. Reducing the possible orders at a prime

Write \(b_i\ne0\) for the five coefficients in \(\mathbb F_p\),
\(p\ge5\), allowing the prime and coefficients to vary. Fix the
subset
\[
                  S=\{i<4:b_i=-b_4\}
\]
by taking a subsequence. Call a prime bad if \(\sum b_i a_i\ne0\)
in the field. Let e be the normalized log weight of bad primes,
including those dividing \(6X\), whose total radical weight is
negligible. A sequence of failures has \(e\le10^{-7}\).

We must have \(|S|\ge2\). Otherwise take a single index s containing
S in its singleton. At every prime,
\[
 a_4\le (a_s+a_4-1)_+
        +\tfrac12\sum_{i<4,\ i\ne s}(a_i+a_4-1)_+
        +{\bf1}_{\mathrm{bad}} .
\]
For \(a_4\ge2\) the right side pays at least
\(2.5(a_4-1)\). When \(a_4=1,\ a_s=0\), a good prime needs at
least two earlier occurrences. This would give \(1\le2.5d+e\),
impossible.

Treat a as a multiset of labels. Remove pairs \(\{i,4\}\) with
\(i\in S\) as long as possible. Each such pair has coefficient sum
zero. If the remainder has at least four entries, split it into
blocks of size four through seven, repeatedly removing four when
at least eight remain. Otherwise retain the remainder of a good
prime when nonempty. For a bad prime leave the remainder of size
at most three aside as an error. Every retained block has one of
the following forms.

* A pair of distinct indices. A pair with 4 must have its partner
  in S, and a pair cannot have both entries in S.
* A triple with no simultaneous occurrence of 4 and an element
  of S. The triple cannot be contained in S or consist of three
  copies of 4.
* A block of size four through seven without simultaneous
  occurrences of 4 and a member of S.

For the small remainders this uses that a singleton cannot sum to
zero, \(2b_i\ne0\), and \(3b_4\ne0\). Large blocks need not have
coefficient sum zero. This last relaxation is what makes the check
independent of the size of p.

## 5. The integer certificate

Read each row of (2) for G and E, and each test (5), as a linear
expression bounded above by zero. For a local order vector a and
a five-vector T the expressions are as follows.
\[
\begin{aligned}
 G_{ij}:\quad &100\big(\min(a_i,a_j)-a_j+a_i\big)+T_i-T_j,\\
 E_{ij}:\quad &100(a_i+a_j-1)_+-37a_j+T_i,\\
 w_{u,v,r}:\quad &63a_i+T_i+{\bf1}_{v\ne0}(63a_j+T_j)
            +r(37a_h-T_l)
             -100\,{\bf1}_{u\cdot a\ne0\ \mathrm{or}\ v\cdot a\ne0}.
\end{aligned}
\]
The global expression is the sum over primes with \(T=0\), in
normalized log weight, plus the value at \(a=0\) with the actual T.
This uses \(L_i=\operatorname{wt} C_{n_i}\). For fixed T zero all
three expressions are superadditive in a. For G use the minimum
inequality and for E use \((x+y-1)_+\ge(x-1)_++(y-1)_+\) on
nonnegative integers. For w the support indicator is subadditive.

For each of the eleven possible sets S the file
[five_certificates.json](five_certificates.json) gives a positive
integer linear combination of these rows. The independent
[checker](check_five.py) verifies the following statements directly.

* At every allowed block with T zero, the combination is at least 1.
* At \(a=0\) and T any standard basis vector, the combination is
  at least 1. Thus it is nonnegative at the actual T.
* Every monomial row meets the conditions of §3 and the sum of
  the multipliers in each combination is at most 2100.

The total is 139 weighted rows, 4025 order checks and 55 clock
checks. Each row at an error multiset of size at most three with
T zero is at least \(-300\). The normalized weight of blocks,
counted with multiplicity, is at least \((1-3e)/7\), since they
cover the terminal order up to the errors. Superadditivity and
the proved upper bounds give
\[
                 0\ \ge\ (1-3e)/7-300\cdot2100\,e.
\]
This is impossible for \(e\le10^{-7}\), completing the prime-field
case. To replay use Python 3 without optimization flags.

### Scope of the Lean check

[Five.lean](Five.lean) contains another implementation of the
eleven certificates. The theorem **Collatz.Five.exclusion**
uses real nonnegative weights on the list of allowed columns.
The charge coordinates encode the five multiplicities and
the clock columns encode the five nonnegative $T_i$.
The simplex is enumerated by five nested loops with total
multiplicity at most seven. The allowed cases are tested
using the size, the number of occurrences in S, the
multiplicity of 4 and, for a pair, the sum of squares. Each
certificate is evaluated by kernel reduction. No native
decision procedure is used.

For a proposed solution give each retained block column the
sum of the limiting weights of blocks of that type and each
clock column its corresponding $T_i$. After subselection
these limits exist since finitely many types are used with
bounded total weight. The written argument above gives total
weight at least $(1-3e)/7$, with the integral of **each**
admissible row at most $300e$. Lean rules out such an assignment
for $0\le e\le10^{-7}$. This includes the final summation with
error. The derivation of the row bounds and of the allowed
block types from the orbit is outside this formalization.

## 6. Arbitrary coefficients and composite moduli

Retain also the finite exceptions of Diagonal. For at most four
dates (1) follows directly from that theorem. For five dates choose
N sufficiently large for the fixed launch X. If \(n_0<10^{-6}N\),
drop the first date and apply Diagonal (2) to the last four in
the original modulus. The first offset can remove log weight at
most \(2n_0+O_X(1)\) since \(C_n\le 2^{2n}X\). This leaves more
than \(10^{-9}N\).

Otherwise divide all coefficients and k by their joint gcd. The
new modulus exceeds one since \(k\nmid B_N\). Take any prime p
dividing it, so \(p\ge5\). Some coefficient survives modulo p.
If all five survive apply the prime-field case. Otherwise use
Diagonal (1) on just the surviving labels. Their latest date is at
least \(10^{-6}N\), so the weight is at least \(10^{-9}N\).
Every prime counted in either test violates the original congruence.
This proves (1).
