# Every realizable basin pattern has a version in which everyone converges

**Proposed synthesis for review.** We combine a sparse-orbit bound,
the two-group construction, an elementary reduction to adjacent
integers, and the proposed mean and spectral estimates in PRs
230, 234 and 248. The analytic inputs are detailed in §3. No step
asserts that a particular late arrival is a permanent miss.

Use the shortcut $T(2x)=x$, $T(2x+1)=3x+2$. Write $\tau$ for first
arrival at 1, possibly infinite. Put
$$
 \gamma=\log_2 3,\qquad \mu=1-\gamma/2,\qquad
 \Lambda=1+\gamma/\mu=8.63\ldots .
$$
Fix finitely many arms $y_i=3^{a_i}x+c_i$ with $a_i\ge0$ and
integral offsets, possibly a prescribed binary class for $x$, and
partition the indices into two nonempty groups $A,B$. All starts
must be positive. The following conditions are equivalent under
the stated inputs.

1. **Finite certificate.** After some binary restriction refining
   the prescription, at the common depth of the restriction the
   affine endpoint formulas agree within each group, with distinct
   formulas between groups.
2. **Two separated first-hit times.** For every $0<\delta<1/2$,
   every sufficiently large $n$ admits at least $2^{c_\delta n}$
   choices of $x\in[2^n,2^{n+1})$ in the prescribed class where
   **all** starts reach 1. Each group has one common first-hit
   time. The time for $A$ is within $\delta n$ of $n$, and that for
   $B$ within $\delta n$ of $\Lambda n$. Either assignment of
   the groups is possible.
3. **Unbounded gap on convergent inputs.** Among instances on which
   all starts reach 1, $\min_B\tau(y_i)-\max_A\tau(y_i)$ is
   unbounded above.
4. **Minus basin.** On the map with odd rule $(3x-1)/2$, the
   reflected configuration has the corresponding pattern of hits
   and permanent misses of 1, as in [BasinLanguage](BasinLanguage.md).

If positive Collatz is false, these are also equivalent to
**one** actual realization of the given positive hit/miss pattern.
Even without assuming failure, such a realization implies 1–4.
The minus statement and the positive realization implication use
the inputs of [BasinLanguage](BasinLanguage.md).

In fact §1 gives a constant $G$ depending only on the family such
that a **single** all-convergent gap exceeding $G$ implies 1.
The proof of this implication is elementary. The passage from 1 to 2
is where the analytic results enter. For an application in which the
number of sites grows, see §4.

## 1. A bounded error from the smaller-visitor argument

The orbit estimate (1) of [Roots](Roots.md) with a single source
implies, uniformly on any unrepeated trajectory segment,
$$
 \sum_j\frac1{x_j}\le C_0 .
$$
Indeed the contribution from $[2^r,2^{r+1})$ is
$O(2^{-(1-h)r}+(1+r)^2 2^{-r})$ there with $h<1$.
Hence for every segment up to first hit on a successful input $y$,
$$
 \log_2 T^t y=\log_2 y+\gamma Q_t(y)-t+O(1),
 \tag{1}
$$
since the omitted nonnegative terms are the sum of
$\log_2(1+1/(3x_j))$ on odd departures. A repetition before first
hit would prevent success. This bound has one constant for all
lengths and all inputs.

Take a fully successful instance and $t=\min_B\tau(y_i)$ above
all hit times of $A$. For large $x$, $\log_2 y_i=\log_2 x+
\gamma a_i+O(1)$ uniformly in this fixed family. Applying (1) to
$B$ and using $T^t y_i\ge1$ gives
$$
 a_i+Q_t(y_i)\ \ge\ (t-\log_2 x)/\gamma-O(1)\quad (i\in B).
$$
On $A$, apply (1) at its own hit time $\tau_i$ and use alternation
on $1,2$ thereafter. Thus
$$
 a_i+Q_t(y_i)= (t-\log_2 x)/\gamma
      -(1/\gamma-1/2)(t-\tau_i)+O(1)\quad (i\in A).
$$
The gap between the groups therefore tends to infinity with the
time gap. Fixing the first $t$ bits of $x$ gives precisely these
adjusted counts as slope exponents. For a sufficiently large gap
the [two-group lemma](Isolated.md) yields 1. We may require $t$
above the prescribed precision by increasing the constant. Bounded
$x$ contribute only finitely many exceptional instances. This
proves $3\Rightarrow1$. Clearly $2\Rightarrow3$.

## 2. From two distinct arms to consecutive integers at equal count

We need a linear bound on the cost for §4. Suppose the remaining
two forms are $3^a z+u,3^b z+v$, with exponents $O(k)$ and
intercepts of absolute value at most $2^{O(k)}$. In $O(k)$ new
bits and steps one can make the forms $D,D-1$ **in either desired
order**, with the same exponent. The construction uses the pair
control of [paper 225](https://rstation.ai/problems/collatz/papers/225).
Here are the cost bound and orientation details.

Write the pair in slope order as $X,3^s X+d$. At $s>0$ put
$e=v_2(3^s-1)$. Each parity of $X$ is selectable. If $d$ is
even, the new offsets for the two choices are
$d/2,(3d+1-3^s)/2$. If $v_2(d)<e$, use repeated even choices
until the offset is odd. Otherwise, including $d=0$, one choice
gives valuation exactly $e-1$, after which halving suffices.
Thus in at most $e$ steps the offset is odd. With odd offset
choose $X$ odd, lowering the level to $s-1$ with new offset
$(d-3^{s-1})/2$. The only way this makes the two formulas equal
is $s=1,d=1$. In that case take $X=12\bmod16$ to reach a tie of
offset $-1$ after four steps. Since $e\le2+v_2(s)$, the total
cost down to a nonzero tie is linear in the initial level.
The new intercepts still have $O(k)$ bits by the one-bit recursion.

At equal slopes put the two forms in increasing order $X,X+d$.
Halve even $d$. For odd $d>1$ choose $X=2\bmod4$ if $d=3\bmod4$,
or $X=1\bmod4$ if $d=1\bmod4$. After two steps the new distances
are respectively $(3d-1)/4$ and $(3d+1)/4$, still at equal slopes.
Thus $O(\log(2+d))$ bits suffice to reach distance one. To reverse
that order if necessary take the lower value to be $48\bmod64$.
Indeed $T^6(48)=8,\ T^6(49)=7$ with equal counts, so affine
lifting gives the reversal. This proves the assertion.

For inputs where the two original groups have already coalesced
internally, this operation acts on the two common endpoints.
Denote the total clock so far by $h$. We have produced, on
$x=2^h y+r$, the pair
$$
 D(y)=3^a y+u,\quad D(y)-1 ,
$$
with $A$ assigned the first. For any $J$ choose
$y=2^J z+s$, $0\le s<2^J$, forcing $D(y)$ divisible by $2^J$.
After $J$ more steps the pair is exactly
$$
 W=3^a z+w,\qquad 3^J W-1,\qquad
 w=(3^a s+u)/2^J .
 \tag{2}
$$
The first arm takes only even steps and the second only odd steps.
This uses the identity $T(q-1)+1=3q/2$ for even $q$.

## 3. Giving both endpoints successful futures

Use $m=\lfloor\eta n\rfloor$, $J=n-h-m$ and $z$ uniform in the
octave $[2^m,2^{m+1})$. First choose $\eta>0$ sufficiently small,
then require $h,a,\log_2(2+|u|)\le\xi n$ with $\xi>0$ sufficiently
small relative to $\eta$. For any fixed certificate these bounds
eventually hold. For both entries of (2) the absolute constant
term is at most twice the slope since $J\gg\xi n$.
All original starts and all their sites up to time $n-m$ are
above 1 for large $n$ by halving, so the remaining times add
exactly to the prefix length.

Here are the analytic inputs, with their own dependencies retained.

* [RENEWAL (1)–(2)][renew] gives the natural mean $p$ of the
  visit-to-1 indicator $f$ and a negligible fraction of finite
  arrivals later than the logarithmic clock by a fixed linear
  margin. Positivity $p>0$ uses the fixed-target density input
  of [Lu](https://rstation.ai/problems/collatz/papers/212).
* The bin projection computation in
  [UniformBranchWitnesses](UniformBranchWitnesses.md), using
  [PAIR][pair], [FLOW][flow] and [WALSH (3)][walsh], applies to
  $3^qz+v$, $|v|\le2\cdot3^q$, $q=O(n)$. The proof there at
  exposure zero only needs the indicated size bound on $v$.
  The marginal is $p+o(1)$ and the squared norm of its centered
  projection onto the top $j$ bits of $z$ is
  $p(1-p)K(q)+o(1)$ where
  $K(q)=(2/\pi)\arcsin\sqrt{j/(m+\gamma q)}$.
  Here $j$ and $m-j$ are both positive fixed fractions of $m$.
  When $p=1$ the marginal alone suffices.

Write $F,G$ for the respective visit indicators minus $p$ at (2),
and $P$ for this projection. By orthogonality and Cauchy,
$$
 |\langle F,G\rangle|
 \le p(1-p)\left(\sqrt{K(a+J)}+\sqrt{1-K(a)}\right)+o(1).
$$
Choose $j=\lfloor(1-\lambda)m\rfloor$. Taking $\lambda$ small,
then $\eta$ small and finally $\xi/\eta$ small, the displayed
bound is less than $p^2/2$ for large $n$. This is just scale
separation. The first indicator is nearly determined by these
high bits and the other has small conditional bias on them.
Thus simultaneous success has probability bounded below by a
positive constant, also when $p=1$ by the marginal statement.

We spell out the clock control on these individual progressions.
For $Y=3^q z+v$ set $\ell=m+\gamma q$. For any sufficiently small
fixed $\alpha>0$ take $t=\lfloor\ell/\mu-\alpha n\rfloor$, with
$\alpha<\eta/(2\mu)$. By FLOW the odd count through $t$ differs
from $t/2$ by $o_{\Pr}(n)$ at each date of a fixed fine mesh,
on the progression and on its matching full interval. The linear
part gives heights at least $2^{\mu\alpha n-o_{\Pr}(n)}$ there.
Use mesh gaps below $\mu\alpha n/3$ and halving to rule out an
earlier hit except with vanishing probability. PAIR compares the
endpoint at $t$ to that of the matched full interval in total
variation, since $t-\gamma q/\mu$ exceeds a positive multiple of
$m$. On that interval [RENEWAL (1)][renew] shows that success
after $\ell/\mu+\alpha n$ has negligible probability when restricted
to finite hits. The interval lies in a bounded number of octaves
of comparable size. Transfer this event by testing the remaining
hit time from the endpoint at $t$, having discarded the early hits.
Thus on successes both remaining hit times are within $\alpha n$
of their respective predictions, except for a vanishing fraction.
All the estimates hold uniformly in the allowed exponents by
subsequences.

Adding the prefix, the two predictions are
$$
 n-m+(m+\gamma a)/\mu,\qquad n-m+(m+\gamma(a+J))/\mu .
$$
Taking $\eta,\xi,\alpha$ small enough also puts these clocks with
their error margins within $\delta n$ of $n,\Lambda n$ respectively.
At least a constant times $2^m$ choices work and give distinct
$x$ in the required octave. This proves $1\Rightarrow2$.

The same projection argument gives positive simultaneous frequency
on the cylinder for **any two specified fixed targets of positive
visit density**, one per endpoint. Use their respective means and
make the covariance error smaller than half their product. It
only uses one-function projection norms, with no joint mixing
assumption for the two arms.

## 4. Growing windows and a check

In [Windows §1](Windows.md) take all translates $x+s$ with
$|s|\le2^k$, one group the center and the other all its neighbors.
The linear bounds in that construction and §2 above give
$h,a,\log_2(2+|u|)=O(k)$ with absolute constants. Thus $k$ can
be a sufficiently small positive fraction of $n$. For every
$\delta$ as above and every sufficiently large $n$, an interval
of radius $2^{c'_\delta n}$ about a center in $[2^n,2^{n+1})$
has **all** sites reaching 1. The neighbors arrive simultaneously,
the center arrives separately, and one arrival time is within
$\delta n$ of $n$, the other within $\delta n$ of $\Lambda n$,
in either prescribed order. This conclusion does not assume
failure or universal convergence. It does use the draft analytic
inputs and the linear merger proof. For example it gives isolated
misses at deadline $5n$ with no permanent misses in the interval.

A separate finite check, independent of the analytic estimates,
is [check_isolation.py](check_isolation.py). The script gives the
residue $R$ explicitly and checks the starts $2^{511}z+R+s$,
$|s|\le524288$. At clock 511 all 1,048,576 neighbors have one
common endpoint and odd count 280. The center has odd count 234.
Finishing the two endpoints gives the following exact first-hit
times. The unusually large asymptotic ratio above is not claimed
for this small example.

| $z$ | Center | Every neighbor | Last odd inputs before 1, center and neighbor |
|---:|---:|---:|:---|
| 18 | 2297 | 2796 | 5 and 85 |
| 54 | 2181 | 2530 | 85 and 5 |
| 169 | 2633 | 2460 | 5 and 85 |
| 1409 | 2742 | 2606 | 85 and 5 |

[renew]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/RENEWAL.md
[pair]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/PAIR.md
[flow]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[walsh]: https://github.com/GettysburgResearch/collatz/blob/20b078a76ecd09b2a12f22e931da2d972ed71821/research/integer-fibres-20261212/spectrum/WALSH.md
