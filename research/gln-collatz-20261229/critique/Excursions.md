# A component label is asymptotically independent of all the entering words

**Explore · PROPOSED · source-qualified.** Take the ordinary
positive shortcut $T(2x)=x,T(2x+1)=3x+2$. Fix $X=2^{m+1}-1$
and $Y\ge2(X+1)$. Start **every** integer through X. Make
one list of the distinct first states $y\ge Y$ seen from
these starts, omitting misses. For each listed y record
$\mathcal W(y)$, the collection of parity words on *all*
its excursions
$$
    x\le X,\qquad X<T^i x<Y\quad(1\le i<k),\qquad T^k x=y .
$$
A word records the k successive departure parities.
It has no launch or output integer attached. The excursion
itself starts from the last state at most X. Thus the
collection is nonempty and counts each such last start
once, regardless of how many earlier trajectories visit it.
For a fixed y a word determines that start.

Let $C(y)$ be the component label for eventual meeting,
allowing different times. Write $d=(d_C)$ for the natural
density law on components. Choose a uniform member y
of the list of distinct entries. There exists an absolute
$v>0$ such that uniformly for
$2(X+1)\le Y\le X^{1+v}$, as $m\to\infty$,
$$
     \boxed{\displaystyle
       \big\|\mathcal L(\mathcal W(y),C(y))
            -\mathcal L(\mathcal W(y))\otimes d\big\|_1=o(1).}    \tag{C100}
$$
In particular **any** rule selecting a positive fraction
of these entries by their collections of words gives the
ordinary success probability $d_1+o(1)$, even if the
rule changes at each height. A lower tending to one on
such a selection would suffice to prove ordinary Collatz.
The theorem gives no such selection.

The inputs are [Tilt](Tilt.md), [PR 237, Progressions (1)][prog]
for growing odd moduli, and the natural component densities
with exhaustion as in [Components](../cutoff/Components.md).
The excursion representation, counting under the tilt,
and comparison of different dates are closely related
to [PR 261, Crossing §§3–7][cross]. There the main goal
is a joint limit for shortest time and height treating
duplicate endpoints only once. Here we keep the whole
collection and test a mark of the eventual ordinary orbit.
We do not need to find the distribution of the collection
itself.

## 1. Long paths can be omitted

Put $Z=2^m$, $H=Y/Z$, $V=Z^2/Y$. Use the notation of Tilt,
including $\gamma,u,S_i,C_i$ there for the log slope and the
affine correction. The initial x of every excursion lies in
$[Z,2Z)$, since $Tx>X$ requires $x>(2X-1)/3$.
Also $T^i x\ge Z$ throughout. Choose a small constant
$\alpha>0$ with
$\alpha\log 3<(\delta/2)\log 2$, using the constant
$\delta$ of Progressions. Take $0<\alpha<1/2$.

There are $O(Z2^{-c\alpha m})$ excursions of length
greater than $l=\lfloor\alpha m\rfloor$. Their first l
bits satisfy $S_l\ge-2$ for large m by the floor,
which costs this many starts by the parity bijection and
the binomial tail since $1/\gamma>1/2$. Each start supplies
at most one excursion. Take v sufficiently small that this
is $o(V)$ and $v<u\alpha/2$. Omitting these excursions
therefore changes the collection at only $o(V)$ endpoints.

There are $\asymp V$ distinct endpoints. For the upper
use (C94) on short paths, noting $Y\le y<2Y$.
For the lower adapt Tilt §4. Require on the tilted path
that $S_i\ge\log_2(4/3)$ for all $1\le i\le l$ and
$S_l\ge u l/2$. This has probability bounded below by a
positive constant by prescribing a sufficiently long
all-ones prefix and using positive drift. Here
$\gamma-1>\log_2(4/3)$. Stop at the first
$S_i\ge\log_2 H$, reached by l on these paths. The fair
cost of a crossing by l with the stated lower barrier
through that crossing is $\gg1/H$, by the likelihood
ratio at the crossing. Restrict $x\in[3Z/2,2Z)$ at a
further factor $1/2$, since this uses a higher bit.
Such x stay above X after departure through the first
actual crossing of Y, which occurs no later than this
nominal crossing. Apply (C95) for $p=2$ and
Cauchy–Schwarz to the resulting $\gg V$ excursions.

## 2. Keeping the earlier competitors of one word

Center an arbitrary test $|F(W,c)|\le1$ by subtracting
$\sum_i d_i F(W,i)$, denoting the result by G. Put
$G(\varnothing,c)=0$ regardless of the empty input test.
We must show
$$
                \sum_y G(\mathcal W(y), C(y))=o(V)
$$
uniformly in F. Use the short paths only, by §1. Order
each collection by word length, then lexicographically.
Telescope G whenever a word is added, so that its summand
depends only on this word and the list of **earlier** ones
with the same endpoint. Every increment is bounded by four
and centered under d for each fixed list.

Fix large constants w and J. First delete all words with
correction $C_k>w$. Their count is $O(Ve^{-cw})$ by
(C96), so this costs the same order in the original sum
over endpoints. Then in the increment for each retained
word of length k use only earlier words of lengths $k-j$
with $j\le J$. The estimate in Tilt §3 bounds the number
of affected increments by $O(V w e^{-c'J})$. The resulting
truncated increments remain centered under d.

For a fixed current word with grade q and length k,
possible starts form a class of step $2^k$ in an interval
since all trajectory conditions are linear on this class.
Its endpoints therefore run in one class modulo $3^q$
in a subinterval of $[Y,2Y)$. We claim that the list
used by the truncated increment is constant on each of
$O_{J,w}(1)$ subintervals in that class.

Indeed enumerate candidates $x'=\lfloor 3^d2^{-j}x\rfloor+b$
as in (C97), with the surviving bounds on $j,d,b$.
An increase by $2^k$ in x increases $x'$ by
$3^d 2^{k-j}$. Thus its initial word through $k-j$ and
its correction are fixed on the class. Discard unless
its grade is $q-d$ and it precedes the current word.
The candidate's endpoint then increases by $3^q$ too,
so equality with the current endpoint is constant.
Finally the lower and upper barriers for the excursion
and the condition on its start are affine inequalities
on the class, hence give an interval. Cutting at the
bounds of all these finitely many intervals proves the
claim. Signed candidates cause no problem in this
calculation. Only eligible positive starts are retained.

## 3. Testing the label on these intervals

For any fixed $\eta>0$, every subinterval of $[Y,2Y)$
of length at least $\eta Y$ has component law $d+o(1)$
in sum norm, uniformly. This follows from natural densities
at the two endpoints and exhaustion by finite lists.
Restricting to one class modulo $3^q$ leaves this true:
the log modulus is at most $\alpha m\log3$, so
Progressions (1) applies for all large m, and the label
is unchanged by any number of T steps. The input gives
sum norm even for the whole joint endpoint and grade.

Consequently each such interval contributes $o(Y/3^q)$
to the centered sum for this word. Each shorter interval
costs $O(\eta Y/3^q+1)$, where the one is absorbed for
all sufficiently large m. To sum these costs note that
$2^{S_k}\in[H/4,4H]$ for every word used, so
$$
         \sum_{\text{words used}} Y/3^q
              \ll V\sum_k\Pr_+\{|S_k-\log_2 H|\le2\}
              \ll V .
$$
Here each tilted word has probability $2^{-k}2^{S_k}$.
The expected number of visits is bounded in Tilt §1.
Thus after division by V we may send m to infinity, then
$\eta$ to zero at fixed J and w, then J to infinity and
finally w to infinity. This proves (C100).

[prog]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/local/PROGRESSIONS.md
[cross]: https://github.com/GettysburgResearch/collatz/blob/bada10b5a007fd287f4854452b64a8fb04fce763/research/three-multipliers-20261226/paper/crossing.tex
