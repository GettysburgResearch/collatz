# All integral affine companions of a two-letter expanding language

**Proposed elementary theorem with a small finite check.** Consider the shortcut
$T(n)=(3^e n+e)/2$ with $e=n\bmod 2$. Suppose we try to exclude an orbit consisting of triples of the two parity types
$$
                            110,\qquad 101 .
$$
At a boundary write $x=2z-5$. The input bit $\delta=0,1$ selects the first or second triple. Direct expansion gives
$$
                     z\equiv-\delta\bmod 8,\qquad
                     z'=(9z+\delta)/8 .                             \tag{1}
$$
Every finite bit string is possible at arbitrarily large positive integer inputs, by successive congruences since nine is odd. An infinite string from a positive $x$ would imply escape. Its existence remains open here.

One idea related to [REARRANGE](REARRANGE.md) is to change every triple to a new triple in a way that gives a smaller positive integer launch and preserves escape. We allow the output odd count to vary, with changes in affine scale between boundaries. The complete classification below shows a limit of this method and produces a second, necessarily disjoint, escaping orbit if this language ever occurs forever.

## The companions

Use a finite table of affine formulas $y=az+b$ with $a,b$ integers and $a>0$. From each formula and each input bit require a formula $y'=a'z'+b'$ in the table giving
$$
                     T^3(az+b)=a'(9z+\delta)/8+b'                   \tag{2}
$$
for all sufficiently large $z$ in the indicated residue class. Additional memory is allowed, including different states carrying the same formula. No bound is assumed on the size of the coefficients or on the number of states. Write $A=(2,-5)$, $B=(3,-7)$, $C=(5,-5)$.

**Every such table is contained in this one.** The entries specify the two successor formulas.

| $(a,b)$ | $\delta=0$ | $\delta=1$ |
|---|---|---|
| $A$ | $A$ | $A$ |
| $B$ | $B$ | $B$ |
| $C$ | $C$ | $C$ |
| $(6,-14)$ | $A$ | $A$ |
| $(6,-13)$ | $(6,-14)$ | $A$ |
| $(18,-38)$ | $(6,-14)$ | $A$ |
| $(18,-36)$ | $(6,-13)$ | $(6,-14)$ |
| $(9,-19)$ | $B$ | $B$ |
| $(9,-18)$ | $(9,-19)$ | $B$ |

In particular for $z\ge3$ none gives a launch below $x$. Within three triples every path reaches a constant formula. The first two constant choices are $x$ and $T(x)$. The third gives
$$
                             y=5z-5=\tfrac52(x+3).
$$
Here the output triples are $110$ and $011$. This path cannot meet the path from $x$ if (1) holds forever at positive integers. Indeed $y_i/x_i\to5/2$ at corresponding boundaries. A meeting would give a fixed integer time shift, so this limit or its reciprocal would have to belong to $\{3^q/2^j:0\le q\le j\}$ for some fixed $j$. This follows by expanding the $j$ intervening steps and letting both launches at late boundaries go to infinity. The factor five precludes this. Thus even **one** such orbit would force at least two distinct escaping components.

## Why an absolute cutoff exists

After fixing $\delta$, the three parities at the output are forced by $b-a\delta\bmod8$. Let $q$ be their odd count and $F$ the affine offset, so that $8T^3(y)=3^q y+F$ on that class. Comparing coefficients in (2) gives
$$
                  a'=3^{q-2}a,\qquad
                  8b'=3^q b+F-a'\delta .                           \tag{3}
$$
In particular the successor **formula** is unique. Start at any formula and use its full reachable set. Let $\mu$ be the smallest slope there. All slopes are $\mu3^d$ with $d\ge0$ integral. The largest $F$ at $q=0,1,2,3$ is respectively $0,4,10,19$. When $q=3$ we have $a'\ge3\mu$, so $0\le F/a'\le10/\mu$ in all cases.

Set $r=-b/a$. Rearranging (3) and iterating along any infinite continuation gives
$$
            r=\sum_{i\ge0}\frac{8^i}{9^{i+1}}
                           \left(\frac{F_i}{a_{i+1}}-\delta_i\right).
$$
The remainder vanishes by finiteness. Using the two constant continuations gives $0\le r\le10/\mu-1$. In the lower bound equality would force $q=0$ forever on the zero continuation, impossible by (3). Thus the unrestricted search reduces to
$$
            1\le\mu\le9,\qquad
            -(10-\mu)3^d\le b\le-1 .                                \tag{4}
$$
In fact the proof only needs vanishing of $(8/9)^n r_n$ on both constant continuations from every state. The reachable sets may be infinite under that hypothesis since a minimum positive integral slope still exists.

## Finite elimination

For each $\mu$ in (4), list all $(d,b)$ from (4) at $0\le d\le5$. Delete a pair if for either bit its successor from (3) has negative exponent, or has exponent at most five and is absent. Repeat until stable. **Accept every successor of exponent greater than five without testing it.** This weakens the test and prevents any actual state at the tested exponents from being lost. The following are the final counts by exponent.

| $\mu$ | 0 | 1 | 2 | 3 | 4 | 5 |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 1 | 2 | 0 | 0 | 0 |
| 2 | 1 | 2 | 2 | 0 | 0 | 0 |
| 3 | 1 | 2 | 0 | 0 | 0 | 0 |
| 4 | 0 | 0 | 0 | 0 | 0 | 1 |
| 5 | 1 | 0 | 0 | 0 | 0 | 1 |
| 6 | 0 | 0 | 0 | 0 | 0 | 1 |
| 7 | 0 | 0 | 0 | 0 | 0 | 0 |
| 8 | 0 | 0 | 0 | 0 | 0 | 61 |
| 9 | 0 | 0 | 0 | 0 | 0 | 0 |

Exponent zero must occur by definition of $\mu$. This leaves $\mu=2,3,5$. Exponents three and four are absent in all three rows. Since one step can lower the exponent by at most two, any formula of exponent at least five would itself generate a reachable set entirely above this gap. That set would have minimum slope above nine, contradicting (4) applied anew. This excludes arbitrarily large starting slopes. The surviving pairs at exponents zero through two are exactly the nine tabulated formulas. They satisfy both transitions directly, completing the check. [companions.py](companions.py) reconstructs the counts and checks the formulas, including all three-bit paths.

## One observed orbit also suffices under a word hypothesis

Suppose (1) holds forever from a positive $x$ and the bit sequence contains every finite binary string. Let an actual second positive orbit have $y_i=a_i z_i+b_i$ at all sufficiently late triple boundaries, with labels chosen from a finite list of integral affine formulas of positive slope. The choices may even be made with knowledge of the entire input. Then **eventually one constant formula $A,B$ or $C$ holds forever**.

To see this, discard finitely many initial dates. Every remaining transition must obey (3) because each incorrect affine identity has at most one accidental solution in its input residue, there are finitely many candidates and $z_i\to\infty$. The allowed transitions form a partial deterministic graph on the formulas. Call a formula complete if every continuation is possible from it. Complete formulas form a closed total table of the kind already classified. There is a finite word sending every initial formula either to failure or to a complete formula. Construct it by tracking the possible current formulas, choosing one incomplete survivor and appending a word on which that formula fails. The number of incomplete survivors drops, since completeness persists and the graph is deterministic. If initially all formulas are complete there is nothing to prove. Otherwise the constructed word occurs arbitrarily late by the string hypothesis, forcing entry into the table and then into $A,B$ or $C$.

Equivalently, for any fixed finite list the input tails supporting other behavior must omit a finite pattern. Such tails have strictly smaller word growth rate than the full binary shift, by grouping into disjoint strings of that pattern's length. The theorem does not address a prescribed exceptional pattern set, unbounded coefficients without control on the remainder, or rational formulas using extra information about the input's past.
