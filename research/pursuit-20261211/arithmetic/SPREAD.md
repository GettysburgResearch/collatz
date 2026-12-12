# A fourfold range forces crowding among normalized powers of three

**Proposed written theorem.** The two tests below involve only powers of two and three. They make no reference to Collatz or to a proposed period. Write
\[
 \gamma=\log_2 3,\qquad r_i=3^i/2^{\lfloor i\gamma\rfloor}\in[1,2),
 \qquad T=\lfloor P^{0.519}\rfloor
\]
for a large positive integer P. Form the two counts
\[
\begin{split}
 E(P)&=\#\{0\le a,b,c,d<P:
         |r_a+r_b-r_c-r_d|\le 10000/P^2\},\\
 M(P)&=\max_{v\in\mathbb R}\#\{(j,k):1\le j\le T,\quad
    1\le k\le P^{1.962},\quad |k r_j-v|\le P^{-0.519}\}.
\end{split}                                                        \tag{1}
\]
All tuples and indices are integral. Multiplicities count in both tests.

Suppose for a sequence \(P\to\infty\) there are P consecutive positive odd Collatz states \(x_i\), with multiplicities permitted, such that
\[
  x_i\ge P^3,\quad
  \#\{i:x_i>(4+o(1))P^3\}=o(P).                                    \tag{2}
\]
Then along that sequence
\[
                     E(P)\,M(P) \ \ge\ P^{2.04}                      \tag{3}
\]
eventually. In particular either \(E(P)\ge P^{2.02}\) or \(M(P)\ge P^{0.02}\) at every such large scale. This gives a superquadratic obstruction even though \(E\) includes both trivial families of size \(P^2\).

For a cycle with **actual** minimum s take \(P=\lfloor s^{1/3}\rfloor\). If a vanishing fraction of odd sites exceed \((4+o(1))s\), a cyclic interval of length P meets (2) by averaging over its starting date. This remains true if several laps are needed. No estimate of the period, irrationality exponent or basin minimum enters (3). An upper bound \(E(P)M(P)=o(P^{2.04})\) would therefore rule out this family of cycles, and also these windows on escaping orbits. We do **not** have that upper bound. Rapid growth and wider cycles are outside this test.

The proof combines a product-alphabet collision bound, the folded calendar in [DIRECTIONS](../descent/DIRECTIONS.md), and a sampling estimate proved below. [Lean](Spread.lean) verifies the general finite energy inequality for a regular difference relation, the single-letter counts and the numerical margin. The application to words and the analytic argument are written.

## The least collision count for a product alphabet

Let \(\mathcal A=\prod_l\mathcal A_l\) have alphabet sizes \(a_l\). Assign arbitrary nonnegative integer multiplicities \(A(x)\) totaling N to its words. For two words record their difference D coordinatewise. Equal letters give the common zero symbol. For distinct letters keep the ordered pair. Equivalently take the actual difference of their unit coordinate vectors.

The weighted number of quadruples with \(D(x,y)=D(z,w)\) is at least
\[
                       N^4 \prod_l \frac{2a_l-1}{a_l^3}.           \tag{4}
\]
This does not require equal multiplicities, independent coordinates or positive mass at every word. The uniform distribution attains equality.

For the proof let U be the constant one, \(L=\prod a_l\) and \(d=\prod(2a_l-1)\). For nonnegative functions B,C let \(D_{BC}\) be the histogram of D with weights \(B(x)C(y)\). Put \(f=D_{AA}, g=D_{AU}, h=D_{UU}\). At fixed x each coordinate has \(a_l\) choices with \(x_l=y_l,\ z_l=w_l\) and \(a_l-1\) more with \(x_l=z_l,\ y_l=w_l\). Thus d is the number of completions of x and
\[
 \langle g,h\rangle=Nd,\qquad \langle h,h\rangle=Ld,\qquad
 \langle g,g\rangle=\langle f,h\rangle .
\]
The last equality swaps y and z in the incidence relation. Two Cauchy inequalities give
\((Nd)^4\le\langle f,f\rangle(Ld)^3\). This is (4).
The Lean theorem Spread.minimum takes the difference table, an exhaustive list of difference keys without repetition on realized keys, the swap property and constant slice size. It derives all three histogram identities. The product factorization of d is used here outside Lean.

## Sampling the same set at many rotations

Assume (2) and fold each state to \(Z_i=2^{g_i}x_i\in[4P^3,8P^3)\) using an integral exponent, possibly negative. With \(2^{a_i}x_{i+1}=3x_i+1\), put
\[
 b_i=a_i+g_i-g_{i+1},\qquad
 \phi_i=\log_2(Z_i/(4P^3)).
\]
Then \(2^{b_i}Z_{i+1}=3Z_i+2^{g_i}\) and
\[
 \phi_{i+1}=\phi_i+\gamma-b_i+\epsilon_i,\qquad
            0<\epsilon_i=\log_2(1+1/(3x_i))<P^{-3}.
\]
The windings \(b_i\) are 1 or 2, and two successive ones are impossible since \(2\gamma>3\). Uniformly for \(0\le j\le P-1-i\),
\[
       |2^{u_{ij}}Z_{i+j}-r_j Z_i|\le 64j,\qquad
       u_{ij}=\sum_{i\le t<i+j} b_t-\lfloor j\gamma\rfloor
                              \in\{0,1,2\}.                         \tag{5}
\]
Indeed the exponent is \(\lfloor\phi_i+\{j\gamma\}+\sum\epsilon_t\rfloor\), and the factor omitted on the right is \(2^{\sum\epsilon_t}\).

Mark the dates with \(x_i\ge4P^3\). There are \(o(P)\) of them. In passing from (2) to this threshold, the extra dates have \(\phi_i\) in a shrinking arc at zero. The phases are uniformly within \(P^{-2}\) in circle distance of a translated irrational rotation, so the count there is \(o(P)\). The required uniformity in translation follows by covering shrinking arcs by a fixed finite grid of small arcs and then letting the mesh tend to zero. Irrationality follows from unique factorization.

Select a set \(I\subset[P/4,P/2]\) of \(\gg P\) unmarked integer indices with the same \(u_{0i}\), by pigeonhole. Keep I fixed. Put
\[
          F(v)=\sum_{i\in I} e(v Z_i),\qquad e(w)=\exp(2\pi i w).
\]
We have \(Z_i=Ar_i+O(64P)\) on I with \(A=Z_0/2^{u_{0i}}\ge P^3\). Consequently every quadruple in I with
\[
              |Z_a+Z_b-Z_c-Z_d|\le T
\]
is counted by \(E(P)\). Repeated indices and equal values cause no issue.

## Congruences at each sampled date

Put \(q=\lfloor 2.481\log_3 P\rfloor,\ Q=3^q\). For each \(1\le j\le T\) consider the q departures immediately preceding \(i+j\) as i varies in I. All indices fit in the segment. After discarding \(o(P)\) choices of i both endpoints are unmarked and there are only \(o(q)\) marked departures. This is uniform in j by summing the number of marks in these windows, which is at most q times the total number of marks, and applying Markov's inequality.

Partition the remaining i by \(u_{ij}\), the calendar of windings on the q dates, the marked positions and the grades \(g_t\) there. This costs \(P^{o(1)}\) classes, as follows.

* The cumulative windings are floors of the starting phase plus \(l\gamma\) corrected by terms in \([0,q/P^3]\), for \(1\le l\le q\). Without the correction the floors give at most \(q+1\) patterns. Only \(o(q)\) decisions can change, uniformly in the starting phase by the same shrinking-arc argument on q dates. The number of altered patterns is \(2^{o(q)}\).
* There are \(2^{o(q)}\) possible marked sets. On a run of h marked positions the integers \(-g_t\) begin at zero, are nonnegative and increase by at most one at each step, since \(g_{t+1}=g_t+a_t-b_t\ge g_t-1\). Recording one minus each successive increment starting from zero gives h nonnegative integers with sum at most h. Their number is at most \(\binom{2h}h\). This accounts for negative grades of arbitrary size.

Take a largest class for this j, of size \(P^{1-o(1)}\). Every unmarked digit has \(2^{g_t}=2+2w_t\), with \(w_t\in\{0,1\}\). At \(b_t=1\), two consecutive unmarked digits must satisfy \(w_t\le w_{t+1}\). Join each such pair into one letter with alphabet \(00,01,11\). They are disjoint. The remaining unmarked bits are individual letters. The numbers of ternary and binary letters are, respectively,
\[
                  (2-\gamma)q+o(q),\qquad(2\gamma-3)q+o(q),
\]
by summing windings and deleting the marks and their neighbors.

Use multiplicities of the resulting words in (4). For any quadruple with matching differences, all four-term signed sums of the tags \(2^{g_t}\) vanish, on marked dates by common tags and on other dates by matching differences. Iteration of the affine equation, using the common calendar, shows
\[
        Z_{a+j}+Z_{b+j}-Z_{c+j}-Z_{d+j}\equiv0\pmod Q              \tag{6}
\]
after arranging the signs. Indeed the two signed endpoint combinations are integers by the unmarked condition, and a power of two times the final one equals Q times the initial one. By (4) the number of such quadruples is at least \(P^{4-o(1)}Q^{-\rho}\), where
\[
 \rho=\frac{(2\gamma-3)\log_2(8/3)+(2-\gamma)\log_2(27/5)}{\gamma}
                 <0.790 .                                          \tag{7}
\]
The stated strict rational bound uses \(1.5849<\gamma<1.5850\) and \(\log_2 5>2.3219\), as checked in Lean.

## Summing the nonzero frequencies

Take \(K=\lfloor Q/(4096 T)\rfloor\). By (5), (6) and the common exponent \(u_{ij}\) in the chosen class, every counted quadruple satisfies
\[
       \|r_j(Z_a+Z_b-Z_c-Z_d)/Q\|_{\mathbb R/\mathbb Z}
                     \le 256T/Q\le 1/(16K).
\]
The Fejér kernel \(K^{-1}|\sum_{0\le l<K}e(lv)|^2\) is nonnegative everywhere and \(\gg K\) at these arguments. Sum it over all quadruples from I, including those outside the class. Its Fourier coefficients are at most one. This gives
\[
 |I|^4+2\sum_{k=1}^{K}|F(k r_j/Q)|^4
           \gg K P^{4-o(1)}Q^{-\rho}.
\]
The first term is negligible since \(1.962-2.481(0.790)>0\). Removing it is essential for the multiplicity bound in (1). Sum over j, using \(TK\asymp Q\), to obtain
\[
     \sum_{j=1}^T\sum_{k=1}^K |F(k r_j/Q)|^4
                         \gg P^{4-o(1)}Q^{1-\rho}.                  \tag{8}
\]

For completeness put \(G=F^2\). Each sample lies within \(1/T\) of zero. Intervals of radius \(P^{-3}\) about the samples have multiplicity at most \(M(P)\) by (1) since \(Q/P^3\le P^{-0.519}\) and \(K\le P^{1.962}\). The local mean-value inequality, obtained by writing G at the center as G at a running point plus the integral of its derivative and applying Cauchy, shows that the left side of (8) is at most
\[
    C M(P)\int_{-2/T}^{2/T}
           \left(P^3|G(v)|^2+P^{-3}|G'(v)|^2\right)\,dv.             \tag{9}
\]
Majorize the interval indicator by a fixed multiple of
\((\sin(\pi T v/8)/(\pi T v/8))^2\). Its Fourier transform is supported in \([-T/8,T/8]\) and bounded by \(8/T\) before the fixed multiple. Both integrals therefore count only quadruples with pair sums of Z within T, at most \(E(P)\) of them. Derivative coefficients have size \(O(P^3)\). Thus (9) is \(\ll M(P)P^3 E(P)/T\). Comparing with (8) gives
\[
        M(P)E(P)\gg P^{1-o(1)} T Q^{1-\rho}
              = P^{4-2.481\rho-o(1)}.
\]
Since \(4-2.481(0.790)=2.04001>2.04\), this proves (3).

## What needs improvement

The two separate targets \(E(P)\le P^{2+o(1)}\) and \(M(P)\le P^{o(1)}\) would suffice, but some loss is allowed in either. The rotation is the specific sequence \(r_i=2^{\{i\gamma\}}\). A spacing estimate for monomials of integer arguments does not immediately give the first target for this sequence. A bound on the *average* number of nearby sample frequencies does not immediately control (9) either, since the large values of F may be unevenly distributed.
