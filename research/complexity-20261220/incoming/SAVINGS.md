# The number and size of savings after a long odd run

**PROPOSED.** Choose a uniform h-bit word w starting with $10$,
$h\ge2$. Use $B,q,Q$ from [the exact signed test](SIGNED.md).
Put $D=Q(w)-q$. At long runs $D=0$ means protection against
*every* smaller start within the stated budget. For $D>0$ we
can divide $x+1$ by $2^D$ before subtracting one and still
arrive with the same odd count. This is the largest saving
offered by signed collisions.

There are absolute positive constants c and C such that

$$
 \Pr(D=0)\asymp h^{-1/2},\qquad
 \Pr(D<m)\le Cm/\sqrt h,\qquad
 \Pr(D\ge m)\le C\exp(-c m^2/h)\quad(m=1,2,\ldots).
$$

In particular the mean saving has order $\sqrt h$ as
$h\to\infty$. The probability is over tapes, equivalently the
uniform choices of u modulo $2^{h+1}$ with $u\equiv2\bmod4$
and the endpoint odd, independently of any fixed second anchor
depth. These restrictions leave precisely $2^{h-2}$ choices by
[§6](SIGNED.md). There is no random-orbit hypothesis.

## 1. Tagged starts

Let $U$ have fair binary digits and put
$$
      Z_d=3^{h-d}(4U+2)-1,\qquad 0\le d\le h.
$$
One may take just the low h bits of U, choosing the resulting
nonnegative integer. Each $Z_d$ is uniform modulo $2^h$ subject
to $Z_d\equiv1\bmod4$. Each h-step parity tape thus starts with
$10$ and has fair remaining bits. Indeed the parity map on
h-bit cylinders is bijective, since each step consumes the low
bit and leaves odd slope in the unread integer. Use the tape
of $Z_0$ as w. Write $P_d(t)=p_t(Z_d)$ and tag the d-th
trajectory at time t by

$$
       \big(T^t Z_d,\ P_d(t)-d\big).
$$

Equal tags persist. Most importantly,

$$
    q+d\text{ occurs at }B(w)
    \ \Longleftrightarrow\
    \text{tags }0,d\text{ agree at }h.                       \tag{1}
$$

Indeed $Z_0+1=3^d(Z_d+1)$, so the affine contributions of
the shifted starts agree if the weights differ by d. A
putative second tape then ends at the integer $T^h Z_0$ and
is physical by the denominator argument. In reverse, subtract
the identical shifted contributions. Thus D is exactly the
rightmost d with tag zero's final value and count.

We use the [PAIR estimate in PR #242](https://github.com/GettysburgResearch/collatz/blob/85dd712f8fe7bffcc672b74e1c7ffa0f9420df90/research/critical-20261213/mergers/PAIR.md),
which gives a proof based on
[Leen's synchronization theorem](https://doi.org/10.5281/zenodo.23268751).
Starting at X with fair binary digits and $3^sX+b$ with s
more odd counts, the probability of failure to synchronize
value and count by time t is
$O((1+s+\sqrt{|b|/3^s})/\sqrt t)$.
Conditioning X to be 1 modulo four costs at most a factor
four. Here $X=Z_{i+s}$, $3^s X+3^s-1=Z_i$ and the initial
counts are $-i-s,-i$. Therefore for $s\ge1$ and $1\le t\le h$,

$$
    \Pr(\text{tags }i,i+s\text{ disagree at }t)
              \le C s/\sqrt t .                              \tag{2}
$$

All relevant pair events through t depend only on the low t
bits of the unconstrained X. When the counts have caught up,
the coefficients of the unread integer agree.

## 2. Protection and the small-saving tail

For $m\le h$, failure to save m **or more** implies failure
of the single pair $0,m$ to synchronize. This proves the
second bound from (2), the case $m>h$ being immediate.
There is also a proof by counting. Each distinct B has
exactly one maximal word, by the fixed-weight decoder.
So at most m words per B save less than m.

At the central weight $1+\lfloor(h-2)/2\rfloor$ all words
have distinct B by the same decoder. Consequently

$$
     2^{2-h}\binom{h-2}{\lfloor(h-2)/2\rfloor}
                \le\Pr(D=0)\le C/\sqrt h .
$$

In particular the protected language is exponentially large.
Almost-everywhere synchronization cannot discharge its members
one by one.

## 3. The large-saving tail without a logarithmic loss

For any interval I of at most $\lceil\sqrt h\rceil$ labels, let
$N_I(t)$ count distinct tags in I at t. The number is at most
one plus the number of adjacent disagreements. Thus (2) gives
$\mathbb E N_I(t)\ll1+\sqrt{h/t}$ for $1\le t\le h$.
We claim the following simultaneous estimate for $a\ge1$,

$$
   \Pr\left(\max_{d\in I}|P_d(h)-h/2|\ge a\sqrt h\right)
      \le C e^{-c a^2}.                                      \tag{3}
$$

The first two steps contribute exactly one. Divide the rest
into blocks $[t,\min(2t,h))$ for powers of two $2\le t<h$.
Given the low $t-2$ bits of U, all histories through t are
fixed and so is the partition by tags, since equality of counts
makes the coefficients of unread bits identical. From each
distinct tag, the next block has fair bits conditionally. This
follows from the same odd slope argument, with a fresh
integer of unread bits. Different tags may be dependent.

Set $\lambda_t=a\sqrt h(t/h)^{1/4}/K$ with K an absolute
constant so large that $\sum_t\lambda_t<a\sqrt h$ (a geometric
sum). A conditional union bound and the binomial tail bound
show that the probability that *any* label deviates by at least
$\lambda_t$ from half its block length is at most
$$
     2\,\mathbb E N_I(t)\exp(-2\lambda_t^2/t)
       \ll (1+\sqrt{h/t})\exp(-c a^2\sqrt{h/t}).
$$
Summing the geometrically spaced scales proves (3), since a
deviation of size $a\sqrt h$ forces such a block.

If $D\ge m$, then for some $d\ge m$,
$P_d(h)-P_0(h)=d$. Either $|P_0(h)-h/2|\ge m/2$ or there
exists $d\ge m$ with $|P_d(h)-h/2|\ge d/2$. Cover the labels
from m onward by consecutive intervals of size
$\lceil\sqrt h\rceil$ and use (3) on each. For $m\ge2\sqrt h$
the resulting Gaussian sum is $O(\exp(-c' m^2/h))$.
Enlarge the constant for smaller m. Summing the tails gives
the asserted upper bound on the mean, and §2 at a sufficiently
small positive multiple of $\sqrt h$ gives the lower bound.

## Replay

Run `python -O check_signed.py --height 14`. It groups all tapes
of lengths 2 through 14 by exact B, checks the inverse decoder,
verifies (1) at every weight and tests three CRT lifts per word
with second anchor depths $0,h,24h$. The run at height 14 alone
finds 1,899 distinct endpoints among 4,096 tapes with total D
equal to 2,644. The constants in the asymptotic bounds have
not been fitted to those data. The replay checks constructions
and finite identities. Unbounded-time exclusion uses the proof
in [SIGNED.md](SIGNED.md).

