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

Suppose (2) fails at a fixed $m$ and $1/2<\sigma<1$. Then for every sufficiently large $R$,
$$
       F(z)-F(z+m)\le \epsilon_R z^{-\sigma}
       \quad(z\ge R),\qquad \epsilon_R\downarrow0.                  \tag{7}
$$
For example, use the supremum of the positive parts after scaling by $z^\sigma$.

**Comparison lemma.** If $w,v$ obey (4) and are sufficiently large, (1) for valuations 1 and 2 and (7) imply
$$
          D(v)-D(w)\le o_m(w^{-\sigma}+v^{-\sigma})                  \tag{8}
$$
as $\min(w,v)\to\infty$.

**Two initial sequences.** Go upwards from $P_0=w$ by first subtracting either zero or $m$ to obtain a multiple of $2^{e+1}$, and applying $\mathcal A$ to get $P_{i+1}$. This is possible since $P_i$ stays divisible by $2^e$. Build a second sequence upwards from $Q_0=v$ by adding zero, $m$ or $2m$ to get $\widetilde Q_j\equiv1\bmod 3^{f+1}$ and setting
$$
                  Q_{j+1}=1+B(\widetilde Q_j-1).
$$
It stays one modulo $3^f$. This second path will be used in reverse, each move then consisting of $\mathcal B$ and at most two downward steps.

Geometric summation gives
$$
              P_n=A^n(w+O_m(1)),\qquad Q_l=B^l(v+O_m(1)),            \tag{9}
$$
uniformly in length. For large enough $w,v$ both grow geometrically. All the artificial steps in these two parts of the path together cost
$$
                    o_m(w^{-\sigma}+v^{-\sigma})
$$
in the upper bound on the change of $F$, uniformly in $n,l$, by (7) and a geometric series. At multiples of $L$ the residues of $P_n,Q_l$ modulo $q$ are equal by (4).

**Connecting them far out.** Take arbitrarily large integers $N$ from a sequence specified below. Choose $n,l$ the first multiples of $L$ with $P=P_n,\ Q=Q_l$ respectively at least $N^2$. Then $P,Q\asymp_m N^2$. We show there is a path from $P$ to $Q$ with
$$
             F(Q)-F(P)\le\log(Q/P)+o_m(1)                            \tag{10}
$$
as $N\to\infty$. The estimates below are uniform for these choices of $P,Q$. There is no relation required between $N$ and the initial $w,v$ once $N$ is large enough.

Choose positive multiples $E,J$ of $L$ with $E\ge e,\ J\ge f$. Start a word with $E$ moves $\mathcal A$, end with $J$ moves $\mathcal B$, and fill the middle with blocks $\mathcal A^L,\mathcal B^L$ in a suitable order. For the moment count only the nominal log increments $\log A,-\log B$. Choose block counts $i,j\ge0$ of size $O_m(N)$ so the total $s$ lies in
$$
       \log(Q/P)+K/N\ \le s\le\log(Q/P)+(K+C_m)/N,                   \tag{11}
$$
where $K$ is a sufficiently large fixed constant and $C_m$ is fixed independently of $K$. Order the middle blocks to keep all partial sums bounded in terms of $m$, independently of $K$ when $N\ge K+C_m$. For example choose a positive block when the running middle sum is nonpositive and a negative one otherwise, until one type runs out. The remaining sum is monotone to a bounded endpoint.

Here are the approximation details. The irrational number $\alpha=\log A/\log B$ has infinitely many coprime approximations $p/N$ with $|\alpha-p/N|\le N^{-2}$ by the pigeonhole principle. Irrationality follows from unique factorization. Modulo one, the values $i\alpha$ for $N\le i<2N$ are within $2/N$ of the respective points $ip/N$, a full grid. Thus $i\alpha-j$ can land in any specified interval of length $6/N$ with bounded location, with $j\ge0$ and $j=O(N)$ for large $N$. Apply this after subtracting the fixed prefix and suffix contributions and dividing by $L\log B$. These are the choices of $N$ and the justification of (11).

**Implementing the word.** Prescribe the terminal residue $Q\bmod 2^e$. Working backwards, prescribe a residue modulo $2^e$ at each preceding place by the respective inverse formulas
$$
                         2y/3,\qquad (4y-1)/3.
$$
Division by three here is modular. The starting residue is zero by the initial $E$ moves, in agreement with $P$. At each date the current integer has its prescribed residue. Before applying the next move subtract $rm$ with $0\le r\le3$ to make it the inverse of the *next* residue modulo $2^{e+1}$ for $\mathcal A$, or modulo $2^{e+2}$ for $\mathcal B$. In these inverse formulas a lift of the next residue gives the same answer at the stated precision. This adjustment is possible because $m/2^e$ is odd. The move is now ordinary and yields the prescribed next residue.

The resulting endpoint $Q'$ agrees with $Q$ modulo $2^e$. It is one modulo $3^f$ by the final $J$ moves since all subtractions are multiples of $3^f$ and $\mathcal B(z)-1=3(z-1)/4$. Modulo $q$ each complete block acts as the identity and subtractions change nothing. Thus $Q'\equiv Q\bmod m$.

At any prefix the actual value is $P$ times the exponential of the nominal partial sum, up to $O_m(N)$ additive error. Indeed each move contributes a bounded additive error and each intervening product is bounded by the partial sum bound. The constants are independent of $K$ for all sufficiently large $N$. This also proves that all the integers, including the adjusted departures, are positive and of size $\asymp_m N^2$. Equivalently one can implement the congruences first on signed integers and then apply this size estimate.

Consequently $Q'=P\exp(s)+O_m(N)$. By (11) and $Q\ge N^2$, taking $K$ larger than the error constant makes $Q'\ge Q$ with $Q'-Q=O_m(N)$. Finish with downward steps to $Q$. There have been only $O_m(N)$ artificial steps, all at size $\asymp_m N^2$. By (7) they cost $O_m(N^{1-2\sigma})=o_m(1)$. This proves (10).

**Completion.** Adding the allowances from $w$ to $P$, from $P$ to $Q$, and from $Q$ to $v$, the nominal log contributions are
$$
       n\log A+\log(Q/P)-l\log B
                 =\log(v/w)+O_m(1/v+1/w)
$$
by (9). First let $N\to\infty$ with $v,w$ fixed. Then let the endpoints grow. Since $\sigma<1$ the last error and the artificial step costs give (8). Combining (8) with the actual ordinary paths in (5) and (6) proves (2).

The very high connection and the ordinary low path play different roles. Testing a word on both sides by local multipliers can lose the effect of the ordinary excursion, which is of order $1/u$ in log size. The connection shows that even potential functions with unknown size at infinity cannot absorb that effect through small downward changes on a fixed lattice.
## Replay

[height.py](height.py) checks the ordinary paths and finite initial parts of both sequences at 23 moduli, then checks 69 connections with equal target and source and a total of 12,277 ordinary moves. The connection test chooses the block counts by direct search for a near-one nominal product. It verifies every imposed valuation and the terminal residue and size by exact arithmetic. The asymptotic estimates and approximation argument are written proofs.
