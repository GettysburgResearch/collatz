# The incidence calculation checked in Lean

[Grid.lean](Grid.lean), [Count.lean](Count.lean) and [PowerCount.lean](PowerCount.lean) verify the finite arithmetic and counting steps of [PC1](INCIDENCES.md). Use Lean 4.26.0 with the corresponding mathlib on LEAN_PATH and run **sh check.sh**. The declarations print their axiom dependencies. The point bound and the small-multiplier assumptions are hypotheses. No part of the external arithmetic projects is imported.

## The finite conclusion

OrbitGrid.small_pairs takes a finite set $P$ of observations with natural numbers $A_t,C_t$ and positive integers $u_t,v_t$. Suppose $B>0$, $s,k\ge1$ and, for each $t\in P$,
$$
 C_t v_t^k=A_t u_t^k+B,\qquad
 A_t>16B^3,\qquad
 (u_t^k)^{20}\le A_t u_t^k,\quad (v_t^k)^{20}\le C_t v_t^k.
$$
Assume the values $A_t u_t^k$ are distinct. Suppose there are at most $Q$ different $A_t$ and at most $Q$ different $C_t$. No power-freeness or factorization hypothesis on the labels is needed.

OrbitGrid.PointBound $(s,k,M)$ is the following explicit hypothesis. For $s$ distinct rational shifts $d_i$ including zero, at most $M$ distinct positive rationals $t$ simultaneously satisfy
$$
              t^k-d_i=y_i^k,\qquad y_i\in\mathbb Q_{>0}
$$
for every shift. Under this hypothesis the checked conclusion is
$$
               |P|^s\le (2s)^s(1+M)Q^{2s-1}.
$$

To apply this to PC1 take $A_t=aD_t,C_t=cE_t,B=b$ from its fixed affine relation. PC1 §1 supplies the two small-multiplier inequalities for good dates, since $a,c\ge1$. Remove bounded states so that $A_t>16B^3$ as in PC1 §2. The hypothesis on rational points is the output of the written curve arguments in PC1 §4.

## Why the powers of $H$ differ slightly

The proof derives the local cutoff $H=\lfloor(2A_0)^{1/5}\rfloor$ for all full powers of multipliers in a common-neighbor grid with anchor label $A_0$. It proves $2BH^3<A_0$. The finite argument keeps the two denominators in (5) of PC1 together. Write $U=u^k,V=v^k$, and use a subscript zero for the anchor row, suppressed in the label of the adjacent column. Eliminating the column gives
$$
       A_i (U V_0)+B V_0=A_0(U_0 V)+B V .
$$
For two columns the two slope numerators and denominators are all at most $H^2$. Cross-multiplication shows a nonzero integral slope determinant would force $A_0\le 2BH^3$. With equal slopes the common shift is
$$
                   d_i=\frac{V-V_0}{U_0V}.
$$
Different $V$ in one column already force distinct $d_i$. This gives the same translated powers as (6) in PC1. The counting file double-counts subsets and proves the needed moment bound using natural-number inequalities.
