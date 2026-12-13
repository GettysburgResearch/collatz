# A single meromorphic trace recovering every cycle and its incoming labels

**PROPOSED written results.** Use the positive shortcut
$T(2u)=u$, $T(2u+1)=3u+2$ and let S take an odd state to
the next odd state. The new observable is a sparse binary
sum along an ordinary orbit. The corresponding transform
has these properties.

* A proposed finite odd cycle set P determines one explicit
  height. The residue there is zero if P is absent and has
  real part at least $0.99\nu d_P$ if P is present.
* From **only the nonzero-height residues**, one recovers the
  actual cycle sets, each basin density $d_P$, and, on each
  basin, the joint logarithmic frequencies of visiting arbitrary
  finite lists of odd integers. Here $\nu=\tfrac12\log(4/3)$.
* Even the heights $2\pi\cdot2^m$ alone suffice for the
  density of the standard basin and for the membership of
  every positive integer in it.

We assume [TRACE](TRACE.md) including [TAO](../harmonic/TAO.md)
and [FIRST](../trace/FIRST.md). In particular every nonempty
component has positive logarithmic density, and the starts
visiting any odd unit modulo three have positive logarithmic
density. We use neither the content theorem nor a finite
verification of convergence. This is an inverse result about
exact residues. It does not give an independent bound on them,
or claim a practical frequency range.

## 1. Explicit markers

Enumerate the odd integers by $y_j=2j-1$, $j\ge1$. Write
$b_1=1$, indexed by the **integer** $y_1=1$, and for $j\ge2$
put
$$
 A_n=4^{n+2},\qquad B_{j,n}=2A_n+(j-1)(n+16),\qquad
 b_{y_j}=2^{-A_j}+\sum_{n\ge j}2^{-B_{j,n}} .
$$
The positions used at stage n are $A_n,B_{2,n},\ldots,B_{n,n}$.
They are separated from each other and the neighboring stages
by at least $n+16$ places except that the preceding stage has
smaller internal spacing. Put $D(P)=\sum_{y\in P}b_y$ for
any subset of the positive odd integers, so $0\le D(P)<2$.

The markers are linearly independent over the rationals.
After clearing denominators in any proposed finite relation,
take a nonzero coefficient at $y_j$ with $j\ge2$. Multiply
by $2^{B_{j,n}}$ at a sufficiently large stage n. All earlier
digits then contribute a multiple of $2^{n+16}$, all later
digits together have absolute value less than $1/2$, and the
digit at $B_{j,n}$ contributes the specified nonzero fixed
integer. This is impossible. Thus for nonempty finite P and Q,
$D(P)/D(Q)$ rational forces $P=Q$.

Two uniform phase estimates will be used. For n at least two,
$$
 \begin{aligned}
 \operatorname{dist}(2^{A_n}D(H),\mathbb Z)&\le 2^{-A_n-n-15},\\
 \left|e^{-2\pi i 2^{B_{j,n}-1}D(H)}
                       -(-1)^{\mathbf1_{y_j\in H}}\right|
                                 &\le 2^{-n-12}\quad(2\le j\le n)
 \end{aligned}                                                     \tag{1}
$$
for **every** subset H. Earlier digits give integers in the
phases, and the remaining digits are bounded by geometric
tails. If $P$ has least index $m\ge2$, its period obeys
$0\le D(P)-2^{-A_m}\le 2^{-2A_m-m-15}$, whence
$|D(P)^{-1}-2^{A_m}|\le2^{-m-15}$. By (1) and $D(H)<2$,
$$
            \cos(2\pi D(H)/D(P))\ge0.99.                         \tag{2}
$$
This also holds for $P=\{1\}$, since $D(H)$ is within
$2^{-A_2+1}$ of zero or one.

## 2. Marked first arrivals

Let $V_y(x)$ be the set of odd states strictly before the
first visit to the positive odd y, on starts x that reach y
(including x even). There are no repetitions before that
date. Let $k_y(x)$ count these odd departures. The measures
$$
    \mu_{k,y}=\sum_{x\to y,\ k_y(x)=k,\ x\ \mathrm{odd}}
                         x^{-1}\delta_{D(V_y(x))}
$$
converge weakly at each y to a positive measure $\mu_y$.
It is the marked logarithmic law of all starts visiting y,
multiplied by $\nu$. This statement includes *joint*
convergence with any finite list of membership indicators
in $V_y(x)$.

Here is the adaptation of FIRST. For a bounded test h of a
finite set of bits, put
$$
 L_k(h)=\sum_{x\to y,\ k_y(x)=k,\ x\ \mathrm{odd}}h(V_y(x))/x
$$
and
$$
       D_h(X)=\sum_{x\le X,\ x\to y} h(V_y(x))/x
$$
over both parities. For every x reaching y, define
$$
 U_x=\frac{\mathbf1_{x\equiv2\ (3),\ v\ne y}}{v}
                    h(\{v\}\cup V_y(x))
                     -\frac{h(V_y(x))}{2x},
         \qquad v=(2x-1)/3 ,
$$
where the first term is taken only on the indicated class.
Then $L_{k+1}(h)-L_k(h)=\sum_{x\to y,\ k_y(x)=k}U_x$.
Indeed prepending the odd v gives all starts with one more
odd step except the inadmissible new start at y itself.
The negative term counts all dyadic lifts of odd starts.

On any sufficiently large octave $[2^l,2^{l+1})$, all the
labels in the test, including y, are below $2^{l-r}$ with
$r=\lfloor l/16\rfloor$. Thus $h(V_y(x))$ and $k_y(x)$
with the visit indicator can be read from $(Q_r(x),T^r x)$
where $Q_r$ counts odd departures. The two h terms agree for
large x on the indicated class. Give the increments arbitrary
signs by k, and apply [TAO (1)](../harmonic/TAO.md) as in
FIRST §3 on pieces of length $2^{4r}$ with one remainder.
Partial summation and the expansion of the coefficient as
$(3\mathbf1_{x\equiv2\ (3)}-1)/(2x)+O(x^{-2})$ give a
bound $O_{h,y,A}((1+l)^{-A})$ on any subinterval of the octave,
uniformly in those signs. This justifies the source-ordered
summation over k. For integers $Y\ge y$ the limit of $2L_k(h)$
is therefore the limit as Y grows of
$$
   2h(\varnothing)/y+2\sum_{x\le3Y,\ x\to y}U_x
                         =2D_h(2Y)-D_h(Y)-D_h(3Y).
$$
Integrating in $dY/Y$ as in FIRST §4 gives
$\lim_k L_k(h)=\nu\lim_X D_h(X)/\log X$.
This proves the claim for finite membership tests. Uniform
approximation of $D(V)$ by finite digit sets and compactness
give the weak laws, also with those tests retained. In
particular $\mu_y$ is supported on sums $D(H)$, a compact
set by summability.

## 3. Two formulas and all poles

Write $s_j,R_j$ for the cumulative gaps and real series of
TRACE §2, and $Z_k=R_k\bmod 3^k$. At an odd y in that trit
class, put $x_j=2^{s_j}(y-R_j)/3^j$, the odd state j steps
back from y. On $\operatorname{Re}z>0$ use
$$
 \begin{aligned}
 \mathcal B(z)
   &=\lim_k 3^k\mathbb E
       \sum_{y>0\ \mathrm{odd},\ y\equiv Z_k\ (3^k)}
          \frac{b_y}{y-R_k}
             \exp\left(-z\sum_{j=1}^k b_{x_j}\right)\\
   &=\lim_k \sum_{x>0\ \mathrm{odd}}
       \frac{b_{S^k x}}x
           \exp\left(-z\sum_{j=0}^{k-1}b_{S^j x}\right).
 \end{aligned}                                                     \tag{3}
$$
Equality at finite k is the same reversal as TRACE (2).
The cutoffs there suffice since $b_y\ll a_y$.
Let $M_y(z)=\int e^{-zt}\,d\mu_y(t)$. Splitting off full laps,
$$
 \mathcal B(z)
   =\sum_{y\ \mathrm{odd,\ nonperiodic}} b_y M_y(z)
      +\sum_P\frac{\sum_{y\in P} b_y M_y(z)}
                         {1-e^{-zD(P)}} ,                         \tag{4}
$$
where P runs over the actual odd cycle sets.

For justification the first-arrival masses are unchanged from
TRACE §3. There are $O(1+1/D(P))$ possible lap indices on
any unit interval of marker time at a periodic y, since the
first arrival lies in $[0,2]$. Their weight is controlled by
$b_y(1+1/D(P))$. Here this weight can be much larger than
$a_y(1+1/\sigma_P)$ at the smallest odd site on a cycle. To
check summability directly, repeat TRACE (3) with $B_y$ taken
as $b_y$ at nonperiodic sites and $b_y(1+1/D(P))$ on P.
The sum of $B_y$ over distinct odd sites on a path is at most
3, and $\sum B_y/y<\infty$ by the periodic-state octave count
since $b_y/D(P)\le1$. Early encounters with any periodic site
are still in the same exponentially sparse exception. Off
that exception $B_y=b_y\ll1/y$ at all the discarded early
sites. The signed variation proof applies unchanged. It gives
uniformly negligible tails and the required passage to the
limit by §2 for each fixed y and each fixed lap. As in
[LATTICES §2](LATTICES.md), (4) continues meromorphically
since $\sum_P D(P)\le2$ and $\sum_P d_P\le1$, with only
possible simple poles.

Each actual P has a pole at $2\pi i/D(P)$ with real part of
the residue at least $0.99\nu d_P$, by (2), (4), and
$\mu_y(\mathbb R)=\nu d_P$ on P. A set containing one and
other labels cannot be an odd cycle. Rational independence
from §1 excludes any other candidate at this frequency. Hence
every proposed nonempty finite set P is recognized exactly.
Equivalently, from the pole set alone, group nonzero heights
by rational ratios and use the least positive one in each
group. The reciprocal height times $2\pi$ recovers the unique
set P by the sparse binary expansion of $D(P)$.

## 4. Reading visits at a sequence of harmonics

Fix an actual P and a finite set F of odd labels of indices
at least two outside P. For n large put
$$
 q_n=2^{A_n}+\sum_{j:\,y_j\in F}2^{B_{j,n}-1},
      \qquad h_n=\operatorname{round}(q_nD(P)).
$$
By (1), the angular frequencies $2\pi h_n/D(P)$ and $2\pi q_n$
differ by $o_{P,F}(1)$. For any H, uniformly,
$$
       e^{-2\pi i h_n D(H)/D(P)}
                         =(-1)^{|H\cap F|}+o_{P,F}(1).
$$
Consequently, interpreting a regular point as residue zero,
$$
 \boxed{\displaystyle
    \lim_n\operatorname{Res}_{z=2\pi i h_n/D(P)}\mathcal B(z)
        =\nu\lim_X\frac1{\log X}
           \sum_{x\le X,\ x\to P}
                        \frac{(-1)^{|V(x)\cap F|}}{x} ,}           \tag{5}
$$
where $V(x)$ is the set of odd states ever visited. Indeed
on the basin of P all visits to F precede first arrival at
**each** site of P. The numerator terms in (4) therefore give
the same marked limit after dividing out $b_y$, and the
period denominator contributes $1/D(P)$. Taking F empty
recovers $\nu d_P$. Taking all sublists and inverting the
finite sign transform recovers every joint visitation law.
A proposed visit to a site on P itself has probability one
in this basin. At label one the visit occurs exactly in the
standard basin.

For P equal to the standard odd set $\{1\}$, one may omit
$2^{A_n}$ from $q_n$ for any nonempty F. Thus for a single
label $y_j>1$, the residue limit at $2\pi i 2^{B_{j,n}-1}$
is $\nu(d_{\{1\}}-2d_{y_j}\mathbf1_{y_j\to1})$ with
$d_{y_j}$ the density visiting $y_j$. If this label is prime
to three, $d_{y_j}>0$, so its membership is detected. A label
divisible by three can be tested by its next odd state, which
is a unit, and any positive even input by its odd part. The
residue limit at $2\pi i 2^{A_n}$ is $\nu d_{\{1\}}$ itself.
The coding permits these tests without controlling any unknown
convergence rates for periods. The missing assertion remains
that the last limit equals $\nu$.
