# Which split occurs among several neighboring starts?

**PROPOSED written consequence of [GRIDS](GRIDS.md) and
[NEIGHBORS](NEIGHBORS.md).** This fixed-offset result is already in
[PR 230, INTERFACE](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/iris/INTERFACE.md)
in greater generality. We give a short route via conditional
progressions and extend it to [moving configurations](MOVING.md).
An exact first-order formula
holds for every fixed finite configuration. At this order
there can only be two colors. The constants distinguish the
positions inside the configuration and only involve binary digits.

Use the notation of NEIGHBORS. Fix distinct nonnegative integers
$d_1,\ldots,d_l$ with $l\ge2$. Write $V_i(k)=Q_k(w+d_i)$ on Haar
binary starts. For an ordered partition into two nonempty sets
$I,J$ define
$$
 C(I,J)=\lim_{k\to\infty}\mathbb E
       (\min_{i\in I}V_i(k)-\max_{j\in J}V_j(k))_+ .
$$
For distinct colors $a,b$ in the finite or countable law p there,
uniform x on $[X,2X)$, $m=\log_2 X$, we obtain
$$
 \begin{split}
  &\lim_{X\to\infty}\sqrt m\,
    \Pr(f(x+d_i)=a\ \forall i\in I,\
        f(x+d_j)=b\ \forall j\in J)\\
  &\qquad=\frac{2\sqrt\mu}{\sqrt\pi}\,p_a p_b
                             (C(I,J)+C(J,I)).                     \tag{1}
 \end{split}
$$
The probability of three or more colors is $o(1/\sqrt m)$.
In (1) we may sum over all ordered unequal pairs of colors with
the same error. The coefficient can be zero.

## 1. Existence and consistency

For nonempty S, the expectation of $\max_{i\in S}V_i(k)-k/2$
increases weakly. Each centered count is a martingale for the
common low-bit filtration since adding a fixed offset preserves
the binary block property. The expectation is bounded by the sum
of the expected pairwise absolute gaps from any one of these
positions, bounded in turn by (7) of NEIGHBORS. Call the limit
$F(S)$. Then
$$
 C(I,J)=
 \sum_{\varnothing\ne L\subset I}(-1)^{|L|+1}
                    [F(L\cup J)-F(J)] .
$$
Indeed for each level above the maximum on J use inclusion and
exclusion for all of I exceeding the level, and integrate in the
level. Only nonnegative lengths enter the definition of C.

At every k, sort the counts and assign each adjacent spacing to
the partition it cuts out, upper set first. Zero spacings do not
matter. Thus the sum of all ordered cut constants is the limiting
expected range. Summing over the cuts separating a fixed pair
in either direction gives exactly $H(|d_i-d_j|)$. For three
positions the unordered constants follow from pair constants
alone. For example the constant separating position 1 from
positions 2 and 3 is $(H_{12}+H_{13}-H_{23})/2$.

## 2. A rare prefix and its conditional colors

Take $K=\lfloor\epsilon m\rfloor$ with fixed
$0<\epsilon<1/2$. Discard prefixes already merged in both state
and count at every position. Such prefixes cannot contribute,
since all orbits are above the fixed cutoff to this time by
$T^i(x)\ge x/2^i$. The remaining mass is
$O_{\mathbf d,\epsilon}(m^{-1/2})$ by a union bound on binary
pair survival. The change from uniform residues to ordinary x
costs $O(2^K/X)$. As in NEIGHBORS §2, apart from
$o_{\mathbf d,\epsilon}(m^{-1/2})$ of the mass, all counts are
within $\sqrt m\log m$ of $K/2$ and every affine intercept
before reorientation is at most $m^4$ in absolute value, with a
fixed multiplicative constant allowed. This follows from
Hoeffding and the first moment bound for each of the finitely
many positive intercepts, including the bounded starting shifts.

Take a position of minimum count as base. With the surviving high
digits as parameter this gives the common progression in GRIDS,
with grades $V_i-\min V$, subexponential shifts and
$M=m-\mu K+O(\sqrt m\log m)$. The length exponent tends to
$(1-\epsilon)/(1-\mu\epsilon)>0$. First restrict the range
$R=\max V-\min V$ to $R\le L\sqrt m$ for fixed L. The conditional
color law agrees with the finite coalescing Brownian prediction
up to $o(1)$ uniformly by compactness. For countably many colors
apply the finite statement with a single remainder color and
bound its probability by the sum of its limiting marginals.
Multiplication by the surviving mass makes the integrated error
$o_{\mathbf d,\epsilon,L}(m^{-1/2})$. The omitted large ranges
cost $O_{\mathbf d}(\sqrt\epsilon/(L^2\sqrt m))$ by
$\mathbb E R^2\ll_{\mathbf d}\sqrt K$ from (7).

## 3. At most one relevant cut

Sort the counts on a good prefix. Write h for an adjacent
spacing and $c=\sqrt{\mu/M}$. In the Brownian law the probability
of a surviving boundary there is $\operatorname{erf}(ch)$.
The probability of at least one is
$\operatorname{erf}(cR)$, using preservation of order and the
two-particle marginal. Thus
$$
 \Pr(\text{at least two boundaries})
 \le\sum_h\operatorname{erf}(ch)-\operatorname{erf}(cR)
 \ll_{\mathbf d} R^2/m .
$$
With just one boundary, the color event in (1) is possible only
when that boundary splits I from J, in either direction. For
those particles the color probability is $p_a p_b$. Replacing
the single-boundary probability by its marginal and linearizing
the error function has the same $O_{\mathbf d}(R^2/m)$ error.
The linear term is $2c p_a p_b/\sqrt\pi$ times the sum of
the two ordered spacings. Its integral over $R>L\sqrt m$ is
$O_{\mathbf d}(\sqrt\epsilon/(L\sqrt m))$, and over the other
bad prefixes is $o_{\mathbf d,\epsilon}(1/\sqrt m)$ by
Cauchy–Schwarz. Absorbed prefixes have zero spacings.

Replacing c by $\sqrt{\mu/(m-\mu K)}$ costs $o(1/\sqrt m)$
after integrating since the expected range is bounded. The
integrated quadratic errors are $O_{\mathbf d}(\sqrt\epsilon/
\sqrt m)$. Take $m\to\infty$, then $L\to\infty$ and
$\epsilon\downarrow0$. This proves both assertions.

## Finite checks and limitation

[Neighbors.lean](Neighbors.lean) verifies the exact two moment
recursions behind (7) by pairing the two lifts of each prefix.
[check_neighbors.py](check_neighbors.py) compares the full
distribution of oriented states with direct binary enumeration
through depth 13 for six shifts and computes exact truncated
averages through depth 24. Neither check assumes the written
Brownian approximation.

This argument applies equally to colorings with finitely many
defective edges. A proof of convergence using these constants
would need additional information at the bottom of the graph.
