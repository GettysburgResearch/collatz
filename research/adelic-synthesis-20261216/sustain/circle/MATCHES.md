# A common time limit for parity words at bounded Hamming distance

**PROPOSED.** The argument uses the classical rational $S$-adic Subspace
Theorem. It is ineffective. No claim of universal descent is made.

Write $T(z)=(3^{u}z+u)/2$ for positive integers, $u=z\bmod 2$. All
logarithms in this note are to base two. Put $\gamma=\log 3$ and
$a=\gamma-1$. For $x_t=T^t(x_0)$ and $y_t=T^t(y_0)$ let
$$
  D_N=\#\{0\le t<N:\ (x_t\bmod 2)\ne(y_t\bmod 2)\},\qquad
  B=\max(x_0,y_0),\quad E=\max(x_N,y_N).
$$

## 1. Statement

Suppose $N\to\infty$, $x_N\ne y_N$ and $D_N=O(1)$. Then
$$
 \boxed{\quad (2-\gamma)N\le 2\log B+o(N),\qquad
     N\le(\gamma+1)\log B+(\gamma-1)\log E+o(N).\quad}       \tag{1}
$$
Thus for every $\eta>0$, any two launches at most $X$ which have
**not merged** after
$\lceil(2/(2-\gamma)+\eta)\log X\rceil$ steps must disagree in an
unbounded number of bits, uniformly as $X\to\infty$. Here
$2/(2-\gamma)<4.82$. There is no upper restriction on intervening
heights or endpoints. If the endpoints too are at most $X$, the
constant can be replaced by $2\gamma<3.17$.

For comparison, a single common prefix gives at most $\log B$ bits
by elementary divisibility. Restarting that argument after each
disagreement gives a constant growing with the number of disagreements.
Both constants in (1) are independent of that number when it is bounded.
The threshold for the asymptotic conclusion can depend on the bound.

**Cycle application.** For primitive shortcut cycles with lengths
$M\to\infty$ and maximum at most $M^A$, $A>0$ fixed, the distance of
the parity word from **every nonidentity cyclic shift** is uniformly
$$
                            \omega(M/\log M).                    \tag{2}
$$
Indeed use all circular windows of length
$N=\lceil(2\gamma+1)A\log M\rceil$. The states at corresponding
dates of the two shifted words differ by primitivity, so (1) forces
the minimum number of disagreements per window to tend to infinity.
Each disagreement is counted $N$ times. In particular the distance to
any binary word invariant under a nonidentity shift has the same lower
order, by the triangle inequality. The result still admits random-looking
cycle words.

There is a version without a restriction on the maximum. Fix $A,\rho>0$.
If a lag $h$ has at least $\rho M$ dates with
$x_t,x_{t+h}\le M^A$, the first bound of (1) gives (2) for this lag by
using just those launches and $N=\lceil 5 A\log M\rceil$. If one only
knows that $\rho M$ dates are at most $M^A$, (2) follows for all lags
of order at least $J=\lceil 2/\rho\rceil$. Indeed among $J$ translates
of that set by $0,h,\ldots,(J-1)h$, the sum of sizes is at least $2M$.
Some pair has intersection at least $M/\binom J2$, by counting excess
memberships. Its difference lag $j h$ is nonzero, and its distance is
at most $j$ times the distance for $h$.

## 2. Recording whole matching runs

Write $u_t=x_t\bmod2$, $v_t=y_t\bmod2$ and
$$
 P_t=\sum_{s<t}u_s,\quad Q_t=\sum_{s<t}v_s,\quad h_t=Q_t-P_t,
 \quad A_t=2^t3^{-P_t},\quad
 Z(t)=\big(A_t x_t,2^t3^{-Q_t}y_t\big).
$$
The change $Z(t+1)-Z(t)$ equals $(A_t/3)(u_t,3^{-h_t}v_t)$.
For now suppose $|h_t|\le K$ for fixed $K$ throughout. This follows
from $D_N\le K$ but also holds in some much denser mismatch regimes.

Fix $\delta>0$ and take any collection of maximal matching runs
$[s_j,e_j)$ in $[0,N)$ of lengths $\ell_j\ge\delta N$, ordered by time.
Their number $r\le1/\delta$ is bounded. Put
$$
     b_j=(1,-3^{h_{s_j}}),\qquad
     w_j=A_{s_j}(x_{s_j}-y_{s_j}).
$$
For every $s_j\le t\le e_j$, **including the end**,
$$
                           w_j=b_j\cdot Z(t).                    \tag{3}
$$
Both trajectories use the same branches throughout the run, so
the additive terms cancel and the normalized difference is constant.
The $w_j$ are nonzero since the endpoints differ. Each is integral
away from three, and
$$
 v_2(w_j)\ge e_j\ \text{with equality if }e_j<N,\qquad
              |w_j|_2|w_j|_3\le 2^{-\ell_j}/A_{s_j}.              \tag{4}
$$
In fact the first differing bit is precisely the binary order of the
integer difference at the start of a run, when that bit is observed.
Distinct $w_j$ have binary orders separated by at least $\delta N$.

## 3. Real forms using the latest available observations

For each $j$, if $b_j$ is independent of the earlier rows, take
$L_j(w)=w_j$, $m_j=0$. There are at most two such indices. Otherwise
let $i$ be the **largest** index less than $j$ such that
$b_j$ is in the span of $b_i,\ldots,b_{j-1}$. Write
$b_j=\sum_{k=i}^{j-1} c_{jk} b_k$ with rational coefficients chosen
once for each list of rows. Take
$$
      L_j(w)=w_j-\sum_{k=i}^{j-1} c_{jk}w_k,\qquad m_j=e_i .
$$
These forms are triangular with ones on the diagonal. By (3) each
earlier $w_k$ may be read at $e_k$, so the comparison only needs
increments from $m_j$ to $s_j$. With $d_j$ equal to one on independent
rows and zero otherwise,
$$
   |L_j(w)|\ll_{\delta,K} (N+1) B^{d_j}
                         \max_{m_j\le t\le s_j} A_t.              \tag{5}
$$
For an independent row use $Z(0)$ and all increments from zero.
Dividing the maximum by $A_{s_j}$ costs at most
$(3/2)^{\sum_{m_j\le t<s_j}u_t}$ because an odd step decreases $A$
by the factor $2/3$ and an even step increases it.

Every step belongs to at most **two** intervals $[m_j,s_j)$, and to
at most **one** if it belongs to a selected matching run. For a fixed
step $t$, any contributing $j$ has $s_j>t$, and its row increases
the span of the earlier rows with $e_i>t$. Otherwise the latest
spanning suffix would start with a row whose end exceeds $t$.
This span increases at most twice. Within a selected run one nonzero
row is already available. This last saving is why it matters to
observe each run at its end as well as at its start.

Let $U$ count the odd $x$ departures outside all selected runs, and
$L=\sum_j\ell_j$. Multiplying (4) and (5) gives
$$
 \prod_{j=1}^r |L_j(w)|\,|w_j|_2|w_j|_3
        \ \le\ O_{\delta,K}((N+1)^r) B^2\,2^{a(P_N+U)-L}.          \tag{6}
$$

## 4. Applying the Subspace Theorem

We use the rational $S$-adic Subspace Theorem with $S=\{\infty,2,3\}$,
in the integer-vector form of
[Theorem 5, *Times 2, 3 mod Q*][S]. For each place take $r$ fixed
linearly independent rational linear forms. If the product of their
absolute values at a nonzero integer vector is at most the maximum
coordinate norm raised to a fixed negative power, then the vectors
lie in a finite union of proper rational subspaces when $r\ge2$.

We claim
$$
              L\le 2\log B + a(P_N+U)+o(N).                       \tag{7}
$$
Otherwise pass to a sequence violating this by $cN$, $c>0$, with
$r$ and all rows fixed. Necessarily $\log B=O(N)$. For $r=1$ the
product formula already contradicts (6), and $r=0$ is immediate.
For $r\ge2$ clear denominators by multiplying the whole vector by
$3^N$, leaving the product unchanged. Its maximum norm is $2^{O(N)}$
by the shortcut rule. Use the $L_j$ at infinity and the coordinates
at two and three. Thus (6) implies the theorem's hypothesis with a
fixed positive exponent. A fixed nontrivial rational relation among
the $w_j$ holds along a subsequence. This is impossible by (4).
Among terms with nonzero coefficient, the earliest one has strictly
smallest binary order for large $N$.

If $D_N\le K$, discard runs shorter than $\delta N$. Then
$N-L\le K+(K+1)\delta N$ and $U\le N-L$. First use (7) and then
let $\delta$ decrease to zero. We obtain
$$
                            N\le 2\log B+a P_N+o(N).
$$
Use $P_N\le N$ for the first assertion of (1). For the second,
take the larger launch as $x_0=B$ and use
$3^{P_N}B\le 2^N x_N\le 2^N E$. This proves (1).

## 5. More agreements than a single run

If all $x_t,y_t$ lie in $[X,CX]$ for fixed $C$ and
$N$ is between two fixed positive multiples of $\log X$, then
$A_t$ and its counterpart for $y$ lie in a fixed compact interval
inside $(0,\infty)$. Indeed
$A_t=(x_0/x_t)\prod_{s<t:u_s=1}(1+1/(3x_s))$.
In particular the $h_t$ are bounded. Use (5) without charging
any variation of $A_t$ in (6). One obtains
$$
            \sum_{\ell_j\ge\delta N}\ell_j\le 2\log X+o(N)         \tag{8}
$$
for **all** maximal matching runs of the indicated size, with no
bound on the total number of mismatches. This gives the constant
2 in the bounded-spread analogue of (1).

The same estimate for $x_t,y_t=X^{1+o(1)}$ uniformly, along with the
version of (7) for $\max_t|h_t|=o(N)$, is proved in
[Moving rows](MOVING.md). Neither comparison rules out frequent
isolated mismatches or unbounded height spread in a cycle.

Run `python3 -B check_matches.py` for exact finite tests of (3)–(6)
and the moving-row identities. They do not test the asymptotic
Subspace Theorem.

[S]: https://publications.hse.ru/pubs/share/direct/809451625.pdf
