# Landing on a thin set and first encounters with sparse edits

**Explore · PROPOSED, SOURCE-QUALIFIED.** Write $T$ for ordinary
shortcut Collatz, use binary logs, and put
$$
              a=.08959,\qquad a_0=.08958 .
$$
There are two ingredients. A quantitative first-passage estimate
on comparable powers follows from [Omission](../tilted-compression/Omission.md).
We then spend the weaker exponent of an **external** result over
the remaining, possibly arbitrarily large, range.

## 1. Landing law

Let $R\ge2$, $Y\ge R$ and sample a uniform odd integer in $[Y,2Y)$.
Write $\ell_R$ for the first odd state at most $R$, allowing
date zero, with $\infty$ on failure. For every subset $A$ of the
odd positive integers at most $R$ we propose
$$
  \Pr(\ell_R\in A\cup\{\infty\})\le
       C\exp(C\sqrt{\log R})\bigl(|A|/R+R^{-a}\bigr).               \tag{1}
$$
In particular the number of **all** positive starts at most $X$
whose orbits stay above $R$ forever is $O(XR^{-a_0})$. Apply (1)
to odd dyadic shells at or above the largest dyadic power at
most $R$, enlarging partial shells, then sum over initial powers
of two. Any orbit containing a shortcut state at most $R$ has
an odd state there.

We use [rStation 102, v1, Theorem 1][102] for (1) with $a$ replaced
by $g=1-H_2(1/\log 3)+1/351>.05$, including the failure estimate
and constants absorbed in $C$. We have not certified its external
inputs. For an earlier use see [SparsePassage §3][sparse].
The stage argument below follows [Barrier][barrier] from PR 229.
On $R\le Y\le R^2$ the exponential factor in (1) can be replaced
by a polynomial in $\log R$ and no external passage law is needed.

## 2. An elementary counting step

A start $x\in[2^m,2^{m+1})$ is called bad when it does not reach
a value at most $2^{m-\lceil 10^{-8}m\rceil}$ by date
$\lfloor 2000m\rfloor$. There are at most
$$
                          O(2^{(1-a)m})                             \tag{2}
$$
such starts. Indeed, on a bad path, all logarithmic ratios to
the starting value are at least $-10^{-8}m-2$ during this time.
Replacing each odd update by multiplication by $3/2$ changes
these logarithmic ratios by a total $O(m 2^{-(1-10^{-8})m})$.
For large $m$ this implies condition (1) of Omission with its
original tolerance $10^{-7}$ and horizon $2000m$. Apply the
last row of its theorem. For comparison, the earlier [LAYER][layer]
uses a horizon $300m$ to obtain $.08947$ for ordinary minima.
Our main interest here is the bound for arbitrary sets in (1)
and its use in §3.

From a start above $R$, repeatedly stop at the first crossing of
the stage threshold in (2), or at the first state at most $R$,
whichever comes first. Stop also on a bad stage start before
running that stage. All starts $x\le 2R^2$ thus reach one of
these two outcomes by time $H=O(\log R)$ since the rank $m$ of
stage starts decreases by a factor at most $1-10^{-8}$.
If the outcome is a bad integer $y$ of rank $r$, all earlier
states are at least $2^r$ by the first-crossing convention.
If the outcome is a first state at most $R$, it is in $(R/2,R]$.
Its odd part is the odd landing and each possible odd landing
has exactly one such lift.

Here is the fiber estimate used for both counts. For fixed
time $i\le H$, endpoint $y$ and $q$ odd departures, the starts
in $[U,2U)$ with all earlier states at least $B$ satisfy
$$
              1\le\frac{2^i y}{3^q x}\le e^{i/(3B)} .
$$
This gives at most $1+2Ui/(3B)$ integer starts. Summing in
$i,q$ costs at most $(H+1)^2$. For a shell with $R\le U\le R^2$
use $B=2^r$ at bad starts of rank $r$ (necessarily $2^r\le2U$)
and $B=R$ for each desired lift. Thus the number in the shell
leading to the indicated landings or failure is
$$
 \ll (H+1)^3 U\left(|A|/R+
              \sum_{r\ge\lfloor\log R\rfloor}2^{-ar}\right).
$$
An initial point equal to $R$ can be counted separately.
This proves the comparable-powers claim. It also bounds the
number of odd starts anywhere in $[1,R^2]$ with these outcomes
by $O((1+\log R)^3 R^2(|A|/R+R^{-a}))$, by summing shells
starting at $R,2R,\ldots$ and adding $|A|$.

For $Y\ge R^2$ apply the imported estimate once with floor
$R^2$ and this entire set of odd starts as targets. If a path
has the undesired outcome at $R$, then it either fails at
$R^2$ or first lands there in that set. Since $2g>a$, this
proves (1). In particular the error is paid once for the
set, not once for each target.

## 3. Sparse changes

Suppose $E\subseteq\mathbb N_{>0}$ has
$|E\cap[1,Z]|\le D Z^{1-\delta}$ with fixed $0<\delta<1$.
Let $X\ge M\ge2$ and put
$$
                    b=\min(a_0,\delta/(2-\delta)).
$$
Except for at most
$$
                  C X \exp(C\sqrt{\log M}) M^{-b}                 \tag{3}
$$
starts at most $X$, the ordinary path reaches an odd state
at most $M$ with no earlier departure from $E$. Hence any map
agreeing off $E$ produces the identical stopped path there.
This compares whole paths up to first entry. Changes at the
landing or later are unrestricted.

To prove this first consider odd sources and odd marked
departures. In $[R,2R)$ with $R=2^k$, count odd sources
encountering a mark before visiting an odd value below $R$.
Through the encounter even intermediate states are also at
least $R$. The estimate remains valid for a marked set of
count $O(Z^{1-\delta}\log(2Z))$ through height $Z$.
Overcount by allowing all starts in the shell.

* Dates later than $\lfloor2000k\rfloor$ cost $O(R^{1-a})$
  starts by [Beyond §1](Beyond.md), with floor fraction $1/2$.
* Encounters above $3R^{1+b}$ from date $k$ onward cost
  $O(R^{1-b-.000005})$ by [Beyond §1](Beyond.md). Before $k$
  they cost $O(R^{1-b})$ by the fair-prefix martingale
  $3^{J_i}2^{-i}$ and maximal inequality, since the correction
  factor in §2 is at most $\exp(k/(3R))$.
* For the remaining encounters use the fiber count with
  $U=B=R$ and $H=\lfloor2000k\rfloor$. This costs at most
  $O((k+1)^4 R^{(1+b)(1-\delta)})$, which is
  $O((k+1)^4 R^{1-b})$.

As in [SparsePassage][sparse], given a marked odd departure
before odd landing at $M$, take $R$ dyadic so that the least
odd state through the mark lies in $[R,2R)$. Then $R>M/2$.
The first odd landing at $2R$ is in the counted subset of
$[R,2R)$. For an odd source in a dyadic shell of scale at
least $2R$ apply (1), otherwise use the shell count directly.
Sum in $R>M/2$ using $a>b$ and the geometric decay after
the subpower correction. Sum the resulting bound over dyadic
source shells up to $X$, also including failure at the largest
power of two at most $M$ by (1).

For arbitrary marks include as odd marks all odd $v$ with
$3v+1=2^j e$, $j\ge1$, $e\in E$, as well as odd elements of $E$.
These enlarged sets cost at most the allowed extra logarithm
since $j\ll\log(2Z)$ for $v\le Z$. This covers even encounters
after the initial run of halvings. That initial run itself
costs at most $\sum_{j\ge0} D(X/2^j)^{1-\delta}=O(X^{1-\delta})$.
Sum the odd-source bound over the initial power of two. This
proves (3) with constants depending on $D,\delta$.

When $\delta/(2-\delta)\le .08958$ this power of $M$ is optimal
apart from the subpower factor. [SharpPassage, refinement A][sharp]
constructs one support with bounded swaps of odd inputs yielding
$\gg X M^{-b}$ disagreements even before first shortcut entry,
for $M=R-1$, $X=2R$ and all large dyadic $R$. No matching
lower bound at larger $\delta$ follows here.

[102]: https://rstation.ai/problems/collatz/papers/102
[sparse]: https://github.com/GettysburgResearch/collatz/blob/bada10b5a007fd287f4854452b64a8fb04fce763/research/three-multipliers-20261226/SparsePassage.md
[sharp]: https://github.com/GettysburgResearch/collatz/blob/bada10b5a007fd287f4854452b64a8fb04fce763/research/three-multipliers-20261226/SharpPassage.md
[barrier]: https://github.com/GettysburgResearch/collatz/blob/0ef38ad5a2843bd892590e89bf2aca6f3032a391/research/pursuit-20261211/arithmetic/BARRIER.md

[layer]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/tensor/LAYER.md
