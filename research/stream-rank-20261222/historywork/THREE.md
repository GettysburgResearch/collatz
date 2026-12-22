# A three-slot example in 265 steps

**PROPOSED, fully finite and directly replayable.** This illustrates the absolute counts and exchange of reference trajectories in [GLOBAL](../GLOBAL.md). All three rows here came from a finite search. They do not test the asymptotic construction of suitable random strings.

Use $T(2x)=x,\ T(2x+1)=3x+2$. For three raw bits $a,b,c$ put
$$
 A=459932+a+2b,\qquad B=3078-3008c,\qquad
 V=A+\frac{2^{129}}{3^{61}}B+\frac{2^{227}}{3^{110}}1777.
$$
For any $h\ge1$, take a positive ordinary integer $X$ in the class of $V$ modulo $2^{265+h}$. The claim is
$$
 Q_{265}(X)=132,\qquad T^{265}(X)\equiv206-abc\pmod{2^h}.
$$
The expression for $V$ is affine in all three inputs. In particular the launch never requires computing $ab$ or $abc$. The first exchange is controlled by $[Q_2(X)=2]$, which here equals $ab$. Change $V$ by $2^{265}z$ and the final residue increases by $3^{132}z$.

## How to read the table

In slot $i$ write $(y,e)$ for value $y$ plus $3^e$ times a free continuation. Begin with three possible inputs $V,9V,81V$. The actual launch uses slot 0. A row of length $l$ with entry $u$ and scale $s$ substitutes $3^{-s}u+2^l H'$ for the old continuation. Starting at $(y,e)$, run $l$ ordinary steps on $y+3^{e-s}u$. Keep the resulting value and add the number of odd departures to $e$. This gives the new record with variable $H'$. The scale never exceeds any entering exponent in this table. All row checks thus use nonnegative integers.

| Cut | Slot 0 | Slot 1 | Slot 2 | Action of the preceding segment |
|---|---|---|---|---|
| 0 | $(0,0)$ | $(0,2)$ | $(0,4)$ | Initial records |
| 129 | $(2,65)$ | $(1,61)$ | $(1235,76)$ | Entry $A$, scale 0. Swap slots 0 and 1 exactly when $ab=1$. |
| 227 | $(2,110)$ | $(2,116)$ | $(2,115)$ | Entry $B$, scale 61. Swap slots 1 and 2 exactly when $c=1$. |
| 265 | $(206,132)$ | $(206,132)$ | $(205,132)$ | Entry 1777, scale 110. Merge the first two answers. |

The middle line at date 227 is instructive. All three plain values are 2, but the odd counts retain three different responses to the next digits. Dropping the exponent here would incorrectly declare a complete merger.

Starting at 0, the first exchange chooses between 0 and 1. Only state 1 can then move to 2 under the second exchange. The last segment identifies 0 and 1 while preserving the distinction from 2. This proves the formula once the finite table is checked. For positive lifts each high change by a multiple of $2^l$ leaves the $l$ departures alone and adds that multiple divided by $2^l$ times the corresponding power of three.

Run [three.py](three.py) alongside [replay.py](replay.py). It checks the table for all three incoming labels and eight assignments, compares 72 lifted positive paths directly, and tests [both positive binary-length wrappers](COMPILER.md) on slot zero. In these last tests the launch is adjusted separately for $F$ and $G$. The unwrapped length 265 is an internal clock.
