# A last violation at a specified dyadic lift

**Explore · PROPOSED.** This elementary comparison for ordinary Collatz
uses no external reachability, density, or synchronization theorem.
Universal convergence remains open. Throughout,
$T(2x)=x$, $T(2x+1)=3x+2$, $G(x)$ denotes eventual arrival at 1, and
$x\sim y$ means that two ordinary forward orbits meet, allowing unequal
clocks. Write $E(w)=9w+2$. The relaxed move at $2w$, followed by an
ordinary multiplication and halving, takes $2w$ to $E(w)$.

[PR 146](https://github.com/GettysburgResearch/collatz/blob/e238c63a5d57f96bb063b7472498d1977df51951/research/upper-bit-mergers/DEEP_REVERSE_BASIN.md)
already reduces ordinary Collatz to the implications
$G(3n)\Rightarrow G(n)$ just at odd multiples of 9.
The point here is a different restriction with a short witness at the
least bad integer itself. No reverse walk with repeated triplings is
needed to locate that witness.

## Which comparison does an intervention test?

For odd $u$ and $t\ge0$,

$$
 E(4^t u)\sim E(3^t u),\qquad
 E(2\cdot4^t u)\sim 3^{t+1}u.
$$

In fact $T^2(E(4v))=E(3v)$ and $T(E(2v))=9v+1$,
which is $2T(3v)$ when $v$ is odd. Thus an extra move at
$4^{t+1}u$ compares $u$ with $3^{t+1}u$.
At an even site of odd 2-adic order the remaining comparison involves
$E$ at an odd argument. This distinction concerns ordinary continuations
after the move.

## One comparison per decrease

For every $n>1$, either $n$ or $3n$ meets the ordinary orbit of a
positive integer $m<n$. The following six rows supply the entire proof.

| Condition on $n$ | $m$ | Identity |
| --- | --- | --- |
| even | $n/2$ | $T(n)=m$ |
| $1\bmod4$ | $(3n+1)/4$ | $T^2(n)=m$ |
| $3\bmod16$ | $(9n+5)/16$ | $T^4(n)=m$ |
| $11\bmod32$ | $(27n+23)/32$ | $T^5(n)=m$ |
| $27\bmod32$ | $(27n+7)/32$ | $T^5(3n)=m$ |
| $7\bmod8$ | $(3n-1)/4$ | $T^3(3n)=T(m)$ |

The rows partition the integers. Substitution gives the identities
with the displayed divisions exact. In the last row $m$ is odd and
$T(m)=(9n+1)/8$. Each row has $m\le 10n/11$ for $n>1$, by checking
its slope and first applicable input. This includes $n=11$, with
$m=10$.

Consequently, if $n$ is the least positive counterexample, then

$$
 n\equiv 7\pmod8\quad\text{or}\quad n\equiv27\pmod{32},
 \qquad \neg G(n),\quad G(3n).
$$

In particular **the start $4n$ has minimum violation count exactly
one**, attained at its very first step. Its ordinary continuation would
pass through $n$, and the edited one reaches $T(3n)$ by
$4n\to12n+1\to36n+4\to9n+1\to(9n+1)/2$.
Hence it suffices to remove just this type of violation at $4n$ on
those two classes, even if one only handles edits backed by the
displayed smaller witness.

This proves the equivalence without appealing to full relaxed
reachability. It does **not** put $4n$ on the forward orbit of $n$.
Iterating the six rows gives at most $\lceil\log_{11/10} n\rceil$
tripling comparisons to reach 1 in the graph with ordinary edges
available in either direction. The last row and the move to $4n$
use that freedom. This iteration provides no such bound on a
forward-only path.

## Persistence across a run of odd steps

Write $n=2^r u-1$, $u$ odd, $r\ge3$. For $0\le j\le r-3$ let
$n_j=2^{r-j}3^ju-1=T^j(n)$ and $m_j=(3n_j-1)/4$. Then
$m_j=2^{r-j-2}3^{j+1}u-1=T^j(m_0)$, so

$$
       3n_j\sim m_j\sim m_0\sim3n.
$$

Thus a least counterexample of this form produces $r-2$ distinct
starts $4n_j$ with the same strict one-move advantage. The length
$r$ is not asserted to be unbounded among least counterexamples.

The missing implication is still $G(3n)\Rightarrow G(n)$ on the
indicated classes. Initiating the first move at a dyadic ancestor
and then deleting it would require exactly that implication.
