# A square-logarithmic bound for the marked trit character

**Explore · PROPOSED, SOURCE-QUALIFIED.** This adds the
[Evertse–Ferretti interval theorem][ef] to
[ColourRate](ColourRate.md). For the primitive character of
[Colours §1](Colours.md), uniformly in the frequency coprime
to three and any mark $|v|\le1$ of the total,
$$
   \boxed{\quad
       \left|\mathbb E\,v(S_n)
             \exp(2\pi i\xi Z_n/3^{n+1})\right|
           \ll \exp\big(-c(\log n)^2\big).
          \quad}                                               \tag{1}
$$
Here and below c denotes a sufficiently small absolute positive
constant. The estimate in ColourRate has an extra denominator
$\log\log n$ in the exponent but avoids the Subspace Theorem.
We do not obtain exponential decay in n.

## 1. A common set of exceptional scales

Use the interval of [Colours §2](Colours.md), with
$R=\lfloor M/2\rfloor$, $m_i=M-2i$ and the starting offset
$s_0$ arbitrary and nonnegative. Assume the deterministic
bound
$$
         |s_j-s_i-4(j-i)|\le\sqrt R\log R
$$
throughout this interval, with all pair totals at least two.
Put $\gamma=\log_2 3$.

**Claim.** For each integer $k\ge1$, at most $\exp(O(k))$
dyadic values $B=2^l$ admit any integer $B/2<R\le B$ and
any data as above with the following property. At most k
maximal black runs, each of length at least $R^{9/10}$,
cover at least $0.90 R$ indices. The bound is simultaneous
in the initial phase, offset, data and frequency.

Discard $B\le C(k+1)^{10}$, which costs only
$O(1+\log(k+1))$ dyadic values, with C a sufficiently large
absolute constant. Denote the selected runs by their first
and last indices $i_j,b_j$, for $1\le j\le m\le k$,
in chronological order. Let $A_j=2^{-s_0}a_{i_j}$ be their
integer colours after removing the common initial power
of two. We have
$$
 \begin{split}
   \log_2 |A_j|&\le\gamma M+(4-2\gamma)i_j+\sqrt R\log R,\\
   v_2(A_j)&\ge4 b_j-\sqrt R\log R,\\
   3^{M-2 i_j}&\mid A_j-A_{j-1}\qquad(j>1).
 \end{split}                                                    \tag{2}
$$
The first two bounds use the start and the end of each
constant-colour run respectively. For the last, both colours
before normalization are congruent to the common frequency
modulo the indicated power of three.

The valuations at two are strictly increasing. Indeed for
every selected run except possibly the last one, the exit at
$b_j+1$ crosses the valuation of its colour. This is the
deterministic argument of [Colours §3](Colours.md), since
on a run of length $R^{9/10}$ the estimate (5) there has
right side at most $2^{-c R^{9/10}}$ by our assumed deviation
bound. Thus $v_2(A_j)<s_{b_j+1}-s_0\le v_2(A_{j+1})$.
The argument only uses that s increases.

Take the integer vector
$$
                 Y_1=A_1,\qquad Y_j=A_j-A_{j-1}\quad(j>1).
$$
Every nonempty subsum is nonzero since it is a nontrivial
combination of the A with coefficients in $\{-1,0,1\}$
and hence has a unique nonzero term of least valuation at
two. At infinity and three use coordinate forms, at two
replace the first form by the sum of all coordinates. The
following table gives upper bounds for the binary logarithms
of the absolute values of these forms, up to $1+\sqrt R\log R$
per entry.
$$
\begin{array}{c|ccc}
    &\infty&2&3\\\hline
  1 &\gamma M+(4-2\gamma)i_1& -4b_m& 0\\
  j>1 &\gamma M+(4-2\gamma)i_j&-4b_{j-1}&-\gamma(M-2i_j)
\end{array}                                                       \tag{3}
$$
Indeed $4-2\gamma>0$, so the real bound on differences
uses the later index. At two, $\sum Y_j=A_m$ and
$v_2(Y_j)=v_2(A_{j-1})$ for $j>1$.

The sum of the displayed entries is bounded by
$$
     \gamma M -4\sum_j(b_j-i_j)
        \le \gamma(2R+1)-4(0.90R-m) \le -0.40R
$$
for large enough C, so it is at most $-0.20B$. For $m=1$
this and the error allowance contradict the product formula.
For $m\ge2$ use the following details of the interval argument
of [WindowScales §3](WindowScales.md).

Divide (3) by B and round each entry upwards to a multiple
of $1/(100m)$. Denote the array by $r_{jv}$. Its entries
are bounded in absolute value by six, its sum is at most
$-0.17$, and there are at most $\exp(O(m))$ arrays since
each column after row one is ordered, of length at most m
on $O(m)$ possible values. Write $\bar r_v$ for each column
mean and put
$$
           c_{jv}=(r_{jv}-\bar r_v)/64,\qquad
           Q=2^{64B},\qquad \delta=1/(1000m).
$$
Use coordinate forms with zero weights elsewhere. The local
sums of c vanish and $\sum_v\max_j c_{jv}\le36/64<1$.
By integrality outside the selected places, the twisted
height in [Evertse–Ferretti (1.3)][ef] satisfies
$$
    \log_2 H_Q(Y)
        \le B\sum_v\bar r_v+3(1+\sqrt R\log R)
        \le -0.10 B/m
        \le -\delta\log_2 Q .
$$
The middle inequality follows from $B>C(k+1)^{10}$ by taking
C large enough. By [their Theorem 1.2, (1.7) and Lemma 15.3][ef]
the special proper subspace consists of solutions of some
nonempty zero subsums and so does not contain Y. Thus Q
is at most $m^{1/\delta}$ or belongs to one of
$\exp(O(m))$ intervals $[Q_0,Q_0^\omega)$ with
$\omega=\delta^{-1}\log(6m)$. The small range and each
interval contain $O(1+\log m)$ dyadic B. Sum over the arrays
and $2\le m\le k$ to prove the claim.

## 2. Finding an interval between runs with few changes

Take the successive intervals of [Colours §4](Colours.md)
at total length n. Their number is $\asymp\log n$, their
$\log R$ are all comparable to $\log n$, and their R values
occupy distinct dyadic ranges for large n. Take
$k=\lfloor c_1\log\log n\rfloor$ with sufficiently small
fixed $c_1>0$. The exceptional ranges of §1 can then remove
only $O(\sqrt{\log n})$ of these intervals. The discarded
locations may be ineffective. The same exceptional set works
for every realization, so one can use the complementary
deterministic set of intervals for conditioning.

In a remaining interval put $H=\lfloor h\log R\rfloor$,
$J=100H$, with sufficiently small fixed h depending on
$c_1$. We show
$$
                 \Pr(W_{\rm interval}\le H)\ll R^{-c} .         \tag{4}
$$
Use the two items in [ColourRate §1](ColourRate.md), which
still have exceptional probability $O(e^{-cH}+R^{-2})$.
On the event of at most H whites outside these exceptions,
there are at most $L=J+H+1$ runs. Those shorter than
$R^{9/10}$ cover $O(R^{9/10}\log R)=o(R)$ indices.
Consequently the runs of length at least $R^{9/10}$ cover
at least $0.90R$ indices. By §1 there must be more than k
of these long runs.

After each of the first k long runs take the time from its
exit t until the start $i'=t+d$ of the next run of length
at least $l=\lfloor(\log_2 R)/16\rfloor$, as in ColourRate.
These intervals are disjoint, since each ends by the start
of the next long run. The total number of nonzero colour
changes at indices $t\le u<i'$ over these intervals is
at most $J+H$. Hence one of them uses at most
$(J+H)/k$ such changes. We always have $d\le H+Ll$.

For this choice the code of [ColourRate §2](ColourRate.md)
has at most
$$
          \exp\big(O(H+(1+H/k)\log\log R)\big)
$$
possible b values. The $O(H)$ term allows **all** the total
overshoot budget in this one interval. The other term
records exponents for just the changes present and the
extra indices, since $d\ll(\log R)^2$ and the maximum
single increment is $O(\log R)$. Taking h small makes
this count at most $R^{1/100}$.

## 3. Random exit and global estimate

Use the congruence of [ColourRate §3](ColourRate.md).
Given the data at a run start i, for each odd b the
possible $i'$ occupy a single class modulo
$2^{2l-5}\gg R^{1/8}$. Given d this also restricts t,
which lies within $O(\sqrt R\log R)$ of $i+(V-s_i)/4$,
where V is the original valuation of the colour. For a
fixed t and excess p, the condition $s_t=V+p$ has
probability $O(R^{-9/20})$ because $t-i\ge R^{9/10}$.
The previously used $R^{1/100}$ count leaves a small
strict margin here. Summing over L starts, p and d gives
at most
$$
  (\log R)^{O(1)} R^{1/100}
                  (1+\sqrt R\log R\, R^{-1/8})R^{-9/20}
                   \ll R^{-1/20},
$$
since $1/100+1/2-1/8-9/20=-13/200$. Each point
probability is conditioned only at a run start before its
increments are sampled. The argument does not assume the
start was identified in advance as the one having a short
change record. This proves (4).

With conditional probabilities (4), a binomial union bound
over the remaining deterministic intervals shows
$\Pr(W<c'(\log n)^2)\ll e^{-c(\log n)^2}$ for small $c'>0$.
Applying Colours (2) proves (1). All smoothing and cone
consequences of [ColourRate §4](ColourRate.md) now hold
with $D(n)=(\log n)^2$ by the same proof.

[ef]: https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf
