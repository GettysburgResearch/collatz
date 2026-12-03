# A smaller ordinary representative inside every ternary cylinder

Use the shortcut map $T(n)=n/2$ at even integers and $T(n)=(3n+1)/2$ at odd integers. If $x$ and $w$ have a common positive forward iterate, call $w$ a representative of $x$.

**Theorem.** Fix an integer $F\ge2$, and specify any $s\ge0$ least significant ternary digits of a candidate $q$. There is an explicitly constructible ternary subcylinder on which every positive odd $q$ has a positive odd representative $w$ of $M=3q$ with $Fw<M$. This holds for every binary lift in the subcylinder. Its depth in digits of $q$ is at most
\[
 s+\left\lceil\frac{(4\log2-\log3)(s+2)+\log(2F)}
 {\log(3/2)}\right\rceil .
\]
In particular the bound is $5.13s+O(1+\log F)$. At $F=3$ the subcylinder contains no least tripling disagreement of PR192, since such a disagreement has $M$ outside the basin of one and every integer through $q$ in the basin.

## Constructing the cylinder and the representative

Write $k=s+2$. On positive odd $q$ the integer $y=T(M)=(9q+1)/2$ is a ternary unit with its low $k$ trits prescribed. For a positive ternary unit $v$, the inverse $I_e(v)=(2^e v-1)/3$ is legal whenever integral, for $e\ge1$. Its output is a positive odd integer, and $T^e I_e(v)=v$, also when $v$ is even. When $v\bmod9$ is available, choose either the smallest legal $e_0\in\{1,2\}$ or $e_0+2$ so that the output remains a ternary unit. Indeed $2^{e_0}v\bmod9\in\{1,4,7\}$, and multiplication by four permutes these residues cyclically.

Choose $k$ inverse gaps. At the first $k-1$ choices keep the output a unit. At the last choose the least legal gap using the one prescribed ternary digit left. Put $E=\sum e_i\le4k$. Every lift of the given cylinder obeys these same inverse choices. Their output has the form
\[
 z=(2^E y-A)/3^k,\qquad A>0.
\]
Raising $q$ by $2\cdot3^s$ raises $y$ by $3^k$ and $z$ by $2^E$. Thus among the odd lifts, the condition $z\equiv-1\pmod{3^h}$ picks exactly one refinement of $q\bmod3^{s+h}$.

Choose the least $h\ge1$ with $2F\,2^E 2^h\le 3^{k+h}$. The displayed upper bound follows from $E\le4k$. Put
\[
 w=2^h(z+1)/3^h-1.
\]
This is a positive odd integer and $T^h w=z$. Positivity follows from $z+1\ge3^h$. For $M>1$,
\[
 w<(2/3)^h z < (2/3)^h(2^E/3^k)y
 \le y/(2F)< M/F .
\]
The first strict inequality uses $h>0$. The last uses $y=(3M+1)/2<2M$. All meetings follow actual positive shortcut paths.

For fixed $F$ the resulting collection of ternary cylinders is open and dense. This gives a finite digit extension for every supplied residue, without supplying a representative for each already specified ordinary $q$. A positive proportion or a natural-density-one conclusion for this ternary-only certificate does not follow from topological density.

## A two-shadow certificate near the ordinary signed center $-9$

There is also an explicit two-sided class with a smaller **multiple of three**. Let $M=3q>0$ be odd and assume $3^{102}\mid M+9$. Denote the lower and upper shadows by $L=(M-1)/2$ and $H=2M+1$. Write $M+1=2^m a$ with $a$ odd. If $3^m a\equiv1\pmod4$, then $M\sim L$. Otherwise $M\sim H$. These are the two ordinary run-exit identities proved in [PR205](https://github.com/GettysburgResearch/collatz/blob/32d722c5d5597846da5dad842c8ea15742abc176/research/astra-fixed-target-closure-20261124/ordinary/README.md). At the upper exit the following certificate works after any initial growth of $M$.

First consider the upper shadow. In signed arithmetic the forward path from $-21$ through $-31,-46,-23,-34$ reaches $-17$ in five clocks with three odd inputs. The signed cycle at $-17$ has eleven clocks and seven odd inputs. Set
\[
 D=27\cdot 2187^{14}=3^{101},\qquad P=32\cdot2048^{14},\qquad
 z=-21+P(H+17)/D .
\]
The inequality $2P<D$ holds by integer comparison. Since $H+17=2(M+9)$, $z$ is a positive multiple of three. Along the 159 clocks from $-21$ through the 14 laps the translated difference starts at $P(H+17)/D$, contains a factor two for every remaining clock, and follows the signed word at every step. Thus $T^{159}z=H$. Further,
\[
 z=-21+2P(M+9)/D < M.
\]
For the lower shadow, $L+5=(M+9)/2$ is divisible by $3^{102}$. One backwards lap at $-5$ gives $w=-5+(8/9)(L+5)>0$ with $T^3w=L$, including when $L$ is even. The first three parities of $w$ agree with those of $-5$ since $w+5$ is divisible by eight. Moreover $w\equiv1\pmod3$. Both $(w-1)/2$ and $2w+1$ are positive multiples of three and are at most $2w+1=(8/9)M-1<M$. Applying the same two ordinary exit identities at $w$ selects a smaller multiple in its component. Thus either original exit produces an actual positive multiple below $M$.

This cylinder contains first crossings above $2M$ on arbitrarily long prescribed initial and second odd runs. Choose $m\ge4$ consecutive initial odd inputs, one even input, and any prescribed second odd run and its closing even input. Every finite shortcut parity string determines one dyadic residue, independently compatible with $M\equiv-9\pmod{3^{102}}$ by CRT. The initial exit is singleton, with first new odd site $((3/2)^m(M+1)-1)/2>2M$. For a second run of length at least three, the crest $B=3^m a\equiv-1\pmod{16}$ also avoids the earlier $B/9\equiv147\pmod{256}$ pair. The residue $q\equiv5\pmod8$, $3\mid q$ avoids the four fixed smaller-source progressions in PR192. Neither the long ascent nor that first crossing prevents the displayed strict ordinary descent.

Signed inverse cycles and much earlier smaller-query constructions appear in [PR197](https://github.com/GettysburgResearch/collatz/blob/f74d2144275c3e1f9148b0b2997fecc7931ae7f5/research/ayh-resource-reset-20261124/unbounded-queries/README.md). [PR192](https://github.com/GettysburgResearch/collatz/blob/26f070c38ad9edd21ed7dac6efaab6554550c2a3/research/astra-minimum-source-20261124/README.md) proves the good interval and the smaller-multiple property used here. The present conclusions apply these physical tools to every binary lift of the specified ternary refinements. [Exact replay](check_ternary_cylinder.py)
