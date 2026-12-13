# Two rational Collatz landings sampled by polynomial twins

**PROPOSED written theorem, source-qualified.** Here is a direct use
of [Lichtman's Theorem 1][L] and a consequence for additive neighbors.
The averaging over shifts will only change digits whose effects
on the final clocks and landings have already disappeared. Retaining
those observables jointly requires an estimate for **two different
rows**, proved in [COSETS](COSETS.md).

## 1. Reading the input backwards

Take $q=3^a>(600e\cdot3)^2$, for example $a=16$. Identify the field
additively with a trit vector space using a basis starting with 1.
Read the vector as a base-three digit block by a map b with $b(1)=1$,
first coordinate least significant. Use
$$
 F=T^n+\sum_{j<n} f_jT^j,\quad d=an+1,\quad
 U(F)=1+3\sum_{0\le i<n} b(f_{n-1-i})q^i .
$$
Take $x(F)=X_d(U(F))$, the positive odd numerator representative
over $3^d$ lying in $(0,2]$. Thus a uniform monic F gives a uniform
trit unit restricted to the class 1 modulo three. Use the shortcut
map $T(x)=(3^\epsilon x+\epsilon)/2$ with $\epsilon=x\bmod2$
on rationals of odd denominator, S the next-odd map on odd inputs
and $L_j$ its total shortcut time for j steps. The polynomial
variable T will only occur within polynomial expressions.

Choose $100\log_q(2n)\le m=o(\sqrt{n/\log n})$, set $r=am$,
$k=\lfloor r/100\rfloor$ and consider the record
$$
               B(F)=(L_{d-k}(x(F)),S^{d-k}x(F)).
$$
It determines the entire remaining rational path, the **exact**
total time $L_d$ to the odd integer $Y=S^d x(F)$ and its whole
ordinary future.

Prescribe **any** polynomial D of degree below n divisible by $T^m$.
For all but $O_q(q^{-m/40})$ of the proportion of $z$ of degree
below m, put $h=D+z\ne0$. The total variation distance between the
two laws of
$$
                         (B(F), B(F+h))                         \tag{1}
$$
under uniform monic F and under uniform twin sampling (both F and
$F+h$ irreducible) is
$$
                  \ll_q m\sqrt{\log(2n)/n}+1/n+q^{-m/40}.         \tag{2}
$$
One exceptional set works for **all** tests of (1). In contrast,
the following individual-shift conclusion holds even for every
nonzero h. Under twin sampling, with probability
$1-O_q(m\sqrt{\log(2n)/n})$, **all** polynomials in each of
the two rows obtained by freely replacing the bottom m coefficients
have identical records within their respective rows. In particular
for $\deg h<m$, the twins themselves have identical records with
this probability. No convergence claim for the marginal law at
every prescribed h is required.

## 2. Simultaneous merging within a row

Fix the high row H in $F=H+g$, $g\in V=\mathbb F_q[T]_{<m}$.
Write $U(F)=u+3^{d-r}b'$ with $1\le u<3^{d-r}$ and $0\le b'<3^r$.
The bottom m coefficients run through every $b'$. With
$Z=u/3^{d-r}$ all row inputs are in the family
$$
                       (Z+c)/3^r,\qquad 0\le c<2\cdot3^r .
$$
This includes both choices before enforcing oddness. Put
$K=\lfloor c_q n/\log(2n)\rfloor$ for a sufficiently small
positive constant. For the event that at time K all endpoints
and counts of odd departures agree, only $Z\bmod 2^K$ matters.
Indeed each parity list is fixed by this residue. When counts
agree the slopes in Z of the final affines are identical.

First give Z Haar law on the 2-adic integers. Take $t=32r<K/2$
for large n. Each initial value is Haar, so the count of odd
departures through time t is binomial $(t,1/2)$ by the parity
bijection. A Chernoff bound and a union bound over $2\cdot3^r$
choices show that all counts $Q_c$ are at least r outside
probability $O(e^{-5r})$ (use $\Pr(Q_c<r)\le e^{-2(15r)^2/t}$).
On such a residue write $Z=R+2^t v$, $0\le R<2^t$. At time t
the arms now have the form
$$
                        3^{Q_c-r}v+C_c .
$$
The constants are integers. Indeed evaluating at $v=0$ eliminates
the power of three in the denominator after r odd departures,
and no power of two remains. The initial real sizes there are
$O(2^t)$ and $\max|C_c|\le O(3^t)$ by the affine updates.
The remaining v is Haar. Apply
[PR 222, MIXED_AFFINE_FAMILIES (1)][M] with center zero. The
grade spread and the logarithm of the sum of the initial weights
are $O(r)$, so the probability of failure in the remaining
$K-t$ steps is $O(r/\sqrt K)$. Equal effective grades mean
equal total odd counts by adding back the same r.

For uniform F the law of Z modulo $2^K$ is dominated by a constant
times Haar, just by counting the consecutive choices of $(u-1)/3$.
The same domination holds for **every** specified nonzero h under
twin sampling. Here are details to justify the change of digit order
in [PR 238, SIEVE (1)][S]. In its two-block argument fix all m bottom
coefficients of F, and use the address $(u-1)/3$ of the remaining
digits in reverse order. Two disjoint strings of length $\deg A$
still each give a basis modulo the sieve modulus A coprime to T,
since reversing consecutive monomials preserves the spanning claim.
The remaining string still has successive radix weights $1,q,q^2,\ldots$
up to a common odd factor when traversed in address order. Thus
the carry count and Selberg bound in that proof are unchanged.
Multiplication by 3, addition of 1 and division by $3^{d-r}$ permute
binary residues. Averaging over the fixed bottom digits gives the
upper bound $O_q(2^{-K}S_q(h)/n^2)$ on a residue jointly with
twin primality. Divide by the lower bound from [COSETS (1)](COSETS.md).
Swap F with $F+h$ and h with $-h$ for the second row.

This proves the claimed simultaneous merging. Since $K<d-k$,
every row member is still short of its $(d-k)$-th odd departure.
The identical state and count at K imply identical B. This last
point uses both equalities, not just a meeting of endpoints.

## 3. Transferring the full record

Use the canonical row member with bottom m coefficients zero.
Record B for it, replacing the record by an overflow symbol if
the real state exceeds n. This label is defined before z.
Each record has $O_q(n^3 3^k)$ possible values. Indeed at depth j
the numerator b changes to $(b+3^{j-1})/2^g$ with
$g=v_2(b+3^{j-1})$. Numerators stay below $2\cdot3^d$ and hence
each gap is $O(d)$, giving $O(d^2)$ clocks. At depth k a state
of size at most n has numerator at most $n3^k$. The pair thus
has at most $q^{m/10}$ values for large n since $n^6\le q^{.06m}$
and $3^{2k}\le q^{.02m}$.

Under the plain uniform law the actual state exceeds n with
probability $O(1/n)$. For this step use the density f of
[PR 229, DENSITY][A], comparable to $(1+x)^{-2}$ on $x>0$,
and just the exact change of variables of
[JOINT §1](../sampling/JOINT.md). The input law is bounded by a
constant times masses $2f(x)/3^d$ on the entire odd grid since
$x\le2$ and the residue restriction costs a bounded factor.
After $d-k$ odd steps these masses push exactly to $2f(y)/3^k$
on the depth-k grid. Summing its tail proves the bound. No clock
local limit or assumption on the ordinary trajectory is used here.

Now replace both actual records by their clipped canonical versions.
The change before clipping costs at most the probability of a bad
row under **each** law. The TV bound for the clipped canonical pair
follows from COSETS since the two rows are exactly H and $H+D$.
The overflow probability under twins is thus bounded by the uniform
one plus these errors. Restoring the true records proves (2).

## 4. A shift producing independent landings

Take $D=T^{n-1}$. Changing the first coordinate of the leading
address digit by one adds 3 or subtracts 6 from U according to
the residue modulo 9. With $z=0$ and ordinary uniform F, apply
[NEIGHBORS](../flow/NEIGHBORS.md) on each such residue class.
The density-one depth conclusion still holds on $d=an+1$ since
this progression has positive density. The unit condition holds
on both sides. Changing from 0 to **any** z in V preserves the two
records with probability $1-o(1)$ for plain F by the row result.
Together with (2), for a density-one set of n and all but the
stated fraction of z under twin sampling,
$$
  \left(\frac{2d-L_d(x(G))}{\sqrt{2d}},S^d x(G)\right)_{G=F,F+h}
       \Longrightarrow (\mathcal N(0,1)\otimes\pi_*)^{\otimes2}.
$$
Here $\pi_*$ is the primitive landing law of [LAW](../angle/LAW.md).
Only this last limiting assertion needs the neighboring-grid
independence theorem and its additional inputs. Thus the fixed
high shift can switch the asymptotic from exact coincidence to
independence, while the m low coefficients supply the averaging.

**Boundary.** The limiting mark law still contains the ordinary
orbits of its atoms. For instance the failure probability under
the independent pair limit is $\pi_*(\mathrm{failure})^2$ for
two failures. Showing that this vanishes would require a new
upper estimate for the marks on the sampled family. Primality of
a polynomial encoding input digits does not assert primality,
boundedness or descent of any ordinary state.

[L]: https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf
[S]: https://github.com/GettysburgResearch/collatz/blob/d4f224b796a26201b66205dec829a3035c2a140e/research/dual-trace-20261213/twins/SIEVE.md
[M]: https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md
[A]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md
