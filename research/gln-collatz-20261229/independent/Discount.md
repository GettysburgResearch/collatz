# Compact digit matrices fail for every nontrivial bounded stopping-time discount

**PROPOSED written theorem.** Work with positive ordinary integers and
the shortcut $T(2n)=n$, $T(2n+1)=3n+2$. Let $\tau(n)$ be the
first time the orbit reaches 1, with $\tau(1)=0$ and $\tau=\infty$
allowed. Fix any prime p and $t\in\mathbb C_p$ with $0<|t|_p\le1$.
Define
$$
 F_t(n)=\begin{cases}t^{\tau(n)}&\tau(n)<\infty,\\0&\text{otherwise}.\end{cases}
$$
Consider matrix products on binary digits, with the compactoid digit
operators of [CompactMachines](CompactMachines.md), and bounded scalar
output on all words. Require the correct $F_t$ on canonical expansions
of positive integers. Either digit order is allowed. The binary
alphabet does not have to have size p.

* If $0<|t|_p<1$, no such representation exists. This part does not
  even need boundedness on noncanonical words. In contrast, $F_t$ is
  uniformly approximable by ordinary finite automata at every fixed
  precision, since $\tau(n)\ge\log_2 n$ on its support.
* If $|t|_p=1$ and $t\ne1$, no such representation exists either.
* If $t=1$, existence is equivalent to the positive Collatz conjecture
  by [CompactMachines §4](CompactMachines.md). The excluded point
  $t=0$ would just give the singleton indicator of 1 with $0^0=1$.

Thus a p-adic approach cannot first construct the indicated compact
digit machine at an arbitrary small nonzero discount and then pass to
$t=1$. The argument gives no direct obstruction at the desired point.

## 1. A first-hit signal at all ternary periods

For $q\ge1$, put
$$
 m=\lceil q\log_2 3\rceil,\qquad P=2\cdot3^{q-1}.
$$
Take k free middle bits, one high marker 1 and q low bits 1. The starts
in question are
$$
              n(q,k,r)=2^q(2^k+r+1)-1,\qquad 0\le r<2^k.
$$
The **exact** number of these launches with $\tau=q+k+m$ is
$$
                \mathbf1_{\{k+m\equiv P/2\bmod P\}}.                 \tag{1}
$$
Every other launch either fails or has strictly greater first-hit time.

Indeed the first q departures are odd. At time q the state is
$3^q\,2^k+b$, where $b=3^q(r+1)-1$. During the next k steps the
positive high part alone is at least $3^q$ after each step. Write h
for the number of new odd steps. The endpoint is
$$
                             3^{q+h}+T^k b.
$$
Since $3^{q+1}>2^m$, a first hit within m further steps requires
$h=0$. Then $2^k\mid b$, which holds for exactly one r in the range,
and $b_k=b/2^k$ is in $[1,3^q-1]$. The remaining state
$3^q+b_k>2^{m-1}$ requires at least m further steps, and even a single
odd departure in those m steps would leave the state above 1.
Thus $3^q+b_k$ must equal $2^m$. This condition is equivalent to
$-2^{-k}\equiv2^m\pmod{3^q}$ because $2^m-3^q$ also lies in the
indicated range. The order of 2 modulo $3^q$ is P by cubing the
identity $v_3(4-1)=1$ successively, giving (1). The lower bounds on
state also rule out a hit in the initial q steps.

## 2. The nonunit case and a compact exterior-power contradiction

Suppose $0<|t|_p<1$. Define
$$
 s_{q,k}=t^{-(q+k+m)}\sum_{r=0}^{2^k-1}F_t(n(q,k,r)).
$$
All terms are integral in the p-adic norm. Modulo the maximal ideal
$s_{q,k}$ is exactly the indicator in (1). For **every** $N\ge0$
the $P$ by $P$ Hankel matrix
$$
                    (s_{q,N+i+j})_{0\le i,j<P}
$$
therefore reduces to a permutation matrix and has determinant of norm 1.
There is no restriction on p here, even when p divides P.

A digit representation using matrices $A_0,A_1$ would give
$s_{q,k}=u_q B^k v_q$, with $B=t^{-1}(A_0+A_1)$ independent of q.
The outer vectors incorporate the fixed digits and $t^{-(q+m)}$.
For reversed digit order interchange the blocks of fixed digits.
A finite sum of compactoid maps is compactoid.

Here is the needed elementary determinant estimate. For any bounded
linear compactoid B on a Banach space over $\mathbb C_p$ there is an
$r_0$ such that, for every fixed $r\ge r_0$ and fixed rows $u_i$
and continuous columns $v_j$,
$$
                   \det(u_i B^N v_j)_{i,j<r}\to0
                    \quad\text{as }N\to\infty.                    \tag{2}
$$
For clarity, one can restrict to the closure of the span of the
$u_iB^k$ for the finitely many rows of interest. To keep the rank
cutoff independent of r, here take instead the closure of the span of
**all** rows $u_qB^k$ for $q\ge1,k\ge0$. It is of countable type.
The compactoid restriction and finite-dimensional projection arguments
of [CompactMachines §§1–2](CompactMachines.md) apply. Thus write
$B=D+E$ with D of fixed finite rank d and $\|E\|\le\epsilon<1$.
For an alternating continuous r-linear form F, applying B to all
arguments expands into terms with at most d copies of D, since any
larger number gives dependent arguments. In operator norm the result
is at most
$$
          \max(1,\|D\|)^d\epsilon^{r-d}\|F\|.
$$
Use $F(y_1,\ldots,y_r)=\det(y_i v_j)$ and iterate. The multiplier
is strictly below one for sufficiently large r. This proves (2) on
the stated countable collection, which suffices here. More generally
if there were a counterexample at unbounded ranks in the original
space, take the countable union of those same witness families before
restricting. This proves the general assertion.

Take q large enough that $P\ge r_0$ and apply (2) to $u_q B^i$ and
$B^j v_q$. This contradicts the unit determinant for every N.
For the specific GL digit matrices, the finite-rank approximation
can also be taken by simply truncating the target columns of B.

The distinction between uniform approximation and an actual compact
machine is important. At $0<|t|_p<1$, cutting $F_t$ off at $n=2^M$
introduces sup error at most $|t|_p^M$. Each such truncation has finite
support and an ordinary finite-state implementation. The obstruction
uses a hierarchy of precisions for one fixed machine.

## 3. The unit case

The following proof uses the elementary qualitative part of
[PR 200, LOCAL_BLOCKS, Theorem B](https://github.com/GettysburgResearch/collatz/blob/eb91086951b66923787f696801f0c3ca52a0077d/research/regularity-rigidity-20261124/LOCAL_BLOCKS.md).
No published predecessor-density estimate is needed. A self-contained
derivation for the stopping time follows below.

For $|t|_p=1$ and $t\ne1$, choose a threshold $0<\eta<1$ with
$\eta<|t-1|_p$. The order m of t modulo $|u-1|_p<\eta$ in the unit
group is finite and exceeds one. Indeed the residue field is the
algebraic closure of the finite field, so some power is in $1+\mathfrak m$.
Further pth powers tend to 1 by the binomial formula. The finite-state
approximation theorem in [CompactMachines](CompactMachines.md)
would decode both failure (value zero) and $\tau(n)\bmod m$ on
successes. This is impossible.

To see it directly, fix a desired block length M and residue c modulo m.
As in [the merging lemma](../first-pass/Inertia.md), there are fixed
$h,a,r,z$ with $a\ge1$, $3\nmid z$ such that all M arms from
$r+2^h v+i$, $0\le i<M$, reach $z+3^a v$ at time h for every
sufficiently large integer v. Let $L=2\cdot 3^{a-1}$, and write
$\lambda$ for the base-2 exponent on units modulo $3^a$, valued
modulo L. Take an odd unit $y>2$ reaching 1, e.g. 5.

A reverse odd step with e total ticks sends y to $y'=(2^e y-1)/3$.
We may prescribe $y'$ to be any unit residue s modulo $3^a$ by
choosing $2^e y\equiv 3s+1\pmod{3^{a+1}}$, with e arbitrarily large.
Then $\tau(y')=\tau(y)+e$ and
$$
            \lambda(y')=\lambda(y)+e-j\pmod L,\qquad
             j=\lambda(3+s^{-1}).
$$
The possible j fill all residues modulo L. Thus one step can adjust
$\tau(y')-\lambda(y')$ arbitrarily modulo $\gcd(m,L)$.
In particular one can arrange compatible congruences
$$
          b\equiv\lambda(z)-\lambda(y')\pmod L,\qquad
          b\equiv c-h-\tau(y')\pmod m.
$$
With arbitrarily large b in this progression solve
$z+3^a v=2^b y'$. All M starts have first-hit time $h+b+\tau(y')$,
as an earlier hit would put their common later state in the cycle
$\{1,2\}$. This gives arbitrarily long monochromatic intervals.

Every residue also occurs in every sufficiently large macroscopic
interval $[AX,BX]$ with $0<A<B$. For this part start at 5 and take
j inverse odd steps of arbitrarily large total clock E, choosing each
step to keep an odd unit. The resulting y has
$\log_2 y=\log_2 5+E-j\log_2 3+o(1)$ for each fixed j as the gaps
grow. Next double b times with $b+E\equiv c-\tau(5)\pmod m$.
The available log positions modulo m therefore approximate
$\log_2 5+c-\tau(5)-j\log_2 3$ arbitrarily closely. A finite net
of these phases suffices by irrationality, and b can be made large
in the prescribed class. The finite-state monochromatic block
contradiction of [CompactMachines §4](CompactMachines.md) applies.

The accompanying [exact replay](discount_check.py) checks (1) directly
for all free-bit words through a modest depth and checks large phases
using single ordinary launches. Its numerical work is not needed for
the general proof.
