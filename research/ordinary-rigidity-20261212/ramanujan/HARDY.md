# The full positive problem for one logarithmic input

Use the shortcut T and the unweighted Hardy pushforward
\(U z^x=z^{Tx}\), \(x\ge1\), extended linearly. Each coefficient
of its image is a sum of at most two coefficients. Put
\[
 a(z)=-\log(1-z),\qquad
 b(z)=(U-I)a(z)=\tfrac12\log(1-z)+\sqrt z\,\operatorname{arctanh}(z^{3/2}),
 \qquad G_n=U^n b.                                                   \tag{1}
\]
The series in integer powers at zero specifies the branches.
Let \(P_n\) be the Taylor section of \(G_n\) through degree
\(4^n\), and set \(\nu=\log2-\tfrac12\log3\).
All logs are natural.

**Proposed written theorem.** Every positive component C carries
an absolutely summable real vector \(B_C\) of total mass
\(\nu d_C>0\), where \(d_C\) is its logarithmic density.
For an escaping component choose any reference trajectory
\(r_{C,i}=T^i r_{C,0}\), \(i\ge0\), and index \(B_C\) by
\(k\in\mathbb Z\). For a cyclic component take the reference on
its cycle, indexing and adding modulo the period. Then
\[
 \sum_C\|B_C\|_1<\infty,\qquad
 R_n(z):=\sum_C\sum_k B_C(k)z^{r_{C,n+k}},\qquad
 \boxed{\ \|P_n-R_n\|_{\ell^1(\mathrm{coeff})}\to0.\ }               \tag{2}
\]
The sum defining \(R_n\) omits \(k<-n\) on escaping components.
The omitted mass tends to zero. In particular \(\sum_C d_C=1\).

The infinite tail \(G_n-P_n\) tends to zero faster than every
inverse power of n in every finite Hardy norm. For each fixed
\(A>0\), it does so **uniformly in the radial variable and
angle**, except possibly in the arcs
\[
      \|3^{n+1}\theta\|_{\mathbb R/\mathbb Z}<\exp(-n^A),
                    \qquad z=r\exp(2\pi i\theta),\quad 0\le r\le1 .  \tag{3}
\]
In particular \(G_n-R_n\to0\) radially uniformly at almost
every angle. At \(z=1\) the conclusion holds separately.

Delete the first two coefficients of \(G_n\). **Universal convergence**
to the cycle of 1 is equivalent to convergence of the resulting
functions to zero in measure on the circle along **some subsequence**.
One may instead use zero liminf of the uniform norm of \(P_n\)
with the same deletion, or zero liminf of the maximum absolute
coefficient above degree two of \(G_n\). In the convergent case
\(P_n\) itself approaches a two-term alternating polynomial in
coefficient sum norm. These equivalences do not assert that the
required vanishing holds.

The inputs and comparisons are given in [INCREMENTS](INCREMENTS.md).
Here the derivative factor of that note is removed so that
additional cycles survive. The finite sections in (2) and the
radial conclusion are stronger than boundedness in the ordinary
Hardy Hilbert space. Compare also the earlier signed fixed
currents in [PR225, Hardy obstruction and the prior PR162
construction](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/coordinator/HARDY_FIXED_CURRENT_OBSTRUCTION.md).
The behavior of a particular input is at issue here, not the
dimension of a Hardy kernel.

## 1. The finite sections

The coefficients of b are
\[
 b_x=\frac{3\mathbf1_{x\equiv2\ (3)}}{2x-1}-\frac1{2x}
          =\frac{3\mathbf1_{x\equiv2\ (3)}-1}{2x}+O(x^{-2}).          \tag{4}
\]
For a subinterval J of \([2^j,2^{j+1})\) and \(n\ge\lfloor j/4\rfloor\),
\[
       \sum_y\bigg|\sum_{x\in J:\ T^n x=y} b_x\bigg|\ll_B(1+j)^{-B}.  \tag{5}
\]
This is exactly [INCREMENTS (3)](INCREMENTS.md) with the survival
weights set to one, plus the summable error in (4). Its input is
[PR225, local comparison (1)](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md).

Every x has a unique component C and a unique offset k in the
stated indexing with \(T^n x=r_{C,n+k}\) eventually. For fixed
finite J, after merging, the norm in (5) equals the sum of the
absolute values of the sums grouped by \((C,k)\). Thus the
defining sums of \(B_C(k)\), collecting \(b_x\) with that label
and taking ordinary cutoffs in x, converge jointly in \(\ell^1\).
The contribution above X costs \(O_B((1+\log X)^{-B})\) in this
norm for every B. For \(P_n\), a contributing source satisfies
\(x\le2^n 4^n\), so the same bound by (5) holds **uniformly**
for its contribution from sources above X. Any fixed finite
set of sources has entered its eventual offsets and still lies
under the output cutoff for all large n, by
\(T^n x+1\le(3/2)^n(x+1)\). This proves (2).

The total over one component is computed just as in
[INCREMENTS (6)](INCREMENTS.md), with \(m(x)=\mathbf1_C(x)/x\).
Integrating the cutoff identity gives
\[
 \int_1^Y\sum_{x\le X,\ x\in C} b_x\,\frac{dX}X
           =\nu\sum_{x\le Y,\ x\in C}\frac1x+O(1).
\]
Dividing by \(\log Y\) proves the claimed logarithmic density
and the total. Positivity follows from the same lower bound for
visiting a fixed odd ternary unit as in INCREMENTS. The full
sum of the vectors' totals is \(b(1)=\nu\), by the joint
convergence just proved, or the same identity on the full set.

## 2. The high tail

Write \(F_n\) as in [INCREMENTS](INCREMENTS.md), and
\(g_n=F_{n+1}-F_n\). It has period \(N=3^{n+1}\), mean zero and
\[
                    \delta_n:=N^{-1}\sum_{r=1}^N|g_n(r)|
                                   \ll_B(1+n)^{-B}.                 \tag{6}
\]
For a direct verification, use a uniform positive integer x on
\([1,2^n N]\). Its first n parity bits and its trit class modulo
N are independent uniform by the Chinese remainder theorem.
The signed output distribution at \(T^n x\bmod N\) obtained by
weighting the inputs by \((3\mathbf1_{x\equiv2\ (3)}-1)/2\)
has density \(g_n\) relative to uniform. Indeed a uniform next
physical bit acts on trit densities by the very transfer defining
\(F_n\), and the starting signed density is \(F_1-F_0\).
Use the same PR225 comparison as in (5) directly on this interval,
since \((\log_2(2^n N))/4\le n\) eventually. This proves (6).

For \(y>4^n=:Y\), sum (4) over the physical n-step parents.
Each parity word has forward slope a and offset v with
\(a,v\le (3/2)^n\), and its parent when integral is
\(x=(y-v)/a>0\). Integrality is just the usual trit-image
test and forces all the prescribed bits by reversing the steps.
On this parent \(1/x=a/y+O(a(3/2)^n/y^2)\).
Consequently
\[
                 [z^y]G_n=\frac{g_n(y)}y+
                      O\!\left(\frac{(3/2)^n}{y^2}F_n(y)\right).
                                                                        \tag{7}
\]
Indeed the sum of a over the legal words is \(F_n(y)\), and
inserting the signed trit factor at each parent gives \(g_n(y)\).
The error is summable at cost \(O((3/2)^n/Y)\) since \(F_n\)
is nonnegative of period \(3^n\) and mean one.

For the leading term in (7) assume \(Y\ge N\). On each residue
class modulo N its coefficients in the tail have the form
\(g_n(r)/(N(j+u))\), \(j\ge0\), where \(u\ge1\) locates the
first retained multiple plus residue. For \(w=z^N\), summing
\(w^j/(j+u)\) up to order \(1/|1-w|\) and using partial summation
on the rest gives the bound \(C(1+\log^+(1/|1-w|))\).
Uniformly in the radial variable this yields
\[
        |(G_n-P_n)(z)|\ll (3/2)^n/Y+
              \delta_n(1+\log^+(1/\|N\theta\|)).
\]
The displayed logarithm has bounded norms of every finite order
uniformly in N, giving the claimed Hardy and radial estimates.
At 1 use the zero mean and summation by parts over complete
periods, giving \(O(N\delta_n/Y)\) for the leading tail there.

## 3. Reading the alternatives

The same conclusions about convergence in measure and finite
Hardy norms hold after deleting either of the first two
coefficients since the high tail has neither. With both deleted,
the remaining exponents of \(R_n\) are distinct and all belong
to components other than the one containing 1. Each such component
has some \(B_C(k)\ne0\), by the density computation in §1,
and that value persists on a coefficient for every sufficiently
large n. Thus any extra component precludes even a subsequence
with the indicated vanishing. For the measure formulation, use
the uniform fourth-moment bound to deduce convergence to zero
in second moment and apply Parseval.

One can also read off relative compactness. The sequence of
finite sections is relatively compact in coefficient sum norm
exactly when all positive orbits are bounded. The cyclic part
is approximated uniformly by finitely many rotating vectors.
A nonzero escaping coefficient instead escapes every fixed
degree cutoff. The same proof with (7) gives the equivalence
in any finite Hardy norm for the full \(G_n\), by continuity
of coefficients and their vanishing at infinity for each
individual Hardy function.

## Lean scope

[Hardy.lean](Hardy.lean), importing [Window.lean](Window.lean),
checks the parent formula, logarithmic seed, identity of the
positive section's coefficients with the true n-fold pushforward,
and the full coefficient criterion under two named inputs.
`Tail` is the uniform high-source bound from summing (5).
`Charge` asks for an eventual positive signed mass on every
nonempty positive invariant set. For such a set, union of the
appropriate component labels gives convergence by the joint
sum norm statement, and at least one component contributes
strictly positively. The analytic bounds, their inputs and the
Hardy consequences are written arguments.
