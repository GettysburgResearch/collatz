# The whole synchronous block, with no odd-count cap

**PROPOSED written theorem.** [PR 250, Run](https://github.com/GettysburgResearch/collatz/blob/150564fee99fca764a1538c7a1e6e317a55b7e44/research/tate-20261220/synchronous/RUN.md) strengthens the required block under failure of Collatz. Its starts must minimize at equal shortcut times against units, including even starts and rivals with **more** odd steps. We show each of the four permitted residues occurs on a positive proportion of growth survivors in the finite version. This is a stronger obstruction to a bounded-time exclusion than [Share](SHARE.md).

## 1. Result

Use $T,Q$ as in Share. Here a unit means a positive integer prime to three, even or odd. At time $l$ a unit $w$ wins if $3^{Q_l(w)}w$ is least among units reaching $T^l w$ in $l$ shortcut steps. Proper improvements persist on following the common trajectory, so a win at a horizon gives all earlier wins.

Fix any row of the following table.

| $y\bmod9$ | $b$ | winning starts | common endpoint at the indicated times |
|---|---:|---|---|
| 1 or 4, each separately | 2 | $y,2y,z$ | $T^m y$ |
| 5 | 3 | $y,2y,4y,z$ | $T^m y$ |
| 7 | 4 | $y,2y,4y,8y,z$ | $T^m y$ |

Here $z=(2^b y-1)/3$ is its first odd unit predecessor. For some constants $\delta,c>0$, for all sufficiently large $n$ and all $m=n+k$ with $0\le k\le\delta n$, there are at least
$$
                         c\,2^{-k}M_m                             \tag{1}
$$
distinct odd $1<y<2^n$ in the specified residue such that

* $y$ grows strictly through $m$ and has no smaller positive arrival at any $T^i y$ by time $i$ for $0\le i\le m$,
* $2^s y$ wins through time $m+s$ for $0\le s<b$,
* $z>y$ wins through time $m+b$.

(1) holds separately for all four choices $1,4,5,7$. Only $y$ has the size restriction $y<2^n$. The constants need not be effective. The corresponding **permanent** block of PR 250 is equivalent to failure of Collatz according to that branch. No passage from (1) to one such permanent block is established here.

## 2. First optimizer and the update

Use Share §2 with its fixed $D,r$, deletion $h$, remaining run $R=r-h$, post-run state $a_h=3^R u-1$, and endpoint $Y$ at time $M=R+m$ from $y=2^R u-1$. Nothing in the growth proof, the exclusion in Share §2a or the deadline exclusion in Share §2b requires the special residue 5. Take $y$ in any of the four indicated classes.

At time $M$ the start $y$ is the optimizer over units with **no cap**. A rival with odd count at most $Q_M(y)$ is excluded by Share §2a. A strict improvement with a larger count would be smaller than $y$ and is excluded by §2b. Equality of scores of units determines both the count and the launch.

We restate the update from [PR 250, Clock](https://github.com/GettysburgResearch/collatz/blob/150564fee99fca764a1538c7a1e6e317a55b7e44/research/tate-20261220/synchronous/CLOCK.md). If $2^{s-1}y$ wins at time $M+s-1$ then the best even start one step earlier is $2^s y$. An odd improvement $w$ at time $M+s$ must have
$$
     Q_{M+s}(w)=Q_M(y)+J,\qquad
     2^s y=3^J w+c,\qquad 1\le c\le3^{J-1},\quad J\ge1.          \tag{2}
$$
Indeed compare $Tw$ with the old optimum and use $2Tw=3w+1$. If its remaining count is below $Q_M(y)$, a positive multiple of three must be at most one. Otherwise division by $3^{Q_M(y)}$ gives (2). The case $J=1$ is exactly the immediate odd unit predecessor, first available at $s=b$ by reduction modulo nine. For $J=2$, the positive odd $c\le3$ is prime to three, hence one. In particular $J=2$ cannot occur when the immediate odd unit predecessor exists, since that requires $9\nmid 2^s y-1$.

We exclude every $J\ge2$ for $1\le s\le b$. For any such case
$$
                              J\ge s-1,                          \tag{3}
$$
since $s\le4$ and at $s=4$ the immediate predecessor exists.

## 3. Why a larger jump cannot win

Put $t=R+s$, $W=T^t w$, let $f$ count the first $t$ even departures of $w$, and let
$$
          d=Q_m(W)-Q_m(a_h)=J-s+f.
$$
By (3), $d\ge f-1$. As in Share (4) the common endpoint gives
$$
  |a_h+1-3^d W|\le1+15D,\qquad 3^d\le3D,\qquad d\ge-1.           \tag{4}
$$
In particular $d,f$ are bounded in terms of $D$. Use the same signed variable as Share §2b
$$
       V_i=2^{t-i}(a_h+1)3^{-d-Q_t(w)+Q_i(w)}-T^i w .
$$
It obeys $V_{i+1}=(3^{e_i}V_i-e_i)/2$ for the parity $e_i$ of $T^i w$ at every $i<t$. It is integral from $i_*=\max(0,s+d)$ on, and has parity $e_i$ there before date $t$. In fact
$$
               V_0=\frac{2^s(y+1)}{3^J}-w=\frac{2^s+c}{3^J}.
$$
With $R$ large enough at fixed $D$, the interval from $i_*$ to $t$ has length $R-O_D(1)$ and at most $f$ even departures. By (4) and the growth of signed magnitudes away from 0 and 1, exactly as in Share §2b, $V_t=1$. The zero trajectory would require every remaining departure to be even. If $d>0$ this gives $W=a_{h+d}$ with the correct count, contradicting maximality of $h$.

It remains that $d\le0$, so $f\le1$. Running the recurrence backward from $V_t=1$ gives $V_0\ge1$, since each backward step is either $v\mapsto 2v$ or $v\mapsto(2v+1)/3$. This is valid also where $V_i$ is rational.

* If $f=0$ then $V_0=1$ and $3^J(w+1)=2^s(y+1)$. This is impossible since $J\ge2$ and none of the residues has $9\mid y+1$.
* If $f=1$, then $d=0$ and $J=s-1$. Thus $s=3$ or $4$. For $s=3$, $J=2$ forces $c=1$ and $8y\equiv1\bmod9$, requiring $y\equiv8\bmod9$. For $s=4$, $J=3$ gives $V_0=(16+c)/27\le25/27<1$.

This excludes all the jumps in question. By induction the even winners extend up to $s=b-1$ and the direct odd predecessor wins at $s=b$. The displayed winners continue to the same $Y$, so cutting off the last $R$ common steps gives the stated horizons.

## 4. Counting and meaning

In Share §3 prescribe
$$
                   x+1\equiv (v+1)2^{\widehat h}\pmod9
$$
for any chosen $v\in\{1,4,5,7\}$ in place of its residue 5. The same $1/9+o(1)$ calculation and bounded multiplicity give (1). This proof uses the trajectory and estimate of Share, not a distribution hypothesis on the permanent optimizers.

For comparison, [PR 251, Fourier](https://github.com/GettysburgResearch/collatz/blob/d78dda3d0145b3c4ed37572f47dfcb0df11d27d3/research/inverse-circuits-20261220/mixing/FOURIER.md) gives another route to the relative mixing estimate, using a two-directional encoding with loop removal and allowing general biases. [Its ancestor estimate](https://github.com/GettysburgResearch/collatz/blob/d78dda3d0145b3c4ed37572f47dfcb0df11d27d3/research/inverse-circuits-20261220/mixing/ANCESTORS.md) also gives the leading-cell rate. The gap argument here uses the critical bias. [Ancestors](ANCESTORS.md) also keeps a specified rare future word in relative error, and the present application uses the clock table of [Profile](PROFILE.md). The two analytic proofs have overlapping conclusions and neither depends on the other.

## 5. Exhaustive finite diagnostic

Run **python3 -B check_block.py**. For each growth survivor in the entire stated range the script enumerates the inverse tree of its endpoint through $m+4$. It includes non-units in the deadline and height tests, minimizes the synchronous score directly over units, and checks every optimizer also by the separate update rule of PR 250. The height column counts (2) in [Floor](FLOOR.md) at $r=0,P=2,D=256$, separately from the deadline. The block column counts all properties in §1, including the deadline.

| Bits $n$ | Steps $m$ | Growth | Height | Deadline | Block | 1 | 4 | 5 | 7 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 10 | 10 | 64 | 64 | 46 | 20 | 6 | 6 | 5 | 3 |
| 14 | 14 | 734 | 734 | 436 | 194 | 51 | 51 | 49 | 43 |
| 14 | 17 | 528 | 528 | 321 | 133 | 29 | 38 | 38 | 28 |
| 16 | 16 | 2114 | 2114 | 1363 | 600 | 138 | 160 | 151 | 151 |
| 16 | 20 | 1676 | 1668 | 986 | 437 | 100 | 116 | 108 | 113 |

The last four columns split the block by $y\bmod9$. The first examples in the last row are $91,31,671,871$ in that order. This checks definitions and the finite optimizer. These ratios are not estimates of an asymptotic constant.

[Block.lean](Block.lean) checks two finite implications in Lean 4.24.0. On the integral part of the signed path, if its length is $n'$, its even count is $e<n'$ and $3^{n'+e}|V_t|<4^{n'}$, **forcedOne** proves $V_t=1$ for either initial sign, including the exclusion of a zero start. This stricter finite bound also follows here for sufficiently large fixed $r$ from (4) and bounded $f$. For the whole path multiply $V_i$ by $3^J$ to clear denominators, since $d+Q_t(w)=J+R$. Its parity-labelled recurrence gives **Path**. Given this scaled path ending at $3^J$, the score relation, the residue and $d\le0$, **noJump** rules out $J\ge2$. These checks do not construct the path from a trajectory in Lean or verify the asymptotic inputs.
