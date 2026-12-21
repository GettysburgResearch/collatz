# An unconditional family of simultaneous winners past the bit length

**PROPOSED. The theorem below is checked in Lean.** No population
estimate or unproved arithmetic input is needed. It is a finite-time
obstruction. It does not supply a permanent winner.

## Theorem

Use [the shortcut map and score](CLOCK.md). For every $m\ge3$ one
can explicitly select an odd $k$ with $3m\le k\le4m$ so that
$y=2^k-1$ and $t=k+m$ satisfy all the following.

1. $T^i y>y$ for $1\le i\le t$.
2. No positive $z<y$ reaches $V=T^t y$ in **at most** $t$ steps,
   even allowing multiples of three.
3. The full [simultaneous run](RUN.md) wins at $V$. If $b$ is the
   first gap giving the unit odd predecessor $P=(2^b y-1)/3$,
   the unrestricted minima at times $t,t+1,\dots,t+b$ are
   $y,2y,\ldots,2^{b-1}y,P$, respectively. All corresponding
   earlier comparisons hold as well, since strict loss persists.

In particular $y$ has exactly $k$ bits, $t\ge5k/4$, and **no test
that requires failure of one of these conditions by that horizon
can work for every sufficiently large launch**. The quantifiers are
for every $m$ and a selected $k$, not for every exponent $k$.

[Blocks.lean](Blocks.lean) proves *longBlocks* from
[Mersenne.lean](Mersenne.lean) and the [signed bridge](BRIDGE.md).
The statement uses *Block* for the actual joint minima at the listed
times. The odd gap is forced by the intermediate minima since a
direct odd predecessor beats a doubling.

## Exponentially many distinct starts

The Lean statement allows **every** $u=24c+1$ with $c\ge0$ in place
of $u=1$. Set $y=2^k u-1$ and use $A_i=3^i u-1$.
The same three conclusions hold at $t=k+m$. The bit length now
includes the bits needed for $u$.

Take $m=2a$ with $a\ge2$, and $1\le u<2^a$ in this progression.
This gives $\lceil(2^a-1)/24\rceil$ distinct starts below $2^{9a}$.
Indeed $u$ is recovered as the odd part of $y+1$. Each start has
bit length $n\le k+a$, so $9t=9(k+2a)\ge10(k+a)\ge10n$.
Thus at least this many starts pass all three tests for at least
$10/9$ times **their own** bit length. This is an exponential lower
bound in the bit budget. It asserts neither a positive fraction nor
a count at each exact length. See *manyBlocks* and *recover*.

## Selection

Write $A_i=3^i u-1$, $V=E_m(A_{4m})$. Choose the least $k\le4m$ with

$$
          E_m(A_k)=V,\qquad k+Q_m(A_k)=4m+Q_m(A_{4m}).            \tag{1}
$$

This set contains $4m$ and every candidate satisfies $k\ge3m$
because $Q_m\le m$. A direct scan uses $O(m^3)$ bit operations and
$O(m)$ working bits. The choice is a specialization of the successful
deletion rule of [#252][pairs].

**Every positive even exponent can be shortened here.**
For $k=2i+2$, write $3^{2i+1}u=8v+3$ using $u\equiv1\bmod8$. The two starts
$A_k=24v+8$ and $A_{k-1}=8v+2$ meet at $6v+2$ after two
steps, with counts 0 and 1. Thus (1) would persist at $k-1$.
The selected $k$ is odd, giving $y\equiv1\bmod3$ since $u\equiv1\bmod3$.

## The suffix estimate

For all $W$, elementary induction gives

$$
       0\le 2^m E_m(W)-L_m(W)\le 3^m-2^m.
$$

On prepending a step the difference doubles, with at most an
additional $3^{m-1}$ coming from an initial odd step.
Let $q=Q_m(A_k)$ and $a=m-q$. Equation (1) gives $k\ge4m-q\ge4a$.
Thus

$$
                    3^k(3^a+1)<4^k .                             \tag{2}
$$

Indeed for $a\ge3$ check $a=3$ at $k=4a$, then use
$3^4\cdot3=243<256=4^4$ for induction. For $a\le2$ use
$10\cdot3^9<4^9$ and $k\ge9$. Multiplying (2) by $3^q$ gives
[the bridge inequality](BRIDGE.md) for **every** suffix arrival.
Minimality in (1) precludes deletion. Hence the all-positive capped
comparison and $2^t V/3^{k+q}<y+2$ hold.

Every $z$ with $E_j z=V$ and $j\le m$ satisfies

$$
            3^k u-1\le 2^m V<3^m(z+1).
$$

But $3^m2^k<3^k$ since $k\ge3m$ and $3\cdot2^3<3^3$. Thus
$z>y$. This covers the entire suffix for strict growth, while the
first $k$ steps are odd. It also supplies the floor hypothesis of
[Late §1](LATE.md), proving claim 2.

## The last residue case

At time $t$ the largest count is $k+q$. Equality is possible only
at $y$, since the other candidate $y+1$ reaches $u\le y$ after $k$ steps,
contradicting the suffix floor. At $t+1$ the count bound still
holds, since $y\equiv1\bmod3$ has no direct odd predecessor.
Therefore the first update gives $2y$. For $y\bmod9=1,4$ the
next update gives the direct odd predecessor at $2y$.

For $y\bmod9=7$, the next optimizer is $4y$. Updating to $t+3$
allows at most a skip of one, impossible because $8y\not\equiv1\bmod9$.
Thus $8y$ wins. A direct odd predecessor is now available, excluding
a skip of one. A skip of two would require
$16y=27z+c$ with $c$ odd and $1\le c\le9$. But $16y\equiv4\bmod9$.
This proves claim 3 by [the update calculation](CLOCK.md).

## Concrete checks

[The selector](mersenne.py) replays the optimizer for $3\le m\le64$,
with full inverse checks for $3\le m\le6$. It also checks every one of the 43 odd factors in the progression for $a=10$. The table uses $u=1$. The last row here was
checked by selection and forward iteration, without inverse enumeration.

| $m$ | $k$ | $y\bmod9$ | $t$ | $b$ |
|---:|---:|---:|---:|---:|
|3|11|4|14|2|
|4|15|7|19|4|
|5|19|1|24|2|
|64|255|7|319|4|
|1000|3957|7|4957|4|

**A 15-bit example beyond three times the bit length.** The same script
checks that $y=32767$ survives through 46 even with unlimited ordinary
ancestry. For each $z<y$ it excludes the target $E_{46}(y)=95878$
until entry into the trivial cycle or descent below $z$. Strong
induction on $z$ then excludes every later date too. At step 47
the smaller 31959 reaches $E_{47}(y)=47939$ in one step. The full
five-launch run still wins through step 50. At step 51 the path
first drops below $y$, and 884612 beats $y$ at the common endpoint
26966, taking 29 odd steps against 32. This example is a Python
check of the different deadlines.

The deadline in claim 2 matters. For $m=3$, $y=2047$ reaches
66430 after 14 steps, but the smaller 1819 arrives at 17. The
separate [conditional density argument](DENSITY.md) includes
unlimited ordinary ancestry, with a different horizon and hypotheses.

[pairs]: https://github.com/GettysburgResearch/collatz/blob/193c852b2d0d3f1ca1057d91326c3bf1bd060c7f/research/survival-mixing-20261220/PAIRS.md
