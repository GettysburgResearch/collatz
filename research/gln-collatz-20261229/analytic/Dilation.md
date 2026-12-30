# The two spectral measures have Hölder densities equal to one half at zero

**Explore · PROPOSED · source-qualified.** We continue
[Spectrum](Spectrum.md) and [Nominal](Nominal.md). For a
stronger conclusion we use the block estimate of
[PR 230, Pairs §2 (4)][pairs] with its cited inputs,
including the stopped bracket and martingale estimates,
and the rotation discrepancy bound of
[PR 230, Angles §1][angles] including its linear-forms
input. The proof uses the local records and the real
averaging argument of those papers. Our order of limits
and tests differ. In particular the physical octave tends
to infinity first at **fixed** rotation shift. The survival
bound must retain the full square root of that octave even
on discarded paths. We give the details for both the
step residual and the stationary interpolation.

## 1. Result

In (S1) and (N1) the universal measures $\mathcal B,\mathcal D$
have densities $b_*(s),d_*(s)$ with respect to unit circle
Lebesgue measure. Both have Hölder regularity of a fixed
positive order and
$$
                \boxed{ b_*(0)=d_*(0)=1/2. }                     \tag{D6}
$$
In particular for every sufficiently small fixed arc J
containing zero and every nonconstant invariant Boolean
mark, both residual powers on $n\gamma\in J$ have order
$\sqrt M$ through $1\le|n|<2^M$, with the limiting constants
given by integration over J. Nonzero variance here uses
[PR 237, TAO (2)][tao] as in Spectrum. This is consistent
with [PR 239, Wider (1)][wider] and [Twist (2)][twist]
on moving narrow arcs. Weak convergence on fixed arcs does
not itself give their limits for moving arcs.

Use the notation of Spectrum §§2–5 and write b for either
array $-LH$ or $-LH'$ from Nominal §4. We prove that for
some $\eta>0$,
$$
           \sum_{K\le k<2K}\sum_{h\in\mathbb Z}|b(h,k)|
                         \ll K^{-\eta}.                           \tag{D7}
$$
Here and below K is a **dyadic range parameter**. Denote
the constant in (S2) by $K_{\rm loc}=2\sqrt{\lambda/\pi}$
to avoid conflict. By (S8) both sums in (D7) can be
restricted to $|h+\lfloor\gamma k\rfloor|\le K^\delta$
at cost $O_A(K^{-A})$ for every A, where $\delta>0$
is a small fixed number chosen below.

To see why this suffices, use the symmetry in (S8) and
the absolute convergence in (D7). The coefficients
$\sum_h b(h,k)$ have finite absolute sum even with weight
$(1+|k|)^{\eta/2}$. Fourier inversion gives the stated
regularity, decreasing $\eta$ below one if necessary.
The value at zero is $\sum_{k,h}b(h,k)$. Test with
$f_N$ of Spectrum §5, using there a separate width
parameter $\delta_0>0$. By dominated convergence the
result tends to this sum. The computation in (S13)
gives $1/2+O(\delta_0)$ for that limit, just as in the
positivity proof, with no use of (S11). Send $\delta_0$
to zero to obtain (D6).

## 2. Local functions and smoothing on the physical line

Use $F(x)={\bf1}_{x\to5}$, so $V>0$ and the covariance
limits for **both** arrays hold by (S7) and Nominal §4.
Set
$$
       r(x)=R(1+\log_2 x)\quad\text{or}\quad R'(1+\log_2 x)
$$
respectively. At large x, $m=\lfloor x\rfloor$, each has
an expression
$$
    r(x)=\sum_{a=0}^1\sum_{c\ge-1}\omega_{a,c}(x)
                     [F(3^a m+c)-F(m)],\qquad
      |\omega_{a,c}|\ll(1+|c|)^{-2}.                             \tag{D8}
$$
Coefficients depend only on x modulo two. Indeed the
three arguments of the step functions have physical
coordinates $2x,x,3x$. Rewrite the sites at $2x$ with
one T step, giving slope one or three on m. In (N4)
use the same step for every offset at $2x$, and the
even predecessor representation of the half argument
at each coordinate. At $2x$ this last predecessor is
$2m$, giving $F(m)$. At $x,3x$ the predecessor only
subtracts zero or one from the integer part. The
inverse-square bound survives each reindexing, since
on fixed parity classes the offset changes by an
affine map with slope bounded above and away from zero.
All coefficients of the original residual together sum
to zero, giving (D8).

Write $A_u r(x)=u^{-1}\int_0^u r(x+t)\,dt$.
For
$$
      B=\lceil10 K^\delta\rceil,\quad S=2^B,\quad
      L_0=2^{\lfloor B/4\rfloor},
      \qquad P=A_{1/S}-A_{L_0}
$$
let $\tilde r$ be (D8) restricted to $c\le S$. For every A,
with the normalized $L^2$ norm on any octave $[X,2X)$,
$$
   \limsup_{X\to\infty}(\log X)^{1/4}\|r-P\tilde r\|_2
                   \ll_A B^{-A},\qquad
    \limsup_{X\to\infty}(\log X)^{1/4}\|r\|_2\ll1.                \tag{D9}
$$
Here K is fixed before taking the limsup. For truncation
use Pair (P) at each offset as in (N5), now also with
initial grade one for $a=1$. This gives an error rapidly
decreasing in B even after the displayed scaling. Averages
on either length preserve that bound by a fixed enlargement
of the octave. The second bound and the estimate for
$r-A_{1/S}r$ follow from the physical translation estimates
in Window §2 and Nominal §3. Specifically a positive shift
of at most $2^{-B}$ costs $O(2^{-B}/\sqrt{\log X})$ in
squared norm on the crossing parts of the step functions,
and the integrated Dini estimates in (N4) cost
$O_A(B^{-A}/\sqrt{\log X})$ within cells. These estimates
apply to constant physical shifts by the same suprema.

For $A_{L_0}r$, partition the physical line into origin-aligned
blocks of size $D=2^{\lfloor B/8\rfloor}$. The function
of ordinary block means has norm
$O_A(B^{-A}(\log X)^{-1/4})$ on any enlarged octave for
large X. Use (W4) with block length $2D$ in the raw
argument $2x$. The corrections from (N4) use lengths
$2D,D,3D$ split into whole D blocks, exactly as in
Nominal §3. Subtract the block means. The sliding integral
of length $L_0$ then has only the two end pieces left.
After division by $L_0$ these cost
$O(D/L_0)$ times the original normalized norm by averaging
absolute values over D-neighborhoods of the ends.
This proves (D9).

## 3. The records and a uniform conditional estimate

Fix $K\le k<2K$, set $j=\lfloor\gamma k\rfloor$,
$p=h+j$, $|p|\le K^\delta$, and $\lambda_k=3^k2^{-j}\in[1,2)$.
In a block with coordinate $x=S(v+t)$ for integer v and
$0\le t<1$, the other argument is
$$
   y=2^h3^k x=S'(w+\theta+\lambda_k t),\qquad
   S'=2^{B+p},\quad w=\lfloor\lambda_k v\rfloor,\quad
   \theta=\{\lambda_k v\}.
$$
For $X=2^{m-1}$ and $m\to\infty$ the correlation in (S7)
can therefore be evaluated using the mean on each such
block with the log weights. The error of replacing the
Jacobian on each block by its left value, and dropping
partial end blocks, is $O(S/X)$. After (D9) and
Cauchy–Schwarz the scaled error of replacing both signals
by $P\tilde r$ is $O_A(B^{-A})$ in limsup. Here the
second signal is sampled on an octave at a fixed ratio to
the first one. Its log normalization therefore has the
same limiting factor, with the constants uniform in that
fixed ratio.

Form the two local families of labels in (D8) required
at block coordinates in $[-10,10]$. For the first family
all starts have form $2^B3^a v+i$ with $a=0,1$ and
$|i|\ll S$. For the second use $B+p,w$ in place of $B,v$
and $|i|\ll S+S'$. After the respective first B and $B+p$
steps these give charts $3^g v+c$ and $3^g w+c$, with
$g=O(B), |c|\le\exp(O(B))$ in both families. Take
$H=\lceil C_0 B\rceil$ with a sufficiently large absolute
constant. Record
$$
         v\bmod 2^H,\qquad w\bmod 2^H,\qquad
                   \lfloor 2^{5B}\theta\rfloor .                 \tag{D10}
$$
In the uniform binary experiment with fresh low bits of v
these three records are independent uniforms. The last
two together are the digits in positions $j-5B$ through
$j+H-1$ of $3^k v$, and the first record can even be
extended through $\lfloor j/3\rfloor$ bits by odd
invertibility. After H steps on the charts keep one
representative per distinct pair of grade and intercept.
Each list and its partition of the initial arms are
determined by its own H-bit record. The expected list
sizes are $O(B)$ separately. Indeed the initial total
residual weight $\sum(1+\sqrt{|c|})$ is at most
$\exp(O(B))$, and the grade ranges are $O(B)$. The
packing argument in Pairs §1 with a common real center
within each family contracts the weight in expectation
by a fixed factor up to an additive $O(B+H)$ per date.
This proves the claim on taking $C_0$ large.

Here and below a join requires equal grades and equal
states **within** one family. Given (D10), select any
pair of representatives in each family. For the event J
of neither pair joining by $\lfloor m/3\rfloor$ dates
after its initial B or $B+p$ steps we claim
$$
    \limsup_{m\to\infty}\sqrt m\,
       \Pr(J\mid\text{records})\ll_\epsilon B^2 K^{-1+\epsilon}
                      \qquad(\epsilon>0).                        \tag{D11}
$$
Constants are uniform over the records and selections, for
fixed sufficiently small $\delta>0$. This is an extension of
Pairs (3) to an arbitrarily late final deadline. We give
the argument because an error $O(K^{-10})$ **added** to
the probability would not suffice here.

For the next calculation count dates after the initial
B or $B+p$ steps. As in Pairs §§1,3, after date H the
grade gaps are $O(B)$, with residuals relative to separate
centers within $\exp(O(B))$. For the first family require
survival to $\lfloor j/3\rfloor$, costing $O(B/\sqrt j)$
conditionally by Pairs (2) and the independence just noted.
At dates $j+H,H$ respectively align the charts on the
same fresh high part of v as in Pairs §3, adding k to
both second-family grades. This uses the exact shift of
w by $3^k2^H z$ on adding $2^{j+H}z$ to v. The second
family's real center can be changed to keep its residuals
unchanged. Given the full aligned prefix require survival
of the second pair for j more dates, costing
$O(B/\sqrt j)$ by Pairs (2). These two costs multiply.

For clarity we specify the discarded paths. Use the
parameter $m_0=K^2$ in Pairs §2, independent of the
final m, and $d=\lfloor K^2/(\log(2m_0))^4\rfloor$.
Except on conditional probability $O(K^{-20})$ we have
all the following estimates.

* At alignment first-family grades differ from $j/2$ by
  $O(\sqrt j\log K)$. Their residuals are bounded by
  $\exp(CB)$ for a fixed large C. Indeed after the first
  record the bits through position $j-5B-1$ retain their
  ordinary marginal law, conditional on (D10). Use the
  binomial tail and the square-root contraction of Pairs
  §1 there, then the deterministic $O(B)$ remaining bits.
  The second-family grades and residuals at alignment are
  $k+O(B)$ and at most $\exp(CB)$ in magnitude respectively.
* During the next $j+d$ dates each arm has fresh fair
  marginal increments. At each date u from alignment its
  count increase differs from $u/2$ by
  $O(\sqrt{j+u}\log K)$, by the binomial tail. From date
  j to $j+d$ its residual is bounded by a fixed power
  of K by the same contraction, Markov and a union bound.
  All estimates are calculated before restricting to
  survival. In particular the cross grade separations
  stay at least a fixed multiple of K, since
  $k-j/2=(1-\gamma/2)k+O(1)$.

Use Pairs (4) at scales $u=j,Lj,L^2j,\ldots,u_*$ with
$u_*$ the largest such scale at most d. Thus $u_*>d/L$.
Scale u means the date u after alignment. The block
multiplier L can be fixed large for any small $\xi>0$
in that estimate. Indeed the grades are $O(m_0)$,
$u\gg m_0^{1/8}$ and the separation and polynomial
residual hypotheses hold. Use at each start only the
restrictions already decided by that prefix. With
$D_i(u)=1+(\text{gap in pair i})/\sqrt u$, the initial
product at j is $O(\log^2 K)$ on the retained paths.
Hence the expectation of $D_1(u_*)D_2(u_*)$ restricted
to joint survival and all the good prefixes through this
scale is at most
$$
          C (B^2/j)(\log K)^2(j/u_*)^{1-\xi}.
$$
For m large there are at least $m/6$ dates left. Require
just the first pair to survive that long, with conditional
cost $O(D_1(u_*)\sqrt{u_*/m})$ by Pairs (2). Since
$D_2(u_*)\ge1$, these paths fit (D11) on taking
$\xi<\epsilon/2$ and absorbing logarithms.

Finally for **any** discarded path through $u_*$, grade
gaps are deterministically $O(K^2)$ and the log of
two plus the residual magnitudes is $O(K^2)$, by the
affine recurrences. Even here the conditional continuation
for the first pair costs $O(K^2/\sqrt m)$. Multiplying
by the discarded prefix probability $O(K^{-20})$ proves
(D11). All these costs apply to the binary experiment.
For the block averages on the actual octave the surviving
indicators and lists use at most $j+\lfloor m/3\rfloor+O(B)$
low bits of v. Counting periods with the log weight has
error exponentially small in m at fixed K. The actual
lifts stay above the fixed cutoff to these deadlines,
so a join gives equal F-values. No probability law of
the surviving labels is needed.

## 4. Averaging the dilation

Each block function $\tilde r(S(v+t))$ for $|t|\le10$
is a sum of class functions $A_C(t)$ times the common
values $F_C$ in those classes. The functions have absolute
value $O(1)$ by (D8) and are determined by the first
record alone. In fact the coefficients in (D8) are
unchanged by the even translation $Sv$. The labels at
all positions of this block are in the first list of
families, and the class partition uses the recorded
prefix only. The functions sum to zero pointwise, again
by (D8). Extend them by zero outside the block-coordinate
range. The same holds for $B_D(t)$ of the second family,
with $S'$ fixed once K and p are fixed.

Use the operators
$$
          P_1=A_{1/S^2}-A_{L_0/S},\qquad
          P_2=A_{1/(SS')}-A_{L_0/S'}
$$
on these class functions. These are P in the respective
block coordinates. On the support needed in the integral
all the averages are internal to $[-10,10]$. Subtract
the value of one fixed representative in each family,
choosing it from its own record. After taking the block
integral we may bound its absolute value by
$$
    \sum_{C,D}{\bf1}_{J(C,D)}
       \left|\int_0^1 P_1 A_C(t)\,
                      P_2 B_D(\theta+\lambda_k t)\,dt\right|,     \tag{D12}
$$
where J requires C and its reference, and D and its
reference, both to survive as separate pairs. Each
difference of Boolean labels is bounded by one. As in
Angles §3, this order retains cancellation **inside** each
t integral even when the surviving labels are unknown.

Replace $\theta$ by its recorded lower endpoint in (D12).
By interval translation and boundedness the error per
integral is $O(SS'2^{-5B})=O(2^{-2B})$ and still carries
the survival indicator. Now each integral is determined
by the records. Apply (D11). Averaging over the last
record, replace its uniform grid by continuous z on
$[0,1]$ with the same error bound. The other two
records are independent and have identical distributions
for every k under consideration. In particular, at
fixed p their lists of functions have a joint law
independent of k.

For any two functions A and B' in such lists we have,
for some $\sigma>0$ from Angles §1,
$$
 \frac1K\sum_{K\le k<2K}\int_0^1
   \left|\int_0^1 P_1 A(t)\,P_2 B'(z+\lambda_k t)\,dt\right|\,dz
         \ll (2^{-B/4}+K^{-\sigma})^{1/2}.                       \tag{D13}
$$
Here are details allowing the sharp averages and the
two different block sizes. Let $U={\bf1}_{[0,1]}P_1A$.
By Cauchy–Schwarz and Plancherel in z extended to the
line, the square of the left side is at most
$$
         \int_{\mathbb R}|\widehat{B'}(\xi)|^2
         |m_2(\xi)|^2\frac1K\sum_k
                       |\widehat U(\lambda_k\xi)|^2\,d\xi,
$$
where $|m_2(\xi)|\ll\min(1,(L_0/S')|\xi|)$ by the
zero integral of the difference kernel. For
$|\xi|\le2^{B/4}$ this multiplier is exponentially small,
since $S'\ge 2^{.9B}$. At larger frequencies the uniform
empirical measure of $\lambda_k\xi$ assigns every unit
interval mass $O(2^{-B/4}+K^{-\sigma})$ by the rotation
discrepancy estimate of Angles §1. The sum over unit
intervals of the squared suprema of $\widehat U$ is bounded
by the one-dimensional Sobolev inequality and the bounded
$L^2$ norms of U and $tU$. This proves (D13).

Now sum (D12), with the survival estimate, over the dyadic
range of k. At each fixed p the result for
$\sum_k |b(p-j,k)|$, taking the scaled octave limit by
(S7) and (D9), is bounded by
$$
 C_\epsilon B^4 K^\epsilon (2^{-B/4}+K^{-\sigma})^{1/2}
                     +O_A(K B^{-A}).
$$
The expected product of list sizes contributed $O(B^2)$
by independence. The finite sums in k and over all
records permit taking the octave limsup first. Sum over
$|p|\le K^\delta$ and take
$\delta<\min(1/100,\sigma/40)$,
$\epsilon<\sigma/8$ and finally A sufficiently large.
The remaining p were already handled by (S8). This
proves (D7) and hence (D6).

A positive local intensity at zero is a statement about
the universal density in the variance formula. The whole
observable is multiplied by the unknown V. Nothing above
forces it to vanish.

[angles]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/ANGLES.md
[pairs]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/PAIRS.md
[tao]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/harmonic/TAO.md
[wider]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/WIDER.md
[twist]: https://github.com/GettysburgResearch/collatz/blob/741b359c05b85b652cd5865d20c8f71968b1196f/research/trace-fibres-20261213/sampling/TWIST.md
[pair]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/logspace_audit/PAIR.md
