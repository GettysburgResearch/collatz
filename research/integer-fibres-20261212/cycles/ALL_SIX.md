# Disjoint triples on one list of sums

**Proposed written theorem with finite checks.** In the setting of
[RANK_MOMENTS](RANK_MOMENTS.md), take a primitive positive odd cycle
of period p, minimum s, all states below \(4s\), with
\[
                        p^{2.53}\le s\le p^{3+o(1)}.              \tag{1}
\]
Write \(Y(i)=c_ix_i\in[2s,4s)\), \(c_i\in\{1,2\}\), and \(r_i\)
for the rank of \(Y(i)\). Use cyclic dates. We keep the sources of
RANK_MOMENTS, including Bourgain–Demeter for the analytic estimate.
As there, (1) can be supplied directly. Deriving (1) for large cycles
uses AXES and the external preprint bound on the irrationality exponent
of \(\log_2 3\), without local replay of the latter formalization.

We remove the condition of six nonzero coefficients in the separation
result, allowing **even one** nonzero coefficient. We select a single
fibre by weighting it by the square of its multiplicity. This also
allows relations among more than two triples. There is no assertion
here about the proportion of triples in the selected fibre.

## 1. Statement

Fix integers \(J\ge1,\ d\ge2\) and any fixed finite collection
\(\mathcal F\) of \(C^2\) real functions with nowhere vanishing second
derivative on \([2,4]\). Set
\[
  \eta=1/(10^6d),\quad H=\lfloor s^\eta\rfloor,\quad
  n=\lfloor(\log_3 s)/2\rfloor,\quad N=\lceil\log_3(32s)\rceil,
  \qquad U=1+p^3/s .
\]
For all sufficiently large s there exist H ordered triples of dates
\((i_{a1},i_{a2},i_{a3})\), \(1\le a\le H\), with these properties.

* They give the **same** sum \(\sum_{j=1}^3 Y(i_{aj}+t_l)\) at each
  of the dates \(t_l\in\{lm,lm+1\}\) of [TRIPLE_CARRY](TRIPLE_CARRY.md),
  \(0\le lm<JN,\ t_0=0\), for fixed m depending on J. All
  \(3H\) initial dates have a common winding calendar on
  \(0\le t<n\).
* For every nonzero integer array \((b_{aj})\) supported on at most
  d positions with \(|b_{aj}|\le H\),
  \[
   \begin{split}
    \operatorname{dist}\left(\sum_{a,j} b_{aj}r_{i_{aj}},p\mathbb Z\right)&>H,\\
    \operatorname{dist}\left(\sum_{a,j} b_{aj} i_{aj},p\mathbb Z\right)&>H,\\
    \left|\sum_{a,j} b_{aj} f(Y(i_{aj})/s)\right|&>HU/p^2
                                            \quad(f\in\mathcal F).
   \end{split}                                                     \tag{2}
  \]
  In particular **all \(3H\) dates are distinct**, with disjoint
  forward windows of length H. Taking \(d=6\) allows every nonempty
  subset of the six slots from any two triples, with any signs.
* For every integer array \((b_{ajt})\) on the \(3H\) columns and
  \(0\le t\le n\), supported on at most d positions, with
  \(|b_{ajt}|\le H\), put
  \[
   \begin{split}
        S_b&=\sum_{a,j,t} b_{ajt}Y(i_{aj}+t),\\
        v_{aj}&=\sum_{t=0}^n b_{ajt}\,3^t/2^{B_t},
   \end{split}
  \]
  where \(B_t\) is the common winding sum up to time t. Then
  \[
    \boxed{\quad |S_b|\le s^{1/12}
      \quad\Longleftrightarrow\quad
      v_{a1}=v_{a2}=v_{a3}\ \text{for every a},
                \qquad \sum_a v_{a1}=0 .\quad}                     \tag{3}
  \]
  In this case \(|S_b|=O_d(H\log s)\). At \(t=0\) alone, any
  relation this small is therefore an exact combination of the
  common-sum equations.

The estimates in (2) do not assert that the rank or date sums are
near-uniform modulo p. They exclude short relations with small
coefficients, in the indicated cyclic metric.

## 2. A sixth moment biased toward many representations

Use a narrow initial angle interval of length \(10^{-6}/J\) as in
RANK_MOMENTS, containing \(\gg_J p\) launches. Keep a common
winding calendar through n steps at a further cost of at most
\(n+1\) in size. This uses the rank rotation in [RANK_MASK §1](RANK_MASK.md).
Write P for the resulting set of launches, \(M=|P|=p^{1+o(1)}\).
For \(i\in P\) write \(y(i)=(Y(i+t_l))_l\) for the integer vector on
the common list above. In particular its first entry is \(Y(i)\).

Use normalized Haar measure on the torus of the same dimension as y
and write
\[
     F(\theta)=\sum_{i\in P}e(\theta\cdot y(i)),\qquad
     e(x)=\exp(2\pi\mathrm i x).
\]
For any list z let \(m_z\) be the number of ordered triples of
launches with vector sum z. By Parseval, followed by the collision
entropy bound from Shannon entropy and (2) of TRIPLE_CARRY,
\[
            T:=\int |F|^6=\sum_z m_z^2
                       \ge M^6 s^{-0.9985}.                        \tag{4}
\]
Indeed the distribution of the list under three independent
uniform launches in P has masses \(m_z/M^3\). Here all logarithms
in entropies are binary.

A test will use an additional scalar
\[
                         V=\sum_{j=1}^3 v_j(i_j)
\]
in either the cyclic group of order p or the reals. For a given z
let \(B_z\) count pairs of ordered triples giving z whose scalar
values agree in the cyclic case or differ by at most D in the real
case. We will prove the following uniform bounds:
\[
 \begin{array}{c|c|c}
 v_j(i)&\text{test}&(\sum_z B_z)/T\\ \hline
 b_jr_i,\ b_j i &\text{cyclic}& \le s^{-0.00048}\\
 b_j f(Y(i)/s) &D=2HU/p^2&\le s^{-0.00048}\\
 c_jY(i)&D=4s^{1/12}&\le s^{-0.0007}
 \end{array}                                                       \tag{5}
\]
Here b runs over nonzero vectors in \([-H,H]^3\cap\mathbb Z^3\),
including those with zero entries. In the third row the c's are real,
with at least one pair at distance \(\ge s^{-1/2}/4\).

## 3. Testing one projection even with zero coefficients

Use the twist
\[
       F_j(\theta,\alpha)=\sum_{i\in P}
             e\big(\theta\cdot y(i)+\alpha v_j(i)\big).
\]
In the cyclic case integrate \(\alpha\) uniformly over
\(0,1/p,\ldots,(p-1)/p\). In the real case take a probability density
whose Fourier transform is
\[
                         K_D(x)=(1-|x|/(2D))_+ .
\]
It exists by the squared sinc formula. In both cases, with the
indicated product measure on \((\theta,\alpha)\),
\[
              \sum_z B_z\le 2\int\prod_{j=1}^3|F_j|^2 .            \tag{6}
\]
Indeed expansion and integration over \(\theta\) enforce the common
list. The cyclic test is then exact, and the real weight is
nonnegative and at least \(1/2\) on the test interval.

For the first two rows of (5) an inactive coordinate \(b_j=0\)
gives \(\int |F_j|^6=T\). For every active coordinate,
\[
                        \int |F_j|^6\le p^{3+o(1)}HU .              \tag{7}
\]
For the rank test a pair of triples contributing to this sixth
moment has the same initial sum of Y, and its difference of rank
sums, multiplied by \(b_j\), is zero modulo p. There are
\(O(H)\) possible integer differences of rank sums. For the date
test the same implication holds since \(r_i=r_0+iA\bmod p\),
with \(A=\sum_i a_i\) coprime to p. Apply (7) of RANK_MOMENTS. For the nonlinear
test the unweighted difference of the two sums of f has magnitude
at most \(2D\) on the support of \(K_D\), since \(|b_j|\ge1\).
Apply (8) of RANK_MOMENTS with exact initial Y equality. In each
case discarding the later list equalities gives an upper bound
since the integrated weights are nonnegative.

By (1) and (4) the right side of (7) divided by T is at most
\(H s^{-0.0015+o(1)}\). At least one coordinate is active, so
Hölder's inequality on (6) gives the asserted first two rows.

## 4. Testing an ordinary linear form

Now \(F_j(\theta,\alpha)=F(\theta+\alpha c_j e_0)\), with \(e_0\)
the first coordinate vector. Choose an index j for which
\(|c_j-c_k|\ge s^{-1/2}/8\) for both other k. Such an endpoint
exists by taking the larger adjacent gap of the three sorted
coefficients. For each such k,
\[
                     \int |F_j|^4 |F_k|^2=M\int |F|^4 .           \tag{8}
\]
Indeed shift the torus variable by \(\alpha c_j e_0\). Integration
over \(\alpha\) on the other factor kills every cross term.
For distinct i and l,
\[
   |(c_k-c_j)(Y(i)-Y(l))|
                 \gg s^{1/2}/p>2D
\]
eventually by (1), the rank spacing of RANK_MOMENTS and
\(1/2-1/2.53>1/12\). This is outside the support of \(K_D\).

For clarity on applying (8), name the two other coefficients
\(c_k,c_l\). The fourth power in (8) may equally be on the k-th
or l-th factor, with the second power on j. Thus from
\(2|F_k|^2|F_l|^2\le |F_k|^4+|F_l|^4\) we obtain
\[
      \int \prod_{j'=1}^3 |F_{j'}|^2
           \le M\int |F|^4\le M^{3/2}T^{1/2},
\]
where \(\int|F|^2=M\) by distinct first entries. Using (4) and
\(M=p^{1+o(1)}\) gives
\[
                2M^{3/2}/\sqrt T\le s^{-0.00075+o(1)},
\]
as needed.

## 5. One common fibre and independent draws inside it

Use all the first two rows of (5). For the third use every c
obtained from one triple's coefficients in (3) when the three
resulting values are not all equal. Their common denominator
divides \(2^{B_n}\le 4\cdot3^n\le4s^{1/2}\), since \(B_n\le n A/p+1=n\log_2 3+1+O(n/s)\),
so the gap condition holds. The number of tests is
\[
                O_{d,\mathcal F}\big(H^3+(H(n+1))^d\big)
                       \le s^{0.000002+o(1)} .
\]
Choose a nonempty fibre z with
\[
                     B_z/m_z^2\le s^{-0.00046}                    \tag{9}
\]
for all these tests. This follows by averaging the **sum** of the
ratios with weights \(m_z^2/T\), using (5).

Draw H independent uniformly random triples from this fibre. For
any one triple the mass of an individual residue in either cyclic
test is at most \(s^{-0.00023}\), by squaring and using (9).
The same bound holds for any real interval of length D in the
corresponding real test.

Fix a proposed nonzero array in (2). Expose all but one of the H
triples, leaving one with a nonzero coefficient vector. Failure
of either cyclic test requires one of \(O(H)\) prescribed residues
for that triple. Failure of the nonlinear test requires one
interval of length D. Thus the probability of any specified
failure is \(O_{\mathcal F}(H s^{-0.00023})\).

For (3) use the actual common calendar. The folded recurrence gives
\[
     Y(i+t)=(3^t/2^{B_t})Y(i)+O(t)
\]
uniformly on P through n. Thus
\[
            S_b=\sum_{a,j} v_{aj}Y(i_{aj})+O_d(H\log s).          \tag{10}
\]
For any array with some triple's three weights not identical,
leave that triple unexposed. If \(|S_b|\le s^{1/12}\), its
weighted launch value lies in a prescribed interval of length
at most \(4s^{1/12}\) by (10). The probability of this is at most
\(s^{-0.00023}\). When the weights are identical inside every
triple, the main term is the common initial sum times
\(\sum_a v_{a1}\). A nonzero value of this latter sum has
magnitude at least \(1/(4s^{1/2})\), forcing
\(|S_b|>s^{1/12}\). If the value is zero then (10) gives the
claimed smaller bound.

There are at most \(O_d((H^2(n+1))^d)=s^{0.000002+o(1)}\) arrays
to consider in both statements combined. A union bound leaves
positive probability of all the conclusions at once. In particular
a repeated date would violate a two-term test, so drawing with
replacement has caused no difficulty.

## Scope and replay

[AllSix.lean](AllSix.lean) checks the finite weighted forms of
the two interpolation steps and simultaneous selection with squared
fibre weights. Its four printed axiom reports contain only
\(\texttt{propext}\), \(\texttt{Classical.choice}\) and
\(\texttt{Quot.sound}\) in Lean 4.36.0 with Mathlib and warnings as
errors. The Fourier integrals, use of the cited inputs and asymptotic
application are written proofs. The conclusions require an unusually
separated family of exact representations but do not prove it
impossible.
