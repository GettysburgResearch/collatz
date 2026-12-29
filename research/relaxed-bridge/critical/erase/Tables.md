# Why finite families of affine tests still require long forward paths

**Explore · PROPOSED.** The proof is elementary, using
[Signed §6](Signed.md). It concerns ordinary equalities of trajectories
on **both** arms, including unequal clocks. It does not apply to
the forward edits in [Two](../../eliminate/Two.md). It does not
show there is any Collatz failure.

## The proposed method

Call $x$ bad if no iterate of $T(2v)=v$, $T(2v+1)=3v+2$ reaches 1.
A finite tuple of positive integers is bad when every member is.
An example of a useful implication would be that every bad pair
$(n,3n)$ supplies a bad pair $(m,3m)$ at some $m<n$.
Indeed a proof which always furnishes this decrease would rule out
all such pairs. For an application to the full conjecture one would
also have to force existence of a bad pair from a single failure.
The theorem below concerns the proposed decrease alone, with no
assumption of badness.

Allow a finite nonempty set of types $P$. For each type fix a finite
nonempty tuple of integer affine functions $F_{P,i}(v)=a_i v+b_i$
with $a_i>0$. A parameter $v$ is admissible for its type when $v$
and all values of the tuple are positive integers. Consider the
following reduction from $(P,v)$ to $(Q,w)$ with **strict** $w<v$,
both admissible. For every output member $i$ there must be an input
member $j$ and two nonnegative integers $k,L$ with
$$
          T^L F_{Q,i}(w)=T^k F_{P,j}(v),\qquad k\le h.          \tag{1}
$$
There is **no bound on $L$**. Members may use different witnesses,
and several output members may draw on the same input. Only the
forward horizon $h$ on the input side is charged. Such a reduction
really sends bad tuples to bad tuples.

## The obstruction

There are constants $M\ge1$, $\eta>0$, $c>0$ depending only on the
family, such that for every specified initial type $P$, every
sufficiently large $X$, and every integer $1\le h\le(\log_2 X)/(300M)$,
there are at least
$$
                        c X 2^{-M h}                            \tag{2}
$$
distinct admissible parameters $w\in[\eta X,2X)$ with the following
property. At $w$ some type $Q$ admits **no reduction (1) whatsoever**
with horizon $h$. The type can vary with $w$. In fact each obstruction
is reachable by fewer than $M$ successive reductions from an instance
of type $P$ in $[X,2X)$, allowing the empty chain.

In particular bounded forward clocks cannot give a universal table
even with unbounded searches on the donor side, arbitrary arithmetic
guards or no algorithmic restriction at all. At horizon
$\lfloor(\log_2 X)/(300M)\rfloor$ the number in (2) is
$\gg X^{299/300}$. The theorem does not exclude proving a reduction
only under additional information supplied by a failure, nor does it
rule out unbounded families of differently shaped tuples.

## Proof

Choose a negative integer $s$ so that every form at $s$ is negative,
and a common upper bound $U$ for their magnitudes there. Apply
[Signed §6](Signed.md) with $\delta=1/2$ and constant $C$ so large
that every positive value $F_{Q,i}(w)$ for $w\le n$ is at most
$Cn$ for large $n$. Fix its finite list $\mathcal L$. Form the
finite set $\mathcal A$ consisting of the identity and all functions
$$
                         F_{Q,i}^{-1}\circ f,\qquad f\in\mathcal L.
$$
Here inverse means the ordinary affine inverse over the rationals.
All functions in $\mathcal A$ have positive slopes. Take
$M=|\mathcal A|$ and set $B=Mh$.

Start with the positive fraction of parameters $n\in[X,2X)$,
$n\equiv s\bmod 2^B$, for which the list applies. For any chain
of $r\le M$ steps, every member of the resulting tuple is an
ordinary donor of some original member by date $rh$. To see
the composition rule, suppose $T^L y=T^k x$ and
$T^{L'} z=T^{k'} y$. Continuing the second equality for $L$
steps gives $T^{L'+L} z=T^{k+k'} x$. Repetition proves the bound.

Thus every parameter in the chain belongs to
$\{A(n):A\in\mathcal A\}$ by using even one member of its tuple.
There cannot be $M$ strict decreases among these at most $M$
values. Repeatedly choose a reduction when one exists, stopping
in fewer than $M$ steps. The final value is at least $\eta X$
for a fixed positive $\eta$, by the finite set of positive slopes.
Moreover any such final value is attained from at most $M$
initial parameters by injectivity of each affine function.
There are $\gg X/2^B$ initial parameters to use, proving (2).
