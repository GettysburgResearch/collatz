# A shorter ordinary residue adjustment by separating the ternary period

**Explore · PROPOSED.** We improve [Orders](../eliminate/Orders.md)
using its two constructions, an order split on the part prime
to six alone, and differencing for complete sums with a large
common period. The estimates in this note are elementary.

Use $T(2v)=v$, $T(2v+1)=3v+2$ and let $Q_m$ count odd
departures in $m$ shortcuts. Set $\gamma=\log_2 3$.

**Claim.** The ordinary adjustment theorem of Orders §1 holds
for every
$$
                    \beta>\gamma/2=0.79248125\ldots .
$$
That is, for each $M\ge1$ and residue $s$ choose
$1\le J=O_\beta(\log^3(2M))$. For every positive odd unit $z$
and every $S\ge C_\beta M^\beta$ one can find positive
$w\equiv s\bmod M$ with $T^S w=z$ and $Q_S(w)=J$.
This prescribes a visit. As in [Exact §7](Exact.md), this
extends the first-visit applications to each fixed
$\kappa<2/\gamma=1.2618595\ldots$ in the ranges
$M\le n^\kappa$ and $M\le(\log X)^\kappa$ there.

## 1. The split

Write $M=2^m3^v q$ with $(q,6)=1$, $0\le s<M$, $p=Q_m(s)$,
$u_*=T^m(s)$ and $Y=3^{p+v}$. We will prove that for any
fixed $\epsilon>0$ a sufficient budget is
$$
              m+C_\epsilon(qY)^\epsilon q^{3/4}Y^{1/2}.          \tag{1}
$$
Since $M\ge q Y^{1/\gamma}$ and $3/4<\gamma/2$, this suffices.

Fix a small $0<\delta<1/8$. Split $q=UV$ by starting at
$U=1,D=2$ and maintaining $D=\operatorname{lcm}(2,\operatorname{ord}_U 2)$,
using order one at modulus one. Put $A=2^D$. For $l\mid V$
write $P_l=\operatorname{ord}_{Ul} A$. We can achieve
$$
  D\le 2 U^{1/2+\delta},\qquad
  P_l>l^{1/2+\delta}\quad(l\mid V,\ l>1).                       \tag{2}
$$
Indeed move any failing $l$ into $U$ as in Orders §2. Every
even exponent giving one modulo $Ul$ is a multiple of $D$,
so the new $D$ is the old one times $P_l$. We have $P_l\le l$.
The split depends on $q,\delta$ only.

Set
$$
        t=v_3(A-1)=1+v_3(D),\quad W=3^t U,\qquad
        F(h)=\frac{A^h-1}{W} .
$$
For each $l\mid V$ the period of $F\bmod l$ is $P_l$, since
$3\nmid l$. Modulo $3^j$ it is a permutation of period $3^j$
by $v_3(F(h)-F(h'))=v_3(h-h')$ for $h\ne h'$. The same property
holds for any prime dividing both $U$ and $V$, since
$v_\ell(A-1)=v_\ell(U)$ at such a prime by (2).

## 2. Complete means

Let $e(u)=\exp(2\pi i u)$. We prove there exists a fixed
$\sigma>0$, depending only on $\delta$, such that for
$l\mid V$, $j\ge0$ and $R=3^j l>1$, every primitive character
of $F$ modulo $R$ has complete mean of magnitude
$$
             \left|\mathbb E_h e(a F(h)/R)\right|\le R^{-\sigma}
                     \qquad((a,R)=1).                          \tag{3}
$$
Averages here may be over any common period.

Write $l=u v'$ where all primes dividing $u$ divide $U$ and
$(v',U)=1$. Write $P=P_{v'}$. Then $P_l=\operatorname{lcm}(u,P)$.
Using the three factors $3^j,u,v'$ of the character, the first
two have coprime periods $3^j,u$ and come from permutations.
Unless $3^j u\mid P$ the mean vanishes. Indeed for a prime
whose exponent in $3^j u$ exceeds that in $P$, average over
shifts by the common period divided by that prime. Exactly one
permutation factor varies, through all lifts of one residue at
the previous power by the valuation identities, giving zero.
This also treats $l=1$.

Otherwise $P=P_l$, $v'>1$, and $3^j\le v'\le l$.
Expand the product of the two permutation factors in a Fourier
series on its period $3^ju$. The absolute sum of coefficients
is at most $\sqrt{3^ju}$ by Parseval and Cauchy–Schwarz. Each
frequency twists the last factor by a character of period
dividing $P$. The twisted sum on that orbit is bounded by
$\sqrt{v'}$ by the orthogonality argument of Orders (4),
since $W$ is invertible modulo $v'$. Thus the complete mean
is bounded by
$$
                 \sqrt{3^j l}/P_l\le 3^{j/2} l^{-\delta}.         \tag{4}
$$
This suffices if $3^j\le l^\delta$.

Suppose $3^j>l^\delta$. There is a prime $\ell\mid v'$ such that
$3^j\mid\operatorname{ord}_\ell A$. Indeed the order modulo $v'$
is the least common multiple of the prime-power orders and
lifting over $\ell\ne3$ adds only factors of $\ell$. In particular
$\ell>3^j>l^\delta$. Choose $s_0=\lfloor(\delta^2/2)\log_3 l\rfloor$
and $H=3^{s_0}$. For large $l$ average the original character over
the translates $h+b3^{j-s_0}$ for $0\le b<H$, then use
Cauchy–Schwarz over $h$. This bounds the squared mean by $1/H$
plus the largest magnitude of a correlation at a positive
difference $d=b3^{j-s_0}$ with $1\le b<H$.

Since $F(h+d)-F(h)=(A^d-1)F(h)+F(d)$, this correlation
is a constant phase times another complete mean. Its reduced
denominator is $3^{j'}l'$ with $3^{j'}\le H$ by the valuation
of $A^d-1$, and $\ell\mid l'\mid l$ since $3^j\nmid d$.
Here we use a full period, so reducing the character does
not shorten the averaging interval below a full period.
Apply (4) or the zero case to get
$$
             3^{j'/2}(l')^{-\delta}\le l^{-3\delta^2/4}.
$$
This proves a power saving, since $3^j l\le l^2$.
For the finitely many small denominators the mean has modulus
strictly below one. In fact $F(0)=0$ and the character is
nonconstant by its period. The number of possible lists is
finite since the period is at most $R$ and all values are
$R$-th roots of unity. Reducing $\sigma$ proves (3) uniformly.

## 3. Short intervals

Fix a sufficiently large constant integer $K$ and put
$$
 B=p+v+K,\qquad R_0=3^{\max(0,B-t)} V,\qquad N=3^K qY.
$$
We claim there is a common length $T_0$ divisible by $3^K$ with
$T_0\ll_{\delta,K} N^{1/2+\delta}$ such that on every interval
of that length, the mean in (3) is bounded by $R^{-\sigma/2}$
for each $1<R\mid R_0$, where we may take $\sigma<\delta$.

Indeed each complete **twisted** sum over the period is at most
$\sqrt{N}$. If $t\le B$, express $e(aF(h)/R)$ as a constant
times $e(aA^h/(WR))$. Choose a representative of $a\bmod R$
coprime to $W$ as well. The period is the order modulo $WR$,
and $WR\mid N$. Use Orders (4) on this orbit, allowing any
additive twist in $h$ of that period. If $t>B$ then $3\nmid R$
and we first remove $3^t$ from the denominator of $F$ by
inverting it modulo $R$. Use $UR\mid q$ instead of $WR$.
Thus the difference between an interval mean and a complete
mean is $O(\sqrt N\log(2N)/T_0)$ by expanding the interval on
one period as in Orders §4. Take the next multiple of $3^K$
above a sufficiently large constant times $N^{1/2+\delta}$.
This proves the claim by (3), since
$R^{-\sigma/2}-R^{-\sigma}\ge (1-2^{-\sigma/2})N^{-\sigma/2}$.

For independent $h_1,\ldots,h_{K-1}$ uniform on any such
intervals of nonnegative integers,
$$
                        \sum_{i=1}^{K-1}3^{i-1}F(h_i)            \tag{5}
$$
takes every value modulo $R_0$. This is exactly the Fourier
summation in Orders §4, with $\sigma$ in place of $\delta$ in
the interval bound. The first factor kills pure ternary levels
$1,\ldots,K$ by the permutation identity, and all other
nontrivial characters together have total absolute expectation
below one for $K$ large enough depending only on $\sigma$.

## 4. Two costs

If $U\le\sqrt q$, follow Orders §5 with $W$ for its initial
modulus and $R_0$ its quotient. In detail, put $A_0=p+12$ and
$H=KD(A_0+T_0)$. At time $S-m-H$ into $z$ first obtain an odd
unit ancestor $a$ in the class
$$
                 3^K u_*+\sum_{i=1}^K3^{i-1}\pmod W .
$$
Use [ExactAdjustment (1)](../eliminate/ExactAdjustment.md) with
its order parameter $3D$ since $v_3(D)=t-1$. The displayed class
is a unit modulo three. This costs $O(D\log^3(2U))$ and fixes
the odd count independently of $z,S$.

Set $E_0=H$, $E_K=0$, $E_i=Dh_i$ with $h_i$ ranging over
$T_0$ consecutive integers starting at $(K-i)(A_0+T_0)$.
The gaps $E_{i-1}-E_i$ are at least $A_0$. By (5) choose
the $h_i$ so that
$$
           2^H a-3^K u_*-\sum_{i=1}^K3^{i-1}2^{E_i}
                                      \equiv0\pmod{WR_0}.
$$
Indeed the left side minus its version with $E_i=0$ for
$i\ge1$ is minus $W$ times (5), and the latter version is
zero modulo $W$. Since $N\mid WR_0$ this suffices for the $K$
ordinary inverse letters and the binary prefix as proved in
Orders §5. The total required beyond $m$ is
$$
     O_{\delta,K}(D (qY)^{1/2+\delta})
       \ll_{\delta,K} q^{3/4} Y^{1/2} (qY)^{2\delta}
$$
by (2) and $U\le\sqrt q$.

If $U>\sqrt q$, let $D'=\operatorname{lcm}(2,\operatorname{ord}_q2)$.
Then
$$
          D'=D P_V\le D V\le 2q U^{-1/2+\delta}
                                    \le2q^{3/4+\delta}.
$$
Use Orders §6, retaining $D'$ in place of the crude cost
$2q$. The first step on modulus $3^{1+v_3(D')}q$ uses order
parameter $3D'$, and the reserved gaps are multiples of $D'$.
Thus it suffices to spend $O_\delta(D'(\log^3(2q)+Y^{1/2+\delta}))$
beyond $m$. Both alternatives give (1) by taking $\delta$ small.
The odd count bound follows directly from the two constructions.
