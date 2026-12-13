# One quadratic character modulo three on the odd orbit

**PROPOSED written criterion for positive Collatz.** Choose an
integer x uniformly from $1,\ldots,X$. Set $z_0$ to its odd
part and let $z_{i+1}$ be the odd part of $3z_i+1$. Put
$$
 m=\max\{j\ge0:4^j\le3^j X\},\qquad
 P_3(X)=\Pr(z_m\equiv2\bmod3),\qquad
 P_4(X)=\Pr(z_m\equiv3\bmod4).
$$
The first test uses the nontrivial quadratic character of
the field of three elements. At every $m\ge1$ the state
is already a unit there. The second uses just the bit
above the final one in the odd state.

Write $d^*$ for the **upper natural density** of positive
integers never reaching one. For either $i=3,4$ we obtain
$$
 \boxed{\displaystyle
     \frac{d^*}{16}
       \le \liminf_{X\to\infty}(P_i(X)-1/i)
       \le \limsup_{X\to\infty}(P_i(X)-1/i)
       \le \frac{d^*}2 .}                                       \tag{1}
$$
Thus an upper bound $1/3+o(1)$ or $1/4+o(1)$ respectively
on **any unbounded subsequence** suffices. Either test gives
its displayed limiting baseline if every start reaches one.
The missing estimate is that upper bound. The theorem does
not prove it.

The only Collatz input is [TAO (1)–(2)](../harmonic/TAO.md),
using the published Proposition 7.3 of Tao. Part (2) there
gives $d^*>0$ in case of any failure. Indeed take an odd
state after at least one odd step on a failing path. It is
at least three and prime to three. All its ancestors fail,
and positive lower logarithmic density implies positive
upper natural density by partial summation. We need no
existence theorem for natural densities.

Compare [UNWEIGHTED](../local/UNWEIGHTED.md) and
[SAMPLING](../local/SAMPLING.md) for tests on the shortcut
clock. The advantage of the odd index here is that a fixed
positive fraction of short gaps is necessary from **every**
failing state. On the standard cycle their frequency is zero.
A lower bound on the mass common to all stopping widths
suffices, with no sharp rearrangement of an escaping orbit
against an irrational phase.

## 1. General form of the estimate

Use binary logs,
$$
      L=\log X,\quad \gamma=\log 3,\quad
      \kappa=2-\gamma,\quad t_*=2L/\kappa,
                 \quad \rho=\log(5/4).
$$
More generally take $m=m(X)$ with
$(L-\kappa m)/\sqrt{t_*}\to b$ for fixed $b\ge0$,
and use the same tests at that m. With $\Phi$ the
standard normal distribution function,
$$
 \begin{split}
   \liminf_{X\to\infty}\left(P_i(X)-\frac2i\Phi(b)\right)
        &\ge \frac{3\rho}{16\kappa}\Phi(-b)d^*,\\
   \limsup_{X\to\infty}\left(P_i(X)-\frac2i\Phi(b)\right)
        &\le \Phi(-b)d^*.                                       \tag{2}
 \end{split}
$$
For the original m, $b=0$. Since
$3\rho>2\kappa$ by $(5/4)^3>(4/3)^2$, this implies (1).

Write $a_j=v_2(3z_j+1)$. We use just the following two facts.
At index $j\ge1$ we have
$$
    z_j\equiv2\pmod3\quad\Longleftrightarrow\quad
                      a_{j-1}\text{ is odd},
        \qquad z_j\equiv3\pmod4\quad\Longleftrightarrow\quad a_j=1.
                                                                    \tag{3}
$$
The first follows from $2^{a_{j-1}}z_j\equiv1\bmod3$.
On a failing path every odd state is at least five since
three reaches one. Hence $3z_j+1\le(16/5)z_j$ and
$$
     \#\{0\le j<J:a_j=1\}\ge
        2J-\sum_{j<J}a_j\ge \rho J-\log z_0 .                    \tag{4}
$$
The first inequality holds termwise. No periodicity or
upper bound on the height of the path is needed.

## 2. Two stopping rules on a fair walk

Choose $Y\to\infty$ with $F=1+\log Y=o(\sqrt L)$
and put $B=\lfloor F/100\rfloor$. We will allow Y to
grow as slowly as desired. Use independent fair bits
on the shortcut clock. Write $Q_t$ for their count of
ones before date t and put
$$
         S_t=t-\gamma Q_t,\qquad W_t=X2^{-S_t}.
$$
Stop at the earlier of
$$
    \sigma=\inf\{t:S_t\ge L-F\},\qquad
    \tau=\inf\{t:Q_t=m-B\}.
$$
There is no tie for large X: crossing at $\sigma$
uses a zero and $\tau$ uses a one. At the stopped
date t take a uniform integer y from one through
$\lfloor W_t\rfloor$ and evaluate the requested test
on its own odd state of index $j=m-Q_t$.

**The resulting probability differs from $P_i(X)$ by
$o(1)$**. To see this let $G_j(y)$ be the indicator
for either test. For $j\ge1$ and the shortcut map T,
$$
            G_j(y)=G_{j-\mathbf1_{y\text{ odd}}}(T y).
$$
More generally when $0\le d\le j$, the value is
readable from the number of odd departures through d
steps and the state then. One simply subtracts that
number from j and continues from the new state.

At an active width W use mass $1/W$ per integer from
one to W. Replace one real step by two such averages
at widths $W/2,3W/2$ with weights one half and indices
$j,j-1$. The even image agrees exactly. The odd image
has multiplier three on the class $2\bmod3$ and an
endpoint shift at most one. For
$d=\lfloor\min(j-1,\log W)/2\rfloor$ the last test is
readable after d steps. Apply TAO (1) on consecutive
pieces of length $2^d$ and bound the last incomplete
piece trivially. The error is
$$
             O_D\big(j^{-D}+(\log W)^{-D}\big)
$$
for every fixed D, using $2^d/W\le W^{-1/2}$.

These errors sum to $o(1)$. Indeed each grade of the
fair walk has expected duration two, and the expected
number of visits of $\log W_t$ to each unit interval
is bounded absolutely. For the latter, after any visit
a sufficiently long fixed string of zeros followed by
never returning has a fixed positive probability by
negative mean drift of $\log W_t$. Counting trials
separated by the string length gives the bound. Sum
the two tails above B and F. This recursive argument
can be truncated at any finite date and then passed
to the limit by almost sure stopping. At termination
$W_t>2^{F-1}=Y$, so normalizing to a probability instead
of mass $1/W_t$ costs $o(1)$. This proves the comparison.

If $\tau<\sigma$ then $j=B$ and $W_t>2^F$. The first
$8B$ shortcut parities of this final uniform y are
fair up to $O(2^{8B-F})$ in total variation by the
binary parity bijection in [README §2](README.md).
With exponentially small exception these bits give
at least $B+2$ ones. The distances between successive
ones on an infinite fair tape have probabilities
$2^{-a}$ at $a\ge1$. By (3) the two tests therefore
have probabilities $2/3+o(1)$ and $1/2+o(1)$ respectively
on this branch, uniformly in the stopping data.

## 3. The width crossing and its lower mass

Use the unrestricted $\sigma$ and $q=Q_\sigma$. Then
$$
           \frac{\kappa q-L}{\sqrt{t_*}}
                        \Rightarrow \mathcal N(0,1).
$$
Indeed $\sigma/t_*\to1$ by the strong law. The centered
fair sum $2Q_\sigma-\sigma$, divided by $\sqrt{t_*}$,
has a standard normal limit by the functional central
limit theorem at this asymptotically deterministic time.
Since $S_\sigma=L-F+O(1)$ the claim follows. Consequently
$$
       \Pr(\sigma<\tau)=\Pr(q<m-B)=\Phi(-b)+o(1).                 \tag{5}
$$
Also the region $|q-m|=o(\sqrt L)$ has negligible
probability for any specified such width.

For $j=m-q>B$ with $j\le R\sqrt{t_*}$, R fixed,
define
$$
   t=\lceil L-F+\gamma q\rceil,\qquad
   z=t-(L-F+\gamma q)\in[0,1),\qquad
   \pi_t(q)=2^{-t}\binom tq.
$$
This t is the only possible crossing date with grade q
since an upward step is one. Given grade q at that date,
a crossing precisely then requires every nonempty
reversed partial sum of the score increments to exceed z.
Indeed this is exactly the strict upper bound $L-F$
for every previous score. Just as in
[trace/CLOCK §2](../trace/CLOCK.md), uniformly in this
window,
$$
  \Pr(Q_\sigma=q)=\pi_t(q)(g(z)+o(1)),\qquad
  g(z)=\Pr(S_l>z\text{ for all }l\ge1).                           \tag{6}
$$
For completeness the conditional first M reversed bits
approach the iid law in total variation for fixed M by
sampling without replacement, since $q/t=1/2+O_R(L^{-1/2})$.
The chance that any longer sum is at most one is
$O(e^{-cM})$ for large M by hypergeometric Hoeffding
and summation, uniformly including sums near t.
The unconditional bound is the same. Take M large after
the limit. No continuity in z is required.

At this crossing the new width is $2^{F-z}$, between Y
and $2Y$. Thus **every** y between one and Y can be used
on every such grade. Its relative mass compared with the
uniform law on $1,\ldots,\lfloor Y\rfloor$ is at least
$2^{z-1}-O(1/Y)$. We claim the absolute bound
$$
                          2^{z-1}g(z)\ge3/32.                    \tag{7}
$$
The nonnegative martingale $2^{-S_l}$ has starting value
one since $(2^{-1}+2^{\gamma-1})/2=1$. For $u>0$ the
chance of ever reaching score $\le-u$ is at most $2^{-u}$
by the maximal inequality. Require the first step to
be positive. Starting after it, avoiding the level
$z-1$ gives $g(z)\ge(1-2^{z-1})/2$. Alternatively require
two initial positive steps and avoid $z-2$, giving
$g(z)\ge(1-2^{z-2})/4\ge1/8$. For
$w=2^{z-1}\in[1/2,1]$ this yields
$wg(z)\ge w\max((1-w)/2,1/8)\ge3/32$.

Finally on this same compact j window, with $\phi$
the standard normal density, the binomial local limit
theorem gives
$$
         \pi_t(q)=\frac2{\sqrt{t_*}}
            \phi\left(b+\frac{\kappa j}{\sqrt{t_*}}\right)
                 +o_R(L^{-1/2}).                                 \tag{8}
$$
Indeed $t/t_*\to1$ and
$t-2q=L-F-\kappa m+\kappa j+O(1)$.

## 4. Combining the two branches

For the lower bound choose growing integer Y attaining
$d^*$ in the limit, slowly enough that $F=o(\sqrt L)$.
This is always possible by holding each member of a
sequence of such Y until X is sufficiently large for
the next. On the width branch restrict to the failing
y up through Y and $B<j\le R\sqrt{t_*}$. For each such y
the cumulative number of positive tests from $B+1$
through any J is at least
$$
                   \rho J-O(F+B+1)
$$
for $J\ge B+1$, by (3)–(4). The Gaussian weights in
(8) are nonincreasing in j since $b\ge0$. Summation by
parts gives a weighted test sum at least $\rho$ times
the full Gaussian weight sum up to an $o(1)$ error,
since the maximum weight is $O(1/\sqrt L)$.
Using (6)–(8), the lower contribution of this branch
in the limit is at least
$$
               \frac3{32}d^*\rho\int_0^R 2\phi(b+\kappa u)\,du .
$$
Let R grow. This is the lower term in (2). The other
branch supplies precisely $(2/i)\Phi(b)+o(1)$ by (5).

For the upper bound one may make Y grow more slowly
so that among all positive integers up through $2Y$
which do reach one, the largest odd index of first
arrival is $o(\sqrt L)$. This uses only the finiteness
of each such maximum over the convergent members of
a finite set. It does not assume that all starts converge.
On the width branch the convergent starts then give
zero except at negligible cost by (5) and the observation
following it. On every final interval with endpoint in
$[Y,2Y]$ the proportion of failures is at most $d^*+o(1)$
by definition. This proves the upper bound of (2).
