# Removing extra moves one at a time

**Explore · PROPOSED.** The ordinary question is open. Write $U(x)=3x+1$,
$D(2w)=w$, and let $G(x)$ mean that the ordinary path reaches 1.
Use $U$ at odd and $D$ at even inputs. A violation uses $U$ at
an even input instead. An ordinary shortcut combines a mandatory $U$
with its next $D$.

## Two certificates for the relaxed graph

[Price's repository](https://github.com/Leeham06972452/relaxed-collatz-conjecture/tree/a6790f95a53b4ff213d022bc57b35788e68a719a)
and [Crnjak's submission](https://github.com/lefttosolve2/open-math-agents/pull/368327)
give paths to every positive target prime to three from every positive
start with unrestricted violations. Price pairs short initial and final
blocks to keep a normalized difference in a union of residue-dependent
intervals. Crnjak represents the same ordered exponents by a Young
diagram and reduces its weight, keeping two ratios and two residues in
a finite table. Both permit holes in the admissible offsets. Compare
[Tao's obstruction](https://mathoverflow.net/a/431201) to one long
interval. I ran both Python checks at the Price pin. The main check
accepted 71,958 block pairs and 16 remaining offsets. The polygon check
and 21,671,439 small combinations also passed. This is a replay of the
finite computations only.

With $a$ multiplications and $b$ halvings a path from $x$ to 1 obeys

$$
  2^b-3^a x=\sum_{i=1}^a 3^{a-i}2^{f_i},
$$

where $f_i$ counts halvings before multiplication $i$. Weak order
$0\le f_1\le\dots\le f_a<b$ suffices in the relaxed case. An illicit
halving would introduce a reduced dyadic denominator that can never
disappear, and the last step into 1 must be a halving. With strict
order the path is ordinary, since each multiplication immediately
precedes a halving and thus acts on an odd number. The empty list
is permitted.

## Exact cost and a one-way test

Let $d(x)$ be the minimum number of violations to reach 1, finite by
the external theorem. For $G(x)$ it is zero. Otherwise

$$
 d(x)=1+\min_{2w\text{ on the ordinary path of }x} d(6w+1).
$$

This follows by splitting at the first violation. One cannot blindly
replace $6w+1$ by $9w+2$ in this recurrence. The raw step after
$6w+1$ is forced, but the following even site allows another violation.

There is no such ambiguity at the **last** violation. Consequently
ordinary Collatz is equivalent, using relaxed reachability, to

$$
  \forall w\ge1,\qquad G(9w+2)\implies G(w).
$$

Indeed the suffix $2w\to6w+1\to18w+4\to9w+2$ can be replaced by
$2w\to w$ and the ordinary continuation to 1. Applying this operation
to a minimum-cost positive-cost path contradicts minimality. Necessity
is immediate. It suffices to check $3\nmid w$ since a bad starting
integer may first be taken to a bad unit by its first ordinary
multiplication, and both relaxed operations preserve units.

## Why counting starts alone leaves a gap

[PR 264, One](https://github.com/GettysburgResearch/collatz/blob/235a7b73846d6fdca3ba929559686683e9d99e62/research/one-even/One.md)
proposes exactly one violation for a density-one set of starts, per
fixed unit target, conditional here on the estimates it cites. It is
not used above. The exceptional set really matters for varying targets.
Starting at 1, a first violation can only occur at 2 or 4. It then
leads to 7 or 13. The ordinary path from 7 is

$$
 7,22,11,34,17,52,26,13,40,20,10,5,16,8,4,2,1.
$$

Hence target 67 requires at least two violations and
$1,4,2,7,22,67$ attains two. Thus the all-start, all-unit-target
version of the proposed one-move theorem is false. Target 1 remains
a separate question.
