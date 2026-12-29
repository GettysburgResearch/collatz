# A separated list is visible in the next parity window

**PROPOSED.** This uses the finite-place rational Subspace Theorem
and the two greedy orders from [Plasma AI, L14335 §5][pl]. In
[Channel §5](../cycle-pressure/Channel.md) a near-critical slope
over every interval controlled all real differences. Here the
slope can vary by a fixed amount. We take real differences against
the **immediately preceding inactive block**, even if its form
was skipped in a greedy basis.

Use [Replacement](Replacement.md)'s notation. Fix $K$ and let
$k\to\infty$ with $K$ blocks of lengths $k/K+O(1)$. Number them
from the right, with the leftmost block numbered $K$. Use
$s_i=\sum_{j\le i}\ell_j$, $C_i=\sum_{j\le i}q_j$ and
$s_0=C_0=0$. Suppose every suffix of the entire parity word has
$\gamma\#1(v)-|v|\le k/10$.
Let $I$ be a set of nonadjacent blocks, excluding $K$, satisfying
$$
 \ell_i+P_i < \gamma(q_i+q_{i+1})-0.01\, k/K
                                         \qquad (i\in I).
$$
For fixed $\rho>0$, assume
$$
          t\ge k/5,\qquad t\ge\sum_{i\in I}(\ell_i+P_i)+\rho k.
                                                                    \tag{1}
$$
Then for all sufficiently large $k$ the list of replacement integers
$0\le U_i<2^{d_i}$ at $i\in I$ is determined by the observation
$f(\sum_{i\in I}v_i U_i)$. This is an asymptotic statement, uniform
over the data for fixed $K,\rho$.

The full inner residue is
$$
        y=\left[\sum_{i\in I}3^{C_{i-1}}2^{-s_i}U_i\right]_{3^{C_K}}.
$$
It determines the list by reading each active block and the following
inactive block together. After removing earlier terms and dividing
by $3^{C_{i-1}}$, it gives $U_i$ modulo $3^{q_i+q_{i+1}}$ by
inverting the unit, and this modulus exceeds $2^{d_i}$.

Suppose infinitely often two lists have equal observations but
distinct full residues. Fix $I$ along a subsequence. Put $J=y-y'$,
so $2^t\mid J$ and $0<|J|<3^{C_K}$. Write
$$
   \Delta_i=3^{C_{i-1}}2^{-s_i}(U_i-U'_i),\qquad
   R_i=\ell_i+P_i-\gamma q_i\ge0 ,
$$
with zero for both integers at inactive indices. Then
$$
 \log|\Delta_i|\le
       \gamma C_{i-1}-s_{i-1}+P_i+O(\log k)
       =\gamma C_i-s_i+R_i+O(\log k)
       \le k/10+O(\log k)
$$
for nonzero differences. The final bound uses the maximum suffix
inside block $i$ attached to the blocks to its right. For each
inactive index $j$, take
$$
       Z_j=J-\sum_{i<j}\Delta_i\in
                       2^{-s_{j-1}}3^{C_j}\mathbb Z.
$$
The inclusion follows by clearing denominators in the earlier
terms and reducing the later terms modulo $3^{C_j}$. All $Z_j$
are nonzero for large $k$ by $|J|\ge2^t$ and (1).

Restrict to a rational linear subspace of least dimension containing
infinitely many of the vectors $(J,(Z_j))$. Use coordinate forms
restricted to this subspace, giving $J$ the interval $[0,0]$ and
$Z_j$ the interval $[C_{j-1},C_j]$. At two, choose forms greedily
in forward index order starting with $J$. Write $B$ for the selected
inactive indices. At three choose in reverse order, with selected
inactive indices $B'$. We have
$$
          \sum_{j\in B'} C_j-\sum_{j\in B}C_{j-1}
                                  \ge\sum_{j\notin I}q_j .         \tag{2}
$$
In fact integrate the ranks of the spans from the left and the
right minus the dimension, as in Channel §5. At a generic cut these
spans together contain every form, and on each inactive interval
share the corresponding nonzero form. The greedy bases compute
the two ranks.

At infinity take the first basis with each selected $Z_j$ replaced
by its difference from the previous inactive coordinate in the
**original** order, or from $J$ if there is none. The previous
coordinate is in the span of the earlier selected forms, so this
change is triangular with diagonal one. Since actives are isolated,
the difference is either zero or $-\Delta_{j-1}$. An identically
zero difference along this subsequence would force the forms to
agree on the minimal subspace, contrary to selection. We may omit
finitely many accidental zeros by the same minimality. Thus each
selected $j$ has an active predecessor and the log of its real
difference is at most
$\gamma C_{j-1}-s_{j-1}+R_{j-1}+O(\log k)$.

The log product of the basis evaluations at two, three and infinity
is bounded by
$$
 \begin{aligned}
 &-t+\sum_{j\in B}s_{j-1}-\gamma\sum_{j\in B'}C_j
  +\gamma C_K+\sum_{j\in B}(\gamma C_{j-1}-s_{j-1}+R_{j-1})
  +O_K(\log k)\\
 &\qquad\le -t+\sum_{i\in I}(\gamma q_i+R_i)+O_K(\log k)
                  \le -\rho k+O_K(\log k).
 \end{aligned}
$$
The first inequality uses (2) and nonnegativity of the $R_i$.
Multiplying all coordinates by $2^k$ preserves the product and
gives integers of size $2^{O_K(k)}$. With independent coordinates
as parameters the systems are fixed rational bases. The
[finite-place Subspace Theorem][st] now gives a proper rational
subspace recurring infinitely often, contrary to minimality.
In dimension one use the product formula directly. This proves
the observation assertion.

[pl]: https://github.com/plasma-ai/collatz/blob/main/wiki/theory/g2_divergence/L14335_binary_followers_from_correlated_digits/_proof.md
[st]: https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf
