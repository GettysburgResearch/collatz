# Large Fourier values would need unusually crowded sample frequencies

**PROPOSED written theorem with a kernel-checked product step.**
Use the notation of [SPREAD](../arithmetic/SPREAD.md). Write
\[
 \gamma=\log_2 3,\quad r_i=3^i/2^{\lfloor i\gamma\rfloor},
 \quad T=\lfloor P^{0.519}\rfloor,\quad
 \delta=P^{-0.519},\quad K_0=\lfloor P^{1.962}\rfloor.
\]
Here P tends to infinity through positive integers. The test on the
rotation alone is
\[
 E(P)=\#\{0\le a,b,c,d<P:\ |r_a+r_b-r_c-r_d|\le 10000/P^2\}.
\]
For any real v put
\[
 N(v)=\#\{(h,l):1\le h\le T,\ 1\le l\le K_0,\ |l r_h-v|\le 2\delta\}.
\]
All indices and multipliers are integers. We show that if
\(E(P)\le P^{2.04}\), then
\[
 \boxed{\quad\sum_{k\in J} N(k r_j)\le |J|P^{o(1)}\quad}                 \tag{1}
\]
uniformly for every \(1\le j\le T\) and every interval J of consecutive
integers in \([1,K_0]\) with \(|J|\ge\lfloor P^{1.56}\rfloor\).
One can replace the factor 2 in the definition of N by any fixed
positive constant. There is no external irrationality or spacing
input. The proof uses product rigidity for rational approximations to
a rotation and a count of rational product identities.

For the Collatz consequence, suppose there are P consecutive
**positive odd** states of
\(x\mapsto (3x+1)/2^{v_2(3x+1)}\), with multiplicities permitted,
all at least \(P^3\) and with only \(o(P)\) above \((4+o(1))P^3\).
Suppose also \(E(P)\le P^{2+a}\) for some fixed \(0\le a<0.04\).
Use \(I,Z_i,F,Q,K\) of SPREAD. In particular
\[
 F(v)=\sum_{i\in I} e^{2\pi i v Z_i},\quad
 Q=3^{\lfloor 2.481\log_3P\rfloor},\qquad K=\lfloor Q/(4096T)\rfloor.
\]
Then for all but \(o(T)\) indices j, the samples on the set
\[
             B_j=\{1\le k\le K:N(k r_j)> P^{0.04-a}\}               \tag{2}
\]
carry a \(1-o(1)\) fraction of
\(\sum_{k=1}^K|F(k r_j/Q)|^4\). Yet on **every** interval J as in
(1), for **every** j,
\[
                   |B_j\cap J|\le |J| P^{-0.04+a+o(1)}.           \tag{3}
\]
In particular this holds for the whole sample range \([1,K]\).
Thus even a large maximum multiplicity in the test of SPREAD would
still require concentration of Fourier mass. Our argument does not
exclude such concentration.

## A short near-period would make E large

Fix any constant C. For \(L=\lfloor P^{1.56}\rfloor\), under the bound
on E we have, eventually,
\[
                   \|d\gamma\|_{\mathbb R/\mathbb Z}> C/L
                   \qquad(1\le d\le T).                           \tag{4}
\]
Indeed write \(d\gamma=u+\alpha\) with u integral and
\(|\alpha|\le C/L\), and put \(H=\lfloor P/(4d)\rfloor\).
Use all pairs \((i,i+td)\) with \(0\le i<P/2\) and \(1\le t\le H\).
The starting phases \(\{i\gamma\}\) change by \(t\alpha\) modulo one.
Those starting farther than \(CH/L\) from zero on the circle give
\(|r_{i+td}-r_i|\ll_C H/L\). There are \(\gg PH\) such pairs since
\(H/L\to0\) uniformly and the irrational rotation is equidistributed.
The latter fact here follows directly from the geometric sum estimate
at each fixed nonzero integer frequency and trigonometric approximation.

Divide the interval of possible signed differences into
\(O_C(1+HP^2/L)=O_C(HP^2/L)\) bins of length at most \(P^{-2}\).
Every two pairs in one bin contribute an ordered quadruple to E.
Cauchy gives
\[
                    E(P)\gg_C HL\gg P^{2.041},
\]
which proves (4). The index range in (4) also controls differences
of any two distinct indices in \([-T,0]\), or in \([0,T]\).

## From additive collisions to exact rational identities

Use the formula for \(r_d\) also for negative d. For \(-T\le d\le T\)
choose a reduced positive approximation \(p_d/q_d\) with
\[
                 q_d\le L,\qquad |q_d r_d-p_d|\le 1/L .            \tag{5}
\]
Pigeonholing the first \(L+1\) multiples modulo one and reducing
the resulting fraction suffices. Put \(d=0\) in a separate singleton
class and consider positive and negative d separately. In either
range the **odd parts of the rational numbers** \(p_d/q_d\) are
distinct. The odd part means deleting all factors of two in both
terms of a reduced fraction. Equality would give a ratio which is
a power of two, contradicting (4) after taking binary logarithms
in (5).

Group indices in one range by \(R\le q_d<2R\), for dyadic R.
Denote one such set by D. Suppose \(m\ge2\) is fixed and
\[
                             R^{2m-1}=o(L).                         \tag{6}
\]
If the sum of m indices of D equals the sum of another m, then
the two products of the corresponding \(r_d\)'s have ratio a power
of two. Clear this ratio by multiplying the two sides by positive
integers \(a,b\le 2^m\). The same equality holds **exactly** for
the corresponding products of \(p_d/q_d\). Each product error is
\(O_m(1/(RL))\) by telescoping, whereas a nonzero difference of
the two scaled rational products has absolute value at least
\((2R)^{-2m}\). This is impossible under (6). In particular the
products of odd parts are equal.

[Direct63Cluster.lean](Direct63Cluster.lean) proves the finite
telescoping and exact equality for arbitrary lists of rational input
data using natural numbers. Apply `Direct63.Cluster.rigidity` with
its K equal to L here, \(B=8R,\ A=2^m,\ n=m\), original fractions
\(x/d=r_i\) and approximants \(p/q=p_i/q_i\). Its smallness condition
\(2AmB^{2m}<LB\) follows from (6). The two approximation inequalities
are (5) after clearing denominators. Run
`lean -DwarningAsError=true Direct63Cluster.lean` with Lean 4.36.0.
Both printed lists contain only `propext`, `Classical.choice` and
`Quot.sound`.

## How many rational products can agree?

For a set of \(|D|\) distinct reduced positive fractions with
numerators and denominators \(\le 8R\), the number of equal-product
identities between two ordered m-tuples is
\[
                             \le |D|^m P^{o(1)}                     \tag{7}
\]
for fixed m. We include the argument because cancellation between
numerators and denominators must be allowed.

Invert the last m entries. Write the resulting list of length \(2m\)
as \(u_i/v_i\). Since \(\prod u_i=\prod v_i\), match the prime
factors from the numerators to those in the denominators, with
multiplicity. Reducedness prevents a match from a vertex to itself.
Consequently some array \(d_{ij}\) of positive integers for
\(i\ne j\) has row products \(u_i\) and column products \(v_j\).
The array determines the identity and each entry is at most \(8R\).

At vertex i use the indicator on its incident variables requiring
its row and column products to be an allowed pair. The support of
each indicator has size at most \(|D|P^{o(1)}\). For a fixed pair
of products this follows from the fixed-order divisor bound. Indeed,
for fixed k a prime power \(p^e\) has \(\binom{e+k-1}{k-1}\) ordered
factorizations into k slots. This is at most \(k^e\), so is at most
\(p^{\epsilon e}\) for all sufficiently large primes. For the finitely
many remaining primes the same estimate holds with a constant factor
since the binomial coefficient is polynomial in e.

Sum the product of the indicators over all arrays. This is at most
the product of the square roots of their support sizes. To see this,
eliminate one variable at a time by Cauchy on the two factors
containing it, replacing both factors by their square-sum norms
in that variable. At the end these are their full square-sum norms.
There are \(2m\) factors, giving (7).

The m-fold index sums have \(O_m(T)\) possibilities. Another Cauchy
inequality bounds their number of equalities below by
\(|D|^{2m}/O_m(T)\). Each equality gives one of (7) by the exact
identity above and injectivity of odd parts. Thus under (6)
\[
                             |D|\le T^{1/m} P^{o(1)}.                \tag{8}
\]

## Summing the denominators and counting neighbors

We claim \(\sum_{|d|\le T}1/q_d\le P^{o(1)}\).
The contribution from \(q_d\ge T\) is bounded. Fix a large integer
M. For dyadic groups \(R\le T^{1/M}\), use (8) with \(m=M\).
For \(T^{1/M}<R<T\), choose \(2\le m\le M\) such that
\(T^{1/m}\le R\le T^{1/(m-1)}\). Then
\[
 R^{2m-1}\le T^{2+1/(m-1)}\le T^3=o(L),
\]
and (8) is at most \(R P^{o(1)}\). The first range also satisfies
(6) and contributes at most \(T^{1/M}P^{o(1)}\) altogether.
There are only logarithmically many groups and M is arbitrary.

For fixed j and h write \(d=j-h\). Then \(r_j/r_h\) is either
\(r_d\) or \(r_d/2\). A neighbor counted in \(N(k r_j)\) must
satisfy \(\|k r_d\|_{\mathbb R/\mathbb Z}\le4\delta\) and for each
k there is at most one possible l for this h when P is large.
Split J into consecutive blocks of length \(q_d\) and a possible
shorter last block. On each block the points \(k r_d\) modulo one
differ from a translate of a grid of mesh \(1/q_d\) by at most
\(1/L\), by (5) after anchoring the first term. Thus there are
\(O(1+\delta q_d)\) eligible k per block. Since \(|J|\ge L\ge q_d\),
summing over h costs
\[
            O\left(|J|\left(T\delta+\sum_{|d|\le T}1/q_d\right)\right).
\]
This proves (1), and (3) follows by counting values above the threshold.

## Where the fourth powers have to be

In the proof of (8) in SPREAD, before summing over j, each row has
fourth-power mass \(\gg K P^{4-o(1)}Q^{-\rho}\), with \(\rho<0.790\).
Restrict its sampling inequality (9) to the frequencies **outside**
(2). Any point covered by one of their intervals of radius \(P^{-3}\)
has all the covering samples within \(2Q/P^3\le2\delta\) in the
unscaled frequency of this sample. Hence their multiplicity is at most
\(P^{0.04-a}\). The rest of that upper estimate is unchanged, giving
\[
 \sum_{j=1}^T\sum_{1\le k\le K,\ k\notin B_j}|F(k r_j/Q)|^4
           \ll P^{0.04-a} P^3 E(P)/T \ll P^{4.521}.
\]
By contrast the sum of the individual row lower bounds has order at
least \(P^{4+2.481(1-0.790)-o(1)}=P^{4.52101-o(1)}\).
Dividing by the uniform individual lower bound and averaging the
fractions proves the asserted concentration outside \(o(T)\) rows.

**OPEN.** A bound on the number of samples alone gives no corresponding
control of their Fourier weights. Neither (1) nor the concentration
consequence supplies an upper bound for the maximum in SPREAD or
excludes the indicated physical windows. The analytic and asymptotic
steps here are written mathematics.
