# When scattered parity samples separate ordinary states

**Explore · PROPOSED.** A sufficiently long **total** of sampled
intervals recovers the state from an arbitrary translated interval,
at a logarithmic cost in extra bits. The gaps may also be logarithmic
in the width of the launch interval. The result is about distinct
continuations. If launches have already merged, unobserved pieces
cannot in general be recovered.

## 1. Decoding claim

Use $T,J,F,R$ as in [Packing](Packing.md). Take an interval of
$2^k$ consecutive positive launches in any location. Sample parities
on a bounded number of disjoint intervals $[s_i,e_i)$ within
$[0,Ck)$ for fixed $C$. In each preceding gap $[e_{i-1},s_i)$,
with $e_0=0$, also record its number of ones. Denote this entire
observation by $W$. The boundaries are given to the decoder.

Suppose that two launches $x,y$ in the interval give the same
$W$ and $T^{e_r}x\ne T^{e_r}y$, where $r$ is the last sample index.
Then
$$
  L:=\sum_i(e_i-s_i)
    \le\log |x-y|+\sum_i\max\{R_x(e_{i-1},s_i),R_y(e_{i-1},s_i)\}
                                      +o(k).                      \tag{1}
$$
The error is uniform over the location, the starts and the intervals,
for fixed $C$ and a fixed bound on $r$. In particular if
$L\ge(1+\epsilon)k$ and all sampled launches have suffix rises
$o(k)$ in the gaps, $W$ determines the exact last state for all
sufficiently large $k$. It determines the initial state as well
on a family with distinct last states. Omitting the gap counts
leaves at most $(Ck+1)^r$ possibilities for the last state.

For instance consider any single cycle or infinite simple orbit
and take all its states in the launch interval whose paths stay
in $[M,M2^{o(k)}]$ through the observation. Every suffix rise
is $o(k)$ since all additive terms are nonnegative. Distinct
states have distinct continuations. The samples may occupy an
arbitrarily small **fixed** proportion of the observation span,
provided the number of intervals stays bounded and their total
is long enough. No relation between $M$ and $2^k$ is required.
If the total sampled length is smaller, (1) still gives separation
of initial states by at least $2^{L-o(k)}$ within an observation.
For a sample starting at zero this includes the usual single-block
parity-residue bound. Across arbitrary gaps there is no requirement
that the two unobserved parity words agree.

## 2. Proof

At each start and end of a sampled interval the two odd counts
agree exactly by the extra records. In a sampled interval put
$$
 Z_i=2^{s_i}3^{-J_{s_i}}(T^{s_i}x-T^{s_i}y)
     =2^{e_i}3^{-J_{e_i}}(T^{e_i}x-T^{e_i}y).
$$
They are nonzero since the last states differ.
The finite-place bounds of Packing §3 hold with no rounding terms.
Despite the possible size of $x,y$, these numbers have magnitude
$2^{O_C(k)}$. Indeed each normalized trajectory
$2^j3^{-J_j}T^j x$ is its launch plus the sum of its increments,
each at most $2^{Ck}$ in the given range. At a sample boundary
the launches enter the difference with coefficient one.
Writing $Z_0=x-y$, the gap contribution satisfies
$$
 \log |Z_i-Z_{i-1}|\le
 -\min_{\substack{e_{i-1}\le t\le s_i\\z\in\{x,y\}}} F_z(t)
                           +O_C(\log(k+1)).
$$
This uses two independent sums of increments within the gap
with their respective odd counts. Since the endpoint excesses
agree, adding $F_x(s_i)$ yields just the maximum in (1), up to
the log error. For the first coordinate add $\log |x-y|$ too.
The three greedy bases, the rank inequality and the rational
Subspace Theorem of Packing §4 now give (1). The integer heights
after clearing denominators are bounded in terms of $k,C$ alone.
This proves the stated uniformity. The proof is ineffective.

## 3. Control cases

Here are two ways to see why terms in (1) matter.

* On one initial sampled interval, the two launches $x$ and
  $x+2^L$ give exactly the same sample and have different final
  values. Thus the coefficient of the initial separation term
  cannot be decreased.
* For an unobserved gap of $g$ initial odd steps, starts
  $2^g v-1$ and $2^g(v+1)-1$ separate by $3^g$ during the gap.
  They have identical counts there. This demonstrates expansion
  even under the gap record, although an odd separation alone
  cannot produce a subsequent nonempty matching sample.

[check.py](check.py) tests the affine and valuation identities,
including arbitrarily translated small intervals and unequal
gap words. It does not test the ineffective asymptotic conclusion.
