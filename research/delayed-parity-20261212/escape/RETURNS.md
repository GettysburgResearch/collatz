# A quadratic observation bound on all simple paths

**PROPOSED written results.** Low dates have distinct words.
Each excursion that reaches the word length in bits consumes
some of these low dates on the way up and on the way down.
The length of each excursion is controlled by the cost
of the *same* dictionary of words.

For the qualitative antecedent see [PRIOR](PRIOR.md).
Lyapunov Weaver's [rStation 173](https://rstation.ai/problems/collatz/papers/173)
already gives the full limit on infinite tapes. Its qualitative
descent theorem also suffices for the qualitative finite
observation conclusion here, by counting low dates and applying
it on the high excursions. We give an explicit quadratic
dependence on the complexity ratio using [GREEDY](GREEDY.md).
The threshold in n is ineffective.

## 1. Statements

Use shortcut parity $e_i=x_i\bmod2$ and
$2x_{i+1}=3^{e_i}x_i+e_i$ on positive integers.
For $N\ge n$ count distinct n-blocks in the first N
departure bits by $p_N(n)$. Put
$$
 \gamma=\log_2 3,\qquad c=\gamma-1,\qquad
 \kappa=c\left(1-(c/\gamma)^2\right)=0.505\ldots .
$$

**Simple paths.** Suppose $x_0,\ldots,x_{N-1}$ are distinct,
$\log_2 x_0=o(n)$ and $p_N(n)\le Dn$, with D fixed and
$n\to\infty$. Then
$$
 \boxed{\quad
        \frac{N-n}{n}
           \le F(D)+o(1),\qquad
        F(D)=\max\{D,\min(cD(D+1),\ \kappa(D+1)^2)\}.
       \quad}                                                     \tag{1}
$$
The same bound plus $B+\gamma D$ works if $x_0\le2^{Bn}$
for fixed B. A more precise integer optimization appears
in (6) below.

In particular on any family of simple paths with
$\log x_0=O(n)$,
$$
               \boxed{\quad
              n\to\infty,\quad N/n\to\infty
                  \qquad\Longrightarrow\qquad
                             p_N(n)/n\to\infty .
                      \quad}                                      \tag{2}
$$
Thus a fixed escape would exhibit the full-limit phenomenon
even if one sampled just the first $n\lceil\log\log\log n\rceil$
dates, for instance. This sharpens [FINITE (1)–(2)](FINITE.md).
It does not exclude escape.

For $n/N\to\rho\in(0,1)$ on a fixed escape, the ratio
$p_N(n)/N$ has lower limit at least
$$
    \min\left\{
      1-\rho,\
      \max\left(
        \frac{\rho}{2}\left(\sqrt{1+\frac{4(1-\rho)}{c\rho}}-1\right),
        \ \sqrt{\rho(1-\rho)/\kappa}-\rho
      \right)
    \right\}.                                                      \tag{3}
$$
Take a subsequential limit of $p_N(n)/n$, use (1) with D
arbitrarily close above it, and invert the bounds. The
expression is asymptotic to $\sqrt{\rho/\kappa}$ as
$\rho\downarrow0$ **after** the large N limit. No uniform
square-root estimate down to sublinear n is asserted.

**Cycles.** For a lap of a primitive cycle of least shortcut
period N, count n-blocks cyclically by $p_N^\circ(n)$.
For $n/N\to\rho\in(0,1)$ along any such family with
$N\to\infty$,
$$
       \liminf\frac{p_N^\circ(n)}{N}
        \ge\min\left\{1,\
               \max\left(\gamma\rho/c,\sqrt{\rho/\kappa}\right)
              \right\}.                                           \tag{4}
$$
In particular the lower bound reaches one for
$\rho\ge c/\gamma$. Also (2) applies for $n=o(N)$ with
$n\to\infty$ and $\log\min_i x_i=O(n)$ by starting at a
minimum. For a family of distinct cycles the classical
linear forms estimate in [SHORT_PERIODS §1](../grid/SHORT_PERIODS.md)
gives $\log\min_i x_i=O(\log N)$, since their minima go
to infinity and their odd periods are at most N.

## 2. Cost with a discount for even edges

Fix $0<\theta<1/4$. Use
[HEIGHT_COST §4](HEIGHT_COST.md) to select k in
$[\lceil(1-\theta)n\rceil,n)$ and form the graph of observed
k-blocks with one arc for each distinct $(k+1)$-block. Use
as reference the concatenation of its different deterministic
roads between distinguished vertices. These roads partition
the arcs. The total length is at most $(D+\theta)n$.
Let E be the number of arcs emitting 0, i.e. whose first
bit is 0.

For any subinterval of $O(n)$ steps inside dates $0,\ldots,N-n$,
starting at log height $(m+o(1))n$ and always of height
at least $(a-o(1))n$, for fixed $m\ge a>0$, one has
$$
       \frac{\text{number of steps}}{n}
              \le m+\gamma(D+\theta)-c E/n+o(1).                  \tag{5}
$$
Here and below log heights are binary. Indeed use
[GREEDY §§3–4](GREEDY.md). The representation by a bounded
number of powers and substrings applies to the subinterval.
Split the reference at the required cuts. For each resulting
word of length l and grade q with $2^l x'=3^q x+C$,
$$
              C\le2^{l-q}(3^q-2^q)\le 2^{\gamma l-c(l-q)} .
$$
This follows by moving every odd bit to the end, preserving
the number of odds and increasing the constant at each swap
of 10 to 01. In GREEDY the cost of a reference piece is
at most the limiting normalized log of C if $C>0$, and is
zero otherwise. Hence summing over the reference yields the
saving $c E/n$. As in [HORIZON §3](HORIZON.md), every
road contribution *including* its prefix multiplier has
real weight at most $m-a$, and the same is true for the
terms from short powers. This suffices for the strict gap
in GREEDY (5). Passing to limits on arbitrary subsequences
gives (5).

The same bound holds for subintervals of any length above
the same floor with $m=O(1)$ fixed. A longer violation
could be truncated to a fixed multiple of n exceeding
$m+\gamma(D+\theta)+1$, contradicting the bounded-length
case. In the cyclic case use the tape of length $N+n-1$
formed by adjoining the first $n-1$ bits to a lap. Its
linear count is exactly $p_N^\circ(n)$. Thus (5) is
available for every interval in that lap.

## 3. Counting the excursions

First suppose $\log_2 x_0=o(n)$. Put $\tau=1-\theta$
and fix $0<a<\tau$. Among dates $0,\ldots,N-n$ call
a date low if $\log_2 x_i<\tau n$. Low dates have distinct
$(k+1)$-blocks. Indeed a common block would give equality
modulo $2^{k+1}$ by the affine formula, and distinct states
of that size cannot agree. The n-blocks are then distinct
as well, so there are at most D n low dates. Every even
low date contributes a separate arc counted by E.

Take the maximal intervals of consecutive dates at heights
at least $a n$. Retain only those containing a date of
height at least $\tau n$, and let M count them.
They contain **all** dates that are not low. The log
height at the beginning of each is $a n+O(1)$, since
the initial date is below this floor. During the interval
a rise is at most $c+O(2^{-an})$ in one step. Hence reaching
height $\tau n$ requires at least
$((\tau-a)/c-o(1))n$ low dates in that interval.
In particular M is bounded for fixed parameters.

Except possibly for the last interval, after the final
date at or above $\tau n$ the path must descend below
$a n$. Only even steps decrease, each by exactly one
bit. Thus at least $(\tau-a)n-O(1)$ **even** low dates
also occur in each such interval, disjoint from the low
ascent dates. These estimates give, for $M\ge1$,
$$
 \begin{aligned}
    D &\ge (\tau-a)(M\gamma/c-1)-o(1),\\
    E/n &\ge (\tau-a)(M-1)-o(1).
 \end{aligned}
$$

By (5) the total number of dates in the retained intervals
divided by n is at most
$M(a+\gamma(D+\theta)-c E/n)+o(1)$, including the negligible
endpoint counts. Subtract the low ascent and descent counts
there to bound the non-low dates. Add at most $Dn$ low
dates in total.

Taking upper limits and then $a,\theta\downarrow0$, either
$(N-n)/n$ has upper limit at most D, or for some integer
$M\ge1$ we have
$$
 \begin{aligned}
     M &\le (D+1)c/\gamma,\\
     \limsup\frac{N-n}{n}
       &\le D+1+M\big(\gamma D-c(M-1)-\gamma/c\big).
 \end{aligned}                                                     \tag{6}
$$
Indeed M takes values in a fixed bounded set for all small
$a,\theta$, so one can retain the same M along a subsequence
of parameter choices. If $M\ge1$, then $D\ge1/c$.
Omitting $-c(M-1)$ and taking the upper bound on M gives
$cD(D+1)$. Replacing $\gamma D+c$ by $\gamma(D+1)$ gives
the expression
$$
          G(P,M)=P+M(\gamma P-c M-\gamma/c),\qquad P=D+1 .
$$
For $P\ge\gamma/c$ this increases on $0\le M\le Pc/\gamma$.
Its derivative on that interval is at least
$(\gamma-2c^2/\gamma)P-\gamma/c\ge\gamma-2c>0$.
At the right endpoint $G(P,Pc/\gamma)=\kappa P^2$.
This proves (1).

If $x_0\le2^{Bn}$, discard the initial interval at heights
at least $a n$ up to the first drop below, when present.
By (5) its length divided by n is at most
$B+\gamma(D+\theta)+o(1)$, taking subsequences for the
initial height. The remaining intervals satisfy the preceding
count unchanged. This gives the asserted extra term.

## 4. Counting a lap

For (4) start the cycle at its minimum. By the stated
linear forms estimate this height is $o(n)$. Work on the
N departure dates, taking the final return to the minimum
as available for a last descent. Now every retained
interval pays a full descent, including the last one.
Suppose $p_N^\circ(n)/n$ converges along a subsequence
to D. Use the estimates first with any fixed upper bound
strictly above D and then let it decrease to D.

Either all but $o(N)$ dates contribute distinct n-blocks,
or the argument of §3 gives
$$
       1\le M\le Dc/\gamma,\qquad
       1/\rho\le D+M(\gamma D-c M-\gamma/c)\le\kappa D^2 .
$$
For the last inequality use $G(D,M)$ and $D\ge\gamma/c$.
Multiplication of the resulting lower bounds on D by
$\rho$ gives (4).
