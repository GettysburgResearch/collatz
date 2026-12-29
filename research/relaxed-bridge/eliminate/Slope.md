# The minimum ordinary inverse slope has a quadratic lower tail

**Explore · PROPOSED.** A first-passage count as in [Kraft](Kraft.md)
gives a quadratic *upper* bound for the chance of a very cheap
ordinary predecessor in coefficient alone. Here a packing argument
keeps this order even after removing overlaps. A renewal argument
then gives a limiting constant and the law of the first inverse gaps.
We include an ordinary-integer transfer in §6. There is no assumption
on ordinary convergence.

Use $T(2v)=v$, $T(2v+1)=3v+2$. For a positive integer $y$ put
$$
 \Phi(y)=\inf_{L\ge0,\ T^Lx=y,\ x\ge1} 2^L3^{-Q_L(x)},
$$
where $Q_L$ counts odd departures. Extend this function to the ternary
integers by the legal words in §1. Write $\mu$ for Haar probability
on $\mathbb Z_3$, so one class modulo $3^d$ has mass $3^{-d}$.

**Theorem.** For $0<\epsilon<1$,
$$
 \frac{\epsilon^2}{23}\ \le\ \mu\{\Phi\le\epsilon\}\
 \le\ \epsilon^2,\qquad
 \lim_{\epsilon\downarrow0}
 \frac{\mu\{\Phi\le\epsilon\}}{\epsilon^2}
 =\kappa\in[1/23,1].
$$
Thus $\int\Phi^{-p}\,d\mu$ is finite exactly for $p<2$.
Conditional on $\Phi\le\epsilon$, with probability tending to one
**all** legal words attaining slope at most $\epsilon$ agree on
their first $k$ inverse gaps, for each fixed $k$. Those gaps converge
in law to $k$ independent draws with probabilities $q(h)=3\cdot4^{-h}$
for $h=1,2,\ldots$.

## 1. Words, slopes and offsets

Run backward from $y$. One inverse gap $h\ge1$ uses $h-1$ doublings
then an odd inverse, so it sends the current value $v$ to
$(2^h v-1)/3$. Trailing doublings can only increase the slope.
For a word $w=(h_1,\ldots,h_d)$ put
$$
 S_i=h_1+\cdots+h_i,\qquad
 \alpha_i=2^{S_i}/3^i,\qquad
 A_i=\frac13\sum_{j=1}^i\frac{\alpha_i}{\alpha_j}.
$$
In particular $\alpha_0=1$, $A_0=0$. After $i$ gaps the ancestor
is $\alpha_i y-A_i$. The whole word is legal precisely on the
single cylinder
$$
 2^{S_d} y\equiv C_d=\sum_{j=1}^d 3^{j-1}2^{S_d-S_j}
                           \pmod{3^d},\qquad A_d=C_d/3^d .
$$
A missed division by three could never be repaired in later gaps.
At a positive ordinary endpoint each legal step gives a positive
odd integer. For ternary $y$ define $\Phi$ by taking the infimum of
$\alpha_d$ over legal words, including the empty word.

**Spacing.** Fix $d\ge1$, a cylinder modulo $3^d$ and a value of
$S_d$. The offsets $A_d$ of distinct words with this data differ
by nonzero even integers. Indeed specialize to any positive integer
$y$ in the cylinder. The resulting ancestors are odd, and distinct
because the forward parity word of a given ancestor through $S_d$
steps determines all the inverse gaps.

For positive integer $y$ the infimum is attained. Words of slope at
most one come from $x\le y$. For each $x$ only the first visit to
$y$ matters, since any positive cycle has forward slope strictly
below one by its positive affine correction. For Haar-almost every
$y$ the minimum also exists. With $\gamma=\log_2 3$ and $s=3/8$,
the number of words with $d$ gaps and $\alpha_d\le1$ is bounded by
$$
  \sum_w s^{S_d-\gamma d}
     =\left(\frac{s^{1-\gamma}}{1-s}\right)^d
     \le (57/20)^d .
$$
The sum is over all words of depth $d$. The inequality follows by
$\gamma<27/17$ and taking seventeenth powers. The measure of legal
words of this kind at depths beyond $D$ is at most
$\sum_{d>D}(19/20)^d$. So we may compute $\mu\{\Phi\le\epsilon\}$
by asking for **existence** of such a witness of slope at most
$\epsilon$.

## 2. First passage and the upper bound

Take independent gaps of law $q(h)=3\cdot4^{-h}$.
The log slope has drift $-\delta$ per gap where
$\delta=\log3-(4/3)\log2>0$, using natural logarithms.
Thus $\tau=\min\{d\ge0:\alpha_d\le\epsilon\}$ is finite almost
surely by the law of large numbers. On each first-crossing word
$w$ of depth $d$, its probability $q_w$ and its cylinder mass
satisfy
$$
       q_w=3^d 4^{-S_d},\qquad
       3^{-d}=q_w\alpha_d^2,\qquad
       2\epsilon/3<\alpha_d\le\epsilon .
$$
The last inequality uses that no one-step factor is below $2/3$.
All legal witnesses have a first-crossing prefix. Summing their
cylinder masses with multiplicity gives at most $\epsilon^2$.

## 3. Retaining a positive fraction after overlaps

Under the same gap law put $M_i=\epsilon/\alpha_i$. Then
$\mathbb E[M_{i+1}\mid h_1,\ldots,h_i]=(9/7)M_i$ by the
geometric series $\sum_{h\ge1}9/8^h=9/7$. Telescoping up to
$\min(N,\tau)$ and using $M_{\min(N,\tau)}\le3/2$ gives
$$
 \frac27\,\mathbb E\sum_{i<\tau}M_i\le3/2
$$
by monotone convergence. Retain just those crossing words for which
$\sum_{1\le i<d}M_i<12$. Their combined $q$-probability is at least
$1-21/(4\cdot12)=9/16$. Their cylinder masses, counting multiplicity,
therefore sum to at least $\epsilon^2/4$. For every retained word,
$$
 1/3\le A_d<1/3+4\alpha_d/\epsilon\le13/3,\qquad
 A_i<4\alpha_i/\epsilon\quad(0<i<d).
$$

Partition this union into its maximal cylinders, keeping only one
copy of each maximal cylinder. These are disjoint since intersecting
ternary cylinders are nested. Fix one of them, of depth $d$, coming
from a retained word $u$.

* All retained words for the very same cylinder have the same
  $S_d$, since $(2\epsilon/3,\epsilon]$ contains at most one slope
  at this depth. The spacing in §1 allows at most two such words.
* Every longer retained word inside the cylinder has a prefix $v$
  of $d$ gaps with relative slope
  $r=\alpha_d(v)/\epsilon>1$. Thus $r$ lies in the sequence
  $r_j=2^j\alpha_d(u)/\epsilon$ for $j\ge1$, with $r_1>4/3$.
  At fixed $r$ there are at most $1+2r$ possible prefixes by
  $0\le A_d(v)<4r$ and spacing. For each prefix the suffixes are
  first crossings of $1/r$. Their total cylinder mass **relative
  to the fixed cylinder** is at most $r^{-2}$ by §2, since adding
  $l$ gaps costs the relative factor $3^{-l}$.

Thus the retained mass charged to this cylinder, divided by its own
mass, is at most
$$
  2+\sum_{j\ge1}(1+2r_j)r_j^{-2}
  =2+\frac{4}{3r_1^2}+\frac4{r_1}\le23/4 .
$$
The union has mass at least $(\epsilon^2/4)/(23/4)=\epsilon^2/23$.
This is a bound on total mass after overlap, with no pointwise
multiplicity hypothesis.

## 4. Existence of the limiting constant

Define for all real $t$
$$
 f(t)=e^{2t}\mu\{\Phi\le e^{-t}\},\qquad
 X_h=\log3-h\log2,\qquad
 g(t)=\sum_{h\ge1}q(h) f(t-X_h)-f(t).
$$
We have $0\le f\le1$ and $f(t)=e^{2t}$ for $t\le0$.
For $t>0$, $g(t)\ge0$. In fact the first gap $h$ costs one trit,
after which $(2^h y-1)/3$ is again Haar on the legal class.
The union bound over these first gaps gives the inequality since
$e^{2X_h}/3=q(h)$.

Now $g$ is integrable. On $[0,T]$ its integral is at most
$2\sum_h q(h)|X_h|$, by comparing shifted intervals and using the
bound on $f$. On $(-\infty,0]$ absolute integrability follows from
$\int_{-\infty}^0 f=1/2$ and the same first moment.

Convolve both functions with any smooth nonnegative kernel of compact
support and integral one. Call the results $F,G$. Then $F$ is bounded
and uniformly continuous, $G(t)\to0$ as $t\to\infty$, and
$G(t)=\sum_h q(h)F(t-X_h)-F(t)$. Along any sequence $t_j\to\infty$
a subsequence of the translates $F(t_j+\cdot)$ converges locally
uniformly to a bounded continuous $U$ by compactness. Passing to
the limit yields $U(t)=\sum_h q(h)U(t-X_h)$.

To see that $U$ is constant, iterate $n$ times. With $H_n$ the sum
of $n$ independent gaps, this gives
$$
 U(t)=\mathbb E\,U(t-n\log3+H_n\log2).
$$
The total variation distance of $H_n$ and $H_n+1$ tends to zero.
Indeed its mass function $\binom{l-1}{n-1}3^n4^{-l}$ for $l\ge n$
is unimodal by consecutive ratios, so the distance equals its maximum.
The mode is $4n/3+O(1)$, where Stirling's formula gives
$O(n^{-1/2})$. Therefore $U(t+\log2)=U(t)$. The equation now gives
$U(t-\log3)=U(t)$ as well. The two periods have irrational ratio.

The limiting constant is independent of the subsequence and kernel.
Since $F$ is integrable at $-\infty$, along this subsequence
$$
 \int_{\mathbb R}g
 =\int_{\mathbb R}G
 =\lim_j\left(-\sum_h q(h)\int_{t_j-X_h}^{t_j}F(v)\,dv\right)
 =-\delta U(0).
$$
The finite first moment justifies passage to the limit for the
oriented integrals. Hence every such smoothing tends to the same
$\kappa=-(\int g)/\delta$. Finally $e^{-2t}f(t)$ is nonincreasing.
Averages of $f$ over $[t-a,t]$ with smooth probability weights are
at least $e^{-2a}f(t)$, and those over $[t,t+a]$ are at most
$e^{2a}f(t)$. Taking $a\downarrow0$ after $t\to\infty$ removes the
smoothing. The bounds in §§2–3 give $1/23\le\kappa\le1$.

## 5. The first gaps conditioned on a cheap slope

Fix $k$ and take $\epsilon<(2/3)^k$. For each possible prefix
$w$ of $k$ gaps, a legal continuation of total slope at most
$\epsilon$ exists on a set of mass
$$
 3^{-k}\mu\{\Phi\le\epsilon/\alpha_k(w)\}
    =\epsilon^2 q_w f\big(\log(\alpha_k(w)/\epsilon)\big).
$$
As above, pullback through a legal inverse word preserves Haar law
conditional on its cylinder. The sum over all prefixes divided by
$\epsilon^2$ tends to $\kappa$ by dominated convergence. The union
divided by $\epsilon^2$ has the same limit by §4. Thus the conditional
chance of more than one prefix tends to zero. Each fixed prefix has
limiting conditional probability $q_w$, proving the claim.

## 6. Uniform transfer to ordinary integers

Take $X\le y<2X$ in any one binary class modulo $2^B$,
$0\le B\le(\log_2 X)/100$, with uniform counting measure $\Pr_X$.
Then uniformly for $0<\epsilon<1$,
$$
 \Pr_X\{\Phi(y)\le\epsilon\}
  = \mu\{\Phi\le\epsilon\}+O(X^{-0.006}).
$$
In particular the asymptotic $\kappa\epsilon^2$ holds for ordinary
integers in this sample when $X^{-0.002}\le\epsilon=o(1)$.

Indeed truncate at depth $D=\lfloor0.6\log_2 X\rfloor$.
The finite union is a disjoint union of at most
$O((57/20)^D)=O(X^{0.91})$ cylinders by §1. Each cylinder incurs
at most $O(1)$ counting error by coprimality. The Haar tail is
$O((19/20)^D)=O(X^{-0.04})$. For ordinary endpoints any missing
witness has $L>D$ and comes from $x\le y<2X$. By the segment argument
of [AllClocks](AllClocks.md), using its $2X$ estimate for both starts
and endpoints, all such endpoints together number
$O((1+D)X^{0.983})$. Divide by the sample size $\gg X^{0.99}$.

This estimate does not reach $\epsilon$ of order $1/X$. At that
scale a bounded ordinary ancestor can matter at arbitrarily late
clocks, precisely the issue in an escaping component.
