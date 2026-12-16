# Moving common divisors, fixed primes and intervening minima

**PROPOSED.** This uses the fixed-dimensional rational
[p-adic Subspace Theorem, Theorem 9.2][S] as in [Charge](CHARGE.md).
There is no algebraicity assumption on a corrected real height. The
estimate is ineffective. It applies both to one fixed escape and to
varying finite positive trajectories. It allows an arbitrary common
divisor in addition to separate observations at any fixed odd primes.

Use shortcut dates, natural logarithms and
$$
 2x_{t+1}=3^{u_t}x_t+u_t,\qquad u_t=x_t\bmod2,\qquad
 q_t=\sum_{j<t}u_j,\qquad g_t=3^{q_t}/2^t,\qquad H_t=x_t/g_t.
$$
Fix a nonempty finite set $P$ of **odd** primes, possibly including three.
Write $z_P=\prod_{p\in P}p^{v_p(z)}$ and $z_{P^c}=z/z_P$ for
positive integers $z$.

## 1. A real minimum between each two observations

Suppose $N\to\infty$, $\log x_0=O(N)$, and mark a bounded number of
odd states, $r\ge1$, at $0\le s_1<\cdots<s_r\le N$. Write $X_i=x_{s_i}$ and
$m_i=\min_{s_{i-1}\le t\le s_i}x_t$ for $2\le i\le r$. Remove the
fixed primes, then the full remaining common divisor
$D=\gcd_{1\le i\le r}(X_i)_{P^c}$. This divisor can involve
arbitrarily large primes. Then
$$
 \boxed{\qquad \sum_{i=2}^r\log m_i
       \ \le\ \sum_{i=1}^r\log\frac{(X_i)_{P^c}}{D}+o(N).\qquad}           \tag{1}
$$
For example, if all the intervening states stay above $Y$, the part
of the product of the marked states outside $P$ is at least
$D^r Y^{r-1}\exp(-o(N))$. Between two exponentially large odd states
whose two remaining quotients both have log size $o(N)$ the orbit must
visit a state of log size $o(N)$. This last statement does not require
any speed hypothesis.

Here is a version with separate tests at each prime. Use arbitrary
shortcut dates $s_i$, including even states. Allow a possibly different
integer $a_{p,i}$ at each prime and date, subject only to
$$
             x_{s_i}-a_{p,i}\ \text{odd},\qquad
             \max_{p,i}\log(1+|a_{p,i}|)=o(N).
$$
Zero shifts are allowed at the odd states. Use any $D\ge1$ coprime to
every prime in $P$ and dividing every shifted state $X_i-a_{p,i}$.
In particular $D$ is odd. Then
$$
 \boxed{\quad r\log D+\sum_{i=1}^r\sum_{p\in P}v_p(X_i-a_{p,i})\log p
       \ \le\ \log X_1+
           \sum_{i=2}^r\log\frac{g_{s_i}}
              {\min_{s_{i-1}\le t\le s_i} g_t}+o(N).\quad}       \tag{2}
$$
In particular one can maximize the order at each prime separately
over its allowed shifts, with $D=1$ if desired. The gain ratio on the right is at most
$X_i/m_i$, because $H_t$ is nondecreasing. Taking zero shifts gives
(1). The height bound on the shifts concerns the shifts themselves,
regardless of how they were selected.

**Selecting all the large orders.** For any fixed $\delta>0$, one
can mark **every** date $t\le N$ with
$v_p(x_t-a_{p,t})\log p\ge\delta N$ for at least one $p\in P$,
using the same parity and uniform height restrictions. There are
only boundedly many such dates, as proved below. One can include
any bounded number of additional observations.

**Comparison.** [rStation 138, §§1–2, (10)–(13)](https://rstation.ai/problems/collatz/papers/138)
already uses the unshifted prime-power separation and proves much
broader counting results, including prime pools chosen after sampling.
Here the pool is fixed. The new issue addressed by (1)–(2) is the
combined weight even on isolated dates observed at different primes,
together with a moving common divisor, measured against the actual
intervening minima. See also the rank
and visit results in [rStation 137](https://rstation.ai/problems/collatz/papers/137).
No priority claim is made.

## 2. Separation at a prime

On $s<t$ write $h=t-s$, $d=q_t-q_s$. The integer intercept is
$$
 2^h x_t=3^d x_s+B,\qquad 0\le B\le3^h-2^h ,
$$
by induction. If the two shifted orders at a common $p$ both have
log size at least $\delta N$, then
$$
             3^d a_{p,s}+B-2^h a_{p,t}                          \tag{3}
$$
is divisible by $p^{\lceil\delta N/\log p\rceil}$. Here shifts are
indexed by date. This integer cannot vanish. Otherwise the same
multipliers $2^h,3^d$ would equate two odd shifted states, impossible
at two. Its absolute value is at most $3^h\exp(o(N))$. In particular
$h\ge(\delta N-o(N))/\log3$. This proves the asserted bounded count,
including when the shifts are selected separately to maximize orders.
The same argument with $D$ in place of the prime power shows that all
marked dates are separated by $\gg N$ if $\log D\gg N$.

## 3. Combining the primes on one rational space

For (2) restart at $s_1$, relabelling it zero, so $g_{s_1}=1$
and $x_0=X_1$. All the gain ratios are unchanged. Use one rational
vector with coordinates
$$
                   w_{p,i}=(X_i-a_{p,i})/(D g_{s_i}).
$$
It records the shifted observations with their actual clock factors.
Assume (2) fails by at least $cN$ on some sequence for a fixed $c>0$.
Fix $r$ and pass to limits of each of the finitely many normalized
orders $N^{-1}v_p(X_i-a_{p,i})\log p$ and of $N^{-1}\log D$.
They are bounded since
$x_t\le2^t x_0$. Choose a rational linear space $V$ of least dimension
containing the vectors infinitely often, then restrict to those
vectors. Its dimension $d$ is positive.

For each $p$, restrict to $V$ the coordinate forms $w_{p,i}$ for which
that normalized order has **positive** limit. These forms are linearly
independent. Indeed their dates are separated by $\gg N$ by (3).
The exact binary orders of their values are $s_i$. In any fixed
nonzero rational combination the term of earliest date would
therefore have strictly smallest binary order eventually. The
combination cannot vanish.

If the limit of $N^{-1}\log D$ is positive, the same binary argument
gives independence on selecting one coordinate per date. Also all
shifts at one date agree eventually, since any two differ by a
multiple of $D$ of absolute value $\exp(o(N))$ or zero. Thus
$d=r$ in this case. In all cases $d\log D=r\log D+o(N)$.

At each $p\in P$ extend these forms to a basis of $V^*$ by other
coordinate forms, even if those other coordinates carry different
prime labels. If $3\notin P$ choose any coordinate basis at three.
Denote the basis used at three by $I$, ordered by nondecreasing date.
Use this **same** $I$ at two. For every coordinate of date $s_i$
the product of its absolute values at two and three is
$g_{s_i}3^{-v_3((X_i-a_{p,i})/D)}$. At each remaining prime of $P$ all
coordinates are integral, as their denominators use only three.
The factor $D$ is a unit at every requested prime.
Consequently the product over the finite places is bounded above by
$$
     \exp(-W+o(N))\prod_{k\in I}g_{t_k},\qquad
     W=\sum_{i=1}^r\sum_{p\in P}v_p(X_i-a_{p,i})\log p ,
$$
where $t_k$ denotes the date of coordinate $k$. Every positive-limit
order is included at its own prime and the other requested orders total
$o(N)$.

At infinity take the first coordinate of $I$ and the differences
of consecutive coordinates in $I$. These again form a fixed basis.
Start the list of dates with a dummy previous date zero. Since
$H_{t+1}-H_t=u_t/(3g_t)$, the product at infinity is at most
$$
   D^{-d}X_1\exp(o(N))\prod_{k\in I}
          \left(\min_{t_{\rm prev}\le t\le t_k}g_t\right)^{-1}.
$$
The error includes the shifts and the length $N$. Repeated dates
are harmless. Inserting a missing date $v$ in a gap $[a,b]$ cannot
decrease the product of the gain ratios, because
$$
 \frac{g_b}{\min_{[a,b]}g}
 \ \le\ \frac{g_v}{\min_{[a,v]}g}\frac{g_b}{\min_{[v,b]}g}.
$$
Appending further dates also cannot decrease it. Thus the full
product on the chosen bases is at most $\exp(-cN+o(N))$.

Identify $V$ with $\mathbb Q^d$ using $I$. All bases are fixed on
a subsequence. Multiplying by $3^N$ makes the vector integral and
leaves the product unchanged. The log of its maximum norm is $O(N)$.
In dimension one the integer product formula gives a contradiction.
In higher dimension [Evertse, Theorem 9.2][S] places the resulting
vectors in finitely many proper rational subspaces, contrary to the
minimal choice of $V$. This proves (2).

## 4. The reciprocal observation and a moving lcm

For the same odd states as in §1 let $L=\operatorname{lcm}(X_1,\ldots,X_r)$.
There is also the inequality in the other direction of divisibility
$$
 \boxed{\qquad \sum_{i=2}^r\log m_i
         \ \le\ \sum_{i=1}^r\log\frac L{X_i}+o(N).\qquad}           \tag{4}
$$
If the gaps between the selected dates tend to infinity, one can
even replace $L/X_i$ by $(L/X_i)_{P^c}$ in this formula.

In that case put $v_i=L/H_{s_i}=g_{s_i}(L/X_i)$.
All coordinates have binary order $-s_i$ because $L/X_i$ is odd.
Thus no fixed nonzero rational linear relation can hold infinitely
often, by taking the last date in its support. At two, three and all
other primes of $P$ take coordinate forms. Their product is exactly
$$
                     \prod_i g_{s_i}^{-1}(L/X_i)_P^{-1}
$$
with three included in $P$ for this calculation. Enlarging $P$ by
three if needed only strengthens the claim. At infinity take $v_r$
and all consecutive differences. Since
$$
 0\le v_{i-1}-v_i
     =v_{i-1}\frac{H_{s_i}-H_{s_{i-1}}}{H_{s_i}}
     \le v_{i-1}\frac N{3m_i},
$$
the full product is at most
$$
        (N+1)^r\prod_i(L/X_i)_{P^c}\prod_{i=2}^r m_i^{-1}.
$$
Multiplication by $2^N$ makes the vector integral, with log height
$O(N)$ since $r$ is bounded. A violation by $cN$ forces a fixed
linear relation on a subsequence by the same theorem, impossible.

For (4) with arbitrary dates, pass to a subsequence on which each
gap is bounded or tends to infinity. Group consecutive dates joined
by bounded gaps. Retain the first date of each group and apply the
preceding argument with the same $L$, which need only be a common
multiple of log size $O(N)$. The omitted dates change the log
minimum connecting consecutive groups by at most $O(1)$ because
each step changes log size by at most $\log 2$. For every omitted
date $s_i$, the gcd of $X_{i-1},X_i$ divides the bounded **nonzero**
intercept of §2, since the initial state is odd. Thus
$L/X_i\ge X_{i-1}/\gcd(X_{i-1},X_i)\gg m_i$.
Adding these inequalities proves (4) without any gap hypothesis.

Together (1) and (4) imply
$$
                \frac r2\log(L/D)
                   \ \ge\ \sum_{i=2}^r\log m_i-o(N).
$$
Both estimates concern the same list of observations. The extra
fixed-prime removals are not needed in this last consequence.

## 5. How sparse are the dates on one escape?

Assume a fixed positive escape has $\log x_t=\lambda t+o(t)$,
$\lambda>0$, in shortcut time. By [Edge §2](EDGE.md),
$\log g_t=\lambda t+o(t)$ as well. Thus the right side of (2)
is $\lambda s_r+o(N)$ uniformly on bounded lists of dates. In
particular the sum of all the large orders specified in §1 is at
most $(\lambda+o(1))N$.

For $0<\alpha<1$ let $A_\alpha$ consist of dates with odd $x_t$
and $(x_t)_P\ge x_t^\alpha$. Then
$$
 \limsup_{N\to\infty}
     \frac{\#(A_\alpha\cap[1,N])}{\log N}
                     \le \frac{1}{-\log(1-\alpha)}.               \tag{5}
$$
Moreover along any increasing sequence of odd-state dates $t_j$
with $\log(x_{t_j})_{P^c}=o(t_j)$ one has
$t_{j+1}/t_j\to\infty$.

For (5), on each interval $(N/2,N]$ the number of qualifying dates
is bounded uniformly by §2, since one prime must carry a positive
fraction of $N$ in log order. For any fixed $\eta>0$ sum (2) on
the resulting bounded list in $[\eta N,N]$. This gives
$\alpha\sum t\le N+o(N)$ on the list. The smaller dates contribute
$O(\eta N)$ to the sum by the dyadic count, so the same inequality
holds through $N$ by letting $\eta$ decrease to zero. For an infinite
list write its positive dates as $b_j$ and $U_j=\sum_{k\le j} b_k$.
Then $\alpha U_j\le b_j+o(b_j)$, whence
$U_{j-1}/U_j\le1-\alpha+o(1)$. This gives (5). The final assertion
also follows directly from (1) for consecutive selected dates,
since bounded ratios would put the whole intervening minimum at
positive exponential scale.

More generally, that last assertion only needs
$\liminf_t t^{-1}\log x_t>0$. Without any speed hypothesis, (1) still
forces a deep intermediate return measured on the scale of the
logarithmic height and the elapsed time.

**Limitation.** The comparison gives no contradiction if most of
the factors at each large state are new and escape every fixed set
of primes. The bases at the finite places must be taken on one
fixed-dimensional space. There is no uniform conclusion here when
$P$ or the number of selected dates grows with $N$.

[check_minima.py](check_minima.py) verifies the finite intercept, local
absolute values and gap comparisons. It does not test the asymptotic
Subspace Theorem step.

[S]: https://pub.math.leidenuniv.nl/~evertsejh/dio17-9.pdf
