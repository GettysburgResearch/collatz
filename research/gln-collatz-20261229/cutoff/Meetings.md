# The whole common trajectory, including where it starts

**Explore · PROPOSED · source-qualified.** Use the shortcut
$T(x)=(3^e x+e)/2$ where $e=x\bmod2$, and write
$\mathcal O(x)=\{T^j x:j\ge0\}$, with no stopping at 1.
For several starts record **every** equality between states
on different arms,
$$
 \mathcal R_{ij}=
 \{(s,t,T^s x_i): s,t\ge0,\ T^s x_i=T^t x_j\}
                     \qquad(i<j).
$$
The sets may be infinite. We include the times, values and
both departure counts at every equality. In particular this
retains the intersection of the two orbits as a set, with
no requirement of synchronized clocks. Compare
[PR 237, Meet][old] for independent agreement probabilities,
and [Second][second] for fixed-time equalities on escaping
components.

## 1. A comparison theorem

In [Joint](Joint.md), (J2) may be enlarged to include the
entire array $(\mathcal R_{ij})_{i<j}$ with the **same**
order of error. Under either law, up to an event of probability
$O_\delta(\exp(-c_\delta d^{1/25}))$, every equality has
$s>t_*$ and $t>t_*$. This includes any translates of the
intervals no matter how large. For one pair one may also
use the unequal sizes of [Five groups](FiveGroups.md)
under (G3) with independent uniform reference, giving the
corresponding $O(\exp(-c n^{.002}))$ error and respective
times $t_i,t_j$.

Here is a deterministic observation. If **either** time of
any equality is at or before its own cut then one of
$$
 T^{t_i}x_i\in\mathcal O(T^{t_j}x_j),\qquad
 T^{t_j}x_j\in\mathcal O(T^{t_i}x_i)                              \tag{M8}
$$
holds. Indeed continue for the larger of $t_i-s,t_j-t$
steps from the common vertex. Conversely (M8) gives such
an equality. Thus even the exceptional event is a function
of the pair of endpoints. Only its independent probability
needs an estimate.

## 2. Uniform avoidance of one fixed orbit

We use the elementary bound
$$
       \#(\mathcal O(y)\cap I)\ll |I|^{.97}                     \tag{M9}
$$
for every interval of consecutive integers, uniformly in y.
See [PR 266, Sixteen][six] for a stronger exponent with
more inputs. For a short proof cover the interval by at most
two aligned blocks of length $2^k$ comparable to $|I|$.
On such a block $T^k$ has at most
$\sum_{q=0}^k\min(\binom kq,2\cdot 3^q)$ distinct values.
Indeed, on $2^k b+c$ with $0\le c<2^k$ the value is
$3^q b+T^k c$ with $q=Q_k(c)$. The parity bijection gives
the binomial count, and $T^k c<3^q+ (3/2)^q$
by placing the odd steps last in the intercept. One can
use $2\cdot3^q$ for this count.

Use the latter bound through $.61k$ and the binomial bound
afterward. Both $.61\log_2 3$ and $H_2(.61)$ are strictly
below $.97$. On one orbit, $T^k$ is injective on the
nonrepeating part up to the last k states before a cycle,
and is a permutation on the cycle. Removing those at most k
states makes it injective on the entire remainder. This proves
(M9), also in the escaping case. See [Width](../algebra/Width.md)
for the entropy of the endpoint table itself.

For each independent uniform start, truncate as in Joint or
Five groups. Fix just the grade g and offset z at the final
cut. The actual endpoint, on this event, is
$\lfloor ax\rfloor+z$, $a=3^g2^{-t_i}\le1$, $N_i a\ge
N_i^{.08\kappa}$. A fixed orbit contains at most
$O((N_i a)^{.97})$ possible outputs, each with at most
$1+1/a$ preimages in the interval. The probability charge
for this event is $O((N_i a)^{-.03})$, without conditioning
on the grade or offset. Sum over all the retained g and z.
Their log count is $d^{1/25+o(1)}$ as an upper bound in
Joint, $O(n^{.005})$ in Five groups. Both are negligible
relative to $\kappa\log N_i$. Add back discarded mass.
Condition on the other arm, use independence, and take the
union over ordered pairs. This proves the required bound
on (M8). Off (M8) the recorded sets with grades can be read
in full by iterating from the cut endpoints with their
grades. This proves §1.

## 3. A discrete law of the first common vertex

In the two-coordinate setting of §1 start the intervals
at 1. Under **either law** the random set
$\mathcal O(x_1)\cap\mathcal O(x_2)$ converges in total
variation on a countable space. Write $p_y$ for the
ordinary density of visiting y and $d_C$ for component
masses as in [Components](Components.md). The atoms are

* the empty set, of mass $1-\sum_C d_C^2$,
* the orbit from a nonperiodic y, of mass
  $p_y^2-\sum_{Tz=y}p_z^2$,
* the bare cycle of a periodic component C, of mass
  $d_C^2-\sum_z p_z^2$, summed over the noncycle
  immediate predecessors z of its vertices.

Indeed any nonempty intersection is one of the indicated
sets. On the independent sample both starts must visit y
and they cannot both visit the same predecessor if the
common orbit begins at y. Conversely these conditions
suffice. The same partition works at a cycle using whole
basins. The empty-set probability converges by component
exhaustion. There is no lost mass since the proof of
Components (1), for $w(u)=u$, telescopes these nonperiodic
weights to $d_C^2$ on each escaping ray, or to the sum of
the side squares on a cycle. Pointwise convergence of the
atoms therefore gives total variation convergence. Apply
§1 to return to the sampled law. This does not give a
rate to the limiting masses.

## 4. Consequences for a proposed closure

For a large prime p, sample $1\le z\le p$, pair z with the
least positive representative of $P(z)$ modulo p. For any
fixed $0<\eta<1/2$, uniformly over polynomials with
$2\le\deg P\le p^{1/2-\eta}$, the law in §3 holds by
[Curves](Curves.md) and the Weil estimate there.
Thus Collatz is equivalent to existence of one sequence of
such primes and polynomials on which all but $o(p)$ pairs
have a common trajectory. One may even require a common visit
by $\lfloor 5\log_2 p\rfloor$ on both arms, since under
convergence this deadline works already for a proportion
tending to one by [Samples](Samples.md) and §1. If there is
a failure, **any** polynomial representations of component
preserving maps on $1-o(1)$ of the interval have to be
affine or have degree at least $p^{1/2-o(1)}$. Excluding
constants causes no problem in the latter assertion, since
the empirical largest component mass then stays below one.

There is a more selective test at the *central* date.
Put $l=\log_2 p$, $\lambda=1-(\log_2 3)/2$,
$h=\lfloor l/\lambda\rfloor$ and
$\sigma=(\log_2 3)\sqrt{l/\lambda}/(2\lambda)$.
Count just
$$
    \frac{\sigma}{p}\#\{1\le z\le p:
      T^h z=T^h\langle P(z)\rangle_p\ge3\}.                       \tag{M10}
$$
Here $\langle\cdot\rangle_p$ uses positive representatives.
By (J2), after multiplying by $\sigma$, the change from
independent starts is $o(1)$ uniformly. By [PR 237, Second
(1)][second] the limit of (M10) is therefore

* zero under convergence of all starts,
* strictly positive and finite under escape without any
  additional cycle,
* infinite in the presence of any additional cycle.

Thus a sequence of polynomials with **few** such
nonstandard endpoint equalities would suffice. Even a
subsequence with bounded (M10) would exclude extra cycles.
The asymptotic assertions about this test depend on Second.
The trichotomy for independent starts is already there.

The timing issue is significant for any construction by
common preimages. Regardless of Collatz, (M8) shows that
a joint small-bias law cannot be supported on pairs merged
at early dates. This remains true if one arm can be followed
for an unlimited time and only the other arm has to arrive
by its cut. We do not construct pairs with enough later
agreement or prove the required upper bound in (M10).

[old]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/MEET.md
[second]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/meetings/SECOND.md
[six]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/tilted-compression/Sixteen.md
