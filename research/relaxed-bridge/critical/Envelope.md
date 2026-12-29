# The cost of counting a strict record only once

**Explore · PROPOSED, source-qualified.** We prove an estimate
uniform in the landing integer and the date. It is the counting
step for the exceptional dates question in [Support](Support.md).
In addition to the inputs of [Dates](Dates.md) we use the
common tape argument of [Support §2](Support.md) and the
deviation estimate in [Hits §2](Hits.md).

## 1. A length bound for one landing integer

Use the strict records from [Dates §2](Dates.md), with
$\theta=11/20$, $\gamma=\log_2 3$. For a fixed $y>L$ and date
$h\ge0$, consider the set $\mathcal S_{h,y}$ of $r>0$ for which
at least one $0\le j\le h$ satisfies
$$
 x=1+\lfloor 2^{h-\gamma j} r\rfloor,\quad
 T^h x=y,\quad Q_h(x)=j,\quad
 11h-20j>11a-20Q_a(x)\quad (0\le a<h).
$$
This includes the empty record at $h=0$. Then
$$
             |\mathcal S_{h,y}|\ll(1+h)^{-1/2} .                  \tag{1}
$$
The implied constant is independent of $y$. More precisely,
restricting to witnesses with $|j-h/2|\ge A\sqrt{1+h}$
improves (1) by a factor $\ll_B(1+A)^{-B}$ for each fixed
$B>0$. Here and below measure is Lebesgue length.

By [PR 251, Flux (6)][rec] the entire set lies in
$[y-C,y]$ with $C$ absolute, using also $2^{\gamma j-h}\le1$.
Choose $L$ large enough in this argument that $y>10(C+10)$.
The estimate is immediate at bounded $h$. We give a refinement
for low multiplicities in §5.

## 2. A common tape across a grade interval

Set $s=\lceil\sqrt h\rceil$ and divide the allowed grades
$0\le j<\theta h$ into consecutive blocks of $s$ integers
(truncate the last). For a block starting at $j_*$ put
$$
 j_0=j_*+2s,\quad N=\lfloor h-\gamma j_0\rfloor,\quad
 w=2^{h-\gamma j_0} r,\qquad x_i=\lceil 3^i w\rceil
                                     \quad(0\le i\le4s).
$$
Then $N\ge c_0 h$ for a fixed $c_0>0$ since $\gamma\theta<1$.
A witness in that block has $i=j_0-j\in[s,2s]$ and $x=x_i$
up to null endpoints. Cover the $w$ interval by a bounded
number of whole aligned blocks of $2^N$ unit intervals. For
nonnegative bounds in $dr$ this costs at most the sum of
their normalized integrals, and all the blocks lie at heights
$\asymp y2^N$. In each block write $w=X-v$, $X=\lceil w\rceil$.
Then $v$ is uniform on $(0,1)$ and independent of the uniform
low $N$ bits of $X$. Fix $v$. Thus $x_i=3^i X-\lfloor3^i v\rfloor$.

At time $k=\lfloor\alpha h\rfloor$ for small fixed $\alpha>0$
group the arms by equality of their states and adjusted grades
$G_i=i+Q_k(x_i)$. This is exact on the low $k$ bits because
the coefficient on the remaining tape is $3^{G_i}$.
Denote the classes by $\mathcal C$, and the common grade of
a class by $G(\mathcal C)$. We use two estimates, uniform in
the block and $v$.

* For every fixed $B$,
$$
 \mathbb E\sum_{\mathcal C}
       (1+|G(\mathcal C)-k/2|/\sqrt h)^B\ll_{\alpha,B}1.          \tag{2}
$$
  Charge a class at its first index. Except at zero this
  requires nonmeeting with the preceding arm. Adjacent arms
  have initial grade gap one and displacement of magnitude
  at most two. By the dyadic split in [Hits §2](Hits.md) the
  probability of this nonmeeting and a deviation
  $|Q_k(x_i)-k/2|>z\sqrt k$ is
  $O((1+k)^{-1/2}e^{-cz^2})$ for $z\ge1$.
  Indeed in each successive block $(k/2^{j+1},k/2^j]$,
  rounding down, pay for survival to its start using Ties
  and for deviation $c' z\sqrt k\,2^{-j/4}$ on its fresh
  bits by a conditional binomial tail. Take $c'$ so the
  thresholds sum to at most $z\sqrt k$. The resulting sum
  is bounded by a constant times
  $k^{-1/2}\sum_{j\ge0}2^{j/2}e^{-c''z^2 2^{j/2}}$.
  At zero use the binomial tail alone. Sum over indices and
  integrate, noting $i/\sqrt h=O(1)$.
* Let $D(\eta)$ count classes meeting $[s,2s]$ of size at
  most $\eta\sqrt h$ in the entire family. Then
$$
           \lim_{\eta\downarrow0}\limsup_h\mathbb E D(\eta)=0.   \tag{3}
$$
  This is the mesh argument in [Support §2](Support.md) with
  the large parameter $h$ and the later cut at $\lfloor\alpha h\rfloor$.
  We spell out the changes in scales.

Take the earlier cut at $\lfloor\delta^2 h\rfloor$, with
  $\delta^2<\alpha/2$. There are $\gg_\alpha h$ fresh steps
  between the cuts. The maximum deviation bound and the
  displacement bound in [Hits §§2–3](Hits.md) use centers of
  slope one here, as in Support. Hits (5) changes by a constant
  depending on $\alpha$. Grid spacing $\lceil\delta\sqrt h\rceil$
  retains bracketing since the tested indices have padding
  at least $s$. The normalized two gaps for Hits §4 are at
  most $O_\alpha(\delta\sqrt{\log(1/\delta)})$ on the good
  event. The three-arm cost is therefore
  $O_\alpha(\delta^3\log^{3/2}(1/\delta))+o_h(1)$ per class
  at the earlier cut, of which there are $O(1/\delta)$ in
  expectation. The bad-event cost tends to zero as there.
  Finally, from any grid point one can examine
  $\lfloor\eta\sqrt h\rfloor$ adjacent steps in one direction
  within the full family. For a class that small at least one
  pair must differ, at cost $O_\alpha(\eta)$ per grid point.
  Take $h$ large, then $\eta$ small and finally $\delta$ small.

## 3. Probability of a prescribed remaining record

Here we check that the dependence on $y$ remains uniform
even when $y$ is much larger than $2^h$. Conditional on the
low $k$ bits choose a class with adjusted grade $G$.
The remaining record must land at $y$ at time $u=h-k$
and exact grade $a=j_0-G$. If the original witness has the
strict record, then its suffix from the cut still does.
We claim the conditional probability of that suffix event
is at most
$$
 \frac{C_B}{\sqrt h}(1+|a-u/2|/\sqrt h)^{-B}+O_B(h^{-B-3}) .         \tag{4}
$$

Here $\alpha$ may be chosen separately for each $B\ge1$.
Reject impossible grades at once. The post-cut state $z$ runs
uniformly over $2^{N-k}$ points with stride $q=3^G$ in an
interval of integer length $H=q2^{N-k}$. The starting point
and the whole interval are at heights $\asymp yH$. Indeed the
main term of $T^k x_i$ is $3^{G-i}2^{-k}x_i$, with additive
error $O(2^k)$ negligible for small $\alpha$.

Choose $\epsilon>0$ so small that with
$d=\lfloor\epsilon h\rfloor$ and $p=\lfloor d/4\rfloor$
we have $30p<N-k$ and $30p<u$ for all small $\alpha$.
If $11u-20a\le11p$, a strict endpoint record forces
$11(30p)-20Q_{30p}(z)<11p$, hence
$Q_{30p}(z)>.53(30p)$. These $30p$ bits are exactly fair on
the progression, so this costs exponentially little.

Otherwise every date through $p$ has score strictly below
the prescribed final score. The test is a function of
$(T^p z,Q_p(z))$, since this pair suffices to check the
entire remainder including the final grade. Divide the
interval of length $H$ into blocks of length $2^d$.
There is exact divisibility and $q\le (2^d)^{c_{B+4}}$ by
taking $\alpha$ sufficiently small since $G\le k+4s$.
Apply [Local progression laws (1)][prog] in each block.
The block probabilities on the progression and on the full
interval differ in summed absolute error by $O(q2^{-d})$
from rounding. Hence we can replace the progression by the
full interval at cost $O_B(h^{-B-3})$.

On that interval $1/H\ll y/z$. Thus [Dates (3)](Dates.md)
for the suffix itself gives the main term of (4). The
interval length for the progression comparison has been
determined by the free bits, independently of the height
of $y$.

## 4. Summation over grades

For each class use (4). The inequality
$$
  1+|j_0-h/2|/\sqrt h
   \le(1+|a-u/2|/\sqrt h)(1+|G-k/2|/\sqrt h)
$$
and (2) bound the total length for one block of grades by
$$
 \ll_B h^{-1/2}(1+|j_0-h/2|/\sqrt h)^{-B}+O_B(h^{-B-3}).
$$
Sum over blocks with step $s$. Increasing $B$ as necessary
gives (1) and its arbitrary power tail. The additive errors
also obey the required tail since only $A=O(\sqrt h)$ can
matter.

## 5. Classes with few members

Under the integral restrict to a witness whose class at the
cut in its own block has at most $\eta\sqrt h$ members.
The corresponding length is $o_{\eta}(1)/\sqrt h$, in the
sense of first taking limsup in $h$ and then sending $\eta$
to zero. One can use **one fixed** sufficiently small
$\alpha$ here. Indeed use $B=4$ in (4) and (2) for a
summable bound over the blocks. On the finitely many blocks
within a fixed multiple of $\sqrt h$ of $h/2$, discard the
decay term in (4), and now use (3). The tail of blocks can
be made arbitrarily small by increasing the multiple.

This estimate concerns the number of arms agreeing by the
cut, **including** arms whose initial portion might violate
the strict record test. Their common future will give actual
first visits when a fixed terminal path is appended.

[rec]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/records/FLUX.md
[prog]: https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md

## 6. Sharpness for strict records

On blocks $|j_0-h/2|\le A\sqrt h$ with $A$ fixed, every member
of the same class as a witness in fact gives a strict record.
Indeed its final grade $j_0-i$ belongs to $[0,h]$, the common
suffix has a strict endpoint record relative to the cut, and
the final score $h+O_A(\sqrt h)$ exceeds $11k$ for large $h$.
Thus it beats every score before the cut. Class members supply
distinct grades. By §5 and the block tails, the length of gaps
with positive strict multiplicity at most $\eta\sqrt h$ is
$o_\eta(1)/\sqrt h$ in the same order of limits, uniformly in
$y$.

For $3\nmid y$ we also have
$$
                     |\mathcal S_{h,y}|\asymp(1+h)^{-1/2} .     \tag{5}
$$
The integral counting witnesses with multiplicity is
$\sum 3^j2^{-h}$ over strict paths ending at $y$. By
[Flux §§1–3][rec] this is comparable to $yH_h(y)$ uniformly
by (6) there, hence bounded below for all sufficiently large
$h$ for units. By (3) of Dates with that same comparison,
grades within $A\sqrt h$ of $h/2$ carry a fixed positive
amount for large fixed $A$. There are only $O(\sqrt h)$ such
grades, each contributing at most one witness at a point.
This proves (5), using the all-even arm for bounded times.
For $3\mid y$ the all-even arm is the only arm, and the
length is exactly $2^{-h}$.
