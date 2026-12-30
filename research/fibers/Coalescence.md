# Many exact mergers after filling a parity interval

**Explore · PROPOSED, source-qualified.** We use
[Height §3](../escape-obstruction/Height.md), including its
[Erasure](../escape-obstruction/Erasure.md) and finite-place
Subspace Theorem inputs. This applies to **ordinary positive
integers**. Even in a box translated arbitrarily far up the
number line, the same-grade endpoints lie near a common center
for each grade. The center can be huge. Its magnitude does
not enter the bound on the number of endpoints.

## 1. Statement

Use the shortcut $T(x)=(3^e x+e)/2$, $e=x\bmod2$, binary
logs, $\gamma=\log 3$ and $\nu=1-\gamma/2$. Write $Q_m$ for
the number of odd departures before date $m$. Fix $c>0$ and
a compact subinterval $J$ of $(0,1)$.

* Choose **any** nonnegative integer $B$. Take the box
  $B2^m\le X<(B+1)2^m$.
* Prescribe every shortcut parity through date $m-1$ outside
  **any** consecutive interval $I$ of length $l\ge cm$.
  Require exactly $k$ ones inside $I$, with $k/l\in J$.

There are $N=\binom lk$ such positive integers by parity
bijectivity, with the same $K=Q_m$. Put
$$
            t=\lfloor \gamma K/\nu\rfloor,\qquad d=m+t .
$$
For any fixed $\epsilon>0$ there is $\eta>0$ such that for
all large $m$, uniformly over the choices above, all but
$N2^{-\eta m}$ members $X$ satisfy
$$
 \boxed{\quad
 \#\{Y\text{ in this family}:Q_d(Y)=Q_d(X),\
                        T^dY=T^dX\}\ge N 2^{-\epsilon m}.
 \quad}                                                         \tag{1}
$$
The pairs in (1) have the same affine map at length $d$.
In particular changing $B$ to any nonnegative
$B'\equiv B\bmod 2^t$ preserves all these mergers, after
translating every launch by $(B'-B)2^m$.

In the same family, every subset on which $T^d$ is injective
has size at most $N2^{-\eta' m}$ for some $\eta'>0$. One
example consists of all positive periodic points together with
one forward ray from each escaping component. Choose one
nonrepeating orbit per equivalence class under eventual meeting.
The chosen orbits are disjoint, none meets a cycle, and
advancing a fixed number of times on any of these rays or
cycles is injective.

This example population also appears in [Short words §7][short].
For unconditional translated counts see [Periods][periods],
and for endpoint counting with a grade see [Window][window].
The point here is uniformity **inside** a possibly exponentially
rare parity family with the exterior chosen arbitrarily.

## 2. Proof

For each $X$ the map formula gives
$$
              T^m X=3^K B+z_X,\qquad 0\le z_X<3^K .
$$
Write $j=Q_d-Q_m$. By [Height §3](../escape-obstruction/Height.md)
applied to the word of length one in Erasure (2), except for
$N2^{-\eta_0 m}$ choices, the cumulative odd count in the extra
segment through each length $u\le t$ differs from $u/2$ by at
most $\delta m$. Here $\delta>0$ is any fixed small accuracy
and $\eta_0>0$ depends on this accuracy. Taking differences
gives a discrepancy at most $2\delta m$ on every suffix.
Thus for such $X$
$$
 T^dX=3^{K+j}2^{-t} B+3^j2^{-t} z_X+E_X,
       \qquad 0\le E_X\le t\,2^{2\gamma\delta m}.
$$
Indeed each additive contribution in the last $t$ steps is at
most the product of the later shortcut multipliers. The middle
term is at most $2^{\gamma K-\nu t+\gamma\delta m}$ and
$0\le\gamma K-\nu t<\nu$.

For fixed $j$ the first term is common. More precisely, put
$L=\lceil2\gamma\delta m\rceil$. Each suffix of length $u$
has multiplier at most $2^L(\sqrt3/2)^u$. Thus the additive
error is bounded by $2^L/(2-\sqrt3)$ by geometric summation
with additive term at most $1/2$. The middle term is at most
$(2/\sqrt3)2^L$. Their sum is less than $5\cdot2^L$.
Since $|j-t/2|\le L/\gamma$, the number of possible integer
endpoint and grade pairs among the retained words is at most
$$
                       (2L+1)5\cdot2^L.
$$
For $\delta$ small this is at most $2^{\epsilon m/2}$.
All groups smaller than the bound in (1) together contain at
most $N2^{-\epsilon m/2}$ words. This proves (1) after allowing
for the discarded inputs. The high quotient $\lfloor X/2^d\rfloor$
is the same throughout the box since $d\ge m$ and the box is
aligned. Hence grade and endpoint determine the length-$d$
map. A translation by a multiple of $2^d$ leaves the parities
unchanged up to $d$ and shifts the output by the same multiple
of $3^{K+j}$, proving the asserted invariance.

For injectivity observe that $\liminf m^{-1}\log N>0$
uniformly by the restrictions on $l,k$. Take $\epsilon$
smaller than that lower bound. At most one retained input
per endpoint is allowed, proving the second claim.

For example take $I=[0,m)$ and $k=\lceil m/\gamma\rceil$.
Already restricting to all multiplier survivors through date $m$ of this grade
costs only a factor at most $m$ by cyclic rotation at a minimum
of the centered partial sums. Thus all but an exponentially
small fraction of these survivors have at least
$2^{(H_2(1/\gamma)-\epsilon)m}$ partners **surviving through date $m$** in the
same box and same grade at both dates, coalescing by $d$.
This follows by the same endpoint count applied to the
restricted family, decreasing the accuracy first.

A large class with one endpoint can consist entirely of
exceptional orbits if that endpoint is itself exceptional.
No singled-out word is guaranteed a partner. None of these
counts proves that an escaping ray or a cycle is absent.

[short]: https://github.com/GettysburgResearch/collatz/blob/4fa77c26c2f964d9b004bf4a7706eccf60becc48/research/lichtman-sieve/SHORT_WORDS.md
[periods]: ../dec29/Periods.md
[window]: https://github.com/GettysburgResearch/collatz/blob/8882d3d19448c10def26dd4e86c6f144438bb5d0/research/adelic-synthesis-20261216/sustain/renewal/WINDOW.md
