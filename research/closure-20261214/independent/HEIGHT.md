# How sharply a height detecting cycles must fall on every progression step

**Proposed elementary obstruction.** An attractive way to exclude large cycles would be to find a positive height $H$ on sufficiently large odd integers satisfying
$$
       H(y)\le \frac{3}{2^a}H(x)
       \qquad (2^a y=3x+1,\quad x,y\text{ odd}).                  \tag{1}
$$
If a cycle were contained in the range of validity, multiplying gives a contradiction since $\prod 3/2^a=\prod 3x/(3x+1)<1$. We show that (1) forces large **downward jumps** at arbitrarily high integers on *every fixed even step*. There is no assumption on the growth of $H$. This rules out eventual monotonicity on residue classes and even rules out a power scale of one-sided control on its increments.

Write
$$
 A=3/2,\quad B=4/3,\quad
 \theta=\frac{1}{1+\log 2/\log A+\log 3/\log B}=0.15317799\ldots
$$

**Theorem.** For every integer $m\ge1$ we have
$$
 \limsup_{\substack{x\to\infty\\x\text{ odd}}}
 x^\sigma\big(\log H(x)-\log H(x+2m)\big)>0.                         \tag{2}
$$
If (1) is required only at valuations 1 and 2, one may take $\sigma=1-\theta=0.846822\ldots$. If required at all valuations one may take the smaller $\sigma=\log 2/\log 3=0.630929\ldots$.

A simpler part of the proof gives a separate quantitative test on the **values**. For any $c>0$ the bound
$$
       \max_{\substack{X/C\le x\le X\\x\text{ odd}}}
          |H(x)-cx|\gg_c X^{1-\sigma}                              \tag{3}
$$
holds for every sufficiently large $X$ with an absolute constant $C$. The maximum in (3) can be witnessed at an endpoint of a single ordinary path. The exponent in (2) concerns individual increments, which can be much harder to force.

These results do not exclude a sufficiently irregular height. They address this specific local inequality, leaving open global arguments charging only a total around the cycle.

## Coordinates and two ordinary paths

Use $u=(x+1)/2$, $F(u)=\log H(2u-1)$ and $D(u)=F(u)-\log u$. The two ordinary moves of respective valuations 1 and 2 are
$$
 \mathcal A(u)=Au\quad(2\mid u),\qquad
 \mathcal B(u)=1+B^{-1}(u-1)\quad(u\equiv1\bmod4).
$$
The corresponding allowances for the increment of $F$ are $\log A$ and $-\log B$. For any $d=2^a$, the ordinary move in these coordinates is
$$
            u\longmapsto \frac{3u+d/2-1}{d}
$$
when integral. This integrality ensures exactly the stated valuation because the represented target is odd.

We will use paths from $v$ down to a low state $u$ and up to $w$. To accommodate (2), factor $m=2^e3^f q$ with $(q,6)=1$ and fix a positive integer $L$ such that $A^L$ and $B^L$ equal one modulo $q$ (no constraint for $q=1$). The following conditions will hold:
$$
              2^e\mid w,\qquad v\equiv1\bmod 3^f,\qquad
                            w\equiv v\bmod q.                       \tag{4}
$$

**Using only 1 and 2.** Let $T$ tend to infinity. Take $k,l$ the largest multiples of $L$ with $A^k\le T,\ B^l\le T$. Set $M=2^{k+e}3^{l+f}$. By the Chinese remainder theorem take $u\in[M,2M)$ divisible by $2^{k+e}$ and congruent to one modulo $3^{l+f}$. Set
$$
          v=1+B^l(u-1),\qquad w=A^k u.
$$
The path is $\mathcal B^l$ followed by $\mathcal A^k$. It is integral throughout and satisfies (4). The height allowance gives
$$
             D(w)-D(v)\le \log\frac{u-1+B^{-l}}{u}
                        \le -\frac1{2u}.                           \tag{5}
$$
Here $u\asymp_m T^{1/\theta-1}$, $v,w\asymp_m T^{1/\theta}$, so $1/u\asymp_m w^{-\sigma}\asymp_m v^{-\sigma}$.

**Using all valuations.** Let $k\to\infty$ through multiples of $L$. Choose $u\asymp_m 2^k$ divisible by $2^{k+e}$ and congruent to one modulo $3^{f+1}q$, again taking the representative between one and two times the product modulus. Choose $d=2^a\asymp_m A^k$ with $d\equiv4\bmod 3^{f+1}q$. A fixed progression of exponents $a$ beginning at 2 suffices. Put
$$
              v=\frac{du-d/2+1}{3},\qquad w=A^k u.
$$
Now the first move has valuation $a$, followed by $k$ moves of valuation 1. Condition (4) holds since $du-d/2+1\equiv 3\bmod 3^{f+1}q$. The allowance gives
$$
                D(w)-D(v)\le \log\frac{u-1/2+1/d}{u}
                           \le-\frac1{4u}.                            \tag{6}
$$
Here $v,w\asymp_m 3^k$ so $1/u\asymp_m w^{-\sigma}\asymp_m v^{-\sigma}$ for the second exponent.

For (3), take $m=1$ and $L=1$. Either construction can be placed inside $[X/C,X]$ at both endpoints, in the original odd coordinates, by choosing the size parameter just below a fixed small multiple of the target scale ($T\asymp X^\theta$ or $3^k\asymp X$). If both discrepancies in (3) were below $\epsilon X^{1-\sigma}$ then at both endpoints $D$ would equal $\log(2c)+O_c(\epsilon X^{-\sigma}+X^{-1})$. This contradicts (5) or (6) for sufficiently small fixed $\epsilon$.

## Returning between the two high endpoints

It remains to show that small downward jumps would force the opposite inequality to (5) and (6), up to smaller errors. The proof below uses the two ordinary moves together with a third, artificial move. In a path used for comparison we allow a downward step from $z+m$ to $z$. Such a step need not be a Collatz move.

Here is a general form that also gives a test for polynomial peak height in [CRITERION](CRITERION.md). For a nonnegative nonincreasing function $\omega$ on large real arguments, put
$$
            \Omega(t)=\sum_{j\ge0}\omega(2^jt).
$$

**Comparison lemma.** Suppose (1) holds at valuations 1 and 2 and
$$
               F(z)-F(z+m)\le\omega(z)                              \tag{7}
$$
for all sufficiently large integers $z$. For every sufficiently large $w,v$ obeying (4),
$$
 D(v)-D(w)\ll_m 1/w+1/v+\Omega(w/2)+\Omega(v/2),                    \tag{8}
$$
where this is a one-sided upper bound. The estimate is uniform even if $v/w$ is unbounded.

**First fix the rounding rule for an ascent.** From $P_0=w$ subtract either zero or $m$ to make the result divisible by $2^{e+1}$ and apply $\mathcal A$. Iterate to get $P_i$, all divisible by $2^e$. The limit
$$
      W=\lim_{i\to\infty} A^{-i}P_i
          \in [w-3m,w],\qquad P_i=A^iW+O_m(1)                       \tag{9}
$$
exists by geometric summation. This infinite construction is only used to select the ratio below.

**A finite word with controlled subtractions.** Choose integers $n\ge e$ and $l\ge f$, both multiples of $L$. Use the word of $n$ moves $\mathcal A$ followed by $l$ moves $\mathcal B$. Before each move we may subtract $rm$ for $r\in\{0,1,2,3\}$. We claim the choices can be made so that every move is ordinary, the first $n-e$ moves agree with (9), and the endpoint $v'$ obeys
$$
      v'\equiv v\bmod m,\qquad
      |v'-A^n B^{-l}W|\le C_m                                      \tag{10}
$$
for a fixed constant $C_m\ge1$. For this assertion first do the algebra on signed integers. Positivity for the chosen lengths is checked below.

Prescribe residue $v\bmod 2^e$ at the end. Working backwards, prescribe a residue modulo $2^e$ at each preceding place by the inverse formulas
$$
                         2y/3,\qquad (4y-1)/3 .
$$
Use the modular inverse of three. The starting residue is zero since there are at least $e$ initial $\mathcal A$ moves. At each date, assuming the current integer has its prescribed residue, subtract the least nonnegative multiple of $m$ to make the departure the inverse of the next residue modulo $2^{e+1}$ for $\mathcal A$, or modulo $2^{e+2}$ for $\mathcal B$. A lift of the next residue gives the same inverse at this precision. The adjustment uses at most three downward steps since $m/2^e$ is odd. This makes the move integral and yields precisely the required next residue. In the first $n-e$ moves the next residue is zero, giving the rule in (9).

The endpoint agrees with $v$ modulo $2^e$. It is one modulo $3^f$ by the final $l$ moves since all subtractions are multiples of $3^f$ and $\mathcal B(z)-1=3(z-1)/4$. Modulo $q$ the complete ascent and descent both act as the identity. This proves the congruence. At every ascent date $i$ the value is $A^i W+O_m(1)$ since only the last $e$ moves can differ from (9). At every descent date $j$ the value is $A^n B^{-j}W+O_m(1)$ since the errors enter a contracting recursion. This proves (10).

**Choosing the lengths.** Since $\log A/\log B$ is irrational by unique factorization, choose $n,l$ as above with
$$
                v+C_m<A^n B^{-l} W<v+C_m+1 .
$$
Indeed the positive multiples of $L\log A$ are dense modulo $L\log B$ even with arbitrarily many initial multiples removed. The unrestricted length is essential here. Equation (10) gives $v\le v'\le v+2C_m+1$, so finish with $O_m(1)$ downward steps to $v$.

For sufficiently large $w,v$, throughout this construction the adjusted departures and intermediate values are positive. At ascent date $i$ they are at least $A^i w/2$, and at descent date $j$ at least $B^{l-j}v/2$, by the uniform additive bounds. Thus there are $O_m(1)$ downward steps in each successive doubling range in each part. Their total allowance by (7) is $O_m(\Omega(w/2)+\Omega(v/2))$. The ordinary moves cost
$$
             n\log A-l\log B=\log(v/w)+O_m(1/v+1/w)
$$
by (9) and the choice of the lengths. This proves (8).

**Completion of (2).** Failure of (2) implies (7) with $\omega(R)=o(R^{-\sigma})$ by taking the supremum of the positive parts for $z\ge R$. Then $\Omega(R)=o(R^{-\sigma})$ since $\sigma>0$. As $\sigma<1$, (8) contradicts (5) or (6). The return path itself can contain non-Collatz steps. Their total cost is controlled only because the proposed height is subject to the local one-sided bound.
## Replay

[height.py](height.py) checks the ordinary paths at 23 moduli, then 69 returns with a total of 21,093 ordinary moves. The finite test replaces the width one in the length selection by a larger fixed width depending only on $m$. It brackets $W$ using the geometric remainder in (9) and verifies every imposed valuation, the final residue and the size estimate by exact arithmetic. The limiting arguments are written proofs.
