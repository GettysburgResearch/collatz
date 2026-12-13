# Two independent wires inside the parity test

**PROPOSED, conditional on the planar two-error theorem of
[OpenAI, Arithmetic tensor geometry](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Arithmetic-tensor-geometry-December-11-2026/build/main.tex#L234-L281).**
The preprint has not been independently verified here. The
reduction to its hypothesis is elementary. We use the *actual*
chronological parity word of each ordinary start. The three
registers see disjoint pieces of that word.

Use [PROFILE](PROFILE.md), including its constants
$a=\tfrac12\log_2 3$ and $c=1-a$, the window (1) and the
central test tensor $A_n(E)$. Fix three distinct points
$P_1,P_2,P_3$ of the Euclidean plane. Split the word at
$j=\lfloor rn\rfloor,\ h=\lfloor sn\rfloor$ with
$$
             0<r<s<1,\qquad r<c s,\qquad s-r>c(1-r).               \tag{1}
$$
For example $r=1/8,\ s=3/4$ work. Put
$$
              A=ar,\qquad B'=c(1-s),\qquad
              d_{ik}=|P_i-P_k| .
$$

Use the cost and approximation conventions of
[the earlier high-grid comparison](../grid/TENSOR_GRID.md)
at these three points. Explicitly, a shared index of size m on
a nonempty subset I of the points is
$$
      D_I(m)=\sum_{i=1}^m\bigotimes_{p\in I}e_i ,
$$
with unit factors elsewhere. Its cost is $\Delta(I)\log_2 m$,
where $\Delta$ is half the perimeter of the convex hull,
the distance on a segment, zero at a point. Costs add for
tensor products. One can apply any complex linear map locally
at each point, jointly on its registers. Let Z be a sum of
$2^{o(n)}$ such restrictions of products, W their maximum cost.
Use the two errors and dyadic condition of PROFILE (3).

**Theorem.** Suppose $\|A_n(E)\|_F^2=2^{cn+o(n)}$. Then
$$
                 \boxed{W\ge n(d_{12}A+d_{23}B')-o(n).}           \tag{2}
$$
This holds even after replacing the ones by any subset with
the same exponential size, using error relative to its norm.
For $A_n(E)$ itself there is a matching upper bound with
integral Z and no divisible error.

For the short second block from PROFILE §5 use error relative
to the central reference $D_n$. In case of **any** failure of
convergence the full cost (2) is necessary and attainable.
If all positive starts reach one, zero cost suffices. This
consequence uses the dependencies of PROFILE §5. The profile
for the reference itself always attains (2).

## 1. Local labels at the middle block

For the lower bound restrict to the typical block masks of
PROFILE §2, a common copy tag, a triple of typical grades
$p_1,p_2,p_3$, and a terminal integer y at most $2^{o(n)}$.
The terminal restriction uses only the final register as in
PROFILE §3. These boxes have disjoint entries. The same selection
as in that section yields one containing $S=2^{cn+o(n)}$ ones
with squared error $o(S)$.

Write $u,v,t$ for prefix, middle and suffix and $m=h-j$ for
the middle length. The prefix label d and suffix label z are
$$
 d=C_u/2^j\bmod3^{p_1},\qquad z=F_t^{-1}(y)\in
             \mathbb N_{>0},\qquad z\le 2^{c(n-h)+o(n)}.
$$
Restrict the suffix coordinates accordingly. Each z determines
its t uniquely. There are
$P=3^{p_1}=2^{An+o(n)}$ possible d and we can take
$Q=2^{B'n+o(n)}$ possible z, padding harmlessly by zero
coordinates when needed. Every one requires
$$
             2^m z\equiv C_v+3^{p_2}d\bmod3^{p_1+p_2}.            \tag{3}
$$
Crucially, v **alone determines both labels** wherever it is
used. First reduce (3) modulo $3^{p_2}$. This selects at most
one z since $a(s-r)>c(1-s)$ by (1). Then (3) gives d uniquely.

For a given d the number of possible u is at most
$M=2^{c j+o(n)}$ as in PROFILE. For each pair $(d,z)$
the number of possible v is at most
$$
             N=2^{m-a h+o(n)}=2^{(c s-r)n+o(n)} .
$$
Indeed (6) of PROFILE bounds $C_v$ by $2^{m+o(n)}$ and
(3) fixes it modulo $3^{p_1+p_2}$ at a fixed middle grade.
Here $c s-r>0$ is exactly the other strict inequality in (1).
In particular
$$
                  S/(MN)=2^{(A+B')n+o(n)}.                        \tag{4}
$$

## 2. Recovering complete wires with both errors

Pad by zero coordinates to integer bounds M,N and sample
independently one u per d and one v per pair. Each original
one survives with probability $1/(MN)$. Every error entry
survives with probability at most this, including entries with
mismatched labels. By maximizing the number of ones minus a
slowly diverging multiple of squared error as in PROFILE, some
choice keeps at least $S/(2MN)$ ones with relative error
tending to zero. Use zeros for any missing suffix coordinates.
The resulting tensor is
$$
       Y_H=\sum_{(d,z)\in H}e_d\otimes e_{(d,z)}\otimes e_z
$$
for a bipartite graph $H\subseteq[P]\times[Q]$ of density
$\delta=2^{-o(n)}$ by (4). Its approximation has squared
error $o(|H|)$.

Here is the step that permits **both** errors at once. Take
$J=\lceil (1+\ln(PQ))^2/\delta\rceil=2^{o(n)}$ copies of
the approximation. In each copy permute the two vertex sets
uniformly and independently, permuting the pair register
accordingly. In the middle register keep exactly those
coordinates that are edges of this permuted graph and that
were not edges of any previous graph. Sum the resulting tensors.
The target is
$$
       Y=D_{\{1,2\}}(P)\otimes D_{\{2,3\}}(Q)
$$
except for any uncovered edges. The expected number of such
edges is $PQ(1-\delta)^J=o(PQ)$. The middle projections have
disjoint images. Conditional on the permutation in copy i,
each error entry in that copy is kept with probability at
most $(1-\delta)^{i-1}$ over the earlier permutations.
Consequently the expected squared norm of the sum of the
projected small errors is bounded by
$$
             \sum_{i=1}^J (1-\delta)^{i-1}o(|H|)
                        \le\delta^{-1}o(|H|)=o(PQ).
$$
No logarithmic rate of decay of the original error is needed.
The uncovered entries are disjoint from these errors. Some
choice therefore yields a decomposition of all of Y with
squared norm error $o(PQ)$, using $2^{o(n)}$ summands of
the same cost bound W. All selections, permutations and
additions preserve divisibility and denominators.

Apply the cited planar theorem to this Y. Its total number of
entries has logarithm $O(n)$ and both error parameters tend
to zero. Thus the supremum of planar spectral values on the
new approximant is at least
$d_{12}\log_2 P+d_{23}\log_2 Q-o(n)$. The sum is obtained by
restriction of a direct sum. The product, direct sum and
restriction rules in the same theorem give an upper bound W
plus $\Delta(\{1,2,3\})$ times the logarithm of the number of
summands. This proves (2).

## 3. Upper bound for the endpoint test

Keep the same local masks and sum over all grade, tag and
terminal boxes. A wire labelled d from the first to the middle
point and a wire labelled z from the middle to the last point
suffice except for the initial interval check. At the first
point map each d to the sum of its prefix coordinates. At the
last map z to its suffix coordinate or zero. At the middle
map $(d,z)$ to the sum of the v satisfying (3) for which
$$
                z_1=(2^m z-C_v)/3^{p_2}
$$
is a positive integer. The congruence is precisely
$z_1\equiv d\bmod3^{p_1}$. Thus the recovered start
$2^j3^{-p_1}(z_1-C_u/2^j)$ is integral and follows the word,
by PROFILE (5).

To check the interval for x, away from $2^{o(n)}$ exceptional
$z_1$ near the scaled endpoints the interval condition depends
only on $z_1$ because $C_u/2^j\le2^{o(n)}$. Implement it at
the middle point. Handle each exceptional $z_1$ in a separate
summand, filtering the compatible v at the middle and
the prefixes by the exact inequality at the first point.
The same rule covers octave boundaries. This represents
the masked test exactly. Every summand costs
$n(d_{12}A+d_{23}B')+o(n)$ and the number of summands is
subexponential.

## 4. Why a single cut can miss the bound

The separate flattening exponents for the two-wire tensor Y
are $A,A+B',B'$ at points 1,2,3. Take points at $0,1,3$ on
a line. A separate rank comparison at each cut gives at most
$\max(A,A+B',2B')$, strictly below $A+2B'$.
Indeed a direct sum of a wire of dimension $PQ$ on 1,2
and one of dimension Q on 2,3 already has at least the three
ranks of Y. Its maximum summand cost is below (2) by a
linear gap. Controlling the **same** summand across cuts
requires the simultaneous bound.

The theorem is an obstruction to compressing a dense endpoint
event by exploiting a different cheap cut in each term. It does
not construct a saving for the short suffix event.
