# A varying power in the critical record criterion

**Proposed conditional strengthening.** Assume the rational
[EffectiveSubspace input ES](../words/SIMPLEX.md#1-the-arithmetic-input)
and the other inputs of [Crossings](../sieve/CROSSINGS.md).
Use its notation and binary logs. For all sufficiently large x put
$$
             f(x)=(\log\log\log x)^{-1/30}.
$$
In the hypothesis of Crossings (1) it suffices that
$$
             \boxed{\quad \Lambda(x)\ll x^{1-f(x)} .\quad}        \tag{1}
$$
This gives bounded record mass with the consequences there.
The hypothesis remains open. In particular, this argument does
not treat a log mass as large as $x/\log x$.

We extend [Islands](../sieve/ISLANDS.md) with quantitative control
of the number of simultaneous linear forms. This is where ES
enters. Constants implicit below may depend on the fixed clock
model and on fixed positive multipliers of f. The clock model
has $0<d=\mathbb E_\pi\log Q_t<b=\log M$.

## 1. A bound for growing lists of strips

At physical length L put $\rho=c f(L)$ for any fixed $c>0$.
In Islands §§2–4 use the same argument at parent lengths
$l\ge L^{\rho/8}$, with $\sigma=\rho/16$. We justify the
arithmetic step allowing
$$
   q\le 2^{O(\rho^{-9})},\qquad \delta\gg\rho^2
$$
in the notation of Islands §2. In particular
$q=(\log\log L)^{o(1)}$. More generally, in the disagreement
argument take the end at distance n from the disagreement and
a list of at most q supplied disjoint strips $[s_i,t_i)$,
with offsets measured from the disagreement. Suppose
$$
 \begin{gathered}
  \delta l\le n\le l,\quad t_1\ge l/q,\quad
    b\sum_i(t_i-s_i)-d n\gg \delta l,\\
 \left|\log Q_{[0,j)}-dj\right|\le l^{1-\sigma}
                   \quad(0\le j\le n)
 \end{gathered}                                                    \tag{2}
$$
on both paths, and the additive increments between paths
cancel on the strips. The same proof works down to
$l\ge L^{\rho/20}$. The claim is that such a disagreement is
impossible, for all sufficiently large L.

Use exactly the integers $Y_i$ in Islands §2. Each is nonzero
with three-order at most b. Initially the real and trit errors
in Islands (3) are $O(1+l^{1-\sigma})$, and its two-order
bound is exact. In a merge as there the errors grow by at most
$$
                    E=C_b q^4 4^q
$$
if the integer relation has log coefficient bound
$2\cdot4^q(q+1)^2$. Indeed a coordinate expressed in terms
of later ones has real size at most q times the largest
coefficient times their largest size. For differences use
the ultrametric inequality and the same coefficient bound
for the denominator after division. The affine character of
the combination is verified below. Thus throughout, each
error is at most $O(1+l^{1-\sigma})+qE$, and even the sum
of the errors is $o(\delta l)$, uniformly at the stated
scales.

For r remaining coordinates, use the coordinate frames
at infinity and two, the successive differences and final
coordinate at three. Their product has log at most
$-c_1\delta l$ by (2) and Islands (3), for fixed $c_1>0$.
At one coordinate this contradicts the product formula.
If two coordinates agree use that relation. Otherwise the
projective log height h satisfies
$$
                     c_2 l/q\le h\le C_b l .
$$
Indeed the first two coordinates agree to trit precision
at least $dt_1-o(l/q)$ bits. Primitive scaling can lose
at most $b\log 3$ bits there. Their nonzero difference after
that scaling gives the lower bound. For the upper bound use
the real size estimates. Apply ES with at most $2r$ distinct
forms of height zero and $u=\lceil C_b' /\delta\rceil$ large
enough for the product bound. The height requirement holds since
$$
  \log B(r,2r,u)
         \le 2^{O((q+1)\log(q+2)+\log(2u))}
         =2^{o(\log\log L)}=o(\log l).
$$
ES supplies a relation with the stated coefficient bound.
Its coefficient sum is zero, since the coordinates agree to
at least $dt_1-o(l/q)$ bits of trit precision, their
three-orders are bounded and the log size of that sum,
if nonzero, would be at most $E=o(l/q)$. Merge as in
Islands, keeping the first participating coordinate i and
deleting coordinate $i+1$, extending the first one's
interval to $t_{i+1}$. The real and trit estimates for the
extension follow from the affine combination, with the
error allowance above, and the first end can only increase.
Iteration reaches one coordinate, proving the claim.

## 2. Prediction with a varying exponent

We claim Islands §1 still holds with $\rho=c f(L)$ on each
piece, with side cost
$$
  \epsilon\left(D+H(Z)+\mathbb E\sum_P C(P)\right)
                    +O_{\epsilon,c}\left(\mathbb E\sum_P
                                        \log(2+L)\right) .    \tag{3}
$$
Use minimum length sufficiently large depending on
$\epsilon,c$. We spell out the uniformities in the proof
there. At each length use
$$
 \tau=\rho^2,\qquad
 \delta=1/\lceil\rho^{-2}\rceil,\qquad
 \zeta=\rho^3,\qquad R=\lceil\rho^{-6}\rceil ,
$$
and choose K a multiple of $1/\delta$ with
$\log K\asymp \rho^{-2}$. Then $q=K^R\le 2^{O(\rho^{-8})}$.
Take $\kappa=(b-d)\delta/(4b)$ in Islands (2).
The bound $R K^{-\rho/8}<\kappa$ holds for large L.
In Islands §3 the available level count differs from the
full count by the two margins there and $O(R+1)$ levels.
In particular $K^{R+O(1)}=L^{o(\rho)}$ and
$R=o(\rho\log_K L)$. The initial and terminal density
inequalities, and the heavy-step lower bound
$(\rho/5)\log_K L$, follow unchanged. The shift error
in Islands (6) from rounding the number of batches is
$O(1/(\rho\zeta\log_K L))=o(1)$, and the other terms of
(6) also tend to zero. The enlarged lower factor needed
to fit the final neighboring strip in the terminal part
can be taken to be one additional K.

For selected parents in Islands §4, the supplied children
give (2) because the discrepancy is outside them and the
total omitted length is at most $\kappa l$. Use §1 to
predict. Take the jump threshold $T=q^2$ in Islands
§§4–5. The overhead for specifying children and the
initial grade and offset for each supplied child's list
is $O_b(q\log L)$ per parent. Thus its coefficient on C
is $O_b(q/(\tau T))=o(1)$, and the charge for their
low mass is $O_b(\zeta/\tau)=o(1)$. The same levelwise
moment argument applies to failed regularity. Indeed
$\log L$ factors from Hölder and coding are absorbed
since $l\ge L^{\rho/8}$ and
$l L^{-\rho/3}\log^2 L=o(l^{1-2\sigma})$ uniformly.

Here is the small-block prediction in Islands §5 with the
now growing T. Use the same fine grid length r and a strip
of $R_0r$ following dates, with $R_0\ge1$ fixed. On a
light block the two paths in a putative disagreement have
together at most $2T\log L$ jumps there and in the block.
Require the regularity test of [Shadow §3](../sieve/SHADOW.md)
on the combined interval. In offsets from the disagreement
choose disjoint annuli $[A^j,A^{j+1})$ inside
$[\sqrt r,r]$, with A a fixed integer satisfying
$b(1-1/A)>d$. There are $\gg\log r\gg \rho\log L$ such
annuli. One has at most $O_b(T/\rho)$ jumps. Use
$l=n=A^{j+1}$ and take all the common zero strips in the
annulus. Their count is at most $O_b(1+T/\rho)$,
which fits the bound on q of §1 after increasing q for
this use only. The first strip ends no earlier than $l/A$,
and their total length is at least $(1-1/A)l-O_b(T/\rho)$.
The prefix regularity in (2) follows since a prefix shorter
than $r^{1/4}$ has error $O_b(r^{1/4})$, and a longer
prefix has error at most $O_b(l r^{-1/20})$. Also
$l\ge\sqrt r\ge L^{\rho/20}$. Thus §1 rules out the
disagreement. The light-block regularity failure has the
same reference probability as in Shadow §3. Its direct
code of $O_b((1+T)\log^2 L)$ bits is still $o(r^{1/8})$,
so the bounded-overlap moment argument is unchanged.

All other charges in Islands §5 are the exceptional mass
from (6) there, $O_b(C/T)$ and the shift and count codes.
Only a bounded number of counts and shifts are needed per
piece, with $O_b(\log(2+L))$ sufficient.
Condition on Z and shifts for the failure tests as there,
using any fixed large exponential parameter. This proves
(3), with omission of at most the last
$\lceil L^{1-\rho/16}\rceil$ dates as in Islands.

## 3. Record costs

We record some elementary scale estimates. For fixed $a>0$
write
$$
                p_a(x)=x^{1-a f(x)}
$$
at large x, extending as a positive bounded function on
smaller positive arguments. It is eventually increasing,
with $p_a(x)/x$ eventually decreasing. Its ratio on doubling
tends to two. These follow by differentiating
$v f(2^v)$, whose derivative is $(1+o(1)) f(2^v)$.
Consequently the sum of its values on dyadic scales up to x
is $O_a(p_a(x))$. We also have, for $0<a'<a$,
$$
       \sum_{2^j\ge x} p_a(2^j)/2^j
                           \ll_{a,a'} p_{a'}(x)/x .              \tag{4}
$$
Indeed take out the eventual decreasing factor
$p_{a'}(2^j)/2^j$ and sum $2^{-(a-a')j f(2^j)}$,
a convergent series. Fixed rescalings of x cost a bounded
factor. Subadditivity up to a fixed factor holds for
arbitrary finite sums, by the decreasing ratio property
after a harmless adjustment at small arguments.

Assume (1). In [Flood §4](../sieve/FLOOD.md) the two
partition and kernel estimates (12)–(13) hold with every
positive power cost there replaced by $p_{1/2}$ at the
same argument. In the partition bound use (1) and the
equivalence with the max norm growth in Flood §1, absorbing
logarithms into the larger cost. In the kernel bound the
record and log side costs use $O(p_1)$ before the Fisher
summation. In the proof of Flood (14) use weights
$p_1(k)$ at dyadic k in [Fisher §5](../inverse/FISHER.md).
The initially excluded gaps are still paid at their
total length. For the others, the sum below a generator's
log length h is $O(p_1(h))$, and that above h is
$O(p_{1/2}(h))$ by (4) after multiplication by h. The
inverse k errors remain summable. This proves the claimed
substitution, including the last-segment term.

## 4. Crossing and the physical tests

Suppose Flood (3) fails to be excluded. In its all-prefix
law let B be the expected total jump count. Then
$$
                       B\ge p_{1/16}(n)
$$
for all sufficiently large n on this sequence. Otherwise
apply Crossings §1 on the offending subsequence with
$\rho=f(s)/32$ in (3) above on the prefix of length
$n/3\le s\le2n/3$. In the conditioned law $2B$ bounds
the realized counts and is less than $p_{1/32}(s)$
for large n. The omission argument there works with
$l=\lceil p_{1/512}(n)\rceil$, since $n/l$ dominates
every fixed power of $\log n$. The additive cost in (3) in this single-piece
application is $O_b(\log(n+2))$. Indeed there is just
one shift, counts of selected parents, exceptional
fine blocks and failures, and a possible boundary
block location. The per-parent $q\log L$ and per-block
location costs have already been charged to mass or
failure tests. Thus the asserted cost is negligible by
Flood (10). The contradiction uses
Raw (16) exactly as in Crossings §1.

Use the first crossing in Crossings §2 with $p_{1/4}(L)$
replacing $L^\theta$. Monotonicity gives (4) there with
the same replacement. On halving, the ratio of costs is
at most $3/4$ for large lengths, so the geometric sum
in Crossings (5) gives
$$
           \mathbb E\sum_i p_{1/4}(L_i)\ll B+p_{1/4}(n)\ll B .
$$
Hence the costs summed with $p_{1/2}$ are $o_H(B)$ and
the piece count is $O(B/p_{1/4}(H))$. This also absorbs
all fixed powers of log lengths. Predict marked labels
on the two interval lists in Crossings §3 using (3),
with $\rho=f(r)/8$ at each interval length r. Its jump
count bound holds since
$1+p_{1/4}(s_j)\le p_{1/8}(r)$ for $r\asymp s_j$
large. The omitted fraction still tends to zero. The
sum of logarithmic costs on these lists is bounded by
a constant times the sum of squares of log piece
lengths, hence is negligible. All position and data
costs are therefore as in Crossings. The extra intervals
in Flood §6 at fixed H cost $o(B)$ since
$p_{1/2}(x)=o(x)$ and their lengths are bounded by a
fixed multiple of the auxiliary block size. The full
suffix charge $p_{1/2}(m)$ is $o(B)$ as $m\asymp n$.
This gives Flood (19).

Finally in Crossings §4 choose
$k=\lceil H^{4/f(H)}\rceil$. Then
$f((H+1)k)/f(H)\to1$, so
$$
                 p_{1/2}((H+1)k)/k=H^{-1+o(1)} .
$$
The partition estimate (7) there with $p_{1/2}$ in
place of the powers follows by the same splitting, using
the decreasing ratio property in §3. Its expectation
divided by B tends to zero. At fixed H the new k is
fixed in the inner limit. The diagonal argument of
Crossings §4 and Flood §§7–8 now gives the contradiction
without any other changes. This proves the criterion.
