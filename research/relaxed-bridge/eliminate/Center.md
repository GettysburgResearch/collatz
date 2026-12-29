# All comparison clocks near a fixed positive center

**Explore · PROPOSED.** This is a general inverse-path transfer behind
[Weights](Weights.md). The comparison word can be arbitrarily long.
The center is a single positive integer with no return to itself.
There is no assumption that every positive integer reaches 1.

Use $T(x)=x/2$ for even $x$ and $(3x+1)/2$ for odd $x$. An ordinary
ancestor of $n$ is a positive $m$ with $T^L(m)=n$ for some $L\ge0$.
Include the empty path.

## 1. Statement

Fix $t\ge1$ for which $T^L(t)\ne t$ for every $L>0$. Take a finite or
countable list of integer linear forms $g_j x+c_j$. Put $G_j=|g_j|$ and
assume

$$
      3\nmid g_j,\qquad |c_j|\le C_0 G_j,\qquad
      \sum_j G_j^{-1/8}<\infty.                              \tag{1}
$$

Use the component ranks

$$
 Q_j(x)=\frac{(g_jx+c_j)^2}{3^{v_3(g_jx+c_j)}},
$$

with value zero at a vanishing form. This includes the single component
$P$ and the whole infinite dictionary of $R_*$ in [Pareto](Pareto.md).
Fix $K>0$. Take $X\to\infty$, $A\to\infty$, $C\ge0$ integers with
$2^C3^A\le X^{0.005}$, and sample uniformly from

$$
       X\le n<2X,\qquad n\equiv t\pmod{3^A},\qquad
       n\equiv r\pmod{2^C}.                                 \tag{2}
$$

**Theorem.** With relative probability $1-o(1)$, every ancestor path
$T^L(m)=n$ satisfying

$$
           m\le Kn\quad\text{or}\quad Q_j(m)\le Kn^2
                        \text{ for some }j                   \tag{3}
$$

is obtained as follows. Take an ordinary ancestor $x$ of $t$ with

$$
  1\le x\le M_0=\lceil 2Kt+8Kt^2+2C_0+1\rceil,
        \qquad T^L(x)=t.
$$

If its word has $p$ odd departures, the lift has the identical word,
length and odd count, with

$$
                m=x+\alpha(n-t),\qquad \alpha=2^L/3^p.      \tag{4}
$$

Conversely each of these finitely many paths gives a physical lift for
every sufficiently large member of (2), whether or not (3) is satisfied.
The error is uniform in the binary class. The starting list is finite
because a given $x$ can visit $t$ at most once. Identifying every visit
for a particular center may still require separate work.

**Limiting profiles.** For any fixed lift (4), $m/n\to\alpha$.
For any nonempty sublist $J$ of (1),

$$
 \frac{\min_{j\in J}Q_j(m)}{n^2}\ \longrightarrow\
      \alpha^2\min_{j\in J}\frac{G_j^2}{3^{v_3(g_jx+c_j)}}
                   \quad\text{in probability},              \tag{5}
$$

with a zero term at a vanishing form. A finite set of these limits holds
simultaneously. Thus strict comparisons of the limiting coefficients
can be used for ordinary ancestor tests even with an infinite dictionary.
The theorem does not decide a tied comparison from the leading term alone.

## 2. Removing long comparison histories

The sample size is $N=X/(2^C3^A)+O(1)\gg X^{0.995}$. Set
$T_*=\lfloor0.6\log_2X\rfloor$ and $V=100X^{1.006}$. As in
[AllClocks](AllClocks.md), only $O(X^{0.989})$ starts up to $V$ fail
to hit $[1,\lfloor X^{0.98}\rfloor]$ by $T_*$. Also at most
$O_K(X^2/V\sum_j G_j^{-1})$ starts beyond $V$ can satisfy (3).
Indeed $m>V$ precludes the size condition for large $X$. Write
$|g_jm+c_j|=3^i u$ with $u>0$. Then

$$
       u\le 2\sqrt K X3^{-i/2},\qquad
       3^{i/2}\ge G_j V/(4\sqrt K X).
$$

Sum the upper bound on $u$ over such $i$, allowing two signs per
$(j,i,u)$. The convergence follows from (1).

Use the exceptional starts, the possible starts beyond $V$ and all
low starts up to $\lfloor X^{0.98}\rfloor$ as seeds. Every point reached
after $L\ge T_*$ ordinary steps from a start satisfying (3) belongs
to their forward union. Follow each seed until just before its next
positive-time low visit, possibly forever. Above the low interval only
the last $T_*$ positions of a finite segment can be within $T_*$ steps
of such a visit. All other points up to $V$ above the interval are in
the short-fall exceptions. Thus the union contains only
$O(T_*X^{0.994})=o(N)$ possible $n$ in (2).

## 3. Short histories and the positive substitution

Suppose $L<T_*$. Write $p$ for the odd count, $\alpha=2^L3^{-p}$.
The affine offset of the word is at most $(3/2)^L\le X^{0.36}$.
Hence $m=(1-o(1))\alpha n$ and $m\to\infty$ uniformly. Conditions
(3) require respectively

$$
            \alpha\le2K\quad\text{or}\quad
            3^{v_3(g_jm+c_j)}>G_j^2\alpha^2/(4K).             \tag{6}
$$

Only $G_j=O_K(X^2)$ can occur in a successful component since
$Q_j(m)\ge|g_jm+c_j|$ and $m>C_0+1$. By (1) there are
$O_K(X^{1/4})$ such indices. In (2), $u=(n-t)/3^A$ ranges over $N$
consecutive terms of a progression of step $2^C$, so a single class
modulo $3^i$ costs at most $3^{-i}+1/N$. Each congruence used here
comes from a fixed word and at most one index. All rounding errors
together cost $O_K(X^{1/4}2^{T_*}/N)=o(1)$.

### Fewer than $A$ odd inverses

For $p<A$, undo the same path from $t$. Since an odd inverse consumes
at most one power of three from the difference, the substituted path
remains integral. Every legal inverse on positive integers stays positive.
This gives $x$ with $T^L(x)=t$, (4) and $x\le\alpha t$. Conversely,
for any fixed such ancestor path, (4) at $A\ge p$ gives a positive
integer for large $X$, with the correct parity word: the initial
difference is a multiple of $2^L$.

The size case in (6) implies $x\le2Kt$. For the rank case, if
$v_3(g_j x+c_j)<A-p$ then the physical valuation agrees with that at
$x$. Thus

$$
                  G_j^2 x^2/(4Kt^2)< G_j(x+C_0),
$$

which again implies $x\le M_0$. For $x>M_0$, no form vanishes,
and the remaining possibility requires $3^{A-p}\mid g_j x+c_j$.
Since $m=x+2^L3^{A-p}u$, (6) costs at most
$4Kt^2 3^{A-p}/(G_j^2 x^2)$ besides rounding. For the latter estimate,
take the least $i\ge0$ with $3^i>G_j^2\alpha^2/(4K)$. If $i>A-p$
there is just one class of $u$ modulo $3^{i-(A-p)}$. Otherwise the
bound is trivial.

For fixed $x,j$ with $x>M_0$, there is at most one path to $t$ and
therefore at most one $p$. As $A\to\infty$ the divisibility condition
becomes impossible. To sum this pointwise limit it suffices to prove

$$
 \sum_j G_j^{-2}\sum_{x>M_0}x^{-2}
             \sum_{a\ge1:\ 3^a\mid g_j x+c_j}3^a<\infty.     \tag{7}
$$

Indeed, for a fixed index and $3^a\le 2G_j(M_0+C_0)$, the relevant
progression has sum of $x^{-2}$ at most $M_0^{-2}+1/(3^a M_0)$ by
the integral test. Above this cutoff the first $x$ is at least
$3^a/(2G_j)$, so the bound is $(4G_j^2+2G_j)3^{-2a}$. Weighting by
$3^a$ and summing over $a$ gives $O_{M_0,C_0}(G_j)$ in total.
This proves (7) by (1), hence the omitted cases cost $o(1)$.

### At least $A$ odd inverses

Starting at the terminal value, undo exactly $A$ odd inputs with their
intervening even inverses. Stop on the last odd inverse. If this takes
$J$ steps, the same substitution gives

$$
       T^J(x)=t,\qquad \beta=2^J3^{-A}\ge x/t,\qquad
       m'=x+2^J u
$$

at the physical intermediate start $m'$. A fixed $x$ permits only one
such $J$ and only one odd count. **The possible $x$ tend uniformly to
infinity as $A\to\infty$**: among any fixed finite set, each trajectory
has at most one visit to $t$. This argument does not need a bound for
arrival at 1.

For each remaining inverse word of length $l$ and odd count $d$,
$T^l(m)=m'$ and $\alpha=\beta 2^l/3^d$. Its affine identity fixes
one class of $u$ modulo $3^d$. Requiring $3^i\mid g_jm+c_j$ fixes
the class modulo $3^{d+i}$. Thus the size and rank cases in (6) have
respective main costs at most

$$
  \min\{3^{-d},\ 4K^2\cdot3^d/(\beta^2 4^l)\},\qquad
  \min\{3^{-d},\ 4K G_j^{-2}\cdot3^d/(\beta^2 4^l)\}.
$$

In each minimum raise the first term to power $1/3$ and the second to
$2/3$ and multiply. The sum over all binary words of the remaining
factor $3^{d/3}4^{-2l/3}$ converges, since the weight at length $l$
is $((1+3^{1/3})/4^{2/3})^l$. Also $\sum_j G_j^{-4/3}<\infty$.
This bounds the entire cost per substituted $x$ by
$O_{K,t}(x^{-4/3})$ with a constant depending on the list. The tail
tends to zero by the uniform escape of $x$. Restoring the earlier errors
proves the theorem.

## 4. Proof of the limiting profiles

Fix $x$ and its lift. If some $g_j x+c_j=0$ on the sublist, that
component at $m$ has valuation at least $A-p$ for large $A$, giving
limit zero after division by $n^2$. Otherwise write
$h_j=v_3(g_j x+c_j)$. The coefficients $G_j^2/3^{h_j}$ are at least
$G_j/(x+C_0)$, so the minimum is attained on a finite set by (1).
For all $h_j<A-p$ the physical valuation agrees with $h_j$. Moreover
$(g_jm+c_j)/(g_jn)=\alpha+O_{x,t,C_0}(1/n)$ uniformly in $j$.
It remains to exclude a cheaper component among $h_j\ge A-p$.
To compete, a component must be below a fixed multiple of $n^2$ by
the known finite minimizer. As in Section 3 its main cost is bounded
by a constant times

$$
  \sum_{j:\ h_j\ge A-p}\frac{3^{A-p}}{G_j^2}
             \le (x+C_0)\sum_{j:\ h_j\ge A-p}\frac1{G_j}=o(1).
$$

Rounding is negligible as before. This proves (5).

The fixed center and absence of a positive return are essential to
this proof. The argument is an asymptotic statement in (2), with no
claim of a uniform rate as the center varies. It does not convert an
infinite orbit question into a finite search for arbitrary centers.
