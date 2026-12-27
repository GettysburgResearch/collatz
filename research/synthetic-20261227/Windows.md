# Two endpoint tests for repeated Collatz words across low returns

**Explore · PROPOSED.** This is a written argument using the classical
rational Subspace Theorem and the S-unit equation theorem. All limits
refer to families of ordinary positive integer trajectories. There is
no BSD assumption, effective threshold or Lean verification.

## 1. A consequence for a single orbit

Let $T(2x)=x$ and $T(2x+1)=3x+2$. Write $x_i=T^ix_0$,
$e_i=x_i\bmod 2$, and $q_i=\sum_{j<i} e_j$. Use binary logs and put
$\gamma=\log_2 3$, $c=\gamma-1$. Let $p_N(n)$ count the different
length-$n$ words in $e_0\ldots e_{N-1}$.

Take $N\to\infty$, distinct departing states, $\log x_0=o(N)$,
and $n/N\to\rho\in(0,1)$. Pass to a subsequence with limits
$p_N(n)/N\to p$ and $N^{-1}\log x_{\lfloor tN\rfloor}\to f(t)$
uniformly. Interpolate linearly for the latter. Let $E$ be a Hausdorff
limit of
$$
 E_N=\{(i/N,j/N):i\ne j,\ 0\le i,j\le N-n,\
             e_{[i,i+n)}=e_{[j,j+n)}\}.
$$
Here and below a repeated word can overlap itself. If $E_N$ is empty
infinitely often, that subsequence has $p=1-\rho$. Otherwise compactness
gives such a limit. A diagonal pair $(s,s)\in E$ represents distinct
starts a sublinear distance apart.

The important case is
$$
          p<\min(1-\rho,1/\gamma).                              \tag{1}
$$
In that case two things must happen together.

* There are separate components of $\{f>0\}$, with a return to zero
  **on the log scale** between them.
* Finitely many equal-word pairs $(s_i,t_i)\in E$ give integers $k_i$
  with
  $$
    \sum_i k_i\big(f(t_i)-f(s_i)\big)=0,\qquad
    0\ne\Delta=\sum_i k_i(t_i-s_i).                             \tag{2}
  $$
  Translation by $\Delta$ makes the interiors of two distinct positive
  components overlap. The number of distinct pairs needed is at most
  $\lceil2/\rho\rceil$. No bound in terms of $\rho$ alone on the
  sizes of the integers is asserted.

In fact §5 gives an exponentially accurate linear relation, localized
to a common open interval after translation. In (2) the first equality
says that the corresponding signed combination of elapsed times and
odd counts has zero *normalized* drift. No exact equality of powers of
two and three is claimed.

Thus whenever the two conditions cannot hold, the linear bound
$$
            p_N(n)\ \ge\ \min(N-n+1,N/\gamma)-o(N)             \tag{3}
$$
survives arbitrarily many low returns. For example, it suffices that
the integer span of the pairs
$(t-s,f(t)-f(s))$ contains no nonzero horizontal vector. This still
allows repeated intervals and a profile with many zeroes. If all the
displacements obey $f(t)-f(s)=\lambda(t-s)$ for one fixed
$\lambda\ne0$, the test passes even when the profile itself is far
from linear. Another sufficient condition is that every nonzero
horizontal displacement in the span lies outside the open differences
of distinct positive components.

For a fixed escaping positive integer the hypotheses hold on every
subsequence after extraction. They also apply to a single lap of a
primitive positive cycle rotated to a minimum, provided the log minimum
is $o(N)$. The claim concerns the $N$-bit linear word in that case.
A cyclic count can only be larger.

**Scope relative to earlier work.** [PR 231, Novelty][nov] already
gives a linear bound with an interior positive profile, including
a stronger coefficient for constant exponential growth. [PR 237,
Returns][ret] gives a quadratic observation bound without a profile
restriction. [PR 232, Several paths][several] charges a dictionary once
under separation of *initial heights* modulo net changes. [Copy
differences][copy] tests the independence of specified comparison
columns, for instance by separating mismatch dates. Here the initial
heights may all agree, the mismatch dates are unused, and we retain a
bound even for dependent columns by placing each on an interval.
The cost inequality on one high interval follows the translated
basis arguments of [PR 237, Greedy][greedy] and [PR 248, Surgery][surg].
We give the proof in full for this application.

## 2. A rank calculation with two local lifts

Here is the part inspired by the joint evaluations and the two-axis
restriction calculation in [synthetic arithmetic cohomology I][sac],
§1.1 and Corollary 13.10. We work with actual rational vector spaces.
For a list of nonzero vectors $v_i$ with closed intervals $[l_i,r_i]$,
$l_i\le r_i$, in any finite dimensional space,
$$
 \max_B\sum_{i\in B}r_i-\min_B\sum_{i\in B}l_i
 \ \ge\ \int\operatorname{rank}\{v_i:l_i\le u\le r_i\}\,du.  \tag{4}
$$
Bases are taken from the list. By the greedy basis rule, the integrand
on the left after writing each weight as a layer integral is
$$
  \operatorname{rank}\{r_i\ge u\}
      +\operatorname{rank}\{l_i\le u\}-\operatorname{rank}\{\text{all}\}.
$$
Use a common finite integration interval containing all endpoints.
The two spans sum to the full space. The displayed difference is
the dimension of their intersection, which contains every active vector.
It can be strictly larger. For example two proportional vectors on
$[0,1]$ and $[3,4]$ give four on the left and two on the right.
Dependence can **increase** the available bound when the intervals
are disjoint.

Here is the arithmetic form needed below. Use rational sequences of
log height $O(N)$, integral away from 2 and 3, and let
$\lambda_v(z)=\lim N^{-1}\log |z|_v$ for $v=\infty,2,3$ with
$|p|_p=1/p$. Use $-\infty$ at zero. Work modulo eventual equality
on a subsequence on which fixed rational dependencies among every
finite list in use have stabilized and all necessary limits exist.
A countable diagonal refinement suffices. Include zero tests as well.
A nonzero sequence then has finite local logs. Put
$C(z)=\sum_v\lambda_v(z)\ge0$ for nonzero $z$, and $C(0)=0$.
This is the normalized log of the absolute numerator stripped of 2 and 3.

Use a finite list of ordinary input columns $B$ and paired columns
$L_i,R_i$ with these properties.

* Both lifts have real log $w_i$. The difference $R_i-L_i$ is a fixed
  rational combination of input columns of real log **strictly below**
  $w_i$.
* $\lambda_2(R_i)\le-r_i$ and $\lambda_3(L_i)\le l_i-w_i$, with
  $l_i\le r_i$.

For each real grade $w$ consider the leading classes $v_i$ of $L_i$
with $w_i=w$ modulo vectors of real log strictly below $w$, in the
rational span of the columns. This is a vector-space quotient because
the scaled real log satisfies the ultrametric inequality.
Then
$$
  \boxed{\quad\sum_w\int\operatorname{rank}_{\mathbb Q}
       \{v_i:w_i=w,\ l_i\le u\le r_i\}\,du
                     \ \le\ \sum_{b\in B}C(b).\quad}            \tag{5}
$$

**Proof.** Process the distinct real grades in increasing order.
At grade $w$, first process the pairs, modulo the span already selected,
then fill out with input columns of that grade. For the pairs the
left and right lifts agree modulo the previous span. Their rank
there is at least the rank in the real quotient just defined, since
the earlier span consists of vectors of strictly smaller real log.
Choose a maximum-right-end basis of the pairs at 2, a minimum-left-end
basis at 3, and either basis at infinity. These choices give the same
span after adjoining the earlier columns. Thus identical filler columns
can be used at all places. By (4) the sum of all local logs of the paired
basis entries is at most the negative of the left side of (5). Each
chosen filler costs $C(b)$ and every omitted filler has nonnegative cost.

The total over the three bases is nonnegative by the rational
$S$-adic Subspace Theorem. In detail, choose one rational basis as
coordinates of a vector, and the three bases as fixed independent
linear forms on it at each place. A strictly negative limiting sum
would give an exponentially small product. Multiply by a common
power of two times a power of three to clear denominators and
divide out any remaining common divisor. The product does not
increase and the height is $2^{O(N)}$. For unbounded primitive height
the theorem would force a fixed proper rational subspace along a
subsequence. Bounded primitive height gives finitely many directions.
Both contradict stabilization and independence in dimension at least
two. In dimension one the product formula suffices. This proves (5).

## 3. A path with a shared list of corrections

Along the path put
$$
   M_i=2^i3^{-q_i},\qquad U_i=M_i x_i.
$$
A step adds $e_i M_i/3$ to $U_i$. Also
$U_{i+1}/U_i=1+e_i/(3x_i)$. Distinctness bounds the sum of
the logs of these ratios by $O(\log(N+1))$, by comparison with
the harmonic sum. In particular the terminal state may be a repeat.
Uniformly in the date, with $t=i/N$,
$$
  \log U_i=o(N),\qquad \gamma q_i/N=t+f(t)+o(1).
$$
This also gives $-1\le f'\le c$ almost everywhere. The log
profiles have uniformly bounded slopes and heights, justifying the
compactness used in §1.

If two occurrences begin at $s_N,t_N$ and agree for $n$ bits,
then $x_{t_N}-x_{s_N}$ is a nonzero multiple of $2^n$. Indeed
$2^n(x_{t_N+n}-x_{s_N+n})$ is $3^q$ times that difference.
They have identical relative clocks on the common word, so
$f(t+v)-f(s+v)=f(t)-f(s)$ for $0\le v\le\rho$ at limiting
starts. If $f(t)\ge f(s)$, then $f(t)\ge\rho$ and
$f(t+v)\ge\rho-v$.

Use any finite set of actual copy instructions with limiting pairs
$(s_i,t_i)$ in $E$. We copy **to** $t_i$ from $s_i$. Require one of
$$
 f(t_i)>f(s_i),\qquad
 f(t_i)=f(s_i)\text{ and }t_i>s_i,\qquad t_i=s_i.             \tag{6}
$$
Let $D$ be the union of their destination intervals $[t_i,t_i+\rho]$,
and set $P(B)=\int_B(f')_+$. The translations used in the proof
are products of integer powers of the actual ratios
$$
     R_i=M_{t_{i,N}}/M_{s_{i,N}}.
$$
For such a product $m$, set
$\beta(m)=-\lambda_2(m)$ and $w(m)=\lambda_\infty(m)$.
Thus $(\beta,w)(R_i)=(t_i-s_i,f(s_i)-f(t_i))$ and
$\lambda_3(m)=\beta(m)-w(m)$.

We show the following alternative.
Either
$$
               |D|\le P([0,1]\setminus D),                       \tag{7}
$$
or the translated relation of §5 occurs using these very ratios.

### Preparing the high intervals

Let $O=\{f>0\}$ relative to $[0,1]$. Fix $\epsilon>0$. Choose
finitely many closed intervals $I_j=[a_j,b_j]$ lying in **different**
components of $O$, one per chosen component, with
$$
   \sum_j(b_j-a_j)>|O|-\epsilon,\qquad \sum_j f(a_j)<\epsilon.
                                                                    \tag{8}
$$
This is possible by inner approximation of open intervals, as
$f(0)=0$. The minimum on the chosen intervals is strictly positive.
Take dates $A_j,B_j$ by rounding down the endpoints times N.

The key bookkeeping assertion is that we can express every
$U_{B_j}-U_{A_j}$ as a sum of terms $m b$, with $m$ a product of
the indicated ratios and $b$ from a fixed finite list of rational
sequences integral away from 2 and 3. Each term used has strictly
negative real log and all heights are $O(N)$ in bits. We can arrange
$$
   \sum_b C(b)\le |O\setminus D|+P([0,1]\setminus D)+\epsilon.    \tag{9}
$$
The number of terms and the constants in their height bounds may
depend on the fixed intervals, instructions and tolerance.

**Unfold the copies.** Split each high interval at the destination
boundaries and assign each covered part to one of the finitely many
instructions. Work first with the actual half-open integer intervals,
using a subsequence to fix all orderings. On any subinterval $[u,v)$
covered by instruction $i$, its normalized increment $U_v-U_u$ equals
$R_i$ times the increment on the corresponding source subinterval.
This follows by adding the individual $e_kM_k/3$ and using the
common prefix counts. Keep following instruction edges from destination
to source, splitting again at boundaries as needed.

The recursion depth is bounded. For every edge except $s_i=t_i$,
the ordered pair (height, time) decreases lexicographically in the
limit, with a fixed decrement in one of the coordinates. More
explicitly, choose $\delta>0$ sufficiently small that
$f(t_i)-f(s_i)+\delta(t_i-s_i)>0$ for all these edges. The same
decrease holds everywhere on the edge. The bounded potential
$f(u)+\delta u$ therefore falls by a uniformly positive amount
for large N, using normalized time $u$. This gives a fixed depth
bound even after cutting the intervals.

If $s_i=t_i$, the actual shift is nonzero of magnitude $d=o(N)$.
The destination word has period $d$, because the original two
words agree. For any of its subintervals choose the corresponding
phase of the periodic word and its rational periodic realization $z$.
For one period with affine map $(3^q x+C_0)/2^d$ this is
$z=C_0/(2^d-3^q)$, of bit height $O(d+1)$. It has odd denominator
and the correct parity by the ordinary parity residue calculation,
or by propagating all rotated fixed points, whose denominators are
also odd. For the subinterval $[u,v)$ the increment is therefore
$M_v z'-M_u z$ with both rational endpoints of bit height $o(N)$.
The denominator outside 2 and 3 might be nontrivial. Multiply
**every column and every lift in this finite construction** by a
common positive integer of log $o(N)$ clearing all such factors.
This leaves every local log and linear identity unchanged. The two
terms cost zero. After restoring the preceding translations, their
real logs are negative because the corresponding original endpoints
were in one of the high intervals. Indeed along a chain of copies
$m M_u$ is exactly the multiplier at the original position. This
also explains why taking a periodic rational witness here does not
assert that a positive integer follows it forever.

### Paying only for the uncovered sources

All remaining references are subintervals of the complement of the
actual destination union. Cut that complement at all source endpoints.
The resulting disjoint pieces can be used repeatedly via the ratios.
Sublinear pieces cost zero and may be kept as increments. For each
positive-length piece with limiting endpoints $a,b$, one increment
as input costs at most
$$
          b-a+f(b)-\min_{[a,b]}f\ \le\ b-a+P([a,b]).           \tag{10}
$$
Indeed $\lambda_2(U_v-U_u)\le-a$, $\lambda_3(U_v-U_u)\le b+f(b)$
and the step sum gives real log at most $-\min_{[a,b]} f$.
For any translated occurrence, the step sum on the original high
interval shows the strict real inequality needed above.

We may remove the measure of the zero set from the length charge.
If a piece meets $\{f=0\}$, cut it at its first and last zero.
Between them use $M_v x_v-M_u x_u$ as **two separate inputs**.
Both cost zero since the endpoint states have bit height $o(N)$.
A translated occurrence there must have a strictly positive height
offset, since its original endpoints lie on a closed high interval.
Hence each translated term has strictly negative real log.
Use (10) on the outer portions, whose interiors are positive.
Rounding a new cut can be done inside the parent piece and the
same cut used at all occurrences. This proves (9).

## 4. Charging all the high intervals at once

Divide the multiplicative group generated by the $R_i$ by its
subgroup of eventually constant sequences, after diagonal
stabilization. Use positive representatives from the group.
Two distinct classes give distinct monomials modulo constant ratios.
A fixed nonzero rational combination of distinct representatives
of the same real grade $w$ has real log **exactly** $w$.

For clarity, an exact rational dependence would, after taking a
minimal subrelation, give a nondegenerate S-unit equation. Finiteness
of its projective solutions would give a fixed ratio along a further
subsequence, contrary to stabilization. To exclude an exponential
loss at infinity in a nonzero combination, apply the same Subspace
Theorem as in §2 to these representatives with one coordinate
replaced by the combination at infinity, retaining the coordinates
at 2 and 3. Each original column has cost zero. An exponential loss
is impossible by the just-proved independence. This also proves
the assertion after multiplying the entire combination by one $U_i$,
whose real log is zero.

Let $F_R$ be the image of the integer box $[-R,R]^m$ in the quotient,
where $m$ here is the number of ratios. All products used in §3
have exponents bounded by some fixed $D_0\ge1$. There are arbitrarily
large fixed $R$ with $|F_{R+D_0}|/|F_R|$ arbitrarily close to one,
since otherwise the nondecreasing cardinalities would grow
exponentially along a progression despite $|F_R|\le(2R+1)^m$.

Use one pair of lifts
$$
 L_{j,m}=m U_{A_j},\qquad R_{j,m}=m U_{B_j}
      \qquad (m\in F_R)
$$
per interval and representative, with the common clearing factor of
§3 understood. In (5) use the real grade $w(m)$ and endpoints
$$
         l_{j,m}=\beta(m)+a_j+f(a_j),\qquad
         r_{j,m}=\beta(m)+b_j.                                    \tag{11}
$$
These are valid because the states are integers. Discard pairs with
$r<l$, which can only increase the sum of lengths. The inputs are
all products of the labels in (9) by representatives from $F_{R+D_0}$.
The constant ratios from the quotient give fixed rational coefficients.
All inputs used in a paired difference have strictly smaller real
grade. The cost bound on the right side of (5) is at most
$|F_{R+D_0}|$ times (9).

Suppose at almost every position $u$ the active leading classes
at each grade are independent. Then (5) and (8) give
$$
  |F_R|\,(|O|-2\epsilon)
       \le |F_{R+D_0}|\,(|O\setminus D|+P([0,1]\setminus D)+\epsilon).
$$
Letting the ratio of box sizes tend to one and then the tolerance
to zero gives (7), since $D\subset O$ up to endpoints. The arithmetic
arguments take N to infinity **before** enlarging any fixed box.

## 5. What happens if the bound fails

If (7) fails, fix the tolerance and box with strict slack in the
last inequality in the opposite direction. There must be a grade
$w$, an open interval of positions, and a nontrivial relation between
the leading classes of active pairs there. Thus for fixed rational
coefficients $d_{j,m}$ and a fixed $\eta>0$,
$$
        \left|\sum_{j,m} d_{j,m}\,m U_{A_j}\right|
                   \le 2^{(w-\eta)N}                             \tag{12}
$$
along the extracted subsequence. Each monomial has normalized
real log $w$. Every interval (11) used contains that same open
interval. The relation may be exact. It must use at least two
distinct $j$, by the single-interval independence above. For any two
terms from different components, $m/m'$ has real log zero and its binary shift
$\beta(m)-\beta(m')$ is nonzero because the underlying intervals
lie in distinct components. This gives (2), including the assertion
about overlapping components. One may replace each $A_j$ by any date
of the same closed high interval in (12), decreasing $\eta$ if needed,
since the change in $U$ is exponentially small. The existence of (2)
alone does not imply (12). A second argument in [Cuts](Cuts.md)
forces an exact identity on a common interval of positions.

## 6. From copies to the factor count

Let $A$ be the set of destination times $t$ of pairs in $E$ satisfying
(6). This set is Borel. The three cases are countable unions of compact
conditions after replacing strict inequalities by rational positive
margins. For every compact $K\subseteq[0,1-\rho]\setminus A$,
all words with dates tending to K, in a sufficiently small fixed
neighborhood and for all sufficiently large N, are distinct. Otherwise
a sequence of colliding pairs would have a limit in $K\times K$.
The pair itself or its transpose would put a destination in K, even
for a diagonal limit. Counting grid points in the neighborhood, then
using inner regularity, gives
$$
                  p\ge 1-\rho-|A|.
$$
For $A$ of positive measure the union of $(t,t+\rho)$ over $t\in A$
has length at least $|A|+\rho$. For example the union contains
$A$ up to at most countably many points with an empty left
neighborhood in $A$, and contains $(\sup A,\sup A+\rho)$.
Under (1) we may therefore choose finitely many pairs so that
$|D|>1-1/\gamma$. Remove redundant destination intervals. No
point belongs to three of the remaining equal-length closed intervals
since the middle interval would be covered by the two extremes.
Thus at most $\lceil2/\rho\rceil$ remain. Hausdorff convergence
supplies all the actual integer pairs simultaneously. Their union
converges in length to that of the limiting intervals.

Now $P([0,1]\setminus D)\le c(1-|D|)<|D|$, contradicting (7).
This proves the assertions under (1). More precisely when (12) is
excluded and $p<1-\rho$, the same proof gives
$1-p\le P([0,1])$ as well as $1-p\le c p$. These are asymptotic
statements for fixed positive $\rho$.

## 7. Checks and limitations

* The repeated-block count is measured after deleting one occurrence
  per factor, with orientation chosen in the limiting data. Counting
  every start as a deleted occurrence would be invalid.
* In the rank identity, disjoint intervals can share a leading class
  without a loss. In contrast, two coincident copies of the same
  interval and the same vector have rank one throughout. Dropping
  rank in (5) in that example would double the proposed charge.
* A single orbit with many low returns is allowed to satisfy (12).
  The signs in that relation are unrestricted. Positivity of the
  orbit does not refute a signed linear relation. A proof excluding
  those relations, or a method to charge their common interval by
  additional directions, is missing. Even (3) without exceptions
  would only constrain a counterexample.
* [The replay](check_windows.py) checks finite affine identities,
  overlap accounting and the two independent basis choices in (4).
  It does not test a limiting theorem.

## References

The external arithmetic inputs can be taken in the forms of the
[rational Subspace Theorem, Evertse §9][st] and [Evertse, Schlickewei
and Schmidt, Theorem 1.1][su]. See also the qualitative antecedents
listed in [PR 237, Prior][prior]. No priority claim is intended.

[nov]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/path/NOVELTY.md
[ret]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/escape/RETURNS.md
[greedy]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/escape/GREEDY.md
[prior]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/escape/PRIOR.md
[copy]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/sums/COPY_DIFFERENCES.md
[several]: https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/sums/SEVERAL_PATHS.md
[surg]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/strike/SURGERY.md
[sac]: https://github.com/openai/math/blob/0364b3e06d1c3b91010358658966a9ae79491f15/preprints/Synthetic-arithmetic-cohomology-I-Construction-and-Riemann-Roch-December-25-2026/paper.pdf
[st]: https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf
[su]: https://arxiv.org/abs/math/0409604
