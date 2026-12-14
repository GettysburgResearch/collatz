# Exact cancellation at the peaks of the height graph

**Elementary proposed theorem.** There is a positive baseline even
if every positive orbit reaches one. Subtracting it from a finite
sum on the graph below height $Y$ leaves the limit $D$ of
[LINEAR](LINEAR.md), with a power bound on how far this sum can
*increase* in the entire future. The associated lower bound for
accumulated cancellation remains open. No analytic predecessor
estimate, including the inputs of [INTERIOR](INTERIOR.md), is used.

## 1. The sum, the baseline and the criterion

Use the shortcut $T$ and its height graph from [EXIT](EXIT.md).
Write $\phi(x)=\log(1+1/(3x))$ at odd positive $x$ and zero at even
$x$. On an exiting tree $H$ let $P_H(x)$ be the sum of $\phi$
from $x\in H$ through the departure which exits, including that
departure. Put $M_H=\max_{x\in H}P_H(x)$. Define
$$
 F(Y)=\sum_{H\text{ exiting}} M_H
       +\sum_{P\ne\{1,2\}\text{ cycle below }Y}\Delta_P,
 \qquad \Delta_P=\sum_{x\in P}\phi(x).
$$
No feeding branches are charged on a cycle. We take integer $Y\ge3$.
All finite values $F(Y)$ are logarithms of positive rationals.

Here is a baseline $J$ given by an exponentially convergent sequence
of elementary integrals. For a word read **backwards** from a target,
its symbols $e_i$ are 0 for a doubling and 1 for the inverse
$v\mapsto(2v-1)/3$. Put
$$
 A_0=1,\quad A_i=3^{e_1+\cdots+e_i}2^{-i},\qquad
 B_0=0,\quad B_i=\tfrac12\sum_{j=1}^i e_j A_{j-1}.
$$
Let $z$ be uniform modulo $3^r$. An inverse word of length at most
$r$ is legal at $z$ when all its divisions are integral on any
integer representative. For $1\le t\le3/2$ let $b_r(z,t)$ be the
maximum final $B_i$ over legal words of length $i\le r$ with
$A_j>t$ for **every** $1\le j\le i$, allowing the empty word.
Set
$$
 J_r=\int_1^{3/2}\mathbb E_z b_r(z,t)\,\frac{dt}{t},
 \quad J=\lim_r J_r,\quad \rho=0.966,
 \quad \lambda=\max(3^{3/5}/2,3/2^{8/5})<1 .
$$
Then
$$
 0\le J-J_r\le\frac{\log(3/2)}{3}\frac{\rho^{r+1}}{1-\rho},
 \qquad J_1=\tfrac16\log(3/2).                                 \tag{1}
$$
Each $J_r$ is a rational combination of logs of rationals.

Writing $W_C$ for the supremum of the full future toll in escaping
component $C$, with components defined by eventual meeting, we obtain
$$
 \boxed{\displaystyle
 F(Y)\longrightarrow J+D,
 \qquad D=\sum_{C\text{ escaping}}W_C+\sum_{P\ne\{1,2\}}\Delta_P.}
                                                                    \tag{2}
$$
In fact
$$
           \sup_{Z\ge Y}(F(Z)-F(Y))\ll Y^{-\delta},
           \qquad \delta=-\log\lambda/\log5>0.                  \tag{3}
$$
In particular $\liminf F(Y)\le J$ suffices for Collatz. An alternate
test in §4 has no baseline at all. The rate in (3) gives no upper
bound on the time of a later *decrease*.

## 2. Where the cancellation occurs

Growing the graph by one vertex gives an exact identity. At an odd
height $n$ the increment $F(n+1)-F(n)$ is $\phi(n)$. The new vertex
exits and either extends one exiting tree or starts its own. At an even
height with $n\not\equiv2\pmod3$, the new vertex simply joins $n/2$
at zero cost, with no smaller predecessor.

The remaining heights are $n=6k+2$, $k\ge1$. Inside the graph
before the addition write
$$
                    a=4k+1,\qquad b=3k+1.
$$
Now $a\to n\to b$. The vertex $a$ is the exiting root of a tree $A$.
Let $B$ contain $b$. The decrease $L_k=F(n)-F(n+1)$ is
$$
 L_k=
 \begin{cases}
  M_A,& B\text{ cyclic},\\
  \min(M_A,M_B-P_B(b)),& B\text{ exiting}.
 \end{cases}                                                       \tag{4}
$$
For two different exiting trees their new maximum is
$\max(M_B,M_A+P_B(b))$. If $A=B$, the addition creates a cycle
of toll $P_B(b)$, also giving (4). Thus $L_k\ge0$ in all cases,
and
$$
     F(Y)=\sum_{3\le n<Y}\phi(n)-\sum_{1\le k,\ 6k+2<Y}L_k .     \tag{5}
$$
The first sum is $(\log Y)/6+O(1)$. The closure question in these
coordinates is whether the second sum comes within $J+o(1)$ of
the first along an unbounded sequence.

Two exact subfamilies illustrate the effect of the receiving tree.

* If $v_2(k)$ is even then $L_k\ge\phi(4k+1)$. In fact take
  $k=4^j q$ with $q$ odd and put $p=3^j q$. We have
  $T^{2i}b=3^{i+1}4^{j-i}q+1$ for $0\le i\le j$, by
  $T^2(4v+1)=3v+1$. All intervening states are below $n=2b$.
  At the end $T^{2j}b=3p+1$, so $T^{2j+1}b=Tp$. If $B$ exits,
  comparison of the two slopes to this common point gives
  $P_B(p)-P_B(b)=\log(1+1/(3k))$. Also $M_A\ge\phi(a)$.
* If $k\equiv2\pmod4$ then $L_k=0$. Here $b\equiv3\pmod4$ and
  $b,Tb$ are odd, with $Tb<n$ and $T^2b\ge n$. The only predecessor
  of $Tb$ inside the graph is $b$, and $b\equiv1\pmod3$ has none
  since $2b=n$. Thus $B$ consists just of $b,Tb$ and $M_B=P_B(b)$.

The formulas work unchanged if $\phi$ is restricted to $x<B_0'$
for any fixed cutoff $B_0'$, except that the stated lower bound on
even $v_2(k)$ then uses the restricted toll, since $p<a$ and the
competing path from $p$ has just one step before the meeting. In particular the resulting
sum $Q_{B_0'}(Y)$ can only decrease for $Y\ge B_0'$.

## 3. Calculating the short paths at the top

For a length-$i$ legal inverse word from a positive integer $y$ the
current integer is $(y-B_i)/A_i$, by direct expansion. All such
integers are positive and the toll on the path is
$-\log(1-B_i/y)$. Each word is legal on one residue modulo
$3^{e_1+\cdots+e_i}$, by successive inversion. The condition on each
predecessor to be below $Y$ is
$$
                   t<A_i+B_i/Y,\qquad t=y/Y.                    \tag{6}
$$
Every nonempty exit path ends at some $Y\le y<3Y/2$. This external
endpoint specifies the unique last vertex $(2y-1)/3$ inside the
graph. Hence $F_r(Y)$, defined by summing over the exiting trees
only and restricting the maximum to paths of length at most $r$,
is the sum of the maxima computed by (6) over that range of $y$.
Include value zero if no path exists.

First consider the integral model. On adding one more symbol at
the end of a reversed word, $B_i$ increases only for $e_i=1$, then
by $A_i/3$. Therefore $b_i-b_{i-1}$ is bounded by the *sum* of
these increases over admissible words of length $i$. Averaging with
the legality probability $3^{-\sum e_j}$ bounds this by
$\Pr(A_i>1)/3$ for independent fair bits. The square-root moment
is $((1+\sqrt3)/(2\sqrt2))^i\le\rho^i$. Summation proves (1).
At depth one only $e_1=1$ contributes, on one trit class.

For $r\ge1$ and $Y\ge5^r$ we claim
$$
               F_r(Y)=J_r+O((9/2)^r/Y).                          \tag{7}
$$
Indeed $B_i\le(3/2)^r-1$ for $i\le r$. Replacing the logarithm by
$B_i/y$ costs $O((3/2)^{2r}/Y)$ after summation. Dropping $B_i/Y$
in (6) matters only within $(3/2)^r/Y$ of one of $O((1+r)^2)$
possible $A_i$. This costs $O((1+r)^2(3/2)^{2r}/Y)$, absorbed
in (7). Finally $b_r(z,t)/t$ is nonincreasing and at most $(3/2)^r$.
Riemann summation on each class modulo $3^r$ therefore costs
$O((3/2)^r/Y)$ per class. This proves (7).

## 4. Separating the bottom and the top

For $B=2^r$, $r\ge3$, $Y\ge5^r$, we prove the uniform estimate
$$
                  F(Y)=Q_B(Y)+J+O(\lambda^r).                    \tag{8}
$$
For the lower bound, a tree containing a vertex below $B$ might
have different maximizing paths for the two parts. There are at
most $B$ such trees. Their contributions to $F_r(Y)$ sum to
$O(B(3/2)^r/Y)$ by the short-path bound. All other trees can
contribute the short maximum without any conflict. Thus
$F(Y)\ge Q_B(Y)+F_r(Y)-O(B(3/2)^r/Y)$.

For the upper bound choose a full maximizing path in every exiting
tree and include all vertices of all nonstandard cycles. Vertices
below $B$ cost at most $Q_B(Y)$ in total. The last $r$ departures
of each chosen exit path cost at most $F_r(Y)$ together. It remains
to count $x\in[2^k,2^{k+1})$, $k\ge r$, on a cycle or having more
than $r$ departures left before exit.

* For those on a cycle or with at least $k$ departures left, their
  $k$-step images are all distinct. This holds up to and including
  an exit since different trees have different external endpoints.
  By [LINEAR (4)](LINEAR.md), the cost of this octave is at most
  $4\lambda^k/3$.
* For $r<j<k$ remaining departures, $T^j x\ge Y$. In the affine
  formula $T^j x=A_j x+\beta$, the term $\beta\le(3/2)^k\le Y/2$
  since $k\ge3$ and $2^k<Y$. Hence $A_j\ge Y/(4\cdot2^k)$.
  All forward parity words of length $j$ occur equally often in
  the full octave. The square-root moment bounds the fraction by
  $2\rho^j\sqrt{2^k/Y}$. Sum first over $j>r$, weighting the octave
  by at most $1/3$, and then sum $\sqrt{2^k/Y}$ over $2^k<Y$.

These estimates cost $O(\lambda^r+\rho^r)$. Now (1) and (7) give
(8), since $\rho<\lambda$.

For fixed $B$, $Q_B(Y)$ decreases for $Y\ge B$ to
$$
 D_B=\sum_{C\text{ escaping}}\sup_{x\in C}
      \sum_{j:T^j x<B}\phi(T^j x)
        +\sum_{P\ne\{1,2\}}\sum_{x\in P,\ x<B}\phi(x).
$$
To see this, the finitely many starts below $B$ eventually have
all their common connections present, every bounded future present,
and on an escaping path all visits below $B$ included. Any nonzero
truncated path cost can start at its first charged vertex. This
also shows stabilization for fixed $B$, without an effective height.
Moreover $0\le D-D_B\le4\lambda^r/(3(1-\lambda))$ when $B=2^r$:
choose paths approximating the suprema on any finite list of escaping
components and use the distinct-image bound of the first bullet
on these infinite paths and the cycles.

Take the limit in $Y$ in (8), then let $r$ grow to get (2).
For (3) use $r=\lfloor\log_5 Y\rfloor$ in (8) for both heights
and monotonicity of the **same** $Q_B$. One may instead test
$Q_{2^r}(5^r)\to0$ directly. Without computing $J$, this finite
test still works in both directions by (8) and (2).

[check_charges.py](check_charges.py) checks the peak identities,
monotonicity at fixed cutoffs and the initial integral values.
In fact all breakpoints are ratios of powers of three to powers of
two, so two logarithms suffice. The check gives
$J_4=-(3/8)\log2+(17/48)\log3$ and
$J_8=-(203/384)\log2+(365/768)\log3\simeq0.1556975652$.
These are lower bounds on the baseline. [SPARSE_PEAKS](SPARSE_PEAKS.md)
isolates the nonlocal part of the loss sum on a sparse set of trit
addresses.
