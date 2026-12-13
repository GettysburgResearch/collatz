# Quantitative progression laws with exact endpoints and gap counts

**PROPOSED written estimates.** Let $I=(A,A+H]$, with A
nonnegative integral and H large integral. For any positive
odd M and prescribed residue r let $X_r$ be uniform on the
integers in I of that class and X uniform on the whole interval.
Write $q_t$ for the number of odd departures in t shortcut
Collatz steps. We give a quantitative bound on the distance
of the two laws of $(q_t,T^t)$, retaining many additional
observations as well.

**Prior results.** [PR 225, Local progression laws](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md)
already gives any fixed inverse power of $\log H$ at
$M\le H^{c_B}$ on **each** odd class, retaining the exact odd
count and endpoint. It uses [Weaver–Wren, Paper 48 v2](https://rstation.ai/problems/collatz/papers/48/v2),
especially §§5–8, and
[PR 215, Arithmetic progression floor](https://github.com/GettysburgResearch/collatz/blob/8a50018b6a861e810b18512fdd59aaf45214bba1/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md).
See also [PR 233, Marked ternary mixing](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/MARKED.md)
for retaining additional integer marks and [TAO](../harmonic/TAO.md)
for one extra trit. We give the dependence on M explicitly
from the stopped bound of [TRIANGLES (10)](TRIANGLES.md).
The argument keeps a growing vector of marks, and treats
all odd moduli by the same triangles.

## 1. Statement

Use
$$
     u=\log H,\qquad R=1+\log M,\qquad
         E(u,R)=(\log u)\log(u/R).
$$
There are absolute constants $\delta,c>0$ such that for
$R\le\delta u$ and $t\ge\lfloor(\log_2 H)/4\rfloor$,
$$
 \boxed{\displaystyle
 \left\|{\cal L}(q_t(X_r),T^t X_r)
          -{\cal L}(q_t(X),T^t X)\right\|_1
                        \ll \exp(-c E(u,R)).}                    \tag{1}
$$
All distances are counting sum norms. The constants are
independent of the translation, class, modulus and final
time. In particular if $R\le(\log H)^{1-\eta}$ for any
fixed $\eta>0$, the bound is $O(\exp(-c\eta(\log\log H)^2))$.

In (1) we may include on both sides the following data.
Write $x=2^a v$ with v odd. From v take
$m=\lfloor(\log_2 H)/32\rfloor$ full odd-to-odd steps, with
gaps $G_1,\ldots,G_m$ the numbers of shortcut steps between
their successive odd states. Record a, the final odd state,
the total gap, and
$$
      \left(\sum_{i\le m} f_j(G_i)\right)_{1\le j\le d},
      \qquad d\le\delta\log(u/R).
$$
Here each $f_j$ is integer valued with $|f_j(g)|\le1+g$.
The functions can depend on all the parameters. For example
one may count all gaps of each length up to d. There is no
restriction on how the retained marks are then used.

## 2. Geometry with an arbitrary odd conductor

We need a Fourier bound. In this section t denotes the number
of **independent gaps**, with $n/10\le t\le n$. Each gap g
has mass $2^{-g}$ for $g\ge1$. Set
$$
       S_i=\sum_{j\le i}G_j,\qquad
       Z_t=\sum_{i=1}^t3^{i-1}2^{-S_i}.
$$
Let $Q=3^h D>1$ with $D$ prime to six,
$D\,3^{\max(0,h-t)}\le M$, and either $D>1$ or $h>t$.
Use the same $R=1+\log M$ and suppose $R\le\delta_0 n$
for sufficiently small absolute $\delta_0>0$. For
$\gcd(\xi,Q)=1$, and any $|v|\le1$ depending only on the
multiset of the t gaps, we have
$$
 \left|\mathbb E\, v\exp(2\pi i\xi Z_t/Q)\right|
                   \ll\exp(-c_0 E(n,R)).                         \tag{2}
$$
The exponential uses the residue of $Z_t$ modulo Q, with
two inverted. In fact v can be any mark invariant under
swapping the two letters of every consecutive disjoint pair
of sum three.

To see this, put $T_0=\lfloor t/2\rfloor$. Pair gaps from
the start. Reveal the pair totals and any remaining singleton.
Also reveal all ordered pairs except those of sum three.
On the remaining pairs the splits are independent fair
choices between $(1,2)$ and $(2,1)$. The change in $Z_t$
for the j-th such pair, at original pair index j, is
$9^{j-1}2^{1-S_{2j}}$ up to sign. As in [TAO §2](../harmonic/TAO.md),
the absolute factor from this pair is at most $e^{-\epsilon^3}$
when the point $(j,S_{2j})$ is white, where black now means
$$
           \left\|\frac{\xi\,9^{j-1}2^{1-l}}Q\right\|
                                 \le\epsilon,\qquad 1\le j\le T_0.
$$

Here is a direct extension of the geometry in TRIANGLES §1.
At a black point let r be the integer representative of
$\xi\,9^{j-1}2^{1-l}$ modulo Q with $|r|\le\epsilon Q$.
It is nonzero by $D>1$ or $h>t$. Set $B=l+v_2(r)$ and
$w=r2^{l-B}$, a signed odd integer. Take the smallest
$A\in\{1,\ldots,j\}$ such that
$$
  w_0=w/9^{j-A}\ \text{is integral},\qquad
              w_0\equiv\xi\,9^{A-1}2^{1-B}\pmod Q .
$$
At least $A=j$ is eligible. Every integer point in
$$
 j'\ge A,\quad l'\le B,\quad
     |w_0|9^{j'-A}2^{B-l'}\le\epsilon Q                            \tag{3}
$$
has centered numerator $w_0 9^{j'-A}2^{B-l'}$ and the
same parameters $(A,B,w_0)$. Indeed any earlier horizontal
lift of that numerator after removing its power of two
would also give an earlier lift of w. This is a triangle
of the form (2) in TRIANGLES with height
$\log_2(\epsilon Q/|w_0|)$. Use the full triangles (3)
even where they extend beyond the observed pairs.

Distinct such triangles are separated by the fixed large
constant K of TRIANGLES. If points with numerators r and
$r'$ are within K, move to the common rightward coordinate
$\max(j,j')$ and lower height $\min(l,l')$. Multiply each
numerator by the corresponding powers of nine and two.
The results are congruent modulo Q and both have magnitude
at most $18^K\epsilon Q<Q/2$. Equality gives the same B
and the odd numerators differ exactly by the corresponding
power of nine. The minimal eligible lifts therefore agree.

Since $w_0$ is divisible by $3^{\min(h,2A-2)}$, the real
right end of (3) is at most
$$
   A+\log_9(Q/|w_0|)
         \le\max(A,h/2+1)+\log_9 D
         \le T_0+2+\log_9 M .
$$
Use a strip of width
$N=T_0+\lceil 3+\log_9 M\rceil+K$ and only triangles (3)
arising at the observed pairs. They lie in $j\le N-K$
and give exactly the black set through $T_0$. The proof
of [TRIANGLES (10)](TRIANGLES.md) applies to any such
family on the strip. Apply it with its depth parameter
$2N$ and $N-T_0=O(R)$ omitted pairs. For small enough
$\delta_0$ and large n,
$$
    (\log(2N/8))^2-(\log(C_0(N-T_0+1)))^2
                                      \gg (\log n)\log(n/R),
$$
by factoring the difference and using $N\asymp n$.
This proves (2).

## 3. A retained multiset statistic at all high frequencies

Use n independent gaps and let $L_n$ denote the vector
of their d sums of $f_j$, retaining also $S_n$. Let p be the
joint law of these marks and $Z_n\bmod 3^nM$, and $p^*$
the lift which retains the marks and $Z_n\bmod 3^n$ but
uses a uniform choice of its M lifts. We claim
$$
              \|p-p^*\|_1\ll \exp(-c_1 E(n,R))                  \tag{4}
$$
for $R\le\delta_1 n$ and $d\le\delta_1\log(n/R)$ with
sufficiently small absolute $\delta_1>0$.

Write $Q_*=3^nM$ and $b=\tau E(n,R)$, with $\tau>0$ a
sufficiently small absolute constant depending on $c_0$
in (2). Choose $\delta_1$ sufficiently small after $\tau$.
In particular $b/\log n$ is bounded below by an arbitrarily
large fixed constant, while $b=o(n)$. Except on a set of
probability $O(e^{-c b})$ the gaps through n are all at most b,
$S_i\ge1.9i-b$ throughout, and $S_n\le4n$. Use a union bound,
a geometric exponential moment and the negative drift of
$1.9-G_i$. In particular $Z_i\ll2^b$ in real coordinates.

Stop at the first k with $S_k\ge\log_2 Q_*-4b$.
Keep only
$$
 k\le0.9n,\quad s=S_k\le\log_2 Q_*-3b,\quad Z_k\le C 2^b.
$$
These restrictions are on the stopped prefix alone.
They hold outside the stated exceptional set by
$1.9\cdot0.9>\log_2 3$ with $\delta_1$ sufficiently small
and the bound on the overshoot. For such a prefix $2^s Z_k$
is a positive integer less than $Q_*$. At fixed k and s
these integers are distinct. The least power of two in
the expansion has known odd coefficient $3^{k-1}$.
Subtract, recover the next valuation and iterate to get
each gap. Thus on fixing also the prefix marks the prefix
residue subprobability P has maximum mass at most $2^{-s}$.

For prescribed full marks the contribution is the convolution
of P with the residue law of $3^k2^{-s}Z_{n-k}'$ restricted
to the necessary suffix marks on independent gaps. The
difference from uniform lifting retains just the characters
whose conductors do **not** divide $3^n$. At each such
character the suffix conductor is obtained by cancelling
up to k factors of three. It satisfies the hypotheses of
(2) for $t=n-k$, since its coprime-to-three part is
unchanged and its excess power of three above t is at
most $v_3(M)$. In particular primitivity holds at its
reduced conductor. The mark restriction is allowed in (2).

By Cauchy–Schwarz over the residues and Plancherel for the
unnormalized Fourier sums, the sum norm for this cell is
at most
$$
  C\exp(-c_0 E(n,R))
       \left(Q_*\sum_z P(z)^2\right)^{1/2}
           \le C\exp(-c_0 E(n,R))\,2^{2b}.
$$
Here we took a single Fourier projection onto **all** the
retained frequencies. There is no sum over divisors of M.
The factor $2^{2b}$ is absorbed by the choice of $\tau$.
Restrict the final marks to $S_n\le4n$, using the original
convolution for each mark in range. All prefix and total
mark coordinates then have size at most $5n$. The number
of cells, including k and both clocks, is at most
$(12n)^{2d+4}$. Shrink $\delta_1$ to absorb this cost
since $(d+1)\log n\ll\delta_1 E(n,R)+\log n$.
The discarded submeasure and its lift cost $O(e^{-cb})$.
This proves (4).

## 4. Uniformity in each prescribed class

Use the physical transfer of PR 225 cited above. First take
odd inputs v in a positive real interval of length B with
$B\gg H2^{-m}$, giving weight $2/B$ on all of them or
$2M/B$ on one prescribed class $r'\bmod M$. The respective
masses are $1+O(M/B)$. Through m complete odd steps record
the endpoint y, total gap s and mark vector z. The cost of
discarding $s>4m$ is $O(e^{-cm}+M2^{4m}/B)$. Indeed the
first $4m+1$ parity bits decide this event. On the odd
part of a complete binary period the gaps have the independent
geometric law up to this cutoff by the parity bijection.
Sampling odd inputs in the prescribed class costs at most
a boundary period, since M is odd.

Write $K=3^m$. The exact inverse law on a word, with the
gaps in reverse chronological order, is
$$
                    v=2^s(y-Z_m)/K.
$$
It gives a positive odd v for a given positive odd y exactly
when $Z_m\equiv y\bmod K$. This follows by reading off one
odd inverse at a time, as in [TAO §3](../harmonic/TAO.md).
The prescribed class adds
$Z_m\equiv y-K2^{-s}r'\bmod KM$. The additive marks are
unchanged by reversal.

Temporarily impose the input interval test on $2^s y/K$.
At $s\le4m$ the two arguments differ by less than $2^{4m}$
from the affine formula, so all changes in either population
cost $O((2^{4m}+M)/B)$. The changed words decode actual
positive inputs, each occurring at most once at this depth.
Writing $p_{s,z}$ for the marked residue mass of §3 with
$n=m$, the difference at each retained triple $(s,z,y)$
in the nominal interval is
$$
                 \frac{2M\,2^s}B
                    (p_{s,z}-p_{s,z}^*)(y-K2^{-s}r').
$$
Each word has gap probability $2^{-s}$, giving exactly this
normalization. For fixed s each residue modulo $KM$ appears
at most $1+B/(M2^s)$ times as y varies over its nominal
interval. Summing the absolute differences therefore costs
$$
      O\big((1+M2^{4m}/B)\exp(-c_1 E(m,R))\big)
$$
by (4). This complete-period count avoids a factor M in
the error for a single prescribed class.

Finally take $x=2^a v$ and apply this estimate for
$0\le a\le m$ with interval $2^{-a}I$ and the prescribed
class $r'=2^{-a}r\bmod M$. Use weights $2^{-a-1}$ on the
estimates to get normalization $1/H$ or $M/H$ on the
original populations. Terms with $a>m$ cost
$O(2^{-m}+M/H)$ by the Chinese remainder theorem.
All boundary and normalization errors are exponentially
small in u by the choice of m and small enough $\delta$.
The retained $a+s\le5m\le t$ allows exact continuation
from y to recover $T^t x$ and $q_t(x)=m+q_{t-a-s}(y)$.
All the promised marks are included. Since $m\asymp u$
and $\log(u/R)$ can be kept above any fixed constant
by shrinking $\delta$, this proves (1).

## 5. Scope of the quantitative estimate

The dependence on the ratio $u/R$ interpolates between
the prescribed power regime of PR 225 and a quadratic
logarithm at $R\le u^{1-\eta}$. With deeper arithmetic input,
[PR 233, OVERHANG](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/OVERHANG.md)
already gives a stronger $\exp(-A\log^2 n)$ bound for any A
on the gap law in that last regime. It also retains the full
gap histogram and additional marks. Here the proof uses the
elementary hierarchy and direct prefix spacing. In (1) we
allow $R$ as large as a small constant times u. We do not
obtain vanishing error uniformly up to arbitrary powers of H.

[Finite controls](check_progressions.py) compare the nominal
mass formula by odd inverse decoding, retaining two additive
marks, and reconstruct black sets at mixed conductors.
They do not check the asymptotic rates.
