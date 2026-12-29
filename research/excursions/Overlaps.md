# Two overlaps distinguish escape from nontrivial cycles

**Explore · PROPOSED, elementary reduction.** Use the shortcut
$T(2u)=u,\ T(2u+1)=3u+2$ and binary logarithms. We refine the
single-mark argument of [Marks](../tilted-compression/Marks.md).
No density theorem, Diophantine approximation or assumption
about the hypothetical failure sets is needed. The proof uses
the elementary nonconcentration and full support arguments in
[Shadow §§2–4](../tilted-compression/Shadow.md).

## 1. Two measurements on one ordinary trajectory

Let $J_j(X)$ be the number of odd departures before date $j$.
Put
$$
       L_j=3^{J_j(X)}X/2^j,\qquad
       M_j(a)=\mathbf1\{0\le L_j\bmod 2^m<a\},
                   \qquad 0<a\le1,
$$
using the real residue in $[0,2^m)$. This tests the leading
multiplicative term alone. Take $r\to\infty$, $m=2r$ and
$N2^{-3r}\to\infty$. For instance $N=2^{4r}$ works.
Sample $X$ uniformly from **any** interval of $2^N$
consecutive positive integers. Measure
$$
       P_r(a)=\frac{2^{3r}}{N-3r+1}
                \sum_{j=0}^{N-3r} M_j(1)M_{j+r}(a).
$$
Let $S,C,E$ partition the positive integers according as the
orbit reaches 1, enters another cycle, or escapes to infinity.
Let $\nu$ be the explicit law of $1+\lfloor R\rfloor$ for the
real fair affine series of Shadow. We obtain **jointly in
probability** and also in mean
$$
 \boxed{
 \begin{aligned}
        P_r(2^{-r/8}) &\longrightarrow \nu(S),\\
        P_r(1)-P_r(2^{-r/8}) &\longrightarrow \nu(C),\\
        1-P_r(1) &\longrightarrow \nu(E).
 \end{aligned}}                                                   \tag{1}
$$
These are limits of the same observable at just two real
resolutions. One may replace $r/8$ by $\lceil r/8\rceil$.
The normalizing factor is the inverse probability of a
single mark of length $3r$. It is **not** the inverse of the
product of two marginal mark probabilities.

Each of the three sets has positive limiting mass exactly when
nonempty. In particular the central difference alone tests
the existence of a nontrivial cycle regardless of escapes.
A lower bound $P_r(2^{-r/8})\ge1-o_{\Pr}(1)$ would prove
Collatz. No such lower bound is derived here. The elementary
pointwise estimate of [Local](../tilted-compression/Local.md)
gives a gap $\gg n^{-2.02}$ for a failure at $n$.

## 2. An exact conditional identity

Reveal the ordinary parity word through date $j$ (departures
$0,\ldots,j-1$). Write
$$
 R_j=T^j X-L_j,\qquad Y_j=\lceil R_j\rceil,\qquad
                      d_j=Y_j-R_j\in[0,1).
$$
All three are determined by the prefix. At the all-even prefix
extend $T(0)=0$. Define $B_j$ to be the event that the next
$3r$ bits equal those issued by $Y_j$. Then
$$
   M_j(1)M_{j+r}(a)=
     \mathbf1_{B_j}\,
     \mathbf1\{d_j\,3^{J_r(Y_j)}2^{-r}<a\}.                       \tag{2}
$$
In particular the second indicator is known before any of
the next $3r$ bits is read.

Indeed on the first mark $L_j=2^{2r}u+d_j$ with $u$ integral,
and the next $2r$ bits agree with $Y_j$ by the parity bijection.
Putting $v=J_r(Y_j)$ gives
$$
             L_{j+r}=2^r 3^v u+3^v 2^{-r}d_j .
$$
The last term is less than $(3/2)^r<2^r$. For the second mark
the first summand must be divisible by $2^{2r}$, equivalently
$2^r\mid u$ since $3^v$ is odd. Together with the first mark
this says $T^jX\equiv Y_j\bmod 2^{3r}$, precisely $B_j$.
The remaining inequality is the one in (2). This proves both
directions, including a possible zero fractional part.

Conditional on the prefix, $B_j$ has probability $p_r=2^{-3r}$.
For predictable weights bounded by one, replacing its indicator
by $p_r$ in the sum incurs mean-square error $O(Np_r)$ before
normalization, as in Marks (3). At lags $l\ge3r$ the centered
terms are orthogonal by conditioning on the later prefix.
For $0<l<3r$ the joint probability is at most $p_r2^{-l}$
by requiring the last $l$ new bits, and the remaining
cross-terms cost at most $3p_r^2$. Thus after normalization
the error tends to zero in $L^2$. It remains to understand
the ordinary empirical mean of the last indicator of (2).

## 3. Deterministic separation of the three behaviors

For each fixed positive $y$ put $A_r(y)=3^{J_r(y)}2^{-r}$.

* If $y\in S$, then $A_r(y)=2^{-\mu r+O_y(1)}$ with
  $\mu=1-(\log 3)/2>1/8$ by eventual alternation.
* If $y\in C$, then $A_r(y)\to0$. Indeed the multiplier
  over a period is strictly below one by the positive additive
  correction. But for **all** $y\notin S$ we have
  $1\le T^r y\le y(10/3)^{J_r(y)}2^{-r}$ since each odd
  departure is at least three. Consequently
  $$
          A_r(y)\ge c_y2^{-\rho r},\qquad
          \rho=1-\log 3/\log(10/3)<1/8 .
  $$
* If $y\in E$, then $A_r(y)\to\infty$. Here it matters
  that real additive corrections do not accumulate
  without bound relative to the product. An elementary
  counting argument is included below.

For the last assertion the trajectory is injective.
Among all $0\le x<2^k$ at most $O(2^{(1-c)k})$ have more
than $.55k$ odd departures in their first $k$ steps,
by the parity bijection and Hoeffding, for an absolute
$c>0$. All other starts satisfy
$T^k x\le (k+1)3^{.55k}$ by the affine formula. The images
at date $k$ of distinct members of a single escaping orbit
are distinct. Since $.55\log 3<1$, that orbit has
$O(2^{(1-c')k})$ states below $2^k$ for some $c'>0$.
Summing shells gives $\sum_i 1/T^iy<\infty$, hence
$$
   T^r y=y A_r(y)
       \prod_{\substack{0\le i<r\\T^iy\ {\rm odd}}}
            \left(1+\frac1{3T^iy}\right)\le C_y A_r(y).
$$
An injective positive integer orbit tends to infinity.
This proves the claim without using the sharper occupancy
exponents elsewhere in this branch.

## 4. Empirical limits

For a fair tape, the empirical law of $Y_j$ tends in total
variation in probability to $\nu$ by Marks §3, also after
dropping $3r=o(N)$ final dates. To see that very small
$d_j$ are harmless, the marginal law of $R_j$ is that of the
first $j$ summands of the real affine series, by reversal.
It tends to $R$, which gives no mass to integers by Shadow §3.
Thus the expected fraction of dates with $d_j<\eta$ has
upper limit tending to zero as $\eta\downarrow0$, by bounding
with the closed $\eta$-neighborhood of the integers.

Now keep $d_j\ge\eta$ and $1\le Y_j\le K$ for fixed $K$.
On these dates the indicator in (2) for $a=1$ agrees with
membership in $S\cup C$ for all sufficiently large $r$ by §3.
For $a=2^{-r/8}$ it agrees with membership in $S$.
The exceptional fraction is arbitrarily small in mean by
first taking $K$ large, then $\eta$ small. This proves (1)
using §2. No effective cutoff for any of the pointwise
convergence statements is required.

The crude absolute upper bound $P_r(a)\le1+o_{\Pr}(1)$
from (2) is automatic. Sharpness of that upper bound at the
finer resolution is the unresolved step. Treating the two
overlapping marks as independent would lose their exact
common word and give an incorrect estimate.

## 5. Resolving cycle frequencies and growth rates

The exact identity (2) remains valid for every real
$0<a\le2^r$ in the **second** mark, since the nonzero residue
of the first summand in §2 would already be at least $2^r$.
The error estimate is uniform in the sense that any deterministic
sequence of such thresholds is permitted.

For a fixed rational $\alpha\in(0,1/\log 3)$ set
$b_r=3^{\lfloor\alpha r\rfloor}2^{-r}$. Then
$
 P_r(r b_r)-P_r(b_r/r)\ \longrightarrow\
  \nu\{y:\text{the eventual cycle has odd fraction }\alpha\}.
                                                                    \tag{3}
$
Here and below convergence is in probability and in mean.
For a point eventually on a cycle of odd fraction $\beta$,
$J_r(y)=\beta r+O_y(1)$. Thus $A_r(y)/b_r$ stays bounded
above and away from zero at $\beta=\alpha$, and tends to
zero or infinity exponentially otherwise. For an escape it
tends to infinity by §3. Apply the same compact truncation
of §4. This gives the mass at a **specified rational frequency**
without assuming that distinct cycles have distinct frequencies.
The mass is positive exactly when such a cycle exists.

There is also a test for unrestricted positive **upper**
exponential growth. Put
$
   \lambda(y)=\limsup_{r\to\infty} r^{-1}\log_2 T^r y,\qquad
   \Lambda=\sup_{y\ge1}\lambda(y).
$
Then
$
   \Lambda=\inf\{\eta\in(0,1):P_r(2^{\eta r})\to1\}.               \tag{4}
$
Indeed $\Lambda\le\log_2(3/2)<1$ by elementary growth.
For $\eta>\Lambda$ the threshold exceeds every fixed
$A_r(y)$ eventually since $y A_r(y)\le T^r y$. Truncate to a
finite set of $y$ and use (2). For $0<\eta<\Lambda$, choose
one $y$ with $\lambda(y)>\eta$. It is an escape. By the
summability argument of §3, $A_r(y)2^{-\eta r}$ tends to
infinity along a subsequence. Except at arbitrarily small
$d_j$, that atom is missed along the subsequence and has
positive limiting mass. Thus convergence to one fails.
This proves (4) without a growth-limit hypothesis.
The case $\Lambda=0$ still permits subexponential escape.

## Finite replay

[overlaps.py](overlaps.py) checks (2) with both thresholds
using integer arithmetic on 294,840 small-period inputs,
then 540 prescribed matches and 540 final-bit perturbations
with $r$ up to 256. It does not evaluate limiting masses.

The theorem **overlap** in [Grid.lean](Grid.lean) proves the
modular carry test used in §2. To match its notation, clear the
denominator of $L_{j+r}$ by $2^{j+r}$. Use $p=2^{j+2r}$,
$n=3^v2^j d_j$ and the integer cutoff $\lceil2^{j+r}a\rceil$.
Then $n<p$, the cutoff is at most $p$, and the modulus
is $p2^r$. The probabilistic and asymptotic steps are separate.
