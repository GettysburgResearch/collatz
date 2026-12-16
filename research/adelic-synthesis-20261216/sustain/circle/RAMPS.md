# Sparse near-zero phases on the real and ternary sides

**PROPOSED.** The two estimates here are elementary. We use them
together in [Dyadic](DYADIC.md). The geometry of near-zero phases
comes from [Tao, §7](https://arxiv.org/abs/1909.03562). We use
pairs of fair shortcut bits and count possible transitions between
large triangles in a fixed interval of dates. No uniform trit
mixing estimate is assumed. This is a Fourier estimate for a
product, without any claim of total variation mixing from the
product estimate alone.

## 1. The two products

Let $C_i$, $i\ge0$, be independent binomial $(2,1/2)$ variables
and $Q_i=\sum_{k<i}C_k$. Write $\|x\|$ for distance to the nearest
integer. Use one of the following pairs $(z,a)$.

* Real case. $1/2\le|z|\le4$ and $a=0$.
* Ternary case. $z=0$ and $a\in\mathbb Z_3^\times$.

For $e=1$ or $2$, let
$$
  D_i=\left\|\frac{z4^i-[a4^i]_{Q_i+e}}{3^{Q_i+e}}\right\|,
$$
where $[u]_b$ denotes any integer representative modulo $3^b$.
For every $A>0$ the following bound is uniform in the indicated
parameters.
$$
 \boxed{\qquad
  \mathbb E\prod_{0\le i<N:\ C_i=1}|\cos\pi D_i|
                                    \ll_A N^{-A}.\qquad}       \tag{1}
$$

Fix $c=1/100$ and call a date bad if $D_i>c$. This is known
before drawing $C_i$. Writing $F_i$ for the corresponding factor
of the product, including $F_i=1$ when $C_i\ne1$, the process
$$
   \prod_{i<t} F_i\exp\big(\kappa\mathbf1_{D_i>c}\big),
    \qquad \kappa=-\log((1+\cos\pi c)/2)>0
$$
is a nonnegative supermartingale. So it suffices to show that
for each fixed $K$, the probability of at most $K\log N$ bad
dates is $O_{K,A}(N^{-A})$.

## 2. The rational labels of good dates

At a good date $i$ there is a unique rational $r=m4^{-i}$,
$m\in\mathbb Z$, with
$$
 |z-r|\le c\,3^{Q_i+e}4^{-i},\qquad
                  v_3(r-a)\ge Q_i+e .                          \tag{2}
$$
Consecutive good dates have the same rational. Indeed the
numerator at the second date minus four times the first is
divisible by $3^{Q_i+e}$ and has size at most
$c(9+4)3^{Q_i+e}$. Put
$$
   A_r=\min\{j\ge0:4^j r\in\mathbb Z\},\qquad
   B_r=v_3(r-a)-e ,
$$
allowing $B_r=\infty$. At any date of $r$ we have
$A_r\le i$, $B_r\ge Q_i$. For distinct labels the key separation is
$$
   |r-r'|\ge 3^{\min(B_r,B_{r'})+e}\,
                      4^{-\max(A_r,A_{r'})}.                    \tag{3}
$$
This follows by clearing the two denominators and using the common
ternary congruence. These facts give the arithmetic behind the
triangles. Their boundaries in the two clock coordinates are the
bounds on $i$, $Q_i$ and the real bound in (2).

## 3. An interval with few bad dates

Take $M$ a power of ten with $N^{1/2}\le M$ and $10M\le N$.
On $I=[M,10M)$ work with an arbitrary fixed integer $b\ge1$.
Choose $\epsilon=1/(10(b+4))$. Impose regularity as follows.

* $|Q_i-i|\le E=\sqrt M\log N$ for all $i\in I$.
* For any two dates in $I$ at distance $l\ge M^\epsilon$,
  the increment of $Q$ is in $[0.9l,1.1l]$.

Failure has probability $O_{b,A}(N^{-A})$ for any $A$ by
binomial tails. We will show that **conditional on any history
through the first $M$ pairs**, the probability of regularity on
$I$ together with at most $b$ bad dates there is
$$
                          O_b(M^{-\epsilon/2}).                  \tag{4}
$$

A fixed label cannot occur both in $[M,1.2M)$ and in $[9M,9.5M)$
on a regular path. Write $\beta=\log_3 4$. For dates $i,j$ in the
respective intervals, consider first the real case. At $i$, (2)
gives $0<|r|\le5$ for large $M$ since $E=o(M)$ and $\beta>1$.
Thus $3^{Q_j+e}\le5\cdot4^i$ by integrality of $4^i r$ and the
congruence at $j$. This is impossible. In the ternary case the
unit congruence gives $r\ne0$. Now
$$
              4^{-i}\le |r|\le c3^{Q_j+e}4^{-j}
$$
would require $(\beta-1)j\le\beta i+E+O(1)$, also impossible.

A run means a maximal string of consecutive good dates in $I$.
With at most $b$ bad dates, each of these two subintervals contains
a string of $\delta M$ good dates, rounding down, for some
$\delta=\delta_b>0$. Retain the label $r$ of a string in the
first subinterval. Only $O_b(1)$ different such labels are possible
over **all** regular paths. To see this, note the following packing
fact. If two strings each have length at least $L$ with
$L\ge M^{2\epsilon}$, starting at $i,i'$ on possibly different
regular paths, and
$$
   |i-i'|\le L/10, \qquad |Q_i-Q'_{i'}|\le L/10 ,
$$
their labels coincide. Both $B$'s exceed their respective starting
counts by at least $0.8L$ for large $M$, by regularity. Both
$A$'s are at most their starting dates. The lower bound (3)
would exceed the sum of the two error bounds (2), since
$3^{0.7L}4^{-0.1L}>2c$. Applying this with $L=\lfloor\delta M\rfloor$
and the first regularity bound gives the stated count by partitioning
the first subinterval into pieces of length $L/20$.

There is a threshold $L=M^{k\epsilon}$ for some
$2\le k\le b+3$ such that each run has length either at least
$L$ or less than $LM^{-\epsilon}$. Indeed there are at most
$b+1$ runs and $b+2$ disjoint intermediate length ranges.
Among the runs of length at least $L$ we can therefore find
two successive ones with labels $r$ and $s\ne r$, with the
first still having the label retained above. Use the first
change after that string. Let $i$ be the last date of the
earlier run and $j$ the first of the later. They satisfy
$$
        1\le j-i\le G=C_b LM^{-\epsilon},\qquad
        i\ge M+\delta M/2.
$$
The lower bound on $i$ holds for large $M$. By (2)–(3)
$$
    3^{\min(B_r,B_s)-Q_j}4^{i-\max(A_r,A_s)}\le 2c.
$$
Since $Q_j-Q_i\le2G$, $\min(B_r,B_s)\ge Q_i$ and
$\max(A_r,A_s)\le j$, this forces
$$
       \min(B_r,B_s)=Q_i+O(G),\qquad
       \max(A_r,A_s)=j+O(G).
$$
But $B_s\ge Q_j+0.8L$ and $A_r\le i-L+1$. As $G=o(L)$
the two choices are forced. In particular $B_r$ is finite and
$$
      |Q_j-B_r|+|j-A_s|+|Q_{A_s}-B_r|\ll G .                    \tag{5}
$$

For fixed $r,L$, the possible $A_s$ lie within $E+O(G)$ of
$B_r$ by regularity. There are only $O_b(1+E/L)$ possibilities.
In fact if two choices differ by at most $L/20$, the string
starts $j$ differ by at most $L/10$ and their counts by at
most $L/10$ by (5). The packing fact forces the same $s$ and
therefore the same $A_s$. All these candidate dates, taken over
all regular paths, are deterministic. They exceed $M+\delta M/3$
for large $M$. At each such date, conditional on the first $M$
pairs, $Q_{A_s}$ is a translated binomial with maximum mass
$O_b(M^{-1/2})$. The probability cost of (5), summed over the
possibilities, is
$$
       O_b\big((1+E/L)G/\sqrt M\big)
                  =O_b(M^{-\epsilon}\log N)
$$
since $L\le M^{1/3}$. The bounded number of choices for $r,k$
is harmless. This proves (4).

## 4. Many disjoint intervals

There are $\gg\log N$ disjoint intervals as in §3. On the event
of at most $K\log N$ bad dates, at least half these intervals
have at most $b$ bad dates for a sufficiently large fixed $b=b(K)$.
Discard irregularity on any of them at total cost $O_{K,A}(N^{-A})$.
For each specified list of at least half, successive conditioning
and (4) cost $\exp(-c_K(\log N)^2)$ for some $c_K>0$. There are
only $\exp(O(\log N))$ lists. This proves the desired estimate,
and hence (1) by the supermartingale in §1.

The uniformity at the real starting frequency in a compact
annulus and at an arbitrary ternary unit will both matter in
[Dyadic](DYADIC.md). When real and ternary frequencies are
simultaneously nonzero, a single label can persist across a
large fraction of the whole experiment. The separate estimates
here give no direct superpolynomial bound in that regime.
