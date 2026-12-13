# A binary triple count can fall below the uniform-cube value

**REFUTED general bound.** For three independent uniform samples
$x,y,z$ from a binary code $C\subseteq\{0,1\}^k$, put
$$
 \Phi(C)=\Pr[x+y-z\in\{0,1\}^k].
$$
All arithmetic on the symbols is over the integers. The event means
that $z$ agrees with $x,y$ wherever they agree. On the full cube
$\Phi=(3/4)^k$. The following example beats that probability by
an exponential factor along a sequence of lengths.

The motivation is the [short-rank triple comparison](https://github.com/GettysburgResearch/collatz/blob/504d29d399efa941a62006d1ea4635385ce6bb5f/research/astra-critical-rigidity-20261128/cycles/THREE_SUM_RANK_ORDER.md)
for the positive
odd map $x\mapsto(3x+1)/2^{v_2(3x+1)}$. For a binary $B_3$ code,
meaning uniqueness of three-term sums as multisets, $M=|C|$ satisfies
$$
           M^3\Phi(C)\le 2^{k+1}+2M^2 .
$$
Indeed, discard triples with $z=x$ or $z=y$. If two remaining triples
give the same output, $x+y+z'=x'+y'+z$ forces $z=z'$ and the first
two symbols agree up to order. Thus each binary output has at most
two representations. A general lower bound of $(3/4)^{k+o(k)}$
would give rate at most $\log_2(8/3)/3$.

## A finite example

Take $k=28$, in two halves of length 14. Allow every word with
the following pairs of Hamming weights
$$
                 (4,7),\ (10,7),\ (7,4),\ (7,10).
$$
Here $M=4\binom{14}{4}\binom{14}{7}=13\,741\,728$. Complementing
$z$ preserves its distribution. After that change the event is that
the three bits are never all equal at any coordinate.

For one half let $F(a,b,c)$ count ordered triples of weights $a,b,c$
with this property. If the first two sets of ones intersect in $i$
places, the third word has forced zeros there and forced ones at
the $14-a-b+i$ common zeros. Hence
$$
 F(a,b,c)=\binom{14}{a}\sum_{i=0}^{a}
    \binom ai\binom{14-a}{b-i}
    \binom{a+b-2i}{c-14+a+b-i},
$$
where infeasible choices contribute zero. The values needed, up to
permutations and simultaneous complementation, are

| $(a,b,c)$ | $F$ |
|---|---:|
| $(7,7,7)$ | 936369720 |
| $(7,7,4)$ | 146378232 |
| $(7,4,4)$ | 2162160 |
| $(7,4,10)$ | 146378232 |
| $(4,4,4)$ | 0 |
| $(4,4,10)$ | 26027001 |

Sum the products of the two half counts over the $4^3$ weight
choices. When all three words have their non-seven weight in the
same half, 12 choices contribute and four give zero. Otherwise the
two non-seven weights in the majority half coincide in 24 choices
and differ in the other 24. Thus
$$
\begin{aligned}
 N&=12\cdot936369720\cdot26027001\\
  &\quad+24\cdot146378232\cdot(2162160+146378232)\\
  &=814284666742843296,\\
 \frac{\Phi(C)}{(3/4)^{28}}
  &=\frac{4^{28}N}{3^{28}M^3}
   =\frac{1906627823801156501504}{1928986056694853479323}<1.
\end{aligned}
$$
Cartesian powers raise this strict ratio to the corresponding power.
The example only tests the unrestricted inequality. A bound using
three-sum uniqueness or additional constraints on ordinary cycle
tags remains open. No realization as a Collatz orbit is claimed.
