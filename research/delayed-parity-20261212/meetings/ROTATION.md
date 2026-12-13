# A lower bound at every sum and the number of summands

**PROPOSED written sequel to [SUMS](SUMS.md).** The critical
experiment chooses a uniform ordered composition of N into
r positive integers, runs each shortcut path to
$n_N=\lfloor(\log_2 N)/(1-(\log_2 3)/2)\rfloor$, and tests
whether the endpoints agree. As in SUMS, $J_N$ requires each
path to be simple and $J'_N$ requires the common endpoint to
be at least three. Both probabilities are multiplied by
$s_N^{r-1}$ with $s_N$ the clock standard deviation of SUMS.

For every $r\ge4$,
$$
          \boxed{\liminf_{N\to\infty} J_N= I_rD_r^+ .}           \tag{1}
$$
One can exclude any fixed finite list of endpoints.
Hence for $r=4$ already
$$
 \boxed{\text{positive Collatz}\quad\Longleftrightarrow\quad
                         \liminf_{N\to\infty} J'_N=0.}            \tag{2}
$$
In detail, the lower limit for the endpoint-only test is
infinite under any extra cycle, finite positive under escape
alone, and zero under Collatz. This uses the inputs of SUMS,
without its optional exponent improvement. The vanishing in
(2) remains unproved. The lower bound argument does not
suffice at two or three summands.

Here are sufficient conditions to get the full limit
$J_N\to I_rD_r^+$, again allowing a fixed finite exclusion.
Let $\eta$ be the exponent from [POWER §2](POWER.md), with
the corresponding inputs. Let $0\le\kappa\le1$ be such
that on any block of $\lceil s_X\rceil$ consecutive integers
j and any circle interval of length h,
$$
 \#\{j:\{\alpha j\}\text{ in the interval}\}
       \ll s_Xh+s_X^{1-\kappa},\qquad \alpha=\log_3 2.             \tag{3}
$$
Then the limit holds if
$$
                 r\ge4,\qquad
          \eta\big(r+(r-1)\kappa\big)>1 .                         \tag{4}
$$
If (3) holds along a subsequence of X, the convergence is
uniform over $X/2\le N\le X$ along that subsequence.

* With $\kappa=0$, (4) gives all $r\ge20$ using the
  elementary exponent slightly above $0.05$, and all
  $r\ge12$ using $\eta=0.08873$ from [FLOOR §1](../slopes/FLOOR.md)
  with its additional dependencies.
* With the latter exponent and the additional **external**
  input that the irrationality exponent of $\log_2 3$ is at
  most three, as stated by
  [Chudnovsky, Theorem 11.1](https://arxiv.org/html/2610.28079v1#S11)
  and cited in [FREQUENCIES](../cycles/FREQUENCIES.md), one
  may take $\kappa=0.49$, giving all $r\ge8$. We have not
  independently checked that external proof.
* Taking X such that $s_X$ is comparable with a convergent
  denominator of $\alpha$ gives $\kappa=1$ on these blocks
  with no numerical irrationality exponent input. There
  are infinitely many such X. This gives $r\ge11$ with
  the elementary exponent and $r\ge7$ with the FLOOR exponent.

In fact a length q block at a convergent denominator q
has count $O(qh+1)$ by comparison after translation with
the grid of mesh $1/q$. Take enough blocks to cover the
desired interval. Under an irrationality exponent at most
$1+A$, take q maximal with $q\le s_X$. Then $q\gg s_X^\kappa$
for every $0<\kappa<1/A$, by the approximation bound
$|\alpha-p/q|<1/(q q_{\rm next})$. The exponent is
unchanged by reciprocation.

## 1. Bounded scales

Use $L,t_*,s=s_X$ and the histograms $h_X$ of POWER,
at one date n with $(n-t_*)/s\to0$. Denote by $\mu_y$ the
measure giving mass $s/X$ at $x/X$ for each $x\le X$ with
first visit to y at n. Thus
$$
             h_X(N/X)=\frac Xs\sum_y\mu_y^{*r}(\{N/X\}).
$$
Split each arm at the first maximum of
$\beta j-Q_j(x)$, as in POWER §2, denoting the cut
state by z, the duration to it by t, and the grade
there by k. Write
$$
   R=2^t3^{-k},\qquad Z\le z<2Z,\quad U\le X/R<2U,
$$
using dyadic Z and U. Here U denotes a scale only.
By POWER (4), $U\gg Z\ge1$. For fixed $y,z,U$ the first
arrival condition determines $t=n-r_y(z)$ and permits
at most one k. We can majorize by the corresponding
positive measure $\lambda$ on the whole strict cell
$A_z(t,k)\cap[1,X]$ with the same atom weights. For
nonperiodic y the cell decomposition is exact. The
actual first-visit subsets will be used wherever we need
the atom or summed mass of the original measures.

For a fixed large M retain only terms with every $z\le M$.
Periodic y or any fixed finite list now cost $O_M(1/s)$ in
supremum norm. Indeed there are only finitely many periodic
y on the finitely many forward orbits, and each majorant
has bounded Fourier $\ell^r$ norm by [POWER (2)](POWER.md)
and geometric summation in U. Apply Hölder and Fourier
inversion as in POWER §4, now on all r arms.

The nonperiodic part of this truncation gives uniformly
bounded and asymptotically equicontinuous histograms. Here
are the details. For fixed $3<p<r$ and sufficiently small
$\epsilon>0$,
$$
 \|\widehat\lambda\|_p\ll U^{-1+1/p+\epsilon},\qquad
 \|\lambda\|\ll_A U^{-1+\epsilon}
                         (1+|t-t_*|/s)^{-A}.                       \tag{5}
$$
The first estimate is POWER (2), with uniform frequency
tails for bounded U. For the second use
[MOMENTS (4)](../renewal/MOMENTS.md) and
$\gamma(k-t/2)=\mu(t-t_*)+\log_2(X/R)$ as in POWER.
Since $0\le t\le n=O(L)$, replacing $\sqrt{1+t}$ by s
in the decay and recentering costs at most
$O_A((1+|\log U|)^A)$. The ratio $s/\sqrt{1+t}$ is
$O((1+|\log U|)^{1/2})$ by $L\le t+\log_2(2U)$.
The logarithms are absorbed by $U^\epsilon$.

By interpolation with the mass bound on $\ell^\infty$,
summing over U gives a bounded $\ell^r$ norm at each z
and y, with decay $(1+|t-t_*|/s)^{-2}$ and with
uniformly small tails from large U or high frequencies
retaining that decay. For fixed z each t determines y,
so summing the decay over y costs $O(s)$. Thus retain
only bounded U and $|t-t_*|\le Bs$ with B sufficiently
large, at arbitrarily small supremum cost over the
histogram by Hölder on the r arms. On that truncation
apply the same argument on high frequencies in Fourier
inversion. The remaining bounded frequencies vary
uniformly continuously up to mesh rounding. This proves
the claim.

## 2. Homogeneity at bounded cut states

For each M above we show that the limiting density
on $0<b\le1$ of the truncated experiment is a constant
$c_M$ times $b^{r-1}$. Hence its histograms converge
**uniformly** to that function on $[1/2,1]$, by §1.
The constants satisfy
$$
           c_M\longrightarrow I_rD_r^+/(r-1)!                    \tag{6}
$$
since the truncation costs arbitrarily little mass by
POWER §3 and the full weak limit is [SUMS (6)](SUMS.md).
The homogeneity matters here. Without it, small integral
error at the truncation could leave a deficit at a
particular sum N.

Fix an r-tuple of retained z. The only infinite sets of
common y arise on a shared escaping tail $y_j$,
$j\ge0$. Finitely many y can be ignored by §1. Let $e_i$
be the number of steps from $z_i$ to $y_0$. For each i
the required suffix condition
$Q_h(z_i)\ge\beta h$ for $0\le h\le e_i+j$
either holds for every j or eventually fails. Keep only
the first case on every arm. Here
$t_i=n-j-e_i$, and all the strict cells can be used
since $y_j$ is nonperiodic.

Write $D_{t,k;z}$ for the measure giving weight $1/R$
to $a=x/R$ in the strict cell, and $\Lambda'_z$ for
the weak limit of $\sum_k D_{t,k;z}$ as $t\to\infty$.
This is the displacement law of MOMENTS §1 reflected
by $a=z-b$. It has no atoms by MOMENTS (5). At these
escaping z all support is in $[c_* z,z]$, by simplicity.
For bounded U and $|t-t_*|\le Bs$,
$$
        s D_{t,k;z}
          =\frac{\log3}{\nu}\phi((t-t_*)/s)\Lambda'_z+o(1),
             \qquad \nu=\mu\log2 ,                               \tag{7}
$$
uniformly on intervals. To verify the local normalization,
for any interval use [INTERVALS (3)–(4)](../renewal/INTERVALS.md)
to write its row as a binomial recurrence with signed
error of total mass $O_A((1+t)^{-A})$ at each t.
The absolute bound follows as in that proof, since
deleting children for which the full length fails
only involves parent grades at least $\beta t-1$,
covered by the rapid tail in MOMENTS (4). Each fixed
error packet, or the initial row, contributes its full
weight times $(2/\sqrt t)\phi((2k-t)/\sqrt t)+o(1/\sqrt t)$
by the binomial local limit, and the later packets
are negligible by summability and the binomial maximum,
splitting at $t/2$. The total signed weight including
the initial row is $\Lambda'_z$ on this interval by
the summed weak limit. The argument is uniform by
the interval error estimate or by atomlessness and
a fixed partition. Use the grade identity after (5)
and $2s/\sqrt{t_*}=(\log3)/\nu$ to get (7).

On arm i the output position is therefore
$$
 x_i/X=3^{v-k_i}w_i,\qquad
 v=\alpha(n-j)-\log_3 X,\qquad w_i=2^{-e_i}a_i .
$$
After removing $\phi((n-j-t_*)/s)$ the weight on this
arm is asymptotically
$$
                 (\log3)(3^{v-k_i}w_i)\,
                        \frac{d\Lambda'_{z_i}(a_i)}{\nu a_i}
$$
by (7) and $\lambda=(R/X)sD_{t,k;z}$ under the coordinate
change. Use only positions in $(0,1]$. For clarity,
on bounded $|t-t_*|/s$ we can first take $R/X$
above a fixed small cutoff. Then only boundedly many
grades occur per arm. The upper bound $R/X\le1/(c_*z)$
is automatic on the limiting support, and grades
producing these bounded positive scales are admissible
for large X by the grade identity. The summed product
of these laws over grades is periodic in v of period one,
since changing its integer part relabels the grades.
With the cutoff it is Riemann integrable against
continuous tests, by atomlessness and only finitely
many jumps in the cutoff. Removing the small-scale
cutoff costs a geometric tail also on the limiting side.

Averaging j thus gives $I_r$ times the integral over
the v-circle of the product, as in [SUMS §1](SUMS.md).
Indeed the bounded shifts $e_i$ cost $o(1)$ in the
Gaussian argument, one can first use $0\le j\le Bs$,
and the earlier truncation bounds permit $B\to\infty$.
Under addition on $0<b\le1$ this mixture has density
a constant times $b^{r-1}$, by exactly the change of
variables in SUMS §2 with the $w_i$ in place of $v_i$.
This proves the asserted homogeneity, including after
summing the finite list of tuples.

Taking $X=N$ and using positivity and (6) gives the
lower bound for (1). The opposite bound is immediate
from the mean absolute convergence in SUMS (2). The
same proof treats finite exclusions. The endpoint-only
trichotomy follows as in SUMS, since the extra-cycle
divergence there already holds pointwise. This proves
(1)–(2).


## 3. Reducing the upper bound to long suffixes

Now suppose (4) holds. To prove uniform convergence on
$X/2\le N\le X$, it suffices by §§1–2 to make the tails
with some $z>M$ arbitrarily small in supremum norm.
All upper estimates also work if the date differs from
$\lfloor t_*\rfloor$ by any bounded amount, sufficient
as in SUMS §3.

Allow small $\epsilon>0$, to be fixed sufficiently small.
Use $n_0(Z)=\log_2 Z$ in the elementary version or
$170\log_2 Z$ in the FLOOR version. Call a suffix from
$z\in[Z,2Z)$ to y long when $r_y(z)\ge n_0(Z)$, short
otherwise. Choose $\beta<\alpha$ sufficiently close to
$\alpha$ for both conclusions below.

* The number of z per octave admitting **any** long
  suffix is $O(Z^{1-\eta})$, by the binomial tail
  or [FLOOR (3)](../slopes/FLOOR.md), respectively.
* For each fixed y, the number of z in that octave
  with a short suffix is $O_\epsilon(Z^\epsilon)$.
  Indeed at date h and grade q the estimate is
  $0\le 2^h3^{-q}y-z\ll_\beta(2/3^\beta)^h$ by POWER §2.
  Make the right side $O_\epsilon(Z^{\epsilon/2})$
  and sum over $O((1+\log Z)^2)$ pairs. The number
  of possible y with a short suffix from the octave
  is $O_\epsilon(Z^{1+\epsilon})$ since z and h
  determine y.

In particular the positive majorant per y on that octave
has mass $\ll Z^{-a+\epsilon}$ and Fourier $\ell^r$ norm
$\ll Z^{1/r-a+\epsilon}$, with $a=\eta$ for long,
$a=1$ for short. Apply POWER (2) and (5) with sufficiently
smaller losses and sum U geometrically. Also the part
with $U>s^D$, all octaves combined, has mass
$\ll s^{-D(\eta-\epsilon)}$ per y. Here one can sum
$Z\ll U$ first at each U. Discard any such arm for
$D>3/\eta$. In fact at the specified sum we can skip
one other **actual** arm at a cost bounded by the
maximum atom $s/X$, since all other inputs determine
the skipped one. A third actual arm has summed mass
at most s over y. The remaining masses are bounded
per y, giving cost $O(s^{1-D(\eta-\epsilon)})=o(1)$
after histogram normalization.

All terms with a short arm tend uniformly to zero as
well. Fix the tuple of dyadic scales and take the first
arm short at $Z_1=A$. Here are three upper bounds for
this contribution, with a fixed $c=\eta/5$,
$$
 \begin{split}
   & C_\epsilon A^{2\epsilon}\prod_{i=2}^r Z_i^{-c},\\
   & C_\epsilon s A^{-1+\epsilon}\prod_{i=2}^r Z_i^{-c},\\
   & C_\epsilon s^{-1}A^{1/r+2\epsilon}
                           \prod_{i=2}^r Z_i^{1/r-\eta+\epsilon}.
 \end{split}                                                       \tag{8}
$$
For the first skip the arm of smallest $Z_i$ among
$i\ge2$, use the y count and the other mass bounds.
For the second use that same skip and reserve the
second smallest scale among $i\ge2$ for the summed
mass bound s. The geometric mean of the remaining
scales among $i\ge2$ is at least that of the original
$r-1$, and $r\ge4$, sufficient for the savings c.
For the third take positive majorants on all arms
and use Fourier inversion with Hölder, then the y count.
Interpolate these bounds geometrically with respective
weights $1-3\theta/2,\theta/2,\theta$, where $\theta>0$
is sufficiently small and $\epsilon$ sufficiently
small after $\theta$. All scales now have strictly
negative exponents, with $s^{-\theta/2}$ left over.
Dyadic summation proves the claim.

## 4. A common rotation on every long tuple

Each remaining strict cell has $U\le s^D$, hence
$\log R\asymp L$, $t\asymp L$ on nonempty cells.
Order the arms temporarily by $U_1\le\cdots\le U_r$.
The following estimate keeps the width of the broadest
cell. For $b=N/X$,
$$
 X(\lambda_1*\cdots*\lambda_r)(\{b\})
   \ll_\epsilon U_r^\epsilon U_1
       \left(\prod_{i=1}^r U_i^{-1}\right)
                         (1+|t_3-t_*|/s)^{-2}.                   \tag{9}
$$
To prove it use the support intervals
$[z_iR_i/X-C_\beta/U_i,z_iR_i/X]$. The other arms
force the first position to lie in an interval of
length $O(1/U_2)$. Restrict $\lambda_1$ accordingly.
By [MOMENTS (5)](../renewal/MOMENTS.md) at infinity
norm its mass is $\ll\log(2+U_r)/U_2$ since this
length corresponds to displacement width $O(U_1/U_2)$.
One may enlarge to a constant multiple of that width
to use the admissible range down to $e^{-c_1 t_1}$.
For width at least a constant the ordinary mass bound
suffices.

Use the frequency grid of POWER §1. For every $K\ge1$
the restricted measure satisfies
$$
     \sum_{|j|\le K}|\widehat\lambda_1(j)|^2
        \ll\frac{\log(2+U_r)\log(2+K)}{U_2} .                     \tag{10}
$$
The sum is over the chosen representatives. Below $U_1$
use the mass bound twice, once with the original
$O(1/U_1)$. For $U_1\le K\le U_1e^{c_1 t_1}$ every
interval of length $1/K$ has mass $O(\log(2+K)/K)$
by the same infinity norm estimate. Apply the Fejér
kernel argument of POWER §1 with this maximum times
the total for the sum of squared masses. Beyond this
range discrete Parseval gives $O(s\|\lambda_1\|)$,
sufficient. On the second arm use POWER (3) rescaled,
giving squared sum $\ll\sqrt{\log(2+K)}/U_2$.

For the other arms take [ROW_FOURIER (1)](ROW_FOURIER.md),
so that
$$
            |\widehat\lambda_i(j)|
              \ll U_i^{-1}(\log(2+|j|/U_i))^{-1/2}.
$$
On arm three interpolate with weight $1/4$ on the
mass estimate in (5) with $A=8$ to get the time decay,
losing at most an arbitrarily small power of $U_r$.
In Fourier inversion below $(2+U_r)^2$, use Cauchy
on the first two arms with the energy estimates and
the supremum bounds on the rest. This gives (9) after
absorbing logarithms. Above that cutoff group by
$2^l\le\log(2+|j|)<2^{l+1}$. The extra factor is at most
a constant times
$2^{l(3/4-(r-2-1/4)/2)}$ by (10), the second-arm
energy and decay of the others. This is summable
for $r\ge4$, proving (9).

Fix the tuple of z and the tuple of U. The common
targets y reached by all those z can be enumerated
on $O_r(1)$ arcs with $t_i=b_i-j$ for constants $b_i$ and
one increasing integer j. Indeed a nonperiodic shared
tail is traversed with a fixed date offset on each
arm. On a common cycle, cut the circle at every arm's
first entrance. On each resulting arc all first-visit
dates advance by one. Missing targets or extra tests can
then be imposed by restriction. There is at most one
choice of grades per j by the dyadic definition of U.

A necessary condition for any contribution to (9) is
$$
       b\le\sum_i z_i R_i/X\le b+C/U_1,\qquad b\ge1/2 .
$$
For each i the integer $k_i-k_1$ has boundedly many
possibilities by $R_i/R_1=2^{b_i-b_1}3^{k_1-k_i}$
and the prescribed scales. With these differences
fixed the sum above is a fixed positive number times
$2^{-j}3^{-k_1}$. Taking base-three logs shows that
$\{\alpha j\}$ must be in a bounded number of intervals
of length $O(1/U_1)$ on the circle. Apply (3) per block
of length $\lceil s\rceil$, and sum the time decay in
(9) over those blocks. After dividing by s this costs
$O(1/U_1+s^{-\kappa})$. Thus the contribution for
these fixed z and U tuples is
$$
      \ll_\epsilon U_r^\epsilon
              (1+U_1s^{-\kappa})\prod_i U_i^{-1}.                 \tag{11}
$$


## 5. Summing the long scales

Restore the original ordering, fix the dyadic Z tuple,
and put $A=\min_i Z_i$, choosing the index so that
$Z_1=A$ for this section. Summing (11) over $U_i\gg Z_i$
and over all eligible z gives
$$
         \ll_\epsilon(1+As^{-\kappa})
                  \prod_i Z_i^{-\eta+\epsilon}.                  \tag{12}
$$
Use the global long count in §3. To justify geometric
summation even in the second term use
$\min_i U_i\le U_1^{1-\epsilon/2}U_2^{\epsilon/2}$
and first choose the loss in (11) below $\epsilon/4$.

An independent estimate for the same histogram contribution
is
$$
                    \ll_\epsilon s
                       \prod_{i=2}^r Z_i^{-\eta+\epsilon}.         \tag{13}
$$
Skip the first actual arm at atom cost $s/X$. For
the second actual arm the mass summed over y is
$O(s Z_2^{-\eta})$. Indeed every such x passes through
a strict cell of some eligible z in this octave, and
the endpoint y is determined by x. For each z
there is summed mass $O(s/z)$ directly from (5).
In the retained range $U\le s^D$ the second bound
there holds without the $U^\epsilon$ loss since
$t\asymp L$ and $\log U=O_D(\log s)$. Sum over t
and dyadic $U\gg z$, with one grade at most for
each such pair. Use the global count in §3 again. For the others use the usual mass bound per y.

Write $a=\eta-\epsilon$, $W=\prod_{i=2}^r Z_i$, so
$A\le W^{1/(r-1)}$. The first term of (12) is summable.
For the other term and (13) we can take the smaller of
$$
                    s^{-\kappa} W^{(1-ra)/(r-1)},\qquad s W^{-a}.
$$
At $\kappa=0$ we have $ra>1$ for sufficiently small
$\epsilon$. Otherwise take the geometric mean with
weight $\kappa/(1+\kappa)$ on the latter bound.
Either way one obtains a strictly negative power of W
by (4). This sums dyadically also, since A has only
$O(1+\log W)$ choices. In particular all the upper
tails needed in §3 tend to zero, completing the proof.

The use of a single rotation in §4 relies on the full
first-arrival structure along the common orbit. The
remaining upper-bound loss is largest at a narrow
range of cut-state scales where a single rotation
interval may contain many more than its expected
number of visits. We have no proof of (4)'s conclusion
for all $r\ge4$, nor of (1) for the pair $x,N-x$.
