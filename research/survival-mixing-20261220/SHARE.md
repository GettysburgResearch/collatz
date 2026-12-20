# A positive share of survivors have adjacent winners

**PROPOSED written theorem.** This strengthens [Pairs](PAIRS.md) to the order of the entire survivor population, including a small proportional extension beyond the binary input length. The key change is a fixed initial run, using [Floor](FLOOR.md) to control the sum along every incoming path. A second signed comparison excludes shorter incoming clocks.

## 1. Result

Use the shortcut $T$, odd return $S$, cumulative shortcut clock $A_l$, odd units and fixed-odd-depth intercept optimization of [Pairs §1](PAIRS.md). Thus a winner minimizes $z/2^{A_l(z)}$ over odd units reaching the given endpoint in exactly $l$ odd returns. Take $m=n+k$. For some absolute $\delta,c>0$, for all sufficiently large $n$ and all integers $0\le k\le\delta n$, at least
$$
                        c\,2^{-k} M_m
          \quad\text{where}\quad M_m=2^{Hm}(1+m)^{-3/2}           \tag{1}
$$
distinct integers $1<y<2^n$ have **all** these properties.

* $y\equiv5\bmod9$, $v_2(3y+1)=1$, and its first odd unit predecessor is $P(y)=(8y-1)/3>y$.
* $T^i y>y$ for $1\le i\le m$. At every $0\le i\le m$, no positive $z<y$ reaches $T^i y$ in $j\le i$ shortcut steps.
* At every odd depth $l$ with $A_l(y)\le m$, both $y$ at depth $l$ and $P(y)$ at depth $l+1$ win at $S^l y$.

Since [Relative](RELATIVE.md) gives $|G(m;n)|\asymp 2^{-k}M_m$, this is a **positive proportion** of the strict survivors. The proportion might be very small. We make no claim of an effective threshold, a limiting proportion or an infinite winning pair. The deadline in the second bullet is sharp. The smaller integer $(2y-1)/3$ is an odd multiple of three and reaches $y$ in one step. Hence these $y$ are all **outside** the unrestricted least-ancestor population $A(m;n)$.

## 2. The deterministic argument with a reciprocal sum

Fix a large integer $D$ and then choose an integer $r$ sufficiently large in terms of $D$. We hold both fixed as the horizon tends to infinity. Write
$$
  x=2^r u-1,\qquad a=T^r x=3^r u-1,\qquad
  Y=T^m a,\qquad q=Q_m(a),\qquad A_0=(3/2)^r x .
$$
Suppose $x$ is sufficiently large in terms of $D,r$, and that
$$
      \min\{z>0:T^l z=Y\}\ \ge\
               A_0(1+\min(l,m-l))^2/D\qquad(0\le l\le m).        \tag{2}
$$
In particular $A_0/D>x$. For any $W>0$ with $T^m W=Y$ the $m$-step intercept $\mathcal R(W)$ in $Y=2^{\lambda Q_m(W)-m}(W+\mathcal R(W))$ satisfies
$$
  0\le\mathcal R(W)/W
    \le \exp(4D/(3A_0))-1\le 3D/A_0 .                            \tag{3}
$$
Indeed each odd logarithmic correction is bounded in natural log by $1/(3T^i W)$ and the sum of the reciprocal bounds in (2) is at most $4D/A_0$.

Use the successful deletions of [Pairs §2](PAIRS.md). Among $0\le h\le r$ take the largest for which
$$
 y=x_h=2^{r-h}u-1>0,\qquad a_h=3^{r-h}u-1,\quad
 T^m a_h=Y,\qquad Q_m(a_h)=q+h .
$$
Zero is successful. Put $R=r-h$. Then $3^h\le 2D$ by $a_h\ge A_0/D$ and $a+1\le2A_0$. Thus $R$ is large, and $y$ grows strictly through $R+m$ by the first $R$ odd steps and (2).

### 2a. Intercept optimization

We claim that [Pairs (4)](PAIRS.md) is impossible here too. If a competitor $w$ at time $R+m$ has count $r+q-j$ and $w<3^j y$, $j\ge0$, set $W=T^R w$, $v=3^j(y+1)-w>3^j$ and let $b$ count the initial $R$ even departures of $w$. As in Pairs, let $d=b-j$ and $v_R=-T^R(-v)$. Then
$$
 3^d W=a_h+1-3^d v_R,\qquad
 3^d v_R=1-\mathcal R(a_h)+3^d\mathcal R(W)
                         \le1+6D
$$
by (3). The lower bound if $-v$ never reaches $-1$ through date $R$ is strictly greater than $(4/3)^R$ by [Pairs §2](PAIRS.md), impossible by the choice of $r$. Otherwise $v_R=1$ and $2^b\ge v>3^j$ implies $d>0$. Thus $W=a_{h+d}$ with the required extra count, contradicting maximality.

When $y\equiv5\bmod9$, [Pairs §3](PAIRS.md) now gives both winners at every stated depth. Its proof needs just the exclusion just proved, $R\ge2$, and the lower bound $A_0/D>y$ through all incoming times $\le m$.

### 2b. Excluding every arrival by the same deadline

Suppose $0<z<y$ arrives at $Y$ in at most $R+m$ steps. By (2) it uses $m+t$ steps with $1\le t\le R$. Set $W=T^t z$, $b=t-Q_t(z)$ and
$$
                 d=Q_m(W)-Q_m(a_h).
$$
The common endpoint and (3) imply
$$
    3^d(W+\mathcal R(W))=a_h+\mathcal R(a_h),\qquad
       |a_h+1-3^d W|\le 1+15D ,\qquad 3^d\le3D.                  \tag{4}
$$
Indeed $a_h\le2A_0$, $\mathcal R(a_h)\le6D$, $3^d W\le 3A_0$, $W\ge A_0/D$. Since $t\le R$ is bounded independently of $x$, $W\le(3/2)^t3^{-b}(y+O_r(1))$, while $a_h+1=(3/2)^R(y+1)$. Thus
$$
        3^{b-d}(3/2)^{R-t}\le1+O_{D,r}(1/y).
$$
For large $y$ this forces $b\le d$ and if $d=0$ also $t=R$, $b=0$. In particular both $b,d$ are bounded in terms of $D$ alone. The case $d=0$ is already excluded by §2a with $j=0$.

For $d>0$ define, from $i_*=\max(0,t-R+d)$ through $t$,
$$
     V_i=\frac{2^{t-i}(a_h+1)}{3^{d+Q_t(z)-Q_i(z)}}-T^i z .
$$
The first term is integral since $a_h+1=3^R u$ and $d+t-i\le R$. It is even before $t$. Consequently $V_i$ has the same parity as $T^i z$ for $i<t$, and
$$
      V_{i+1}=
       \begin{cases}
          V_i/2 & V_i\ \text{even},\\
          (3V_i-1)/2 & V_i\ \text{odd}.
       \end{cases}                                               \tag{5}
$$
There are at most $b$ even steps. The length $t-i_*$ tends to infinity with $r$ uniformly for large $x$ at fixed $D$: the inequality above gives $(3/2)^{R-t}\le 2\cdot 3^d$ and $i_*\le d$. The value zero at entry would force every step even, impossible. A negative initial integer, or a positive one never reaching 1, has final absolute value at least $(4/3)^{t-i_*-b}2^{-b}$ by (5), contradicting (4) for sufficiently large fixed $r$. Thus $V_t=1$. It follows that $W=(a_h+1)/3^d-1=a_{h+d}$ and $Q_m(W)=q+h+d$, another successful deletion. This contradiction proves the deadline exclusion. Any earlier meeting with $j\le i$ would extend to such an arrival by following $y$ to $Y$.

## 3. Counting with fixed overhead

Take $N=m+r$ and the population of [Floor §1](FLOOR.md) with $r$ leading ones followed by a positive word of length $m$. We first work below $2^N$ and then impose $k+r$ leading zero bits, giving $x<2^n$. Write $Z$ for the pair record at length $N$. Restrict the population to records on which all pair starts in the hidden interval have score above two **relative to the end of the forced ones**. Positivity of the suffix is then fully visible. The omitted proportion is $o(1)$ on both populations by Floor §4.

The largest successful deletion can be read from the initial parity segment, outside an exceptional set of vanishing proportion even within the leading cell. To see this, compare $a$ with $3^{-h}(a+1)-1$ for each $0\le h\le r$. Success is fusion by time $m$ in the terminology of [Ancestors §4](ANCESTORS.md), since equality and the prescribed count give gap and translation zero. The condition $x_h>0$ holds for all large $x$, the small excluded cases being negligible. Use the second assertion there on a buffer of length $\lfloor N/8\rfloor$ after date $r$ under independent tilted input. The exceptional tests readable in the buffer cost arbitrarily small polynomial probability relative to the leading cell by Ancestors (3) with later bands. The exponential remainder is negligible upon restricting $\delta$. Conversion to positive-word counting and then the restriction to fixed $r$ cost only a polynomial and a constant depending on $r$. Therefore the maximum $\widehat h$ from the buffer is $Z$-measurable and equals $h$ with the required accuracy.

Impose
$$
                      x+1\equiv6\cdot2^{\widehat h}\pmod9 .
$$
By [Relative (1)](RELATIVE.md) applied to the visible population, simultaneously with the leading cell this retains a fraction $1/9+o(1)$ of it. With the correct deletion, $y+1=(x+1)/2^h\equiv6\bmod9$. By Floor (9), choose $D$ large enough **independently of fixed $r$** to discard less than $1/30$ of the population for failure of (2), then $r$ sufficiently large for §2. The independence of the leading constant from $r$ follows from (1) in Floor, the absolute positive-word count at length $m$, and the transfer at fixed $r$ with an error tending to zero. All choices precede taking $n$ large. Remove also the negligible bounded launches.

We keep $\gg_{D,r} 2^{-(k+r)} M_m$ distinct $x$. Each $y$ arises at most $r+1$ times since $x=2^h(y+1)-1$. The path from $y$ lasts $R+m\ge m$ to the tested endpoint. This proves (1). The indicated range of $k$ is obtained by choosing $\delta$ small enough that $k+r$ fits every required leading precision for large $n$.

The proof uses the finite winner criteria from [PR 250](https://github.com/GettysburgResearch/collatz/pull/250) and [PR 251](https://github.com/GettysburgResearch/collatz/pull/251) via the pinned sources in Pairs and the deadline comparison above. It uses no asymptotic lower bound for least ancestors. In particular finite simultaneous winners and the unlimited ancestor condition need to be distinguished even at the level of positive proportions.
