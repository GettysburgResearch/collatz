# Cancellation over an arbitrary number of carry steps

**PROPOSED.** This continues [the signed recurrence](Symbolic63Gradient.md).
The assertions below are in [Symbolic63Collapse.lean](Symbolic63Collapse.lean)
for the same ordinary shortcut map and arbitrary invariant binary mark. The
proof uses no assumption of a finite periodic orbit, an escape rate or a
verification bound.

Fix an integer $a\ge1$ and an odd $\ell>0$. Write

$$
E=4^a\ell+1,\qquad O=2\cdot4^a\ell+1,\qquad
t=(3^a\ell+1)/2=2^r q,\quad q\text{ odd}.
$$

The names $E$ and $O$ distinguish even and odd exponents of two in $E-1$
and $O-1$. Both indices themselves are odd. Set
$c=b(2^a\ell-1)-b(\ell)$. Then the entire pair reduces to just one principal
difference and a shared correction.

| Arithmetic test | $d(E)$ | $d(O)$ |
|---|---|---|
| $3^r q\equiv1\pmod4$ | $d(t)+c$ | $d(t)+c$ |
| $3^r q\equiv3\pmod4$ | $d(2t)+c$ | $c$ |

The row is determined by the integers alone. In particular it requires no
query about which component a positive integer belongs to.

## Proof

Repeatedly applying $b(8x+1)=b(6x+1)$ gives
$b(2\cdot4^a\ell+1)=b(2\cdot3^a\ell+1)$.
Also $b(4x+1)=b(x)$ for odd $x$, and
$b(2^a\ell-1)=b(3^a\ell-1)$. Consequently

$$
\begin{aligned}
d(E)&=d(2t)+d(t)+c,\\
d(O)&=d(t)+c.
\end{aligned}
$$

For example $d(t)=b(3^a\ell)-b(2^a\ell-1)$. The odd representatives of
$t$ and $2t$ obtained by exchanging each factor two for a factor three are
$3^r q$ and $3^{r+1}q$. Exactly one is $3$ modulo $4$, so its difference
vanishes by the original four-term lemma. This proves the table for every
finite $a$. It also explains the sign cancellation missed by independent
choice of a successor at each step.

## A decision at a fixed floor

Suppose $d(i)=0$ for $i<K$. Strong induction gives $b(x)=b(0)$ whenever
$x+1<2K$. Hence if $2^a\ell<2K$, the correction $c$ is zero. In the first
row **both** differences now equal $d(t)$. In the second row $d(O)=0$ and
$d(E)=d(2t)$. In particular a nonzero difference in this range forces a
specific principal successor at the same sign, with index at least $K$.

This does not prove that the row can be used indefinitely with zero correction.
The next unbounded problem is to control the **same** colors at $2^a\ell-1$
and $\ell$ when the displayed floor test fails, and to rule out an infinite
principal path even when every correction is zero.

## Replay

Use Lean 4.36.0 from this directory. The temporary directory contains only
the compiled dependency.

```sh
out=$(mktemp -d)
lean -DwarningAsError=true -o "$out/Symbolic63Gradient.olean" Symbolic63Gradient.lean &&
LEAN_PATH="$out" lean -DwarningAsError=true Symbolic63Collapse.lean
```

The five printed axiom lists in this file are subsets of
`propext`, `Classical.choice` and `Quot.sound`. The final check, `loop_break`,
also formally proves $d(217)=-d(14)$ and $d(289)=0$ for the signed obstruction
in the first note. It makes no assertion about any larger loop.
