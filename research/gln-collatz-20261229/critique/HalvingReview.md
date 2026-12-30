# Audit of full halving and the signed discrepancy argument

**Review pin.** PR 267 at **d0dcdd4c213d429b358054873a4b5f9c55dcdb80**, under
`research/gln-collatz-20261229/cutoff/`.

| Source | Frozen blob | Claims | Verdict |
|---|---|---|---|
| Halving.md | `b1d9af32baa099c8a60dff2dd2bd653acc3d744b` | (H1)–(H5) for $n\ge1$ | VERIFIED with the stated inputs |
| Discrepancy.md | `6206be04b7b66c45406db126df2e7ed61a82709b` | (D1)–(D5) | VERIFIED with the stated inputs |
| Annulus.md | `2c4aaf360254b88a46d788c89ea8c1364adee68d` | (F1) and the moving-cutoff statement | VERIFIED with the stated inputs |

The inputs taken as hypotheses here are (C51), the floor
replay in [Review](REVIEW.md), (C57), Components (4) and its
positive-density implication, and PR 266 at
**6b9e38d5092406737c7c5af83363c7b00fed3756**,
`research/exclude-escape/Representatives.md`, (1) for the
strict row. That estimate is uniform on trit addresses,
including negative integer addresses by projection to positive
representatives at the larger of any two finite depths.
The finite check below also tests the stronger product bound
(C60) on its samples. The audit does not certify the upstream
inputs or the missing sign estimate for the annular sum.

## Endpoints and normalization

The linear multiplier on a complete lap ending at $y>0$
exceeds $1/2$, including for a lap of the standard cycle.
If a positive trajectory has any repetition by its last date,
its last vertex lies on a cycle and the last lap is a suffix.
So (H1) forces simplicity. No trajectory from 1 has (H1)
at positive time. The only positive endpoint in $[1,2)$
is 1, and the direct predecessor is 2. For a first hit of
1 the earlier state 3, if visited, has only even predecessors
along the word. Thus its nominal value is still 3. Earlier
states at least 4 have nominal value greater than 2.08 by
(C57), and the final nominal value is at most one.
This verifies all boundary choices in (H2), including launch 2.

For signed starts the multiplier test means a condition on
the word alone. The terminal value at an odd launch $x$
is $A_nx+Z_n$, so the atom is at $A_nx$ even when $x<0$.
The weight is $3^n2^{-s_n}=A_n$. In the positive support
of F only actual first hits of 1 contribute, each with
weight $A_n/(A_nx)=1/x$. The support gap below $.52$
allows mass adjustment of F. The full-halving event on
infinitely many independent bits read from the target
means that **every** nonempty initial partial sum of
$\log2-e\log3$ is at least $\log2$. Between odd bits
the sums only increase. A finite suffix version is exactly a
maximum increment of $\log2$ in forward order. Hence the
subtraction $p_n\int F$ has limit $\nu$, as required by (H5).

## The negative side of (D2)

Signed negative input stays strictly negative. A complete
lap there must have a positive affine intercept because
an all-even cycle could contain only zero. Thus its multiplier
exceeds one. The same last-lap test proves simplicity on the
negative side, and a suffix ending at y has initial magnitude
at least $2|y|$ by its multiplier bound.

Use $u_t=1/|x_t|$ in (C53) and (C54), which are algebraic
before choosing any bound on the parity update. On a negative
odd departure $u_{t+1}/u_t=2/(3-u_t)\ge 2/3$. Thus the update
dominating the ratio in (C54) is indeed $z\mapsto3(z+1)/2$.
In particular its first surviving value is at most 12 and
the logarithmic drift above 7 is at most $-1/10$ in base
two. The sum over survival dates starting with $z\in[0,7]$
is integrable. The signed octave with $2^k$ distinct
magnitudes permutes the $k$-bit parity words. Multiplication
by $u_t\le 2^{-k}$ cancels the number of words. A date omitted
for having only $r<k$ future steps costs at most
$8\cdot2^{-r-1}$, summable since there is just one date at
each distance from the terminal date. Magnitude one occurs
at most once. This proves the absolute reciprocal bound
without a negative floor calculation. Finally
$$
  1\le \frac{|A_n x|}{|y|}
    =\prod_{t\text{ odd departure}}
           (1-u_t/3)^{-1}
    \le \exp\left(\tfrac12\sum_{t\text{ odd departure}}u_t\right).
$$
This also works on every nonempty inverse prefix. The positive
side only needs (C57) and the last-lap exclusion.

## The long-cut count (D5)

The first strict minimum at d among the offset partial sums
means precisely (D4) on a retained prefix plus the ordinary
strict-row condition on the remaining word. At d zero the
first gap can lose one and still be positive. Its inverse
address and weight become $2y$ and twice the original weight.
Ties with the minimum after the cut are allowed.

Every term at positive d has odd integer launch z. Given z
and the **date** $s_d$, the forward trajectory recovers y
and the entire prefix, including any truncated gap. The number
of full-halving dates landing in $[Y,2Y)$ in magnitude is
bounded independently of d, Y and z. Indeed any later date
requires a decrease by a factor exceeding $1.04$ from every
earlier date on the same trajectory. Negative paths even give
a factor at least two. Thus one can sum the
parity tail over z without a factor counting orders d.

For $X=2^j\le |z|<2X$, (D2) and (D4) imply
$j\le O(1)+\log_2Y+(7/4-\log_2 3)d$. In the range
$d\ge\epsilon\log_2 Y$ this gives $d\gg_\epsilon j$ for
large j. The first $r<d$ gaps read in forward order take
$s_d-s_{d-r}<(7/4)r$ steps. With $k$ a small fixed multiple
of j rounded down, $k<d$ and $k\le j$. Taking
$r=\lfloor4k/7\rfloor$ forces at least this many ones in
the first k bits of z. On **either** signed octave their
relative count is exponentially small in k. Duplicates are
bounded as above, and the weight per occurrence is
$O(Y/X)$. The resulting $O(YX^{-c_\epsilon})$ sums from
$X>Y/2$ upwards. There is no hidden dependence on n.

## Periodization and the two tails

After short-cut truncation the period divides $3^{2L}$
since division by $A_d$ costs d trits. The replacement
error is summable in the mean by (D3) with one extra power
for the number of cuts. The mean prefix charge at any one
depth is at most one. Within $|y|\le CX$ the positive masses
after replacement give the same endpoint error for any
choices of closed or open ends. The displacement is $O(L+1)$
and a whole period has mass $O(3^{2L})$. This uses only a box
at zero, which is enough for a signed primitive anchored at zero.

The periodized smooth test has coefficients
$\widehat F(l/M)/M$, so the factor M of (H3) cancels, and
the sign in $\Phi_n$ is positive. A uniform linear mass
bound on centered intervals suffices for the high Schwartz
tail. For the lower tail the primitive estimate from (D1)
integrated against $L'_R$ gives $O(R^{-1})$ on $|x|\le\sqrt R$
and $O_B((1+\log R)^{-B})$ outside. The integration by parts
has no boundary term at infinity. The omitted-length bound
uses $\mathbb E (3/2)^{g_i}=3$ and $O(R3^n)$ frequencies,
hence costs $O(R[9(2/3)^8]^n)$. This last truncation is
justified for the stated logarithmic R. The untruncated
statement allows arbitrary $R_n\to\infty$.

I replayed `python3 -B check_halving.py`, frozen blob
`3134195405b287e01451c29c02c2eb4a2ba3dfe1`.
It reported 49 hit pairs through length 15 and 12,693 and
2,469 retained samples at zero and positive cuts respectively.
The replay checks finite identities only.
