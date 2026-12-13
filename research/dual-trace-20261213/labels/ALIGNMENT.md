# Cancelling a whole tail in the negative-tree transform

**Proposed written theorem with a Lean arithmetic core and finite
rational certificate.** For exact positive labels the change of
coordinates in [TRANSFORM](TRANSFORM.md) has an extra cancellation.
The first matching negative path cancels itself and **all higher
grades**. What remains gives a smaller triangular operator of
weight below $0.099$. This bound holds on every finite prefix in
a reciprocal norm and for the upper-density seminorm. In particular,
every exact label, including the constant one, satisfies
$$
                         g_{4d-1}=0\quad(d\ge1).
$$
An example in §3 shows why one cannot simply set all matched
coefficients to zero. The contraction is for the change of
coordinates. The full positive-label dimension question remains open.

## 1. A match and its tail

Write $T(2v)=v$, $T(2v+1)=3v+2$ on positive integers and
$S(2v)=v$, $S(2v+1)=3v+1$ on positive magnitudes of negative
integers. Let $P_j$ comprise the m first reaching 1 under S after
exactly j even departures. Write $r(m)$ for the number of odd
departures in that first visit. Then $P_0=\{1\}$, $r(1)=0$ and
$m\le 2^j$ on $P_j$ by reversing the path. For an exact binary
label $f\circ T=f$, put $u_n=f(2n-1)$. In the notation of
[WEIGHTS (5)](WEIGHTS.md), the coefficients of G are determined by
$$
    u_n = \sum_{(j,m,d)\in I_n} g_d,\qquad
    I_n=\{(j,m,d):j\ge0,\ m\in P_j\text{ odd},\ d\ge1,\
                       2n-1=2^{j+1}d-m\}.                         \tag{1}
$$
Sums of bits are in $\mathbb F_2$. The grade-zero term is $g_n$.
For $j>0$ one has $2n-1\ge2^j(2d-1)$ and hence $d<n$.
At most one term occurs at any grade, since $1\le m\le 2^j$.

Call a term of **positive** grade j a match if $2^r\mid 2d$,
where $r=r(m)\ge1$. For a match we have
$$
                 u_n=u_d,\qquad
         \sum_{(i,v,e)\in I_n,\ i\ge j} g_e=u_d.                    \tag{2}
$$
Indeed write $2d=2^r c$. For the first $j+r$ steps the positive
input $2^{j+r}c-m$ has the same parities as $-m$, since their
difference is divisible by $2^{j+r}$. Thus
$$
             T^{j+r}(2n-1)=3^r c-1=T^r(2d-1)
$$
by comparing the second input with $-1$. This proves the first
equality of (2).

For the second equality the **whole** index set in the sum
is the image of $I_d$ under
$$
              (k,v,e)\longmapsto(j+k,\ m+2^j(v-1),\ e).           \tag{3}
$$
To check this in either direction write $w=m+2^j(v-1)$. The
index equations are equivalent to
$$
        2n-1=2^{j+k+1}e-w,\qquad 2d-1=2^{k+1}e-v.
$$
Starting with the first index, $w\equiv m\pmod{2^j}$ and
$1\le w\le 2^{j+k}$ imply that v is integral in $[1,2^k]$.
Starting with the second index this bound already holds.
In either direction v is odd and
$2^{\min(r,k)}\mid v-1$ by the second equation. If $k<r$
this forces $v=1$, so in all cases $2^r\mid v-1$.

Now w follows m for $j+r$ steps and v follows 1 for r steps under S.
They reach the common value $1+3^r(v-1)/2^r$. Neither has passed
through 1 earlier if $v>1$, since the propagated displacement
from the respective reference path stays positive. For $v=1$
we just have $w=m$. Therefore $w\in P_{j+k}$ is equivalent to
$v\in P_k$, as required. Summing (1) at d proves (2).

In particular for $n=4d-1$ there is a match $(2,3,d)$ since
$3\to4\to2\to1$ under S. There are no odd members of $P_1$.
Removing the matched tail from (1) leaves exactly $g_n=0$.

## 2. Removing all matched tails

Set $b_n=1$ if $I_n$ has no match and zero otherwise. Define a
strictly triangular operator D by retaining only the positive-grade
terms of (1) **strictly before the first match**. Retain all
positive-grade terms if there is no match. Then
$$
                   g_n=b_n u_n + (Dg)_n.                          \tag{4}
$$
In particular the values of u on $\{n:b_n=1\}$ alone determine
an exact label. They first determine g in increasing order, then
u by (1), then f by the even rule.

Call an odd $m\in P_j$ with $j\ge1$ primitive if there is no
odd $v\in P_i$, $1\le i<j$, with
$$
                     m\equiv v\pmod {2^{i+r(v)}}.
$$
To test this it suffices to use primitive v. Indeed any such v
has $i+r(v)<j$ since $m>v$ and $m\le 2^j$. Moving to any earlier
such term preserves the congruence with m by divisibility.
A contribution of a nonprimitive m to (1) would have been preceded
by a match at the earlier grade i, as seen from
$2n-1\equiv-v\pmod{2^{i+r(v)}}$. Also every term with $r(m)=1$
is a match. Thus the weight available to D is at most
$$
           \beta=\sum_{\substack{m\in P_j\text{ primitive}\\
                                    j\ge1,\ r(m)\ge2}}2^{-j}
                       <0.099.                                    \tag{5}
$$
The finite certificate is given in §4.

For any binary input a and finite N write
$|a|_N=\sum_{d\le N} a_d/(2d-1)$, taking the bits as integers.
Write $\|a\|$ for the upper density of its nonzero set. We have
$$
         |Da|_N\le\beta |a|_N,\qquad
         \|Da\|\le\beta\|a\|.                                    \tag{6}
$$
Indeed each fixed m supplies at most one n per d, with
$2n-1\ge2^j(2d-1)$ and $d<n$. This gives the first inequality.
For the second, the image of a set under
$d\mapsto 2^j d-(m-1)/2$ has upper density at most $2^{-j}$
times the original one. The contribution of one m to the normalized
count through N is at most $3\cdot 2^{-j}$, since there are at
most $N/2^j+1$ choices and none unless $2N>2^j$. This permits
summation of the bounds. Both estimates apply to the error in
truncating $g=\sum_{i\ge0}D^i(bu)$ after $i=s$, by using
$D^{s+1}g$ for that error.

## 3. The retained set and a limitation

The set $\{n:b_n=1\}$ has natural density strictly between
$0.7200$ and $0.7202$. A match at m is precisely the class
$2n-1\equiv-m\pmod{2^{j+r(m)}}$. Its positive indices all arise
from $d\ge1$. The classes for primitive m are disjoint by the
definition and the size bound. To see that the moduli are ordered
as needed, if $i<j$ and two classes meet, then their m-values
differ by a nonzero multiple of $2^{\min(i+r(v),j+r(m))}$.
The difference is less than $2^j$, so that minimum has to be
$i+r(v)<j$. Disjointness at equal grade follows from uniqueness.
Thus the removed density is the sum over primitive m of
$2^{1-j-r(m)}$, using the same domination as in (6).

A match can have an earlier positive-grade term. At $n=8089$
the positive-grade terms in order are
$$
                     (5,15,253),\qquad(10,207,8).
$$
Their odd counts are 2 and 4 respectively, so only the second
is a match. At 253 there is only the grade-zero term. Consequently
$g_{8089}=g_{253}=u_{253}$ for every exact binary label, and for
the constant-one label this is nonzero.

## 4. Rational certificate

[check_alignment.py](check_alignment.py) uses the same tree
enumeration as [check_transform.py](check_transform.py). Through
grade 33 there are 147,758 primitive m. Their contribution to
$\beta$ is $812379727/8589934592<0.095$ and their removed density
is strictly between $0.2798$ and $0.2799$.

For the next 300 grades use the second part of the count in
[WEIGHTS (4)](WEIGHTS.md) with grade 33 in place of grade 30.
Here are the details and a refinement of its size estimate. For
$j=33+i$ put $h=\lfloor(i-1)/2\rfloor$ and $R=20+\lfloor i/3\rfloor$.
Let $c_x$ count members of $P_{33}$ prime to three with x odd steps.
The number of odd members of $P_j$, divided by $2^j$, is at most
$$
 2^{-j}\left(1+\sum_{x+1<R}c_x\binom{h+R-1-x}{h+1}\right)
            +\frac12\prod_{t=1}^R\left(\frac23+\frac1{9t+3}\right).
$$
For total odd count below R, cut immediately before the
34th doubling in the reversed path from 1. A multiple of three
cannot subsequently take an odd inverse, so the cut value is a
unit. There are k remaining odd steps with $1\le k<R-x$.
The k gaps of doublings before them have prescribed parity at
each choice, the first gap positive, and total i. Each of the
first $k-1$ gaps uses its least allowed value plus twice a
nonnegative integer, and the last gap is forced. The increments
in these $k-1$ choices sum to at most h in units of two,
so there are at most $\binom{h+k-1}{k-1}$ choices. Summation
gives the binomial displayed above. For total odd count at least R,
the R arguments y of the first R reversed odd steps are distinct
integers at least 4 congruent to one modulo three. In increasing
order they satisfy $y_t\ge3t+1$. The corresponding factors
$(2y+1)/(3y)$ have product bounded by the displayed product,
and every later odd inverse decreases the value. This gives
the size bound for m. Counting just odd integers costs half the
size bound plus one, accounted for in the first term.

The script sums these rational bounds and adds [WEIGHTS (3)](WEIGHTS.md)
from grade 334 onward. The result is below $0.004$, proving (5).
The missed removed density is below $0.0001$. For $r\ge7$ use
$0.004/64$. For $1\le r\le6$ bound the counts by $\binom{j+r}r$.
The successive-term ratio in the resulting weighted sum in j
is at most $3/5$ from grade 34, so multiply its initial term
by $5/2$.

[Alignment.lean](Alignment.lean) uses Lean 4.36 and Std.
Theorems `meet` and `factorRows` check the meeting and the
grade-by-grade correspondence (3). Theorems `cancel` and `vanish`
derive cancellation and the class $4d-1$ from an exact label and
the coefficient expansion (1), packaged in `Decode`. The
series construction of that expansion and the estimates are
written arguments. The script independently checks every matched
term through $n=131072$ against its positive endpoint and its
entire set of later contributors.
