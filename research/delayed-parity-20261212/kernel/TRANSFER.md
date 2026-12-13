# A binomial formula for averaging on every ternary fibre

**PROPOSED written theorem.** Use period two, odd-positive
$E_j(x)=2(T^j x\bmod2)-1$, and the specified stationary
density f. Set
$$
 \begin{split}
 Lg(u)&=\tfrac13\sum_{i=0}^2 g((u+2i)/3),\\
 G_j(u)&=\sum_{x\ {\rm odd}}E_j(x) f(x-2^ju),\qquad
 R_N(u)=\sum_{j=1}^N G_j(u),\\
 Z_N(u)&=E_N(1+\lfloor2^Nu\rfloor),\qquad
 \pi_t(q)=2^{-t}\binom tq,\qquad p_t(d)=\sum_{q\ge d}\pi_t(q).
 \end{split}
$$
Take zero for negative time or out-of-range binomial entries.
For **every real u** and all integers $N,d\ge1$,
$$
 \boxed{\begin{aligned}
 L^dR_N(u)&=\sum_{j=1}^N p_{N-j}(d)\,G_j(u)+O(1),\\
 L^dG_N(u)&=\tfrac12\sum_{j=1}^N
                 \pi_{N-j-1}(d-1)\,G_j(u)+O(d^{-1/2}),\\
 L^dZ_N(u)&=\sum_{j=1}^N
                 \pi_{N-j}(d)\,G_j(u)+O(d^{-1/2}).
 \end{aligned}}                                                   \tag{1}
$$
The last observable uses just the next **integer** on each
ternary fibre. There is no convolution or averaging in u.
The first formula replaces the evolution under repeated L
by removing a random number of final dates from a sum. Its
error is bounded independently of both parameters. Section 4
gives a direct one-bit test from the last formula. The test
still needs an upper estimate.

**Method.** Use [GRIDS](GRIDS.md), [TRANSLATES](TRANSLATES.md)
and their inputs. Only the last formula uses the real input
comparison [CLOCK (4)](CLOCK.md) and its assumptions.
We keep every assigned denominator as in
[PR 229, Profile](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/symbolic/Symbolic63Profile.md)
and [Balance](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/weights/BALANCE.md).
The key extra fact is disjointness of the inverse labels
**across times** when only odd destinations are sampled.
It protects a sum of absolute errors even if some translates
hit the exceptional cells of GRIDS.

## 1. Moving odd grids

Use the version of $f_{s,q}$ in GRIDS (1). For a polynomial
array $b_{s,h}$ define
$$
    \mathcal N_h(b;A,D)=
        \frac1D\sum_{s\ge0}\sum_{x\ {\rm odd}}
          |b_{s,h}((x-2^{-s}A)/D)|,\qquad D=3^m,\quad m\ge0 .
$$
Both signs of x occur. For a fixed real input density
$\rho$, let $g^\rho_{s,h}$ be GRIDS (1) with f replaced on
its right by $\rho$. As a second type of array take
$$
 b_{s,h}=g^\rho_{s,h}-g^\eta_{s,h},
 \qquad 0\le\rho,\eta\ll f,\quad
   \sum_h\|b_{s,h}\|_1\ll_J(1+s)^{-J}
$$
for every J. We use this only with inputs specified below,
for which the fine-grid estimate
$$
    \frac1{3^i}\sum_{z\in\mathbb Z}
           |b_{l,h}((z-v)/3^i)|\ll_J (1+l)^{-J}
                     \qquad(i\ge l,\ v\in\mathbb R)              \tag{2}
$$
holds. The main array will be
$a_{s,h}=f_{s+1,h}-(f_{s,h}+f_{s,h-1})/2$, as in MARKS.
For it (2) follows directly from GRIDS (6) and MARKS (4)
as in TRANSLATES (3). We claim
$$
       \mathcal N_h(b;A,D)\ll_J(1+h)^{-J}                         \tag{3}
$$
for either type, uniformly in A and D.

Indeed choose $l=\max(0,\lfloor h/2\rfloor-1)$. For arrays
of the second type the term at s expands through outer words
of length $s-l$ with the inner error $b_{l,h-i}$ at the
remaining grade, where i is the outer grade. For a the same
is true, since the increment changes the innermost part only.
Only $s\ge l$ occurs and $h-l-1\le i\le h$. For a word w
the argument of the inner error is
$$
               \frac{2^{s-l}x-D B_w-2^{-l}A}{D3^i}.
$$
For fixed i the integers $z=2^{s-l}x-D B_w$ are distinct
over **all** these triples $(s,x,w)$. Starting from $z/(D3^i)$
one reaches $x/D$ after $s-l$ dates and i odd departures,
by the inverse parity bijection. Since x is odd, this date
is uniquely the one just before odd departure $i+1$.
The word and x are determined as well. This remains true
for signed integers and $i=0$, since we count only words
which actually have an odd terminal label.

Consequently the sum for each i is bounded by the whole
shifted mesh in (2) at exponent $m+i\ge l$, using the
factor $3^{-i}$ from the word formula. Sum over i and
increase the power. At bounded h use the bounded mesh sums
of f and the inputs. This proves (3).

Here are the three applications.

1. For $b=a$ we have already justified (2).
2. For the contribution $g^1_{t,h}$ to $f_{t,h}$ with the
   **innermost** bit one, we have
   $g^1_{t,h}=g^\rho_{t-1,h-1}$ at $t\ge1$, and zero at
   $t=0$, with
   $\rho(y)=\tfrac13 f((2y-1)/3)=f(y)-f(2y)$.
   Take $\eta=f/2$. Writing
   $b_{s,h}=g^\rho_{s,h}-\frac12 f_{s,h}$, splitting
   $f_{s+1,h}$ by the innermost bit gives
   $a_{s,h}=b_{s,h-1}-b_{s,h}$. Indeed the other innermost
   bit contributes the input $f(2y)=f(y)-\rho(y)$ at
   unchanged grade. Hence $b_{s,h}=-\sum_{l=0}^h a_{s,l}$.
   This gives the required integral and fine-grid estimates
   immediately from those for a, allowing a polynomial cost
   in s for summing h.
3. Take $\rho=\mathbf1_{(0,1]}$, $\eta=f$. Here we need a
   slightly shorter l in the proof of (3), say
   $l=\lfloor h/4\rfloor$, so $i\ge3l$ in (2).
   The real estimate at any fixed $0\le j\le l$ is
   $\|g^\rho_{l,j}-f_{l,j}\|_1\ll_A(1+l)^{-A}$ for all A.
   Outside $l/3\le j\le l$ use the two identical binomial
   masses and their tail, and inside that range use CLOCK
   (4) with j in place of its l. The variation of the first
   density is $O(2^l)$ by the word formula. Approximate the
   second by GRIDS (6), (4) and the variation bound there.
   Since $i\ge3l$ this proves (2) in the needed range.
   The original input is bounded by a constant times f by
   the density lower bound on $(0,1]$. There is also a proof
   independent of Conditioning (8). For $|j-l/2|\le\delta l$
   use the Fourier argument of [NARROW §1](NARROW.md)
   with density height one and $s=l$ there. That argument
   requires only $\mu<\beta$ for this input. Use the
   identical binomial tails elsewhere. This route uses
   [FINITE](FINITE.md) and the classical Subspace Theorem.

## 2. Two useful error sums

For $x_t=(x-2^{-t}A)/D$, with $x$ odd and $D=3^m$, we have
$$
 \boxed{\begin{aligned}
 \frac1D\sum_{t,x}
     |f_{t,d}(x_t)-\pi_t(d)f(x_t)|&\ll (1+d)^{-1/2},\\
 \frac1D\sum_{t,x}
     \left|\sum_{q\ge d} f_{t,q}(x_t)-p_t(d)f(x_t)\right|&\ll1 .
 \end{aligned}}                                                   \tag{4}
$$
There is no time cutoff and A is arbitrary. Iterate the
binomial recursion defining a. The error at t in the first
line equals
$$
 \sum_{s=0}^{t-1}\sum_{h\ge0}
    \big(\pi_{t-s-1}(d-h)-\pi_{t-s-1}(d)\big)a_{s,h}(x_t)
$$
since $\sum_h a_{s,h}=0$. For fixed $R=t-s-1$ the grid sum
over s and x is bounded by (3) with $2^{-R-1}A$ in place
of A. For $h\le d/2$ the absolute scalar differences sum
over R to $O(h/\sqrt{1+d})$ by telescoping h times and
$\sum_R|\nabla\pi_R(k)|\ll(1+k)^{-1/2}$ as in CLOCK §4.
For larger h the sum costs at most four. For the second
line use $p_R$ instead of $\pi_R$. The sum over R of the
absolute differences is at most $2h$ since each intervening
binomial grade sums to two. In both cases sum against (3).

By §1.2 the first estimate in (4) also gives
$$
  \frac1D\sum_{t,x}
    |g^1_{t,d}(x_t)-\tfrac12\pi_{t-1}(d-1)f(x_t)|
                       \ll d^{-1/2}\qquad(d\ge1).                 \tag{5}
$$
Use (3) for the difference with $\tfrac12 f_{t-1,d-1}$
at times $t-1$, with A replaced by $A/2$. By §1.3 the
first line of (4) also holds replacing $f_{t,d}$ by
$g^{\mathbf1_{(0,1]}}_{t,d}$.

## 3. The exact decomposition by odd times

On $G_N$, the effect of $L^d$ is to sample all **odd**
numerators p at assigned denominator $3^d$, with weight
$3^{-d}f((p-2^Nu)/3^d)$ and sign $E_N(p/3^d)$.
Indeed $p=3^d x-2^{N+1}i$ as i runs over the ternary
preimages and x over odd labels. Parity through the last
sign is unchanged by a multiple of $2^{N+1}$ in
$\mathbb Z[1/3]$.

For a density g put
$$
 \begin{split}
 U_{i,u}(g)&=3^{-i}\sum_z E_0(z)\,g((z-u)/3^i),\\
 V_{j,u}(g)&=\sum_{x\ {\rm odd}} E_j(x)\,g(x-2^ju).
 \end{split}
$$
Disintegrating according to whether at most d odds have
been taken by date N, as in FILTER §1, yields exactly
$$
      L^dG_N(u)=\sum_{q=1}^d U_{d-q,u}(g^1_{N,q})
            +\sum_{j=1}^{N} V_{j,u}(g^1_{N-j,d}).                 \tag{6}
$$
The first bit in chronological order is odd, hence the
innermost bit in the density formula is one. For the second
term, the next odd departure is at date $t=N-j<N$,
giving the moving argument $x-2^{-t}A$ with $A=2^N u$.
Use (5) on that term.

The U terms in (6) have total size $O(d^{-1/2})$. Indeed
by §1.2 the sum norm at each
shifted full grid of $g^1_{N,q}-\frac12 f_{N-1,q-1}$
is $O_A(q^{-A})$ for every A. To get the same estimate
with **all** labels at one time in place of odd labels
summed over times in (3), use the proof there with s fixed,
where word distinctness needs no odd endpoint. If $d-q\ge q$
the identity $b_{s,h}=-\sum_{l=0}^h a_{s,l}$ in §1.2
and the grade-retaining alternating bound of GRIDS §2 give
arbitrary inverse powers of $1+d-q$ immediately, since
the increments are differences of the original vectors
and their grade shifts. Together with TRANSLATES (4) this proves the
claimed bound by splitting at $q=d/2$ and summing.
The second formula in (1) follows.

For the first formula sum (6) over dates $1,\ldots,N$.
The innermost-one condition in a word of length t means
that the q-th one of the stationary outer bits occurs
exactly at t. Thus, pointwise,
$$
        \sum_{t=1}^l g^1_{t,q}=\sum_{r\ge q} f_{l,r}
                                \qquad(q\ge1).
$$
The alternating part now costs $O(1)$ by the uniform
alternating estimate of GRIDS §2 with the grade retained.
In the other part the second estimate of (4), with
$t=N-j$, does the entire job. In particular this formula
requires neither §1.2 nor §1.3.

For $Z_N$ the numerators range over the whole mesh
$2^Nu<p\le2^Nu+3^d$. The density is
$\rho=\mathbf1_{(0,1]}$ and there is no initial odd
condition. Thus in (6) replace $g^1$ by $g^\rho$ and
allow $q=0$ in the U term. Use (4) and §1.3 for the V
terms. For U with $q\ge d/2$ use the same fixed-time
comparison as above to replace $g^\rho_{N,q}$ by $f_{N,q}$
at cost $O_A((1+q)^{-A})$, then use TRANSLATES (4).
For smaller q, if $N\le 4d/3$ use the variation
$O(2^N3^{-q})$ in the alternating sum at mesh $3^{d-q}$,
costing $O(2^N3^{-d})$. For $N>4d/3$, split off the
first $\lfloor4d/3\rfloor$ chronological bits of the
initial p. Since the mesh contains $3^d$ consecutive
numerators, these bits have the fair law to exponentially
small error by the parity bijection. Hence all grades
$q<d/2$ together have exponentially small mass at time N
by the binomial lower tail. This proves the third formula.

## 4. One parity at ordinary positive sample points

Take $N=2d$. Consider the mean
$$
  B_d=\frac1{3^d}\sum_{i=0}^{3^d-1}
          E_{2d}\!\left(1+\left\lfloor
                            \frac{2\cdot4^d i}{3^d}\right\rfloor\right).
$$
It is also the mean of $E_{2d}(p/3^d)$ on
$1\le p\le3^d$. Then
$$
 \begin{split}
      B_d&\longrightarrow 0
                      &&\text{if every positive start hits one},\\
      \liminf_d B_d&>0
                      &&\text{if any positive start misses one}.
 \end{split}                                                       \tag{7}
$$
By (1), $B_d=\sum_{j=1}^d\pi_{2d-j}(d)J_j+O(d^{-1/2})$,
where $J_j=G_j(0)$ is as in THIN. The weights are
nonincreasing in j, have maximum $O(1/\sqrt d)$, and
sum to $1+o(1)$. The last assertion follows by recording the
time of the $(d+1)$-st one in $2d$ fair bits up to the
usual endpoint convention. More precisely the sum is
$2\Pr(\operatorname{Bin}(2d,1/2)\ge d+1)
 =1-\pi_{2d}(d)$, tending to one. Thus partial summation
gives the same lower bound for the lower limit as THIN
(6), and zero limit under convergence. This proves (7).
It uses a single parity over a nearly equally spaced grid
of positive **integers** in a full period. The proof
gives no sign restriction on this mean tending to zero
without the convergence hypothesis.
