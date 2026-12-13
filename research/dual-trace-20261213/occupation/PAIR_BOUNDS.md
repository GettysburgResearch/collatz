# Uniform two-sided bounds for individual pairs of counts

**Proposed written theorem, conditional on the estimates in
[TWO_LOCAL](TWO_LOCAL.md) and their inputs.** Let
$T(2x)=x$, $T(2x+1)=3x+2$ and let $Q_n$ count odd departures
in n steps. Take any fixed rational $\alpha$ with odd numerator
and odd denominator, positive or negative, with
$\alpha\notin3^{\mathbb Z}$. On the binary residues modulo $2^n$
let X be uniform and set
$$
          Y=\alpha3^e X+b,\qquad P_n(i,j)=
                  \Pr(Q_n(X)=i,\ Q_n(Y)=j).
$$
Uniformly in b and all integers $|e|\le n^{.8}$ one has, with
$D=\max(|i-n/2|,|j-n/2|)$,
$$
       P_n(i,j)\ll_\alpha n^{-1} \exp(-cD^2/n).                     \tag{1}
$$
For any fixed B, for all large n the matching lower bound
$$
            P_n(i,j)\gg_{\alpha,B} n^{-1}
                               \quad(D\le B\sqrt n)               \tag{2}
$$
holds, **including when $e+j-i=0$**. Constants in these assertions
are ineffective due to the Subspace Theorem in TWO_STARTS.
We can replace .8 by any fixed number strictly below one by
adjusting the proof.

For independent length-n words with integer numerators
$C,C'$ and counts $Q,Q'$ as in [ALL_COUNTS](ALL_COUNTS.md),
write
$$
 L_{i,j}(z)=2^n\Pr\{Q=i,Q'=j,\ C'-\alpha C\equiv z\bmod 2^n\}.
$$
Then (1) and (2) hold also for $L_{i,j}(z)$, uniformly in z.
Thus for all large n **each** residue has between $c_\alpha2^n$
and $C_\alpha2^n$ representing ordered pairs. For each individual
central pair of counts there are between $c_{\alpha,B}2^n/n$
and $C_\alpha2^n/n$ such pairs. One may take $\alpha=-1$
for the ordinary sum. For the difference with $\alpha=1$, z
zero and equal central counts, using the very same word twice
already gives order $2^n/\sqrt n$, so this assertion would fail.

## 1. A Gaussian envelope

Use [TWO_LOCAL (1)](TWO_LOCAL.md). It gives the upper bound
$C_\alpha/r$ for any atom of the two counts on a fresh length-r
block whenever the current exponent E satisfies
$200(1+|E|)\le r$. Given the initial low m bits of X, the new
first arm is uniform and the second is affine in it with exponent
$E=e+Q_m(Y)-Q_m(X)$, and a known new translation. This is exactly
the conditioning in [TWO_STARTS (2)](TWO_STARTS.md).

For $D\le\sqrt n$ the atom bound suffices. Otherwise write
$\lambda=D/\sqrt n$. Use decreasing lengths
$r_k=\lfloor n2^{-k}\rfloor$, $0\le k\le K$ with K the
last index having $r_K\ge n^{.9}$. Partition time into blocks
$[n-r_k,n-r_{k+1})$ and a final suffix of length $r_K$.
Except on an event of probability $O(\exp(-c n^{.8}))$, at
all block ends before the suffix is read the exponent is at
most $r_K/400$ in absolute value. This follows by a union
bound and the marginal binomial tails since $|e|\le n^{.8}$.
The exception is small enough for (1) on $\lambda\le n^{.1}$.
For $\lambda>n^{.1}$ use just the marginal binomial tail on
the full word, absorbing $n^{-1}$ by decreasing c.

In order to realize the deviation in (1), at least one of
the two counts on one block k, including the suffix as block K,
must differ from its block mean by at least
$c_0\lambda\sqrt n\,2^{-k/4}$, taking $c_0$ sufficiently small by
the geometric series. Each such event costs
$O(\exp(-c\lambda^2 2^{k/2}))$ by the marginal laws.
For $k<K$, condition immediately after the block and impose
the specified final counts. Off the exponent exception, this
costs a further $O_\alpha(2^k/n)$ by the fresh atom bound.
Only the bound at this one block end is imposed in the conditioning.
For the final suffix $2^{K/2}\gg n^{.05}$, so its exponential
estimate absorbs $1/n$. Summing gives (1).

## 2. Two short words with unequal weights

For **any odd binary unit** u there is a single choice $l=7$ or
8 such that every residue modulo $2^l$ has the form
$$
             C_l(w)+u C_l(v),\qquad |w|_1=3,\quad |v|_1=l-3 .
                                                                    \tag{3}
$$
Use 7 unless $u\equiv85\bmod128$, in which case use 8.
[Adaptive.lean](Adaptive.lean) proves the finite assertion for
all odd u below 256, which suffices by reduction. The proof
checks the packed witnesses by kernel reduction.

Concatenate K blocks, starting with the outermost. Then for
some $7K\le L\le8K$ depending only on K and u, every residue
modulo $2^L$ is a sum as in (3), with counts $3K$ and $L-3K$.
Indeed if the existing outer counts are p and q, use multiplier
$u3^{q-p}$ to choose the next length l by (3). The new sum is
$$
  2^l(C_{\rm outer,1}+u C_{\rm outer,2})+
             3^p(C_{\rm inner,1}+u3^{q-p} C_{\rm inner,2}).
$$
Choose the inner words to solve the low l bits, then the outer
words for the remaining residue. The choices of the lengths
and counts do not use the target. For $u=1$ one may always
take seven letters. The stronger all-length certificate in
[UnequalCover.lean](UnequalCover.lean) proves this case by
induction for the initial multiplier one. The general induction
above is written.

## 3. Landing on a specified pair

Put $g=e+j-i$. In the central range, the product of the fair
binomial atoms is at least $c_B/n$ for large n by Stirling.
By TWO_LOCAL (1) the discrepancy is
$O_\alpha(n^{-3/2}+|e|/n^2+1/(n(1+|g|)))$.
Hence for a sufficiently large fixed $G=G(\alpha,B)$ we
already have the desired lower bound when $|g|\ge G$.
Choose G large enough for the slightly larger central range
$B+1$ as well.

For $|g|<G$ take $u=-\alpha3^g$ and apply §2 with
$K=\lceil 3G\rceil$. Use the resulting length L at the
**end of the chronological itinerary**. The required counts in
these L letters are $p=L-3K$ on X and $q=3K$ on Y. The first
$n-L$ letters are to have counts $i-p,j-q$. These are central
within $B+1$ for large n. Their final exponent
$g+p-q$ is at least $-G+K\ge G$. The same estimate of
TWO_LOCAL on this prefix gives probability $\gg_{\alpha,B}1/n$,
since $|e|=o(n-L)$.

Condition on each such prefix. The new inputs X' and Y' obey
$Y'=\alpha3^{g+p-q}X'+b'$ with X' uniform and $b'$ fixed.
If the last words have numerators $C_X,C_Y$ of counts p,q,
the unique required input residues are $-3^{-p}C_X$ and
$-3^{-q}C_Y$. The constraint is precisely
$$
                    C_Y+u C_X\equiv -3^q b'\pmod{2^L}.
$$
The cover supplies at least one such pair, of conditional
probability $2^{-L}$. Since L is bounded in terms of $\alpha,B$
only, this proves (2).

## 4. Consequences on the sum grid and the solenoid

The quantity $L_{i,j}(z)$ is exactly $P_n(i,j)$ with
$e=i-j$ and $b=-3^{-j}z$, by the affine numerator identity
and the parity bijection. For $|i-j|\le n^{.8}$ the stated bounds
therefore follow. Otherwise $D\ge n^{.8}/2$, and the marginal
bound $L_{i,j}(z)\le\min(p_n(i),p_n(j))$ absorbs $1/n$ via
the Gaussian tail. Summation over the counts gives the claimed
total bounds.

In particular $\nu*\nu$ on the solenoid of [SOLENOID](SOLENOID.md)
has density **bounded above and bounded away from zero** almost
everywhere. Indeed the probability laws on the binary grids
$\tau((C+C')/2^n)$ converge weakly to the sum of the stationary
laws. Uniform probability on the grids converges to Haar, as
seen by testing each fixed character. Apply the finite upper
and lower bounds to nonnegative continuous functions and pass
to the limit. More generally this applies to the law of
$dZ_2-aZ_1$ for independent stationary samples when
$\alpha=a/d$ and a,d are odd, since multiplication by d permutes
the binary grid. These arguments by themselves do not prove
continuity, or identify a value at any one point of the
solenoid. They do not use one trajectory twice.

## 5. Combining with the local limit

With the additional merger input in [TWO_PROFILE](TWO_PROFILE.md)
the limiting densities $f_g$ there are continuous. They satisfy,
for its fixed parameters a,d,
$$
           0<c_{a,d}\le f_g(y)\le C_{a,d}<\infty
                     \qquad(y\in S,\ g\ge0).
$$
Indeed for fixed g use $i=j=\lfloor n/2\rfloor$, $e=g$ in (1)
and (2). Pass to TWO_PROFILE (2) after multiplying by n, using
the ordinary central binomial asymptotic and density of the
grids. The constants in this argument do not depend on g.

For example at $a=-1,d=1,g=0$ we obtain the following
two-word version of [THREE_NUMERATORS (7)](THREE_NUMERATORS.md),
with $L_{i,j}$ now for the ordinary sum,
$$
 \sum_{i,j}\max_{z\bmod2^n}
       |L_{i,j}(z)-p_n(i)p_n(j) f_0(\tau(z/2^n))|
                        \ll_\epsilon n^{-1/6+\epsilon}.
$$
Use TWO_PROFILE (3) with a smaller positive epsilon on the
$O(n\log^2 n)$ pairs where $D\le\sqrt n\log n$, and the Gaussian
envelope elsewhere. In particular the two counts conditional
on **any prescribed residue of the sum** are within
$O_\epsilon(n^{-1/6+\epsilon})$ in total variation of two
independent binomials. The same estimate holds for the fixed
coefficients $d,-a3^g$ of TWO_PROFILE with fixed g. To check
the tails in this case use $\alpha=a3^g/d$ in §4 and divide
the target by d on the grid.

[check_two_starts.py](check_two_starts.py) compares the finite
identities underlying TWO_STARTS and TWO_PROFILE. Running
`python3 -B check_two_starts.py` checks 567 heat recursions,
109,554 offsets and 1,512 numerator distributions by enumeration.
These are checks of finite formulas only.
