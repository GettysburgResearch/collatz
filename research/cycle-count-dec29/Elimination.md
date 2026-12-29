# Removing a small subspace without creating cancellation at a chosen term

**PROPOSED.** This elementary linear-algebra lemma removes the sign
hypothesis in [Positive](Positive.md) and the separation hypothesis
in [Signed](Signed.md), with a nonvanishing condition. See
[General](General.md) for the applications. A new zero subsum can
appear after rewriting a signed sum in a shorter basis. The
construction below keeps such cancellations away from a marked
coordinate. It only pays a factor exponential in the dimension,
rather than raising the original relation height to that power.

## Statement

Let $x=(x_i)_{i\in I}$ be a rational vector, $|I|=l\ge2$,
with $\sum_{i\in A}x_i\ne0$ for every nonempty $A\subseteq I$.
Mark any index $h$. Suppose $x$ satisfies a nonzero integral
homogeneous linear equation of coefficient sup norm at most $B$.
Then for some $h\in J\subsetneq I$ there are nonzero integers
$a_i$ for $i\in J$ and $b$, all of magnitude at most
$$
                          2^{2l+3}l B,
$$
such that
$$
        b\sum_{i\in I}x_i=\sum_{i\in J}a_i x_i,\qquad
        \sum_{i\in A} a_i x_i\ne0
             \quad(\varnothing\ne A\subseteq J).                \tag{1}
$$
One may first discard zero subsums avoiding $h$ if the hypotheses
hold only for subsets containing $h$, provided the linear equation
is then supplied on the retained coordinates.

## 1. Closing a relation space under simple operators

For $A\subseteq I$, $j\in I$, define
$$
              (P_{A,j}v)_i=\mathbf 1_{i\in A}(v_j-v_i).
$$
Start $U$ with the span of the given relation in $x^\perp$.
Whenever some $P_{A,j}U\subseteq x^\perp$ but
$P_{A,j}U\not\subseteq U$, add the image under this operator of
one current basis vector that enlarges the span. Each addition
multiplies the maximum coefficient bound by at most two. There are
fewer than $l$ additions. At the end we have an integral basis of
sup norm at most $2^l B$ and
$$
 P_{A,j}U\subseteq x^\perp\quad\Longrightarrow\quad
                            P_{A,j}U\subseteq U .                \tag{2}
$$
All spans and orthogonal complements are rational.

## 2. An independent support containing the mark

On $U^\perp$ let $c_i$ be the coordinate functionals and
$S=\sum_i c_i$. There exists a basis of coordinate functionals
including $c_h$ in which $S$ has a nonzero $c_h$ coefficient.

For completeness start with any coordinate basis including $c_h$,
possible since $x_h\ne0$. Form a graph on this basis by joining two
vertices when they both occur with nonzero coefficient in the
expansion of any one $c_i$ or $S$. It is connected. Otherwise
the component not containing the support of $S$ gives a nonempty
subset of the $c_i$ with zero sum by projection onto that
component. Evaluating at $x$ is impossible.

If $c_h$ is outside the support of $S$, take a shortest path
$b_0=c_h,b_1,\ldots,b_t$ to that support. Let $c_{i_a}$ have
$b_{a-1},b_a$ in its support, $1\le a\le t$. None of these edges
requires $S$. Replace $b_t$ in the basis by $c_{i_t}$. Now
$b_{t-1}$ occurs in $S$, since its previous coefficient was zero.
All earlier path edges survive because for $a<t$ the form
$c_{i_a}$ could not contain $b_t$, by shortestness. Repeating
shortens the distance to zero. This proves the claim.

Use $E\subset I$ for the resulting basis indices and write
$S=\sum_{i\in E} a_i^*c_i$ with $a_h^*\ne0$. The set $E$ is proper
because $U\ne0$. Extend the coefficient vector by zero outside $E$.
Then $v^*=\mathbf1-a^*$ is in $U$.

## 3. A generic short elimination

Fix $j\notin E$. Then $v^*_j=1$ and for every $A$ containing $h$
the vector $P_{A,j}v^*$ equals $a^*$ restricted to $A$, with zero
elsewhere. It is a nonzero combination supported on the independent
coordinates $E$, hence is outside $U$. By (2), for each such $A$
the linear equation
$$
                    x\cdot P_{A,j}v=0
$$
cuts a proper hyperplane in $U$. So does $v_j=0$. In the integral
basis of §1 take coordinates from $\{0,1,\ldots,2^{l+1}\}$.
Some choice avoids all these hyperplanes, since each removes at most
one choice of some coordinate for each fixing of the others and
there are at most $1+2^{l-1}$ hyperplanes.

For this $v$ take $b=v_j$, $a_i=v_j-v_i$. The size bound follows
by the triangle inequality. We have $a_j=0$ and
$\sum_i a_i x_i=b\sum_i x_i$ since $v\in U\subseteq x^\perp$.
No zero subsum contains $h$. Discard zero subsums, including any
zero coefficients, until none remain. This gives (1).

The use of $v^*$ is only to select a pivot at which no bad
hyperplane is forced. Its height plays no role. Closure (2) is
what turns a formal nonvanishing on the space into an avoidance
condition for the particular arithmetic vector.
