# P-complete finite prediction before permanent entry to ordinary Collatz

**Explore · PROPOSED.** Use $T(2z)=z$, $T(2z+1)=3z+2$ on
positive integers. Call an integer prime to three a unit. For every
$\epsilon>0$ we give one autonomous map $W$ with these properties.

* On every unit $W=T$, with identical trajectories forever. The
  odd branch is injective. Even steps are unchanged, and all
  corrections belong to $\{-2,0,1,4\}$. The step is in logspace-uniform
  $\mathrm{TC}^0$.
* At most $2^{O(n^\epsilon)}$ starts of binary length $n$ differ from
  the ordinary trajectory at **any** date. Each ordinary orbit
  encounters at most one changed argument.
* Every $W$ orbit enters the units in $O(n)$ steps, including
  launches outside the construction. Thus $W$ and $T$ have exactly
  the same cycles, and the same collection of infinite trajectories
  up to removing finite initial segments. Universal convergence for
  $W$ is **equivalent to the ordinary Collatz conjecture**.
* Both parity after $n$ steps and strict drop by date $n$ are
  P-complete for $W$, on the same reduction inputs. Every such
  input under ordinary $T$ already drops at step two.
* Restricted to units the two $W$ questions are equivalent under
  deterministic logspace many-one reductions to the respective
  **unrestricted ordinary** questions by [UnitLaunch](UnitLaunch.md).
  P-hardness of these restrictions remains open.

[PR 251, Three][three] gives the scaling by three, the same correction
set, all-time agreement bound and descent hardness. The new
features are the simultaneous parity reduction, strict control of
the time to the ordinary tail on **all** inputs and the direct
ordinary reductions to the untouched part. The modified map may
enter a different ordinary orbit from the one followed by the same
starting value under $T$. No claim of convergence for either map
is made.

## 1. The rule

Use the schedule and region of [Unit §§1–4](Unit.md), with
$2/p\le\epsilon$. In particular $P$ ranges through sufficiently
large powers of two,
$$
 N=1024P^p,\quad B=3\cdot2^{N-2},\quad
 L=3P(2P+1),\qquad H=B(3/2)^L.
$$
Use the same simulation with input sentinel field $v$, except
that the nominal launch is now
$$
                       X=B+12v+5 .
$$
Its initial half-state is the odd integer $B/2+6v+3$, so decode
$v$ by subtracting $B/2+3$ and dividing by six. Require a valid
integer field when reading input. The new bound
$|X-B|<2^{2P+6}$ is still within all margins of Unit.
Write $D(u)$ for the rule of Unit in this region with this one
decoding change. In particular $|D(u)-T(u)|\le1$.

Add the label $i=q=-1$ in the test of Unit (1), centered at
$2B/3$, with $D(u)=T(u)$ there. This retains label uniqueness by
Unit (2), which allows signed exponents. The cutoff can always
be taken sufficiently large. Define
$$
 W(x)=\begin{cases}
         3D(u)& x=3u,\ u\text{ odd and in one of these regions},\\
         T(x)&\text{otherwise}.
       \end{cases}
$$
The background corrections of Unit are **not** used. Since
$T(3u)=3T(u)-1$ on odd inputs of this form, the changed values
differ from ordinary ones by $1+3(D(u)-T(u))$. They are multiples
of three, whereas all unmodified odd images are 2 modulo three.
Injectivity of $D$ on the odd sources follows from its unit bound.
This proves odd injectivity of $W$. The step complexity is the
same as in Unit. The number of changed arguments of a given length
has the same bound as the region size there.

As in [Three §1][three], an ordinary odd departure enters the units,
which are invariant under halving and the odd rule. Thus the
exceptional launches are exactly those whose odd part is changed.
There is at most one such launch of a given length per changed
argument. Summing over shorter lengths proves the all-time
assertion.

## 2. Permanent exit in linear time

An odd departure of $W$ either leaves the multiples of three
permanently or is one of the displayed activations. Before the first
activation and between successive activations all intervening steps
are halvings. Consider consecutive activated odd arguments $3u,3u'$
at distance $d\ge1$ in time. Then
$$
                   u'=2^{1-d}D(u).
$$
If the first lies at scale $N$, $d\le 1.1N$ for all sufficiently
large scales by the height interval of Unit. The next scale cannot
be larger since $N'\ge8N$ on going up and $D(u)\le 2u$.

At the **same** scale use (1) of Unit with the two labels $(i,q)$
and $(i',q')$. The single odd step has relative error at most
$1/u$ from $3u/2$ and the halvings are exact. Therefore
$$
         \left|3^{q+1-q'}2^{i'-i-d}-1\right|\le 2^{-\Omega(N)} .
$$
The exponents are $O(N)$, so the two-logarithm bound in Unit (2)
forces $i'=i+d$ and $q'=q+1$. This includes the new negative label.
Consequently the total time between activations staying at this
scale is at most $N$, regardless of whether their data could have
arisen in a simulation. The time to a lower scale or the final
unmodified odd departure costs another $O(N)$. The scales decrease
geometrically. The first activation, if present, has $N=O(n)$
because its only preceding steps were halvings. This gives $O(n)$
time to a unit in all cases.

## 3. Both hard decisions

Use the same Rule 110 input and parameters as Unit and launch
$$
                            Z=2X-1 .
$$
This has length $N+1$. Since $X\equiv2\pmod3$, its quotient $Z/3$
is odd and lies in the region with label $(-1,-1)$.
Hence $W(Z)=3X$. For the next $N$ steps the states are exactly
three times those in Unit with the new initial field. That proof
keeps all odd sources through date $N-1$ inside the correct
region, and even steps respect scaling. Consequently the parity
at date $N+1$ is the computed answer. On a yes path the quotient
drops below $B/64<Z/3$ and on a no path it stays at least $X>Z/3$.
Thus the same $Z$ also realizes the descent answer. In contrast,
$T(Z)=3X-1$ is even and $T^2(Z)=(3X-1)/2<Z$.

## 4. A smaller correction giving a direct ordinary algorithm

There is a useful boundary to this construction. Suppose a fixed
logspace-computable rule $U$ changes only odd multiples of three
and satisfies $|U-T|\le1$ everywhere. No support bound is needed.
Then both binary-length decisions can be computed by **two
successive parallel batches** of ordinary parity queries, with
deterministic logspace computation between and after them.
In particular if ordinary parity is in L then both decisions for
every such $U$ are in L.

Indeed while $3u$ is still a multiple of three, an odd step can
stay in that set **only** by adding one to $T(3u)$, which gives
$3T(u)$. Even steps automatically give the scaled orbit.
Consequently the first segment is three times the ordinary
trajectory of the quotient, up to the first odd departure failing
this test. The result of that departure is a unit and its entire
suffix is ordinary. An initial unit needs only this last stage.

In each batch recover all ordinary parities through the requested
horizon by [UnitLaunch §1](UnitLaunch.md), computing date zero
directly. All states follow by the prefix affine formulas using
logspace arithmetic. Between batches locate the first exit, if
present, using the given step algorithm. The new ordinary start
for the second batch is computed from the resulting state. This
uses intermediate access to the first batch, with no assertion of
a single many-one reduction. It is the choice of multiple **different**
scaled children in §1 that avoids this argument at bound four.

The finite checks in [check_exit.py](check_exit.py) test the
rescaling, the chronology and the same-input distinction. The
uniform exit time and the two-batch algorithm are mathematical
arguments.

[three]: https://github.com/GettysburgResearch/collatz/blob/cf9f7e5d031bddf0421be739c2875e351c571cb2/research/inverse-circuits-20261220/THREE.md
