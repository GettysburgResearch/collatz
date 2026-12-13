# Locating large poles with bounded errors in the spatial index

**Proposed written lemma.** A coefficient estimate proving an
exact tie and a bounded-displacement chain. Two losses have to
be controlled. The pole estimate under a shift can have a small
multiplicative error. Also a limsup growth exponent alone gives
no control over gaps between large coefficients. We adjust the
measurement with the spatial index and then use maxima on
overlapping multiplicative intervals.

## 1. Setup and conclusion

Suppose $\theta$ is an automorphism of a field K of characteristic
two taking a subfield k onto itself. Let $P=2^p$, $\ell=3^h$
with positive p,h. Fix a finite set J of distinct nonnegative
integers and integers $b_j\ge0$ for $j\in J$. Put
$$
           D_j=\ell^j 2^{b_j},\qquad B_j=P^j 2^{b_j}.
$$
For $z_n\in K$, $n\ge1$, let
$$
            Y_j=\sum_{n\ge1}(\theta^j z_n)^{B_j} W^{D_j n}.
$$
Zero entries at even indices, for example, cause no issue.
Assume a polynomial relation $Q(Y)=0$ over $K((W))$ with all
partials $Q_j(Y)\ne0$. Require that the Laurent coefficients of
Q, as scalars in K, lie in the k-span of a fixed finite set.
This includes polynomials over $k((W))$ after translating any of
the variables by elements of $k((W))$ and bounded finite Laurent
tails over K.

Fix $\eta>0$ with $P\eta\ne\ell$. Suppose for arbitrarily small
$\epsilon>0$ we have functions $H_\epsilon$ satisfying
[EIGENHEIGHT (2)](EIGENHEIGHT.md) and vanishing on k, with
$$
       A_\epsilon^0
          =\limsup_{n\to\infty}
                  \frac{\log(1+H_\epsilon(z_n))}{\log n}
                   \ \in\ [1+c,C]                                  \tag{1}
$$
for fixed $c>0$ and finite C. Pass to a sequence tending to zero
along which $A_\epsilon^0\to A_*>1$. Define
$$
           \Lambda=(P\eta/\ell)^{1/(A_*-1)},\qquad
           R_j(a)=B_j\eta^j/D_j^a,\qquad
           J_*=\arg\max_{j\in J} R_j(A_*).
$$
In particular $\Lambda$ can be smaller than one, but is not one.
Then:

1. $|J_*|\ge2$ and $D_j/D_k=\Lambda^{j-k}$ for $j,k\in J_*$.
2. For any sufficiently small $\epsilon$ in the sequence, set
   $H=H_\epsilon$ and
   $$
       G(x,u)=\sup_{a\in\mathbb Z}
             e^{-2\epsilon |a+\log_\Lambda x|}\eta^{-a} H(\theta^a u),
       \qquad W_n=G(n,z_n)/n^{A_*}.                                \tag{2}
   $$
   There is $M>0$ such that $W_n\le M+O(1/n)$, and for all
   sufficiently large real X some $n\in[X,C_1 X]$ has
   $W_n\ge M-O(1/n)$, with fixed $C_1$.
3. Write k now as an index for an extremal value of $D_k$ on
   $J_*$. From any $n$ with $W_n\ge M-L/n$ for fixed $L>0$,
   and n sufficiently large depending on L, there is $j\in J_*$
   different from k and an integer m such that
   $$
           |D_j m-D_k n|\le C_L,\qquad W_m\ge M-C_L/m .             \tag{3}
   $$
   The same assertion holds with a **uniform** error bound for
   arbitrarily long chains in the decreasing direction when the
   initial indices tend to infinity, as made precise in §6.

## 2. Correcting the shift factor

The measurement G is finite by the upper and lower shift
inequalities for H. For $\nu=2\epsilon/|\log\Lambda|$ it satisfies
$$
 \begin{aligned}
       x^{-\nu} H(u)&\le G(x,u)\le x^\nu H(u)\qquad (x\ge1),\\
       G(x,\theta^a u)&=\eta^a G(\Lambda^{-a}x,u),\\
       G(x,u)&\le \max((x/y)^\nu,(y/x)^\nu)\ G(y,u)\quad(x,y>0).
 \end{aligned}                                                      \tag{4}
$$
For the first bound use the index zero below and
$H(\theta^a u)\le\eta^a e^{\epsilon |a|}H(u)$ above.
The second is a change of index, and the third uses the triangle
inequality. For fixed x the first three rules of EIGENHEIGHT (2)
hold for G. In particular $G(x,u v)\ge G(x,u)-G(x,1/v)$ if
$v\ne0$. Constants in k have measurement zero and multiplication
by a nonzero such constant preserves G.

Let A be the actual limsup exponent as in (1) using $G(n,z_n)$.
By (4), $|A-A_\epsilon^0|\le\nu$, so A tends to $A_*$. For
the argument until §5 write $w_n=G(n,z_n)/n^A$.
Pick k maximizing $R_k(A)$. For sufficiently small $\epsilon$
it belongs to $J_*$. By definition, all $j\in J_*$ satisfy
$D_j/D_k=\Lambda^{j-k}$. If $j\notin J_*$ the ratio
$R_j(A)/R_k(A)$ is bounded away from one. Hence there are
numbers
$$
       r_j=\frac{R_j(A)}{R_k(A)}
          \max\left(\frac{D_j}{D_k\Lambda^{j-k}},
                     \frac{D_k\Lambda^{j-k}}{D_j}\right)^\nu
                \le1                                               \tag{5}
$$
with equality exactly for maximizers at A. This is the point
of centering the supremum in (2) at a **moving** index.
Constants in the following argument may depend on $\epsilon$.

## 3. A local comparison

Fix $b>1$ smaller than every ratio $D_i/D_j>1$.
The $D_j$ are distinct by unique factorization. Take an integer
$R\ge3$ with $b^{R-2}>\max_{i,j}D_i/D_j$. For $s\ge0$ put
$$
       I_s=[b^s,b^{s+R}],\qquad
       M_s=\max_{n\ge1} w_n b^{-\chi\operatorname{dist}(\log_b n,[s,s+R])}.
$$
Use a fixed $0<\chi<1/4$. The tapered edges control a
competitor just outside the left endpoint. The maximum exists
by subpower growth. Choose $\delta>0$ very small after fixing
$\epsilon,b,R,\chi$, and call s good if
$$
                      M_s=\sup_{t\ge0}M_t e^{-\delta|s-t|}.
$$
Here indices s,t are integers. We have
$\limsup s^{-1}\log M_s=0$ with log zero understood as minus
infinity, by the definition of A and $A>1$. Consequently the
supremum is always attained, and the attaining indices are
themselves good by the triangle inequality. There are arbitrarily
late good indices, or else $M_s$ would decay exponentially.
For good s, $M_s\ge c_\delta e^{-\delta s}$ with $c_\delta>0$.

Take n attaining the tapered maximum at a good s. Then
$\operatorname{dist}(\log_b n,[s,s+R])\le 2\delta/(\chi\log b)$
for sufficiently small $\delta$. Indeed a window starting
within distance at most one plus this distance from s contains
n, so $\chi\log b$ times the distance is at most $\delta$
times one plus the distance. In particular $w_n\ge M_s$.
We also allow $n\in I_s$ with $w_n\ge M_s(1-L/n)$ for any
fixed L. For all $m\ge1$,
by using a window starting at $\lfloor\log_b m\rfloor$,
$$
  w_m\le M_s e^{(R+2)\delta}
               \max((m/n)^\omega,(n/m)^\omega),
                       \qquad \omega=\delta/\log b.                \tag{6}
$$
At the coefficient $[W^{D_k n+c_k}]Q(Y)$, put
$c_j=\operatorname{ord}_W Q_j(Y)$ for each j.
Apply $\theta^{-k}$ to coefficients and use $G(n,\cdot)$.
A factor from $Y_j$ at spatial index $D_j m$, after this
shift, has cost at most
$$
                B_k n^A\, r_j\, w_m\,
                   t^A \max(t^\nu,t^{-\nu}),\qquad
                           t=\frac{D_j m}{D_k n},                  \tag{7}
$$
by (4)–(5). Here cost means its measured value. Scalar coefficients
of Q cost $O(n^\nu)$ uniformly, by the finite-span hypothesis.
Each fixed nonzero scalar, and its inverse, also cost $O(n^\nu)$.
For any individual monomial contribution the t-values sum to
at most $1+O(1/n)$, since the coefficients are Laurent with a
common lower bound on their exponents. The number of factors is
bounded by the degree of Q.

Group contributions with any factor having $t>1-\tau$, for a
small fixed $\tau\in(0,1/4)$. There can be only one such factor
for large n. Thus its full multiplier is precisely
$$
                   [W^{D_k n+c_k-D_j m}]Q_j(Y),                   \tag{8}
$$
by formal differentiation. In particular the target $j=k,m=n$
has a fixed nonzero multiplier. Its cost after grouping is at
least $B_k n^A w_n-O(n^\nu)$. Every other group with nonzero
multiplier has $D_j m\le D_k n+c_k-c_j$.

We give the comparison forcing a different group of comparable
cost. Divide costs throughout by $B_k n^A M_s$. Since
$M_s\gg n^{-\omega}$ and we take $\nu+\omega<A-1$, all fixed
scalar costs are $o(1/n)$ in this normalization, including the
inverse of the target multiplier. For each factor with $t\le1$,
(6)–(7) give the upper bound
$$
                        e^{C_2\delta} r_j\, t^{A-\nu-\omega}       \tag{9}
$$
with $C_2$ independent of $\delta$. The exponent stays a fixed
distance above one for small $\epsilon,\delta$.
For clarity, first impose a fixed upper bound on $\delta$ so
that $e^{C_2\delta}\le2$ and $A-\nu-\omega$ stays bounded
away from one. Choose $\tau$ sufficiently small for the
nonlinear bounds, the taper comparison and the interval
displacements below, uniformly for that range of $\delta$.
Finally take $\delta$ sufficiently small for the remaining
strict inequalities. Decreasing $\delta$ preserves the other
choices.
Contributions with all $t\le1-\tau$ have cost strictly less
than $1-c_0$ for some $c_0>0$, since
$\sum t^{A-\nu-\omega}\le(1-\tau)^{A-\nu-\omega-1}\sum t$.

For a grouped factor write $u=1-t$, so $-O(1/n)\le u<\tau$.
All other factors in (8) have total normalized cost at most
$$
               e^{C_2\delta}\big(\max(u,0)+C_3/n\big)^{A-\nu-\omega}
                          +o(1/n) .                               \tag{10}
$$
Indeed each monomial in that multiplier has the indicated
bound by (9) and the sum constraint. Sums obey the maximum
inequality. If $r_j<1$, the group cannot compete with the
target: for $u\ge0$ bound its total using (9) and (10), noting
$r_j(1-u)^{A-\nu-\omega}+u^{A-\nu-\omega}\le
r_j(1-u)+u\le 1-(1-r_j)(1-\tau)$. Take $\delta$ small compared
to the finite gaps. A negative u of size $O(1/n)$ changes the
estimate by $O(1/n)$ only.

Consequently some other group must have $r_j=1$, since the
relation makes the target equal to the sum of all other terms.
For this competitor use (7) with the actual $w_m$ rather than
(6). With $a=A-\nu>1$, for $0\le u<\tau$ we obtain
$$
    1-L/n-o(1/n)\ \le\
       (w_m/M_s)(1-u)^a+
       e^{C_2\delta}(u+C_3/n)^{a-\omega}+o(1/n).
$$
For the stated small $\tau$ the nonlinear error is at most
$u/4+o(1/n)$ uniformly, by the elementary power bound on a sum
and $a-\omega>1$. A negative u contributes an $O(1/n)$
loss only. Thus for some $c_4>0$ the competitor satisfies
$$
            w_m/M_s\ge 1+c_4\max(u,0)-O_L(1/n).                    \tag{11}
$$
For a tapered maximizer one can replace $M_s$ by $w_n$ in
the denominator of (11) with $L=0$, since the actual target
cost is at least $w_n/M_s-o(1/n)$ after normalization. If
$j=k$ then $m<n$ by (8) and exclusion of the target.
For a tapered maximizer this is impossible: we would have
$$
              1+u/2-o(1/n)\le w_m/w_n\le (1-u)^{-\chi}.
$$
Here the lower bound follows from $(1-u)^a\le1-u$, and
the upper bound from the taper. For small $\tau$ the right
side is at most $1+u/3$, while $u\ge1/n$.

## 4. The two neighboring windows

The preceding comparison at any sufficiently late good s and
its tapered maximizer shows that at least two indices maximize
$R_j(A)$: otherwise the only possible competitor was $j=k$.
They must be in $J_*$. Since the $D_j$ are distinct, the tie
between the same two indices at A and at $A_*$ gives $A=A_*$.
Thus $w_n=W_n$, and (5) holds with equality exactly on $J_*$.

For the right neighbor take k with largest $D_k$ on $J_*$.
If n is in the right part of the window,
$\log_b n\ge s+1$, shifting to $s+1$ cannot reduce its
tapered value. Otherwise the different competitor from §3
satisfies
$$
           \log_b m=\log_b n+\log_b(D_k/D_j)+\log_b(1-u)
                          \in[s+1,s+1+R] .
$$
Indeed all possible positive displacements $\log_b(D_k/D_j)$
are strictly greater than one and less than $R-2$. We took
$\tau$ and then $\delta$ sufficiently small, controlling both
the relative shift and the possible displacement of n outside
the window. Relation (11) gives $M_{s+1}\ge M_s(1-O(b^{-s}))$.
For the left neighbor choose k with smallest $D_k$ on $J_*$.
If $\log_b n\le s+R-1$, its tapered value cannot decrease.
Otherwise the different competitor has a negative displacement
with modulus in the same range and belongs to the left window.
Thus for every sufficiently late **good** s we have
$$
                   M_{s\pm1}\ge M_s(1-C_5 b^{-s}).                 \tag{12}
$$

## 5. Eliminating gaps between good indices

In fact all sufficiently late s are good. Suppose consecutive
good indices $s<t$ have $t\ge s+2$, for s large.
By (12), $M_{s+1}>M_s e^{-\delta/2}$.
In the envelope at $s+1$ an attaining index cannot be at most
s, since goodness at s bounds that part by $M_s e^{-\delta}$.
Every attaining index is good, so there is one at or beyond t.
By goodness at t this gives
$$
             M_{s+1}\le M_t e^{-\delta(t-s-1)}.
$$
The reverse comparison at $t-1$ likewise gives
$M_{t-1}>M_t e^{-\delta/2}$ and
$M_{t-1}\le M_s e^{-\delta(t-s-1)}$. Multiplication is a
contradiction.

Thus (12) applies throughout the tail. The consecutive differences
of $\log M_s$ are $O(b^{-s})$ by using it in both directions,
so $M_s=M+O(b^{-s})$ for some finite $M>0$. Choosing a window
containing n with $b^s$ comparable to n gives $W_n\le M+O(1/n)$.
A tapered maximizer has $W_n\ge M_s$ and n within fixed factors
of $b^s$. This gives the asserted near-maxima in every sufficiently
wide multiplicative interval.

## 6. A chain with uniform additive errors

Fix $L>0$ and consider n with $W_n\ge M-L/n$ for large n.
We first replace n by a slightly smaller index excluding the
same-index competitor. Fix $0<\chi<1/4$ as before. Maximize
$W_y y^\chi$ over $1\le y\le n$. Then
$$
          n-y=O_L(1),\qquad W_y\ge W_n,\qquad
                 W_m/W_y\le(y/m)^\chi\quad(m<y).
$$
Indeed y must tend to infinity, then $y/n\to1$ by the uniform
upper bound just proved, and
$(M+O(1/y))(y/n)^\chi\ge M-L/n$ gives the bounded difference.

Apply §3 with y in place of n in a window containing y with
$b^s$ comparable to y. Its maximum is $M+O(1/y)$, so the
near-maximum hypothesis there holds. In the normalized cost
comparison we can divide by $W_y$ instead of $M_s$. The
remaining factors in (10) still cost at most
$\max(u,0)/4+o(1/y)$, by choosing $\tau$ sufficiently small,
since $M_s/W_y\to1$. For $j=k$ the same sharpened comparison
and the preceding upper bound for $W_m/W_y$ exclude $m<y$.
The competitor with $j\ne k$ therefore satisfies
$$
     W_m/W_y\ge 1+c_6\max(u,0)-C_7/y,\qquad
                       u=1-D_j m/(D_k y).
$$
The constants here are independent of L, though the starting
threshold can depend on L. This follows by using $W_y$ in
the target itself, so its only loss is the fixed inverse
multiplier cost $o(1/y)$. Since $W_m\le M+O(1/m)$ and
$m\asymp y$, we have $|u|=O_L(1/y)$, using also the lower
bound $u\ge-O(1/y)$ from (8). Hence
$$
      |D_j m-D_k n|\le C_L,\qquad
                     W_m\ge W_n-C_8/n                              \tag{13}
$$
with $C_8$ independent of L. This implies (3).

Take k with smallest $D_k$ on $J_*$. There is a fixed
$\rho<1$ with $m\le\rho n$ for large n, since every possible
ratio $D_k/D_j$ in (13) is less than one. Now fix L sufficiently
large that $\rho(L+C_8)\le L$ and that arbitrarily large
initial near-maxima satisfy $W_n\ge M-L/n$ by §5. The same
inequality holds at m by (13). Thus from arbitrary large such n
we can repeat the step until first falling below a fixed large
threshold. The number of steps is unbounded since the ratios
are bounded below by a positive constant. Reversing the chains
gives an infinite increasing chain by the finitely branching
tree lemma: the possible initial integers are bounded, and
each equation with bounded error in (13) has finitely many
predecessors. Equivalently extract a subsequence agreeing on
each fixed initial segment in turn. Along that increasing chain
all the near-maximum and bounded-error constants are fixed.
