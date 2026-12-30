# The two clock-34 ties survive the unlimited incoming test

**Proposed proof and exact rational replay.** [PR 255, Ties][ties] exhibited five pairs of positive words tied at clock 34. Two attained the largest gain up to that deadline. Its table left open whether the smaller start could lose at a later incoming clock. The bounds below include **all** incoming dates.

For the ordinary shortcut $T=T_+$ write $H_+(x)$ for the first native date at which a smaller launch has arrived, including arrivals taking arbitrarily many steps. Use $H_-$ for the rule with odd branch $(3x-1)/2$. See [Roots](Roots.md) for conventions.

## 1. The result

For each row set $U=u+2^{34}z,\ V=v+2^{34}z$ with integer $z\ge0$. Then
$$
 T^{34} U=T^{34} V=y+3^{22}z .
$$
Let $P$ be the natural density in $z$ for which **$U$ is the least positive ancestor of this site**. Equivalently $H_+(U)>34$.

| $u$ | $v$ | $y$ | Bounds on $P$ |
|---:|---:|---:|---:|
| 5348744187 | 5348744191 | 9770112830 | 0 |
| 7435082747 | 7435082751 | 13581056558 | $(0.15478906,0.16886842)$ |
| 11843133435 | 11843133439 | 21632881628 | 0 |
| 15231450875 | 15231450879 | 27822043514 | 0 |
| 15257926651 | 15257926655 | 27870404645 | $(0.15439650,0.16867165)$ |

Thus over 15% of lifts of **each** of the two finite winners retain this status with unlimited competition. Apart from a set of density zero these successes also give $H_+(V)=34$.

There is a consequence for the signed control of Roots §7. For uniform positive inputs up to $X$ take the limiting law of the first $m$ native parity bits together with $\min(H_\pm,m+1)$. The two signs give identical laws through $m=33$. At $m=34$ they first differ, and the total variation distance is exactly
$$
                 2^{-33}(P_1+P_2)
$$
using the two positive entries in the table. This is compatible with exact equality for the **entire** unconditioned law of $H$ together with the odd count to that clock. The order of the letters supplies additional information.

## 2. The comparison at a fixed native word

Take a native word $w$ of length $m$ with $r$ odd letters. A positive word is one whose multiplier $3^{r_j}/2^j$ is greater than one at each nonempty prefix $j$. Write its affine branch as
$$
        T_\pm^m x=(3^r x\pm D_w)/2^m,\qquad
        D_w=\sum_{j=1}^r2^{i_j}3^{r-j},
$$
with odd positions $i_j$ numbered from zero in forward order. For the positive rule choose the representative $x_0\in[0,2^m)$ of the word and endpoint $y_0$. For the negative rule use $-x_0$. In the two progressions $x=\pm x_0+2^m z$ the target is $\pm y_0+3^r z$.

A word failing positivity loses for every sufficiently large start in its class, by strict drop on a fixed prefix. For a positive word, sample a uniform ternary target in $y_0+3^r\mathbb Z_3$, negating it for the other sign. The limiting survival test is as follows.

* A legal inverse word of strictly greater gain rules out survival for both signs.
* At equal gain the length and count must agree. The positive rule picks the largest $D$ and the negative rule picks the smallest $D$ among the tied words.

Indeed integrality is exactly the inverse ternary cylinder test of Roots §1. With a fixed cutoff the stated comparisons are exact on sufficiently large targets. A discrepancy with the unlimited comparison requires a later first arrival from the true least ancestor. Roots §7 shows the upper density of these cases tends to zero with the cutoff. This remains true on the fixed progression, whose target map in $z$ is injective and has fixed slope. The maximal gain stabilizes almost surely there by the same section. These observations also apply simultaneously to any finite list of words and clocks on the same parameter $z$.

Whenever a tied word fails positivity, removing its initial segment through the failed prefix gives a legal suffix with strictly greater gain. Thus only ties of positive words can distinguish the signs. At the first tied length an earlier competitor of strictly higher gain would extend along the common suffix to a higher gain at the final clock. There can be no earlier equal-gain positive tie. Consequently, on the no-higher-gain event, the two words in a pair both survive through 33 in the limiting table. At 34, the smaller launch wins for the positive rule, and the roles of the two words reverse for the negative rule. Negation preserves the conditional Haar mass of the no-higher-gain event. This proves the claims once the finite enumeration and table bounds are justified. In particular each of the two words in a winning pair contributes $2^{-34}P$ to total variation.

## 3. Finite ties

Run [check_ties_late.py](check_ties_late.py) with Python 3.11 or newer. It uses only the standard library. The first part reimplements the budget argument of [PR 255][ties]. Here are the checks to make the finite dependency explicit.

Two distinct tied words with the same terminal cylinder have $D$ values differing by $c3^r$ for an integer $c>0$. Equal offsets are excluded by the binary valuation at the first differing bit. Every positive length-34 word starts with 11, so $4\mid c$. Each summand of $D/3^r$ is at most $1/3$ by prefix positivity, hence $c\le34/3$. The smaller offset is at least $3^r-2^r$, using the earliest possible ones. For the larger offset, the $j$-th one lies by
$$
 t_j=\min\big(\lfloor\log_2(3^{j-1})\rfloor,\ 34-r+j-1\big).
$$
This follows from positivity just before that one, and the need to fit the remaining letters. Enumerate positions backwards, charging $(2^{t_j}-2^{i_j})3^{r-j}$ against the budget of the maximal offset above $(1+c)3^r-2^r$. For each survivor compute its binary residue $u$ and replay both $u$ and $u+c$, checking positivity, equal count and endpoint. The residue solves $3^r u+D\equiv0\bmod2^{34}$. It realizes the word by peeling off one bit at a time. Appending common ones preserves any shorter positive tie, yet none of the five pairs at 34 has a common final bit. This also rules out all shorter ties.

## 4. The unlimited bound

Work on one target cylinder $y+3^{22}z$. Start inverse words and stop at the 22nd odd letter. Up to that stop legality is independent of $z$. If a gain above $3^{22}/2^{34}$ occurs before the stop, the row has zero mass. Three rows fail in this way. A path never reaching 22 odd letters can beat this gain only at a date before 34, which is also checked.

For each remaining row, at a stop dated $34+d$ we have $d\ge0$. The residual endpoint is
$$
                   x+2^d b,\quad b=2^{34}z,
$$
where $x$ is obtained by reversing the reference integer $y$. The same Haar-uniform $b$ is used at **all** stops. A continuation beats the tied gain precisely when it achieves a gain above $2^d$.

* Explore the stopped tree through date 45. At a remaining vertex with $r<22$ odd letters the total possible additional exclusion is at most $4^{34-45}3^{-(22-r)}$. Indeed a stop after another $l$ letters costs at most $4^{34-45-l}$ by the crossing estimate below. Sum with multiplicity $\binom{l-1}{22-r-1}$ over $l\ge22-r$. A residual multiple of three with $r<22$ can never supply an odd inverse. For stops with $d>7$ charge the full bound $4^{-d}$.
* For $0\le d\le7$ enumerate first strict continuation crossings through date 21 **after** the stop. Convert each continuation class $c\bmod3^a$ to the input class $b\equiv2^{-d}(c-x)\bmod3^a$. Disjointize all these exclusions together. The remaining mass is the table's upper estimate.
* For first crossings at dates 22 through 200 use a union bound with the same recursion as Roots §3. Up through the sixth odd letter keep the partial legality sum modulo $3^6$. At that letter multiply the count by the number of residual endpoints $x$ for this $d$ whose translated input class still avoids the joint exclusions of depth at most six. Subsequent letters cannot affect that test. Charge $3^{-a}$ per surviving crossing with $a$ odd letters.
* Stop the words with fewer than six odds after date 38 and the other surviving words after date 200. At either stop charge $3^a/4^{l+d}$ per live word of length $l$ with $a$ odds, including multiplicities of residual endpoints. Under independent letters with odd probability $3/4$, a first-crossing word has probability $3^a/4^l=g^2 3^{-a}>4^d3^{-a}$ for its gain $g$. First crossings are prefix-free, so this charge dominates the entire remaining continuation mass. At length zero it gives the bound $4^{-d}$ used above.

The script compares rational bounds before printing decimals. The calculation isolates where sign and exact intercepts first matter. It supplies no uniform descent statement for an individual positive orbit.

[ties]: https://github.com/GettysburgResearch/collatz/blob/a3037ee6e0c3def931750c3c48f15d6b049638d4/research/ancestor-jumps-20261222/TIES.md

