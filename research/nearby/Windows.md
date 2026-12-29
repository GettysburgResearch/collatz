# How many paths are left from a whole interval?

**PROPOSED** using [Chambers](Chambers.md), [Reading §1](../one-even/Reading.md)
and the inverse-row input of [Records](../one-even/Records.md).
The conclusions in §1 concern random low bits, those in §2 ordinary
positive integers. All joins are synchronous for the shortcut
$T(x)=(3^e x+e)/2$, $e=x\bmod2$.

## 1. A bound for a growing interval

Let $X$ have fair low binary bits. Start the arms $X+j$ for **every**
integer $|j|\le S$, with $S\ge1$, all with grade zero.
Let $K_n$ denote the number of distinct affine expressions in the
unread quotient after $n$ dates. Write $L=1+\log(1+S)$.
For fixed $r\ge2$, $s_r=r(r-1)/4$, $0<\beta<s_r$ and any $\eta>0$,
$$
              \Pr(K_n\ge r)
                 \ll_{r,\beta,\eta} L^\eta(L^2/n)^\beta .          \tag{1}
$$
The exponent of $L$ includes a small loss. The number of starting
integers itself need not be polynomial in $n$.

### Burn-in and moments

At date $t$ keep one representative per distinct affine expression.
For any fixed integer $q\ge1$ choose $0<\tau<1/q$. With the common center
and residuals $B$ of Chambers, let $Z_t$ sum $1+|B|^\tau$ over
these representatives. Then
$$
          \|Z_{t+1}\|_q\le\rho\|Z_t\|_q+C_q(1+t),\qquad \rho<1.
$$
Indeed apply conditional Minkowski to the new weights, dropping
duplicates only decreases their sum. The conditional $q$-norm of a
single new weight is at most $C+\rho_0|B|^\tau$, where
$\rho_0^q=(1+3^{q\tau})/(2\cdot 2^{q\tau})<1$ by strict convexity
in the exponent. Absorb the constant for large residuals, increasing
$\rho_0$ to some $\rho<1$. At each fixed grade the remaining bounded
residuals are separated by at least one, so their total cost is bounded.
There are at most $t+1$ grades. Taking the unconditional norm proves
the display. Since $\log Z_0=O_q(L)$, after $t_0=\lceil C_q L\rceil$
we have $\mathbb E K_{t_0}^q\ll_q L^q$.

### A first bound for tuples

For each $r$ let $W_{r,m}$ be the sum, over unordered $r$-subsets of
the distinct expressions at date $m$, of
$(1+\text{grade spread}/\sqrt m)^p$ with $p\ge2s_r$ fixed.
For $m\ge C_0 L^2$ one has
$$
        \mathbb E W_{r,m}\ll L^r(L^2/m)^\beta .                    \tag{2}
$$
Start at $m_0=\lceil C_0 L^2\rceil$ after the burn-in for $q=r$.
Given the information at $t_0$, each old representative has a
binomial count of later increments, and the spread at $t_0$ is
$O_r(L)$. Thus the conditional expected weight at $m_0$ of any
tuple of these representatives is bounded, even if joins are ignored.
Every distinct terminal tuple descends from at least one such tuple
without an internal join. This proves the starting bound.

For $m\ge m_0$ the probability that **any** initial arm has
$|B(m)|>\exp(C\sqrt m)$ is at most
$O(\exp(C_1 L-C\sqrt m/2))$ by Chambers (3). The deterministic
weight sum is at most $(2S+1)^r(1+\sqrt m)^p$. Choose $C$ sufficiently
large that even after multiplication by this bound, or the one at
$Am$ for fixed $A$, the exception costs $O_A(e^{-c\sqrt m})$.
Use Chambers (6) on each old tuple on the complementary event.
Conditional on the observed data it applies to that tuple alone,
even when other representatives are present. We obtain
$$
      \mathbb E W_{r,Am}\le A^{-\beta}\mathbb E W_{r,m}
                                 +O_A(e^{-c\sqrt m}).
$$
Here $A$ is chosen after $C$, and $C_0$ can be increased after $A$.
Iterating proves (2) at geometric scales. For an intermediate date
use the previous scale and the bounded conditional moments of
centered grade increments divided by the square root of the previous
scale, with constants depending on $A$.

### Removing the factor for the number of tuples

Fix a small $\delta>0$ and take $m_1=\lceil C_2 L^{2+\delta}\rceil$.
Choose an integer $q\ge 2r$ so large that $\delta s_q>q$ and apply
(2) with tuple size $q$ and exponent between $q/\delta$ and $s_q$.
This gives $\mathbb E \binom{K_{m_1}}q\ll1$, hence
$\mathbb E K_{m_1}^{2r}\ll1$. Enlarge $C_2$ to cover all starting
thresholds in these applications.

The maximum grade spread at $m_1$, divided by $\sqrt{m_1}$, has
$2p$-moment $O_p((1+\log L)^p)$. Indeed after burn-in use the
marginal binomial tails and a union bound over the then-present
arms, whose number has expectation $O(L)$. The earlier spread
contributes only $O(1)$. Integrate the tail
$\min(1,CL e^{-c u^2})$ for the normalized maximum after this shift.
Cauchy–Schwarz now gives
$\mathbb E W_{r,m_1}\ll(1+\log L)^{p/2}$.
Restart the geometric argument at $m_1$ for the desired $r,\beta$.
This gives (1) by choosing $\delta\beta<\eta$ and absorbing logarithms.
For $n<m_1$ the probability bound is trivial with a larger constant.

## 2. What happens at every high state along an ordinary path

For fixed $r\ge3$ and
$$
           0<\theta<\tfrac12-\frac1{2s_r},
$$
write $k(w)=\lfloor\log_2 w\rfloor$ and $S(w)=\lfloor2^{k(w)^\theta}\rfloor$.
Call $w$ bad if
$$
  \#\{T^{\lfloor k(w)/4\rfloor}(w+j): |j|\le S(w)\}\ge r .        \tag{3}
$$
Only high positive states are used. Then
$$
 \lim_{R\to\infty}\overline d\{x:\ \text{some bad }w=T^i x>R
     \text{ occurs before first entry in }[1,R]\}=0 .              \tag{4}
$$
Here $\overline d$ is upper natural density. If the first entry does
not occur, the assertion examines the whole forward orbit. In fact
the upper density is $O((\log R)^{1-a})$ for each fixed
$1<a<(1-2\theta)s_r$.

To prove this, take the last strict record $y$ at or before the sighting
as in [Records](../one-even/Records.md), using score $11t-20Q_t$
where $Q_t$ is the number of odd departures. Write $k=k(y)$ and
$w=T^j y$ before the next strict record. For $y$ uniform in the
octave, the probability of no new record through $\lfloor k/4\rfloor$
is exponentially small. For earlier $j$, whether $j$ is before the
next record depends only on the first $j$ bits and has probability
$O(e^{-cj})$. Conditional on them $w$ has uniform low $k-j$ bits
because its slope in the unread source is odd. Also
$3k/4-O(1)\le k(w)\le5k/4+O(1)$. Enlarge the window to radius
$\lceil2^{(2k)^\theta}\rceil$, and allow only $\lfloor k/8\rfloor$
steps to join. A failure in (3) requires at least $r$ distinct
expressions for this larger, earlier test. Apply (1) with $\beta$
near $s_r$ and $\eta$ small. Summing in $j$ bounds the fraction of
record candidates permitting such a sighting by $O(k^{-a})$.

The record upper bound [Records (1)](../one-even/Records.md) thus
charges the harmonic probability of any such occurrence by
$O(\sum_{k\ge\lfloor\log_2 R\rfloor} k^{-a})$. At high units the
lower bound there transfers this to upper octave fractions since
the event persists on entering at a record, with all earlier states
larger. For general starts with fixed $v_2(x)=j$, the state just
after the first odd departure is $3l+2$ for $x=2^j(2l+1)$.
Apply the unit estimate there, as in Records §3. The finitely many
earlier states, including the first odd state, have vanishing bad
fraction by (1) directly on each octave, restricting to odd parts
at cost at most a factor two. Finally discard the geometric tail in
$j$. This proves (4).

For $r=3$ one may take any $\theta<1/6$. Thus, with the quantifiers
of (4), every one of these large windows along the ordinary path
contracts to **at most two actual states at a common date**. The
statement is independent of any choice of labels or targets. For
any fixed finite partition invariant above a cutoff, at most two
of its classes are represented there, since throughout the
comparison all true paths are above the cutoff. One may also use
the partition by all-time ordinary merger components. This does
not imply two components globally. Which second path survives can
vary as one moves down the original trajectory.
