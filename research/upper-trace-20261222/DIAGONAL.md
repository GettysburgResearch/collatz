# An exact two-length test on a single interval

**PROPOSED.** This sharpens the signed test in [Local](LOCAL.md). The difference of two sums on a fixed interior interval lies in $\{-1,0,1\}$ **at finite length**. For each fixed positive v it stabilizes. If there is a counterexample, some v gives absolute value one at **every** sufficiently late scale. The missing estimate is to rule out this last case. [Diagonal.lean](Diagonal.lean) checks the discrete cancellation, stabilization and equivalence, without using any Fourier hypotheses.

## 1. Specifying the sums

Use $e(t)=\exp(2\pi i t)$, $M=2^m$, and all chronological binary words w of length m. Let $r_w=[-D/P]_M$ be the least residue from [Trace §1](TRACE.md), and $|w|_1$ the number of ones. Use the **count** approximation to the real cut from [Window §2](WINDOW.md), now as an exact definition at two adjacent thresholds,
$$
      A_{m,t}^*(h)=M^{-1}\sum_{|w|_1\ge t} e(hr_w/M).               \tag{1}
$$
Here is one explicit common filter, independent of lengths, thresholds, v and the conjecture. For $0\le a\le6$ take
$$
 \begin{split}
 I_a&=[(2a+1)/16,(2a+3)/16),\\
 F(u)&=(1-e(u))\big(1-e(-5(a+1)/8)\big)\quad (u\in I_a).
 \end{split}
$$
Set F to zero elsewhere on the circle. Its support lies in $[1/16,15/16]$ and $|F|\le4$. For $m\ge4$ and integer j define
$$
      U_{m,t}(j)=\sum_{h=0}^{M-1}F(h/M)e(-jh/M) A_{m,t}^*(h).
                                                                    \tag{2}
$$
For integers $s\ge3$, $v\ge1$ take the signed difference
$$
     Z_s(v)=U_{8s+1,4s+1}(2^{s+1}v)-U_{8s,4s}(3\cdot 2^s v).
                                                                    \tag{3}
$$
Then with $b_v=\mathbf1_E(v)$ we have
$$
 \boxed{\quad
  Z_s(v)=\mathbf1_{\{Q_{7s}(v)\ge4s+1\}}-
         \mathbf1_{\{Q_{7s}(3v)\ge4s\}}
           \ \longrightarrow\ b_v-b_{3v} .\quad}                  \tag{4}
$$
All sufficiently late values equal the displayed limit for that v. Hence
$$
 \boxed{\qquad \text{Collatz}
           \iff \forall v\ge1,\quad\liminf_{s\to\infty}|Z_s(v)|<1 .\qquad} \tag{5}
$$
One may restrict to odd v since $b_{2v}=b_v$. There is no uniformity over v in (5). The original real cut also gives the limit of (4) using a common longer horizon, by §5.

## 2. Why seven cells suffice

For $f(x)=\mathbf1_{\{Q_m(x)\ge t\}}$ on the full period, write $\nabla f(x)=f(x)-f(x-1)$. By the parity bijection the transform of this difference in our positive sign convention is $(1-e(h/M))A_{m,t}^*(h)$. The two inputs $8u+4,8u+5$ both reach $3u+2$ in three steps, each with one odd departure. Hence $\nabla f(x)=0$ for $x=5\bmod8$. This uses ordinary affine identities, also for signed inputs.

Take $j=0\bmod8$. On substituting the transform in (2), for each x the multiplier of $\nabla f(x)$ is
$$
  \frac1M\sum_{\ell=0}^{M/8-1} e((M/16+\ell)(x-j)/M)
   \sum_{a=0}^{7}\big(1-e(-5(a+1)/8)\big)e(a(x-j)/8).
$$
The last a has coefficient zero. The inner sum is
$8(\mathbf1_{8\mid x-j}-e(-5/8)\mathbf1_{x-j\equiv5\bmod8})$.
The second term multiplies zero. For the first term the sum over $\ell$ vanishes unless $x=j\bmod M$, when the whole multiplier is one. Thus
$$
                   U_{m,t}(j)=\nabla f(j),\qquad 8\mid j.           \tag{6}
$$
This is an exact relation on the finite group. It does not invoke a pointwise Fourier series at a discontinuity of F.

## 3. Cancellation and the cutoff

Put $y=2^sv$. For the predecessors in the two differences, $T(2y-1)=3y-1$ gives
$$
       Q_{8s+1}(2y-1)=1+Q_{8s}(3y-1).
$$
The threshold drops by exactly one. These terms therefore cancel even when their counts are at the threshold. The other two arguments are $2^{s+1}v$ and $2^s(3v)$, so removing initial halvings gives the identity in (4).

If x hits in u steps then $2Q_n(x)\le n+u+1$ for $n\ge u$ by the subsequent pair. Thus $Q_{7s}(x)<4s$ for $s\ge u+2$. If x never hits, every odd departure is at least 3, so $2^{7s}\le x(10/3)^{Q_{7s}(x)}$. Having $Q_{7s}(x)\le4s$ would give
$$
                 (10368/10000)^s=(2^7 3^4/10^4)^s\le x .
$$
This is impossible for $s\ge28x$, since the left side is at least $1+s/28$. This proves stabilization. The bound in the miss case is conditional on **never** hitting. Observing a large count at one such date does not prove a miss.

## 4. Why tripling suffices

Here is the descent of [PR 146, first theorem][ray], also formalized in [PR 225, FullSquareCriterion][square]. If (5)'s right hand side holds then (4) implies $b_x=b_{3x}$ for every positive x. Set $g(y)=b_{y-1}$ for $y\ge2$. We have $g(2u)=g(3u)$ by one odd step. Also $T(3(8u-1))=4(9u-1)$ gives $g(8u)=g(9u)$ by tripling and halving. Thus $g(4u)=g(6u)=g(9u)=g(8u)$. In particular $g(4u)=g(12u)$ by one more exchange.

For odd u choose $i\in\{0,1,2,3\}$ so $y=9\cdot3^i u$ equals 5 modulo 8 or 3 modulo 16. The odd residues modulo 16 have multiplication-by-three cycles $(1,3,9,11)$ and $(5,15,13,7)$. In the first merger class use §2. In the other, $16w+2$ and $16w+3$ both reach $9w+2$ in four steps. Hence
$$
          g(4u)=g(4\cdot3^i u)=g(y)=b_y=b_u .
$$
For even u strip factors of two using $g(8w)=g(4w)$ and $b_{2w}=b_w$. This gives $b_{4u-1}=b_u$ in all cases. Strong induction now forces $b_x=b_1=0$. Evens halve, inputs $4u+1>1$ reach $3u+1$ in two steps, and $4u-1$ uses the last identity. The converse of (5) follows directly from (4).

[ray]: https://github.com/GettysburgResearch/collatz/blob/f431078244e868dc699fad011044f0d5e7f76437/research/upper-bit-mergers/THREE_RAY.md
[square]: https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_b/FullSquareCriterion.lean
## 5. Returning to the original real cut

We can also take exactly **one** word length and use the joint real and modular data of Window, with the same bounded F. Let $s=k^2$, $m=8s+1$, $L=k^3$, $n=m+L$, and write
$$
      V_k(j)=\sum_{h=0}^{2^m-1} F(h/2^m)e(-jh/2^m)A_{n,m}(h)
$$
with $A_{n,m}$ from Window (2), **without** a count approximation in its definition. For every fixed $v\ge1$,
$$
 \boxed{\quad V_k(2^{s+1}v)-V_k(3\cdot 2^s v)
              = b_v-b_{3v}+O_v(k^{-3/2}).\quad}                    \tag{7}
$$
The error is asymptotic. Its onset for hits can depend on their unknown first hitting times.

**Controlling the discontinuous filter.** Simply applying the uniform normal approximation term by term in the Fourier sum would incur too much error. We first replace $P_{n,m}(x)$ by a function of $Q_m(x)$ with exponentially small error. By Window (6) the suffix variable $V'_L$ must obey
$$
         V'_L < 3^{Q_m(x)}2^{-m}\exp(\nu n)-B_m(x),
         \qquad B_m(x)=D_m(x)/2^m .
$$
Dropping the last term changes the answer only in an interval of length at most $(3/2)^m$, by the all-ones intercept bound. For each suffix count $j\le 11L/20$, distinct suffixes have distinct integer numerators $D'$ by the residue bijection, so their values are spaced by at least $3^{-j}$. The change in probability is at most
$$
      2^{-L}(L+1)\big(1+3^{11L/20}(3/2)^m\big)
                 +\Pr(\mathrm{Bin}(L,1/2)>11L/20)\ll e^{-cL}
$$
for an absolute $c>0$ and large k. Here $m=o(L)$, $3^{11/20}<2$, and the binomial tail has an exponential Chernoff bound. This applies uniformly over the full period.

The replacement is now an exact function of the grade alone, so (6) holds for it by the same merger. Each Fourier coefficient changes by at most $O(e^{-cL})$ and $2^m=e^{o(L)}$. Thus uniformly for $8\mid j$,
$$
              V_k(j)=\nabla P_{n,m}(j)+O(e^{-c'L}).                \tag{8}
$$
For the two predecessors $2y-1,3y-1$ at the **same** length m, the counts differ by at most one, by the first odd step. Window (7) and the bounded normal density show their proportions differ by $O(L^{-1/2})$. For the other two starts the counts are $Q_{7s}(v)$ and $Q_{7s+1}(3v)$. On a fixed hit the standardized argument in Window (7) is at most $(-s+O_v(1))/\sqrt L$. On a miss it is at least
$$
       \left((14\log 2/\log(10/3)-8)s-O_v(1)\right)/\sqrt L
$$
by the same growth inequality as in §3. The coefficient is positive since $2^7 3^4>10^4$. Both normal tails thus cost $O_v(e^{-c'' k})$. This proves (7) with the stated error after applying Window (7).

## 6. Any interval, with different coefficients

For completeness, the explicit seven-cell choice avoids a synchronization input. To put the same tests on a prescribed open arc I, use [Energy §2](ENERGY.md) and its pair input. Fix $q=2^b$ and $S\subset\mathbb Z/q$ consisting of the classes for which $x-1,x$ have not fused by b. Take b large enough that $r=|S|<q|I|-2$. Zero belongs to S by the distinct orbits at $-1,0$. Choose a block of r consecutive cells of width $1/q$ in I with dyadic starting point. In cell a of this block, numbered from zero, use the filter
$$
         q(1-e(u))\beta_a,\qquad
         \sum_{a=0}^{r-1}\beta_a e(az/q)=\mathbf1_{\{z=0\}}
                                 \quad(z\in S),
$$
zero elsewhere. This square Vandermonde system has a fixed solution. Summing first over the cells as in §2 gives (6) at every $j=0\bmod q$, for all sufficiently large m so the cell edges are on the grid. Indeed unused residue classes have zero first difference for every function of $Q_m$. The two modulations in (3) and (7) are divisible by q for large s. All conclusions persist, with constants allowed to depend on I. The inverse matrix may be poorly conditioned.

The finite identity (4) provides a short direct way to calculate the signed quantity, and also shows the difficulty of bounding it. A magnitude estimate that ignores the two phases can miss exact cancellation of the two predecessors. Conversely (4) makes it necessary to control two particular growing parity counts. A good estimate for a random v in a complete period does not provide (5).
