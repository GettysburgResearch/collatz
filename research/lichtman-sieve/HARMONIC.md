# An exact sign on negative inputs and an independent estimate of its size

**Proposed theorem.** The sign identity and first-passage formula
in §1 require no density estimate. The asymptotic in §2 assumes
only the real density properties listed there. In particular it
does not assume the endpoint convergence (M) of [Signed mesh](SIGNED_MESH.md).
We get the adverse sign in a harmonic analogue of its order-one
test at **every** depth. A collision with zero contributes nothing.
The question of whether any crossing is marked remains open.

## 1. A first passage in two directions

For independent gaps $G_i$ with probabilities $2^{-g}$ at
$g=1,2,\ldots$, put
$$
 S_j=\sum_{i=1}^j G_i,\qquad
 R_j=\sum_{i=1}^j 3^{i-1}2^{-S_i},\qquad
 R=\lim R_j,\quad R_0=0,\quad
 h(x)=\mathbb E\frac1{x+R}\quad(x>0).
$$
The letter S with a subscript here denotes a gap sum. Without one
it denotes the odd integer map in Signed mesh. For a bounded mark
$0\le b\le1$ on positive odd integers extend by zero to the
nonpositive integers and put $b_d(m)=b(A_d(o(m)))$ as in
[Tangents](TANGENTS.md). Define
$$
\begin{aligned}
 J_d(b)&=3^{-d}\sum_{N>0\ {\rm odd}} h(N/3^d)b_d(-N),\\
 C_d(b)&=3^{-d}\sum_{\substack{0<N<3^{d-1}\\ N\ {\rm odd}}}
                   h(N/3^d)b_d(-N)\qquad (d\ge1).
\end{aligned}
$$

**Finite-depth theorem.** The sums are finite in value. We have
$J_0(b)=0$ and
$$
\begin{aligned}
 J_d(b)&=\mathbb E \sum_{\substack{y>0\ {\rm odd}\\y<R_d}}
                   \frac{b(y)}{R-y},\\
 J_d(b)-J_{d-1}(b)&=C_d(b)=
     \mathbb E\sum_{\substack{y>0\ {\rm odd}\\ R_{d-1}<y<R_d}}
                    \frac{b(y)}{R-y}.                            \tag{1}
\end{aligned}
$$
If $b(Sy)=b(y)$ for all positive odd y, this gives
$$
 \boxed{\displaystyle
 3^{-d}\sum_{N>0\ {\rm odd}}(1-3\mathbf1_{3\mid N})
                 h(N/3^d)b_d(-N)=C_d(b)\ \ge0.}                  \tag{2}
$$
Thus the coefficient $3\mathbf1_{3\mid N}-1$ has a nonpositive sum.
For $0<X\le3^d$, truncate the sum
on the left of (2) at $N\le X$ and the sum defining $C_d$ at
$N\le X$. The first truncated sum is **at most** the second.
This one-sided statement allows loss through the far boundary.

**Proof.** By the strong law $S_j/j\to2$, so R is finite almost
surely. Also $\mathbb E\sqrt R<\infty$ by summing the square roots
of the terms since $\sqrt3\,\mathbb E2^{-G_1/2}<1$. From
$R\ge2^{-G_1}$ we have $h(x)\ll 1+\log(1/x)$ on $0<x\le1$,
by splitting the sum at $G_1\sim\log_2(1/x)$. Of course
$h(x)\le1/x$ for all positive x.

The map $R=(1+3R')2^{-G_1}$ uses an independent copy $R'$.
Equivalently R has the stationary law of the two fair maps
$x/2,(3x+1)/2$, by the memorylessness of $G_1$. Hence
$$
 h(x)=h(2x)+\tfrac13 h((2x+1)/3)
     =\tfrac13\sum_{g\ge1}h((2^g x+1)/3).                        \tag{3}
$$
For $N>3^{d-1}$ write $N=2^g M+3^{d-1}$ with M positive
odd and $g\ge1$. The first clearing step sends $-N$ to $-M$.
Summing over g by (3) gives precisely $J_{d-1}(b)$. The equality
case $N=3^{d-1}$ goes to zero. This proves finiteness by induction
and the first equality in the second line of (1). Under invariance
$b_d(-3M)=b_{d-1}(-M)$ by the exact trit shift in
[SignedMesh.lean](SignedMesh.lean), giving (2).

For the cutoff assertion group by M. When $3M\le X$ the
negative term pays for every retained $2^gM+3^{d-1}$.
When $3M>X$ and $X\le3^d$, no retained term occurs since
$2M+3^{d-1}\le X$ forces $3M\le X$.
For unrestricted X one has the same inequality with the
negative subsum retained through $3M\le3X/2$.

To see the expectation formula fix the gap word of length d in
reverse chronological order. From an odd positive endpoint y
undo the steps by
$$
        p_0=y,\qquad p_i=2^{G_i}p_{i-1}-3^{i-1},
        \qquad p_i=2^{S_i}(y-R_i).
$$
Every $p_i$ is odd. The event $y<R_d$ says exactly that $p_d=-N$
is a negative input. Conversely every such input clearing to a
positive endpoint has a unique word by odd-part factorization.
Given the word,
$$
 R-y=2^{-S_d}(N+3^dR'),\qquad
 2^{-S_d}\mathbb E\left[\frac1{R-y}\,\middle|\,G_1,\dots,G_d\right]
                  =3^{-d}h(N/3^d).
$$
The probability of the word has canceled the reciprocal scale.
Tonelli gives the first line of (1). A positive integer cannot
equal a nonempty $R_i$ since its numerator over $2^{S_i}$ is odd.
Taking the difference proves the remaining equality.

## 2. Simultaneous endpoint estimate

Write $\lambda=\log(4/3)$, with natural logs. Without any further
hypothesis, for the constant mark on positive odd integers,
$$
                 J_d(1)=\tfrac12\lambda d+O(1).                  \tag{4}
$$
Indeed every $N<3^{i-1}$ crosses at its very first step. Thus
$C_i(1)$ is half the odd-grid Riemann sum for
$\int_0^{1/3}h(x)\,dx$, with error $O((1+i)3^{-i})$ by monotonicity
and the logarithmic bound at zero. This integral is
$\mathbb E\log(1+1/(3R))=\lambda$ by taking logs in
$R=(1+3R')2^{-G_1}$. Log integrability follows from the fractional
moment and $R\ge2^{-G_1}$.

For the general asymptotic we assume the following properties
of the real density $\rho$ from
[PR 229, Density](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md).
The upstream arguments are unreviewed written inputs.

* $\rho=0$ on $x\le0$, $\rho(x)\asymp(1+x)^{-2}$ on $x>0$.
  It is Riemann integrable on compact intervals and continuous
  at positive integers.
* $\rho(x)=\rho(2x)+\rho((2x-1)/3)/3$ pointwise.

Under these assumptions, uniformly over **all** marks $0\le b\le1$,
$$
 \boxed{\displaystyle
     J_d(b)=\sum_{i\le d}C_i(b)
              =\lambda d\sum_{y>0\ {\rm odd}} b(y)\rho(y)+o(d).}  \tag{5}
$$
The error is $O(\sqrt{d\log(2d)})$ under the additional assumption
$$
       \int_0^1\sum_{y>0\ {\rm odd}}
                |\rho(y+u)-\rho(y)|\,\frac{du}{u}<\infty.         \tag{6}
$$
Section 5 explains how to obtain (6) from another quantitative
estimate of Density. Thus the upper and lower signs in (2) for
the invariant mark detecting failure cannot be interchanged on
the basis of first-order cancellation. For that mark, even the
upper bound $o(d)$ on the sum of the nonnegative crossing terms
in (5) would give full convergence.

## 3. A bound for the gap clock under the harmonic weights

We prove that except for weight $O(1)$ in $J_d(1)$ the total
number s of binary steps, the sum of the d gaps, satisfies
$$
                    |s-2d|\le K\sqrt{d\log(2d)}                   \tag{7}
$$
with an absolute K. Only the two density assumptions of §2 are
used in this step. We do not condition on any conjectural
integer frequency law.

### A positive mesh

For $m\ge0$ give positive odd p weight
$\sigma_m(p)=2\cdot3^{-m}\rho(p/3^m)$. From the density identity,
$\rho(x)=\frac13\sum_{g\ge1}\rho((2^g x-1)/3)$ for $x>0$.
Consequently the first clearing step pushes $\sigma_m$ onto
$\sigma_{m-1}$ when $m\ge1$, by enumerating
$p=2^g p'-3^{m-1}>0$. All have total one, by taking the
odd-grid Riemann sum as $m\to\infty$. This is the odd-mesh
identity of
[PR 229, Diagonal](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DIAGONAL.md).

For $1\le m\le d$ the law under $\sigma_m$ of the sum s of all
m gaps satisfies, for every $A>0$,
$$
       \Pr_{\sigma_m}(|s-2m|>K_A\sqrt{d\log(2d)})\ll_A d^{-A}.    \tag{8}
$$
Here is an elementary proof. Start a block with r denominators
left and take $\ell=\lfloor r/4\rfloor$ gaps. For a prescribed
block of sum $t\le r$, the odd inputs occupy one class modulo
$2^{t+1}$. Undo the block as above from an arbitrary odd endpoint
numerator. For an individual residue class modulo $2^{t+1}$ the
mass under $\sigma_r$ is $O(2^{-t})$, by summing the decreasing
inverse-square majorant and using $2^t\le3^r$. This is a constant
times the iid geometric probability of the block. The probability
of sum greater than r is exponentially small in r. Indeed the
event is read modulo $2^{r+1}$, and on the uniform odd grid its
probability is that for iid geometric gaps by the same residue
count for the complementary blocks.

For iid gaps the centered sum of $\ell$ terms has tail
$O(\exp(-c\min(v^2/r,v)))$ at distance v, by the exponential
moment and the bound $\mathbb E e^{t(G-2)}\le e^{C t^2}$ for small
$|t|$. Take $r\ge L_A\log(2d)$ and $v=L_A\sqrt{r\log(2d)}$.
Choosing $L_A$ large enough gives error $O_A(d^{-A-2})$ for this
block. Repeat at $r-\ell$ remaining denominators, using the exact
marginal $\sigma_{r-\ell}$. No independence of blocks is required.
The sum of the square roots of the visited r is $O(\sqrt d)$.

There are $O_A(\log(2d))$ gaps left at the end. Each has tail
$O(2^{-u})$ at $g\ge u$ uniformly in the remaining r. Indeed
$p+3^{r-1}$ must be divisible by $2^u$, so the residue argument
suffices for $2^u\le 2\cdot3^r$. Above that range its representatives
have $p\ge 2^{u-1}$ and sum to mass $O(3^r4^{-u})$.
A union bound puts their total at $O_A(\log^2(2d))$ outside
probability $O_A(d^{-A})$. This proves (8).

### Transferring the bound through the first crossing

Group the inputs of $J_d(1)$ by their first positive step in
forward clearing. Write k for the remaining depth **before**
that step, $1\le k\le d$. Its negative numerator is $-N_0$ with
$0<N_0<3^{k-1}$. Summing the possible preceding letters from
(3) gives this numerator weight $3^{-k}h(N_0/3^k)$.

First consider all k gaps beginning at the crossing. Write
$3^{k-1}-N_0=2^g p$, p positive odd. For any g the mass at p
is at most $O(d)\sigma_{k-1}(p)$ because $p/3^{k-1}\le1$,
$h(N_0/3^k)\ll1+d$ and $\rho$ is bounded below on $(0,1]$.
There are $O(d)$ possible g. The total weight at $g\ge u$ for
fixed k is $O(d2^{-u})$ by counting positive multiples of
$2^u$ below $3^{k-1}$. Take $u=C\log(2d)$ and apply (8) with
$A=6$ to the remaining $k-1$ gaps, with the zero-gap case
automatic. The sum over k of the resulting error weights is
$O(1)$ for C large.

To generate the $d-k$ steps on the negative side in reverse,
start at $x=N_0/3^k$ and apply $x\mapsto(2^g x+1)/3$ for
each chosen gap g. For a word of sum t ending at $x'$ the
conditional probability is exactly
$$
            \frac{h(x')}{3^{d-k}h(x)}
                       \le\frac{2^{-t}}{x h(x)}
$$
by $x'\ge2^t x/3^{d-k}$ and $h(x')\le1/x'$. Multiplying by
the weight at $N_0$ gives $2^{-t}/N_0$. The harmonic sum over
$N_0$ is $O(k)$, so the iid geometric tail bound summed over
$k\le d$ gives error $O(1)$ at a sufficiently large constant in
(7). This proves the claim.

## 4. Squeezing by a singular integral

Put $v=K\sqrt{d\log(2d)}$ as in (7). The weight of the inputs
$N\le3^d2^{-v}$ in $J_d(1)$ is $O((d+1)2^{-v})$ by the
logarithmic bound for h. For all other words retained by (7)
the identity in §1 gives
$$
        R-y\ge2^{-s}N>e^{-\lambda d}2^{-2v}=:\delta.
$$
Consequently, by (1),
$$
\begin{aligned}
 J_d(b)&\le O(1)+\int_\delta^\infty
          \sum_{y>0\ {\rm odd}} b(y)\rho(y+u)\,\frac{du}{u}\\
       &\le \lambda d\sum_{y>0\ {\rm odd}} b(y)\rho(y)
                   +O(\sqrt{d\log(2d)})+
          \int_\delta^1\sum_{y>0\ {\rm odd}}
                    |\rho(y+u)-\rho(y)|\,\frac{du}{u}.
\end{aligned}
$$
The part past one is bounded by the inverse-square estimate.
On $(0,1)$ the inner absolute sum tends to zero by continuity
and domination. Its logarithmic integral is $o(d)$, and is
bounded under (6). Apply the same upper estimate to $1-b$ and
use (4) and $\sum_{y>0\ {\rm odd}}\rho(y)=1/2$ for the lower
bound. This proves (5) uniformly, including marks depending on d.

## 5. Logarithmic continuity at integers

Here we additionally assume the estimate (3) of Density §1. This
is a uniform bound, for every A, by $O_A((1+q)^{-A})$ on the
sum of the absolute increments belonging to weight q in
$$
 P_{i+1}(x)-P_i(x)=\sum_{w\in\{0,1\}^i}
          D_{|w|_1}(2^i x-B_w),\qquad
 P_i(x)=2^i\int_{x-2^{-i}}^x\rho(v)\,dv .
$$
Here $B_w=\sum_{j=1}^q2^{a_j}3^{q-j}$ at the increasing
one positions $0\le a_1<\cdots<a_q<i$ and
$$
 D_q(z)=2\Pr(z-1/2<3^q R\le z)-\Pr(z-1<3^q R\le z).
$$
We use the left-continuous version of that density, so $P_i$
converges to it everywhere. Under these assumptions we obtain
for every A
$$
       \sup_{y\ge1\ {\rm integer}}\ \sup_{|u|\le 2^{-L}}
              |\rho(y+u)-\rho(y)|\ll_A (1+L)^{-A}.                \tag{9}
$$

To prove (9), let $L$ be a large integer. The tails of the
telescope from $i=\lceil L/2\rceil$ with $q\ge\sqrt L/20$ cost
$O_A(L^{-A})$ at every argument by the assumed bound.
For $q<\sqrt L/20$ and each $i\ge\lceil L/2\rceil$ there is
a cut $i-\lfloor L/4\rfloor\le r\le i$ with none of the
positions $a_j$ in $[r-2q-2,r)$. Indeed at most $q(2q+2)$
cuts are excluded. Writing $B_w=2^r B'+B''$ from the positions
above and below that cut gives $0\le B''<2^{r-1}$, since
the low terms are bounded in sum by $3^q2^{r-2q-2}$.
The integer $B'$ is the offset for a word of length $i-r$.
It cannot be $2^{i-r}y$ for a positive integer y. An offset of
a nonzero word has 2-adic valuation exactly its lowest one
position. Hence
$$
       |2^i y-B_w|\ge2^{r-1},\qquad
       |2^i(y+u)-B_w|\ge2^{i-\lfloor L/4\rfloor-2}.
$$
Negative arguments give zero in $D_q$. At the remaining positive
arguments the disjoint unit cells for fixed $i,q$ give total
absolute contribution
$O(3^{q/2}2^{-(i-\lfloor L/4\rfloor)/2})$ by the fractional
moment. Disjointness follows since distinct words of fixed
weight have distinct offsets, by recovering the lowest one,
subtracting its term and repeating. Summing in i and small q is
exponentially cheap. The initial $P_{\lceil L/2\rceil}$ changes
by $O(2^{-L/2})$ by boundedness. This proves (9).

Finally truncate y in (6) at $(1+L)^2$ on
$2^{-L-1}<u\le2^{-L}$. The tail of the inverse-square bound is
$O((1+L)^{-2})$, and (9) with $A=5$ suffices on the retained
range. This proves (6).
