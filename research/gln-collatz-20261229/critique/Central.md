# One central grade and an odd endpoint count all nonstandard cycles

**Explore · PROPOSED · source-qualified.** The test below uses a
single central grade at a single date. Its normalized count tends
to zero if no nonstandard cycle exists, to a positive real
number if there are finitely many and at least one, and to
infinity if there are infinitely many. Even **boundedness along
a subsequence** would imply
finiteness of the cycles. We have no such bound.

The inputs are [Third](Third.md), [PR 246, Transfer (6)][tr],
[Diagonal §§2–4][diag], and the uniform strict-row lower of
[PR 266, Representatives (1)][rep], including their stated
dependencies. We adapt the fixed-endpoint method of
[PR 246, Profile §2][prof]. There the local profile in (3)
is for a strictly positive standardized displacement, with
a uniform tail over integer endpoints. Here we use the
**center** and an odd endpoint. A universal gap below all
nonperiodic arrivals replaces the need for a tail estimate.

Use the shortcut $T(2u)=u$, $T(2u+1)=3u+2$. For odd
$x>0$ let $Sx$ be the next odd state and $L_n(x)$ the
shortcut time to $S^n x$. The positive gaps count the steps
between successive odd states. Put
$$
  R_n(x)=3^n x\,2^{-L_n(x)},\qquad
  \nu=\log2-\tfrac12\log3.
$$
The interval parameter h can be any fixed number in $[2,3]$.
In particular use $h=2$ for a single octave.
With the additional calculation in [Gap](Gap.md)
one may take $h\in[2,4]$ throughout, as explained in §2.

## 1. The result

For $|s-2n|\le D\sqrt n$ with fixed D, write
$$
 X=2^s3^{-n},\qquad b_n(s)=2^{-s}\binom{s-1}{n-1},
 \qquad
 C_n(s)=\#\{x>0\ \text{odd}:X<x\le hX,\ L_n(x)=s\}.
$$
Equivalently $L_n(x)=s$ says the grade through s steps is n
and the final state is odd. Then, uniformly for those s,
$$
      \boxed{\quad \frac{C_n(s)}{X b_n(s)}
                        \longrightarrow \Lambda_h\in[0,\infty].\quad}
                                                                  \tag{C81}
$$
At $s=2n$ the denominator is exactly
$\binom{2n}{n}/(2\cdot3^n)$. Also
$$
    D_n=\sum_{x>0\ \rm odd}\frac1x
                    \mathbf1_{\{1<R_n(x)\le h\}}
                  \longrightarrow \Delta_h\in[0,\infty] .
                                                                  \tag{C82}
$$
Let C run over the nonstandard cycles, $q_C$ their odd
counts per lap, $p_C$ their shortcut periods,
$P_C=p_C\log2-q_C\log3$, and $d_C$ their natural basin
densities. With an absolute $c>0$ from the source inputs,
$$
   \boxed{\displaystyle
     c\sum_C q_C
       \ \le\ \nu\sum_C q_C d_C
             \left\lfloor\frac{\log h}{P_C}\right\rfloor
       \ \le\ \Delta_h\ \le\ \Lambda_h\ \le\ h\Delta_h,
       \qquad
       \Delta_h\le\nu\sum_C q_C d_C
             \left\lceil\frac{\log h}{P_C}\right\rceil .}      \tag{C83}
$$
We do not give a numerical value for c. In the absence of
nonstandard cycles, **all** these counts vanish identically
for $n\ge1$, not merely in the limit. In the infinite case,
(C81) means the minimum over s in the stated range tends
to infinity. The tests do not count escapes. See §5 for
a related sum that does.

## 2. The forbidden interval at an odd successor

If $n\ge1$ and $S^n x=y$, the integer y is prime to three.
On the standard cycle the only odd state is 1 and its
nominal value is at most one. At any odd endpoint other
than 1 the path cannot have gone through 1. Thus if
simple it ends at $y\ge5$ and has $R_n(x)>.6676y>3$ by
(C60). A repeated vertex makes the endpoint itself
periodic. We have proved
$$
                    1<R_n(x)\le h
       \quad\Longrightarrow\quad S^n x
                          \text{ on a nonstandard cycle}.        \tag{C84}
$$
Conversely any start in a nonstandard basin visits this
interval. Choose a first arrival at a fixed odd state y
of the cycle. The nominal value then is above 3. At
subsequent full laps it is multiplied by $e^{-P_C}$
with $0<P_C<.17819<\log2$. Hence at least
$\lfloor\log h/P_C\rfloor$ of these visits count.
For $h=2$, the test is simply
$L_n(x)=\lfloor\log_2(3^n x)\rfloor$ because $3^n x$
is odd and exceeds one.

With (C78) of Gap, the same argument works up to $h=4$.
Indeed for a simple path ending at $y\ge7$ we have
$R_n(x)>.7509y>4$. At $y=5$ the next odd step reaches 1
and adds a factor $15/16$ to the correction product. Thus
$R_n(x)>.7509\cdot(16/15)\cdot5>4$ by applying (C78)
through the first arrival at 1. In §5 replace $3\cdot 2^{8n}$
by $4\cdot 2^{8n}$ in the size cutoff. In §6 one still has
$h2^s/3^n<2^{s+1}$.

## 3. A fixed endpoint at fixed time

Recall the inverse words of Third. For n positive gaps
$g_i$, read backwards, put $s_i=\sum_{j\le i}g_j$,
$A_i=3^i2^{-s_i}$ and $Z_i=\sum_{j\le i}A_j/3$.
For integer y, retain $Z_n\equiv y\bmod 3^n$. Give each
word mass $A_n$ at $Z_n$. Write $M_n^y(s)$ for the measure
using only $s_n=s$, $M_n^y$ for the unrestricted one.
For odd y these are exactly arrivals at the n-th next odd
state, since the endpoint parity forces the last gap to
be complete. The launch is $x=(y-Z_n)/A_n$, and $R_n(x)=y-Z_n$.

For every fixed positive y and interval I we have
$$
   M_n^y(s)(I)/b_n(s)\longrightarrow\mathcal F^y(I)
                           \qquad (|s-2n|\le D\sqrt n).          \tag{C85}
$$
Here $\mathcal F^y$ is the atomless limit of $M_n^y$ from
Diagonal. We include the fixed-time argument to keep the
point normalization explicit.

Use the record decomposition of Diagonal (5), cutting the
first minimum of $s_i-7i/4$ at d. At a record word w of
length d with total $s_d$, put
$z=(y-Z_d)/A_d$ and $f_w(B')=Z_d+A_dB'$. The summand in
$M_n^y(s)(I)$ is
$$
           A_d\,U_{n-d}(s-s_d,z,f_w^{-1}(I))
$$
where U is the strict row of Transfer. The zero cut has
the same formula with the identity map. The sum of the
weights $A_d$ over **all** legal records is finite for fixed y
by Diagonal §2. For each fixed cut the ratio of the U term
to $b_n(s)$ tends uniformly in s to the corresponding
leading row $H_0(z,f_w^{-1}(I))$ by Transfer (6) at order
zero. Indeed $b_n(s)\asymp_D n^{-1/2}$ in the indicated
range and $b_{n-d}(s-s_d)/b_n(s)\to1$.

The same ratios are uniformly bounded for moving cuts.
For $d\le n/2$ use $U_{n-d}\ll (1+n-d)^{-1/2}$ from (6).
For $d>n/2$ put $j=n-d$. Then
$s-s_d\ge2j+n/8-D\sqrt n$. If $j\ge\sqrt n$, (6) gives
a main term bounded by the exponentially small geometric-sum
tail at this displacement and an error $O(1/j)$. For clarity,
the tail at displacement $n/9$ above $2j$ is exponentially
small by the moment of one gap at a sufficiently small
positive exponent, using $j\le n$. When $j<\sqrt n$,
even the unrestricted tail times $3^j$ is exponentially small.
This also covers the empty tail for large n. Thus the
normalized terms are dominated by a constant times the
summable record weights. Diagonal (5) now proves (C85).

## 4. Summing over cycles

For each odd y on a nonstandard cycle set
$$
 \lambda_y=\int\mathbf1_{1<y-Z\le h}\,d\mathcal F^y(Z),
 \qquad
 \delta_y=\int\mathbf1_{1<y-Z\le h}
                       \frac{d\mathcal F^y(Z)}{y-Z}.
$$
At fixed total s the weight per launch is $1/X$. Thus
(C85) gives $\lambda_y$ as the limit of that endpoint's
contribution in (C81). The corresponding contribution to
(C82) tends to $\delta_y$ by unrestricted weak convergence
and absence of atoms. By (C62), each $\delta_y$ is between
$\nu d_C\lfloor\log h/P_C\rfloor$ and
$\nu d_C\lceil\log h/P_C\rceil$, since first entries
have $y-Z>h$. Also $\delta_y\le\lambda_y\le h\delta_y$.

We need the lower bound on $d_C/P_C$ uniformly over
cycles. For every odd v on C take $z=3v+1$.
Since $Tz=Tv$, z is a noncycle predecessor of a cycle
vertex, and z is prime to three. The sets of starts
reaching the different z are disjoint within this cycle.
The strict-row lower of Representatives (1) gives
$\mathcal F^z(\mathbb R)\ge c_0>0$ uniformly.
Diagonal (7) therefore gives a visit density at least
$c_0/(\nu z)$. In particular
$$
    d_C\ge \frac{c_0}\nu\sum_{v\in C,\ v\ {\rm odd}}\frac1{3v+1}
                \ge\frac{3c_0}{4\nu}P_C
$$
by $\log(1+1/(3v))\le1/(3v)$. Since
$P_C<.17819<\tfrac12\log2$, this proves the first
inequality in (C83) with e.g. $c=3c_0\log2/8$.

For finitely many cycles the endpoint sums give exactly
$\Lambda_h=\sum_y\lambda_y$ and $\Delta_h=\sum_y\delta_y$
by (C84). For infinitely many, take any finite subcollection
as a lower estimate on the liminf, uniformly over s in
(C81). The lower bound just proved forces both limits
to be infinite. This proves (C81)–(C83).

## 5. A companion sum for escape

Define
$$
      A(n)=\sum_{x>0\ \rm odd}\frac1x\mathbf1_{R_n(x)\le1}.
$$
With $d_E$ the natural density of escaping starts,
$$
           A(n)/n\longrightarrow \nu(1-d_E),
                         \qquad D_n=o(n).                          \tag{C86}
$$
Use the component-density and first-hit inputs of
[Components §§1–2](../cutoff/Components.md). For a fixed
cycle choose one odd vertex y and partition its basin by
the first odd grade m at which it visits y. At $m\ge1$
the harmonic mass of that part is $I_m(y)\to\nu d_C$ by
Components (4). The grade-zero contribution is at most
$1/y$.

The nominal value at the visit is at most y. A bounded
number of further odd steps, depending only on this fixed
cycle, suffices to keep all later nominal values below one,
by the strict lap contraction. In the other direction, if
at date n the nominal value is at most h, the trajectory
must have already reached the cycle by (C84) and its proof.
The first visit to y thus occurs by $n+q_C$. These facts
sandwich the A sum for this cycle between partial sums of
$I_m(y)$ through $n-O_C(1)$ and $n+q_C$. The D sum for this
cycle is bounded, since only $O_C(1)$ grades near n can
contribute. Escaping trajectories never enter either test.

For the infinite union, omit $L_n(x)>8n$. Any retained test
has then $x\le 3\cdot 2^{8n}$. The tail omitted from the
original sums is at most $[12(2/3)^8]^n$. Indeed
$L_n(x)\le2n+\log_2 x$ by multiplying odd recurrences, so
$1/x\le 4^n2^{-s}$ for $s=L_n(x)$. Each gap word of total
s has at most one odd launch contributing, by §6 below.
Use the fair-gap moment $\mathbb E(3/2)^{g_i}=3$.
Now exhaust all components by finite lists of total natural
density approaching one. For the complement of a list of
density $1-\epsilon$ the harmonic sum through $3\cdot2^{8n}$
is at most $(8\log2)\epsilon n+o(n)$ by partial summation.
This proves (C86).

In particular a single finite statistic $A(n)/n-D_n$
with the length cutoff $8n$ has limit
$\nu(1-d_E)-\Delta_h$, allowing minus infinity. Its
limsup being at least $\nu$ would suffice for Collatz.
The two terms detect distinct obstructions. No lower
estimate giving that implication is established.

## 6. Computing the tests by binary residues

For a word of total length s the unique odd launch class
with an odd endpoint is
$$
     x\equiv 3^{-n}\left(2^s-
           \sum_{j=1}^n3^{j-1}2^{s-s_j}\right)\pmod{2^{s+1}}.
$$
Indeed the affine numerator is $2^s$ modulo $2^{s+1}$.
Its divisibility through s forces all the parities by
successively clearing each factor of two. Since
$h2^s/3^n<2^{s+1}$ for $n\ge1$, only the least positive
representative can contribute. Thus no trit endpoint
classification is needed to form the tests.
[check_central.py](check_central.py) checks this dictionary
through short lengths with both endpoint conventions.

[tr]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/TRANSFER.md
[diag]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/DIAGONAL.md
[prof]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/PROFILE.md
[rep]: https://github.com/GettysburgResearch/collatz/blob/6b9e38d5092406737c7c5af83363c7b00fed3756/research/exclude-escape/Representatives.md
