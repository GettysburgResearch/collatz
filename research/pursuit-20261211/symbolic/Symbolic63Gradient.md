# Signed component differences and an ordinary carry bound

**PROPOSED.** The accompanying [Lean file](Symbolic63Gradient.lean) proves the
recurrence, its binary choice rule and the conditional all-prefix bound. It
does not prove convergence. Run `lean -DwarningAsError=true Symbolic63Gradient.lean`
from this directory with Lean 4.36.0 and its standard library. The five printed
axiom lists contain only subsets of `propext`, `Classical.choice` and
`Quot.sound`.

## The four terms

Use the shortcut map, with $T(2x)=x$ and $T(2x+1)=3x+2$. Color ordinary
positive integers by any binary function $b$ constant on its edges. Extend to
$0$ by $b(0)=b(1)$. For the application, $b$ is one on the set of positives
that never hit 1 and zero elsewhere. Define

$$
d(n)=b(2n-1)-b(n-1),\qquad h(n)=b(3n)-b(n).
$$

Here $n\ge1$ and $d(0)=0$. This is a signed difference of two actual colors.
A sign change need not mean that the two arguments have exchanged their
entire future trajectories.

The equality $b(2n-1)=b(3n-1)$ gives $d(2n)=d(3n)$. Also $d(4m+3)=0$ and
$d(1)=0$. Thus at a nonzero difference write

$$
n=2^a q,\quad q\text{ odd},\qquad 3^a q=4m+1,\quad
m=2^j(2k+1)>0.
$$

The identities

$$
\begin{aligned}
d(n)&=d(4m+1)=d(3m+1)+h(m),\\
h(m)&=h(2k+1)=d(3k+2)+d(2k+1)-d(k+1)
\end{aligned}
$$

follow by substitution. In the first split the successive colors are
$b(6m+1),b(3m),b(m)$. In the second split they are
$b(3(2k+1)),b(3k+1),b(k),b(2k+1)$.

For a split into two differences with nonzero total, exactly one of the
two is nonzero because there are only two colors. Use this first at the
top split, then on $h$ split after its first term, then on its last two
terms. The first nonzero term in the following order always carries the
whole signed value. Later terms may cancel.

| Choice | Next index $t$ | Value of $d(t)$ | Weight $w$ |
|---|---:|---:|---:|
| A | $3m+1$ | $d(n)$ | $2$ |
| B | $3k+2$ | $d(n)$ | $4\cdot2^j$ |
| C | $2k+1$ | $d(n)$ | $6\cdot2^j$ |
| D | $k+1$ | $-d(n)$ | $12\cdot2^j$ |

These choices use the component colors. They give a necessary condition,
not an effective convergence test.

## All-prefix cost

The table gives the strict ordinary inequality

$$
2^a w(2t-1)<3^{a+1}n
$$

in every row. To see it, put $u=3^a q=4m+1$. The four values of $w(2t-1)$
are respectively $3u-1$, $12m$, $12m-6\cdot2^j$ and $12m$.

A nonconstant mark has a nonzero difference. Indeed, if every difference
vanished, both $b(2r)$ and $b(2r+1)$ would equal $b(r)$, giving constancy by
strong induction. Start at the least index $K\ge2$ with nonzero difference,
and keep applying the table to obtain one ordinary chain $n_0=K,n_1,\ldots$.
Then $K\le n_i$ throughout. Multiplying the inequalities, using
$(2K-1)n_{i+1}\le K(2n_{i+1}-1)$ and cancelling the intermediate indices gives,
for **every** $L>0$,

$$
(2K-1)^L 2^{\sum_{i<L}a_i}\prod_{i<L}w_i
  < K^L3^{L+\sum_{i<L}a_i}.
$$

In particular a counterexample needs the same least active difference at
the start of all these prefixes. This statement covers both an escaping
orbit and a nontrivial positive cycle. No density or verified floor is used.

## A lost constraint

A branch-independent rank that simply erases the earlier-zero guards has a
problem even if it retains signs, normalizations and the strict cost. Consider
the following closed list of index changes.

| $n$ | $3^a q$ | Choice | $t$ |
|---:|---:|:---:|---:|
| 14 | 21 | A | 16 |
| 16 | 81 | A | 61 |
| 61 | 61 | A | 46 |
| 46 | 69 | A | 52 |
| 52 | 117 | A | 88 |
| 88 | 297 | B | 56 |
| 56 | 189 | A | 142 |
| 142 | 213 | B | 80 |
| 80 | 405 | B | 152 |
| 152 | 513 | A | 385 |
| 385 | 385 | A | 289 |
| 289 | 289 | B | 14 |

This finite arithmetic control is a written check independent of the Lean
all-prefix theorem. Each listed normalization is $1$ modulo $4$. All signs
would be unchanged. The costs even satisfy the prefix inequality with
$K=14$ by the same multiplication proof, since every listed index is at
least $14$.

The last B requires $d(217)=0$. But the identity at $217$ gives
$d(217)=d(163)+d(41)+d(27)-d(14)=-d(14)$.
Indeed the differences at $163$ and $27$ vanish by the rule for $4m+3$,
$d(41)=d(31)+d(8)+d(5)-d(3)=0$, and $d(5)=d(4)+d(2)=0$.
Here $d(8)=d(27)$, $d(4)=d(9)=d(7)+d(2)$ and $d(2)=d(3)$.
So the loop cannot be selected at any nonzero $d(14)$.

**OPEN.** The cost alone cannot disprove indefinitely many transitions.
The missing step is to handle the simultaneous, signed equations at the
unused branches for the same ordinary coloring over an unbounded chain.
The one-neighbor comparison and the tripling problem are also studied in
[PR 228](https://github.com/GettysburgResearch/collatz/pull/228).
The derivation above does not assume results from that branch.
