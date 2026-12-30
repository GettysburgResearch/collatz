# Measuring every component by a bounded function of adjacent masses

**Explore · PROPOSED · source-qualified.** We give a version of
[PR 266, Constant][old] that counts cycle components as well as
escape components. It uses *first* visits and a different split at
each vertex. The limit in the test can even be removed.

Let $T(2x)=x,\ T(2x+1)=3x+2$. For a positive integer $v$ let
$p_v$ be the natural density of the set of starts ever visiting $v$.
Components C are classes for eventual meeting, possibly at
different dates. Write $d_C$ for their natural densities. We use
the following inputs of [PR 246, Flux §§2–3][flux] and
[Diagonal §§1–3][diag], including the results cited there.

1. These densities exist, $d_C>0$, $\sum_C d_C=1$.
2. For any $\epsilon>0$ a **finite** set of starting values
   suffices to visit all $v$ with $p_v>\epsilon$. Indeed, choose a
   fixed large threshold in the uniform stopped comparison of Flux
   §3. Any $v$ missed by every possible fresh start has band
   density at most $\epsilon$ in the limit, uniformly in $v$.
3. Along a forward ray in an escaping component $p_v\to d_C$.

For $u\in[0,1]$ let $w(u)$ be bounded and nondecreasing, continuous
with $w(0)=0$. Then
$$
 \boxed{\quad \sum_{x\ge1}p_x\big(w(p_{Tx})-w(p_x)\big)
                      =\sum_C d_C w(d_C).\quad}                  \tag{1}
$$
In particular, for $w_t(u)=(t-1/u)_+$ extended by zero,
$$
 J(t)=\sum_{x\ge1} p_x\big(w_t(p_{Tx})-w_t(p_x)\big)
     =t-\sum_C\min(td_C,1),\qquad t>0 .                          \tag{2}
$$
Thus $t-J(t)$ increases to the total number of components, infinity
allowed. The slope changes determine the multiset of positive
densities with multiplicity. **Collatz is equivalent to $J(2)=1$**,
since $J(2)=(2\max_C d_C-1)_+$ and the component of 1 exists.
In particular $J(2)\le1$ and the exact lower bound is missing.
Another test, with $w(u)=u$, computes the probability of eventual
meeting for two independent starts uniform in $[1,X]$ in the
limit $X\to\infty$. It gives $\sum_C d_C^2$, by first taking
finite lists of components of total density tending to one.

## Proof

Put $\Phi(u)=u w(u)$. Each summand is nonnegative by inclusion.
At a nonperiodic y the incoming sets visiting x with $Tx=y$
are disjoint and cover the set visiting y except for y itself.
Thus $p_y=\sum_{Tx=y}p_x$. The contributions of the incoming
edges sum to $\Phi(p_y)-\sum_{Tx=y}\Phi(p_x)$. Telescope this
over all ancestors at distances less than N, including y. The
boundary at distance N tends to zero since the total mass there
is $p_y$ and its maximum tends to zero. Indeed any finite list
of seeds makes only finitely many visits on its way to y, and
no seed missing y can reach any such ancestor. Apply input 2.

We obtain $\Phi(p_y)$ from this tree. On an escaping ray the
trees increase to the whole component and input 3 gives
$\Phi(d_C)$. For a cycle component every cycle vertex has
$p_y=d_C$ and every cycle edge contributes zero. The finitely
many noncycle predecessors x of cycle vertices have
$\sum p_x=d_C$ by partition at the first entry. The tree at each
such x and its own outgoing edge together contribute
$p_x w(d_C)$. This proves (1) in all cases and (2) follows.

For comparison, set $a=p_{2y}$, $b=p_{(2y-1)/3}$ with missing
term zero, $c=p_y$, $F(u)=\min(u,1)$. The local contribution to
(2) is
$$
       F(ta)+F(tb)-\frac{a+b}{c}F(tc)                           \tag{3}
$$
with value zero at $c=0$. It is in $[0,1]$ and vanishes at
$c\le1/t$. Indeed $a+b=c$ off cycles, and one of $a,b$ equals c
on cycles. The factor in (3) is important. Using the ordinary
tree formula on a cycle would count the first entries twice in
the linear part. No cycle flag occurs in the formula.

## Recovering the input at one address

For a positive y and $n\ge1$ run n inverse gaps, beginning at y,
replacing $v$ by $(2^g v-1)/3$ for any $g\ge1$ giving an integer.
One gap includes the $g-1$ intermediate doublings. Reject a branch
as soon as it revisits the original y, **including at intermediate
steps**. For each accepted word ending at x count $1/x$. Let the
result be $I_n(y)$. Then
$$
             \lim_{n\to\infty} I_n(y)=\nu p_y,
                    \qquad \nu=\log 2-\tfrac12\log3.              \tag{4}
$$
On a nonperiodic vertex the sum is the integral of $1/(y-B)$
against the finite trit fibre $M_n^y$ in [Diagonal §2][diag].
Indeed the affine map from x to y is $A_n x+B$ and the mass
of the word is $A_n$. The uniform gap in Diagonal (6) makes this
a bounded continuous test on the support, and Diagonal (7)
gives (4). On a periodic vertex, partition by noncycle
predecessors z at first entry into the cycle. For n large the
sum is exactly a finite sum of $I_{n-q_z}(z)$, where $q_z$
counts odd departures on the path from z to its first hit of y.
The starts already on the cycle no longer occur. This proves (4).
In both cases the inverse representation uses odd starts and
fixes the exact number of odd departures on the path.

For finite computation, restricting total elapsed length to at
most $8n$ changes $I_n(y)$ by at most
$$
       \frac{e^H}y\,9^n(2/3)^{8n}
$$
where H bounds the sum of odd log corrections on simple paths
as in Diagonal (6). Indeed every first-hit path is simple up to
its endpoint, so $1/x\le e^H A_n/y$. Over all words the mass
outside that length is bounded by $3^n$ times the tail probability
for n independent gaps of probabilities $2^{-g}$. Apply Markov
with moment $\mathbb E(3/2)^g=3$.

In particular (2) can use only inverse finite words, taking n to
infinity **before** extending the sum over x. This procedure supplies
neither a lower bound at $t=2$ nor a rate of convergence to one. In
fact [Diagonal (4)][diag] already isolates the question at one
specific address. The extra information here is the full component
spectrum, without classifying the positive integers by fate.

[Checks](check_components.py) exercise the graph algebra on finite
models with both escaping and cycling parts and independent forward
and inverse implementations of the first-hit truncations.

[old]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/exclude-escape/Constant.md
[flux]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/FLUX.md
[diag]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/DIAGONAL.md
