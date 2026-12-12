# One residue cover for early returns and long delays

**Lean checked.** Use the [binary section](RULES.md). Count one
erasure at each C move and no erasures at A or B moves. Write $D_n(x)$
for the erasure count before the state $F^n x$. For any $m,d,y\ge0$
let
$$
 U_{m,d,y}=\{x\ge0: \exists n\ge0,\quad D_n(x)\le d,\quad
                          F^n x=y\text{ or }n\ge m\}.
$$
This includes the whole inverse orbit at y up to erasure count d
at **arbitrary** physical times. It includes every input using at
most d erasures through the first m moves, even if it never hits y.
It can be larger than the first-erasure row in [ROWS](ROWS.md).

For any interval I of $2^m$ consecutive nonnegative integers, and all
$r\ge3/2$, $t\ge1$ with $t(r+1)+1\le tr^2$,
$$
              1+\#(I\cap U_{m,d,y})\le 2 t^d r^m.                 \tag{1}
$$
For instance $r=7/4$, $t=4$ work. With $u=1/t$, one can take
$r=(1+\sqrt{5+4u})/2$. The bound is uniform in the translation
of I and in the target. In particular for $d=0$ let $u\downarrow0$
to get $2\varphi^m$ on the right with $\varphi=(1+\sqrt5)/2$.

## Proof

Build a list of **residues** modulo $2^m$ simultaneously covering
all these cases. At $m=0,1$ take all residues. At $m\ge2$, include
the residue of y for a stop at time zero. Otherwise prepend A, B
or C to a shorter record, reducing m by two, one or two respectively,
and reducing d by one only in case C. In cases A and B each record
lifts to a unique residue by inverting multiplication by three on
the appropriate power of two. For C the lift is just $z\mapsto4z+2$.
Using m as the move horizon and subtracting two in cases A and C
only enlarges the permitted set. This proves coverage without any
assumption that either kind of infinite string terminates.

Write $L(m,d)$ for the list length plus one. The extra one absorbs
the stop at y, giving
$$
 L(m,d)\le L(m-1,d)+L(m-2,d)+
                 \mathbf 1_{d>0}L(m-2,d-1).
$$
Now $L(0,d)=2$ and $L(1,d)=3$, so the claimed estimate follows by
induction. The interval cannot contain the same residue twice.
Duplicates in the list can only increase the bound.

## Interpretation for a single path

For any finite simple segment with at most d erasures, take y to be
its last state. The **entire** segment obeys (1) simultaneously on all
translated intervals. Every infinite P-only tail and every P-only
cycle has that same estimate with $d=0$. The latter statements use
distinct visited states. The estimate does not bound the length of
a path if it keeps moving to larger intervals. Summing (1) against
the reciprocal height recovers the tail estimate of [ROWS](ROWS.md)
and also applies to visits that end in a non-erasing step.

## Formal scope

[Budget.lean](Budget.lean), theorem `translated_count`, proves (1)
for every duplicate-free list of witnesses. The limits and corollaries
above are written arguments. From this directory use Lean 4.36.0 and
Mathlib v4.36.0 with the current directory on the import path.

~~~sh
lean -DwarningAsError=true -o Section.olean Section.lean
lean -DwarningAsError=true Budget.lean
~~~

## Relation to bounds on one orbit

[PR 230, FIVE](https://github.com/GettysburgResearch/collatz/blob/245135ea3eda0d1cbebf070d9c7a5cfc5da1840a/research/ordinary-rigidity-20261212/noether/FIVE.md)
proposes the stronger exponent $11/20$ for a **single** simple
shortcut path avoiding 5 modulo 8. Its proof uses both past and future
windows and the Subspace Theorem. The cover here is elementary and
applies to an entire inverse tree with an erasure budget and to **all**
sources satisfying the long-delay test, with no common orbit required.
