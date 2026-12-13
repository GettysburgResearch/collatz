# Many smaller starts for a repeated template with an arbitrary insertion

**PROPOSED elementary theorem.** Use the shortcut $T$ and chronological
input bits of [TEMPLATES](TEMPLATES.md). A word $U$ has $a$ ones,
$b\ge1$ zeros and length $h=a+b$. Put
$$
 \gamma=\log_2 3,\quad d=\gamma-1,\quad
 L=\log_2(3^a/2^h)=da-b,\quad
 c_*=\frac{\gamma}{d} H_2(1/\gamma)\approx2.574,
$$
where $H_2$ is binary entropy. Take $\tau=\gamma$ by the short
proof in §1, $\tau=\tfrac12\log_2(126/13)$ by the elementary pair
estimate, or $\tau=\log_2(343/40)$ by a finite integer check.
Suppose
$$
          0<L<\tau b,\qquad\text{equivalently}\qquad
          1/\gamma<a/h<\frac{1+\tau}{\gamma+\tau}.                \tag{1}
$$
This covers **every ordering** of the bits in that density range.
For the pair estimate the upper endpoint is approximately $0.819$.
With the finite check the range includes **all densities through
$7/8$ above $1/\gamma$**, since $343/40>3^7/2^8$.

Fix any words $P,W$, any nonempty open interval $I\subset(0,1)$
and any
$$
                      0<\rho<c_*(b-L/\tau).
$$
For all sufficiently large $k$, suppose a positive integer $x$
has prefix $P$ followed by an infinite concatenation of
$$
                             U,\qquad U^k W.
$$
Then **at least $2^{\rho k}$ distinct positive integers** $y$ with
prefix $P$ and $y/x\in I$ never reach one. If $x$ escapes then all
these starts escape too, with pairwise disjoint forward orbits
including that of $x$. Thus this language excludes the least
counterexample, and separately the least escaping start.

The key step is an approximation of the formal output of one
long word to absolute error tending to zero. Its early bits
give the desired real value. Many choices of the later bits allow
us to count distinct partners, while a fixed set of swaps corrects
the residue. A final string of zeros makes both changes negligible
at the output.

## 1. Filling an interval of affine numerators

Write $T_F(z)=(3^A z+C_F)/2^{A+B}$ formally for a word with $A$
ones and $B$ zeros. The $j$-th zero, counting from zero, is preceded
by $q_j$ ones. These counts can be any nondecreasing integers in
$[0,A]$. In the coordinate $z+1$ an odd step multiplies by $3/2$
and an even step sends $z+1$ to $(z+1)/2+1/2$. Thus with $u=2/3$,
$$
 \frac{C_F}{3^A}
   =1-\frac{2^{A+B}}{3^A}+\sum_{j=0}^{B-1}2^j u^{q_j}
   =1-u^A+\sum_{j=0}^{B-1}2^j(u^{q_j}-u^A).
$$
Call the last sum the excess. Its minimum zero is attained by all
ones first.

Here is the only approximation property needed of $\tau$. For each
fixed $T_0>0$, as $A,B$ tend to infinity, **every** target in
$[0,T_0]$ can be approached from below by an excess with error
$$
                   O_{T_0}(2^{-\tau B}+2^B u^A).                 \tag{2}
$$
For $\tau=\gamma$, begin with residual $R_0$ equal to the target.
At zero $j$ take the least $q_j\in[0,A]$ making
$2^j(u^{q_j}-u^A)\le R_j$. Subtract this term to obtain $R_{j+1}$.
The $q_j$ are nondecreasing since any rejected term doubles at
the next step while the residual cannot increase. After $O_{T_0}(1)$
initial steps $q_j>0$, since $R_j\le T_0$ and $1-u^A\ge1/3$.
Rejection of $q_j-1$ gives
$$
                R_{j+1}< R_j/3+2^j u^A/3.
$$
Summation gives (2), since $3^{-B}=2^{-\gamma B}$.
The [pair approximation](STEERING.md#pair-approximation-for-boost)
and the [adaptive approximation](STEERING.md#adaptive-approximation-for-boost)
prove (2) for the second and third stated values of $\tau$ respectively.

## 2. Approximating an output and prescribing a residue

Let $N$ be any fixed positive integer coprime to six, and $e_0$
any fixed real number. For a large integer $t$ we construct
many words $F$ with the length and weight of $U^t$, such that
$$
     C_F\equiv C_{U^t}\pmod N,\qquad
     e:=T_F(0)-T_{U^t}(0)=e_0+o(1) .                              \tag{3}
$$
The error will be uniform over the constructed words.

Choose $\rho/c_*<\theta<b-L/\tau$. Factor $F$ as
$$
   F=F_1 F_2 J 0^s,\qquad s=\lceil\sqrt t\rceil .
$$
The word $J$ consists of $N-1$ pairs, each $10$ or $01$.
Use the following numbers of ones and zeros in the two other words
$$
 B_2=\lfloor\theta t\rfloor,\quad A_2=\lceil B_2/d\rceil,\qquad
 B_1=bt-B_2-(N-1)-s,\quad A_1=at-A_2-(N-1).
$$
All four counts tend to infinity, since $da>b>\theta$.
Let $\lambda_1,\lambda_2,\lambda_J$ denote the slopes of the
corresponding affine maps, and $\beta=2^{tL}$ the slope of $U^t$.
Then
$$
  1\le\lambda_2<3/2,\quad \lambda_J=(3/4)^{N-1},\quad
  \lambda_1\lambda_2\lambda_J=2^s\beta .
$$
In particular (2) for $F_1$ has error $o(1/\beta)$, because
$\tau B_1-tL\to\infty$ and $2^{B_1}u^{A_1}=1/\lambda_1$.

Put $G=3^a-2^h$, $H=C_U$ and $c=H/G>1$, using
$H\ge3^a-2^a$ and $b\ge1$. The map of $U$ fixes $-c$, so
$T_{U^t}(0)=(\beta-1)c$. Choose $F_1$ to approximate
$$
   \frac{C_{F_1}}{3^{A_1}}
                  =\frac{(\beta-1)c+e_0}{\beta}+o(1/\beta).
$$
Indeed the target for the excess tends to $c-1>0$,
so (2) applies on a fixed bounded interval.

For $F_2$ allow every word of its counts for which each prefix
has slope at least one. Every word with these counts has at least
one such rotation. Start just after a minimum of the partial sums
of log slopes and use $\lambda_2\ge1$ when wrapping. Thus there are
at least
$$
    \frac1{A_2+B_2}\binom{A_2+B_2}{A_2}
                           =2^{(c_*\theta+o(1))t}
$$
choices, by the binomial entropy estimate and
$A_2/(A_2+B_2)\to1/\gamma$. For such a word, $2^j u^{q_j}$
is the reciprocal slope before its $j$-th zero, hence at most one.
Section 1 gives $0\le T_{F_2}(0)\le\lambda_2(1+B_2)$.
Consequently for every allowed $F_2,J$,
$$
 T_F(0)=\beta\,C_{F_1}/3^{A_1}
             +2^{-s}(\lambda_J T_{F_2}(0)+T_J(0))
       =(\beta-1)c+e_0+o(1).
$$

Finally, changing a pair in $J$ from $10$ to $01$ adds
$2^i3^j$ to $C_F$, where $i$ counts preceding bits and $j$
counts following ones. This is a unit modulo $N$, independent of
the other pair choices. Starting with any nonempty residue set,
adjoining its translate by a unit strictly increases its size
unless it already contains all residues. Thus $N-1$ choices of
whether to swap suffice for (3), including the case $N=1$.
All the resulting $e$ are distinct as $F_2$ varies. Indeed
different words of fixed length and weight have different $C_F$
modulo $2^{ht}$ by parity uniqueness in TEMPLATES.

## 3. The ordinary starts

Let $p$ count ones. Use $i=p(W)$, $q=p(P)$ and
$R=G C_W+H(2^{|W|}-3^i)$ as in TEMPLATES. If $R=0$ the tail is
impossible. Otherwise fix $j,r\ge0$ with
$jh\ge v_2(R)$ and $ra\ge q+1+v_3(R)$, and take $t=k-j-r$.
Let $N$ be the factor of $|R|$ coprime to six after removing all
twos and threes. Replace $U^k$ by $U^j F U^r$. With $\sigma=2^{rL}$
the formal output changes by $\sigma e$.

Choose a point $\mu_0\in I$ that is not a power of two.
Take $e_0=(\mu_0-1)R/(G3^i\sigma)$ in §2. Put
$$
        v=3^i\sigma e/R,\qquad \mu=1+Gv=\mu_0+o(1).
$$
The denominator of $e$ divides $2^{ht}$. The buffer lengths
$j,r$ and the congruence modulo $N$ ensure the denominator of $v$
divides $2^{hk}$ and $v\equiv0\bmod 3^{q+1}$.

The proof of [TEMPLATES §3](TEMPLATES.md) now applies. At boundaries
$z$ after $P$, the positive integers $Gz+H$ are divisible by
$2^{hk}$. Thus the partners $z+v(Gz+H)$ are integers, uniformly
above two for large $k$ since $\mu$ is bounded away from zero.
The resulting partner words are $U$ and $U^j F U^r W$.
Pulling back through $P$ gives ordinary positive starts of ratio
$\mu+o(1)$ to $x$ uniformly. No such start can reach one.
For escape, the aligned ratios tend to $\mu$ or quotients of
distinct $\mu$. All are units at three. For sufficiently large
$k$, the slopes belong to an interval of endpoint ratio less than
two containing no power of two. Hence none of those ratios can be
a product of powers of two and three, so a meeting is impossible.
Finally $2^{(c_*\theta+o(1))t}\ge 2^{\rho k}$ for large $k$ by
$t=k-O(1)$ and $c_*\theta>\rho$.

**Scope.** This allows one fixed insertion and a forced run of
identical templates. The theorem gives no reason for a general
ordinary orbit to admit that decomposition.
