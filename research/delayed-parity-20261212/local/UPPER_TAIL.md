# Large positive deviations and the fastest short-input orbits

**PROPOSED written theorem.** Use the shortcut
$T(2x)=x,\ T(2x+1)=3x+2$ and let $q_n(x)$ count odd inputs
in steps $0,\ldots,n-1$. Our analytic input is
[JETS](../renewal/JETS.md) on strict cells, using
[TAO](../harmonic/TAO.md) and thus
[Tao, Proposition 7.3](https://arxiv.org/pdf/1909.03562v7).
For the other tail see [LOWER_TAIL](../renewal/LOWER_TAIL.md).
The [rising crossing law](../renewal/RISING.md) detects exponential
growth at **fixed** inputs. The large deviations here are sensitive
also to trajectories from growing inputs.

## 1. A binomial region and the rate beyond it

Take even n, a fixed $1/2<\kappa<1$ and real $c>-1$. Put
$$
 d=\lfloor n^\kappa\rfloor,\qquad b=d^2/n,\qquad k=n/2+d,
 \qquad X=(4/3)^{n/2}3^{cd}.
$$
Write $P$ for the probability that $q_n(x)\ge k$ on uniform
$1\le x\le X$, and $P_0=\Pr(\operatorname{Bin}(n,1/2)\ge k)$.
Use natural logs unless marked, and write
$\alpha=\log_3 2,\ a=\alpha-1/2$. We obtain
$$
 \boxed{\qquad
      c>3-4\alpha=0.47628\ldots\quad\Longrightarrow\quad
                P=(1+o(1))P_0 .\qquad}                           \tag{1}
$$
This is a **relative** estimate, with $\log P_0=-(2+o(1))b$.
For example, take $d=\lfloor n^{3/4}\rfloor$ and $c=1/2$.
Only about $0.208n$ initial bits are supplied, and the
displacement into the positive tail is twice the displacement
from the center to the grade where $3^{q_n}2^{-n}X=1$.

For $0<\tau<1$ define
$$
 L(\tau)=\limsup_{j\to\infty}\frac1j
            \max_{1\le z\le\exp(j^\tau)}\log_3(T^j z).
$$
Thus $0\le L(\tau)\le 1-\alpha$, since
$T^j z+1\le(3/2)^j(z+1)$. For $v>0$ put
$$
 H_c(v)=\min\{1,(\max\{0,c+a(1+c)/v\})^2\},\qquad H_c(0)=1 .
$$
Then at $\tau=2-1/\kappa$,
$$
 \boxed{\quad
 H_c(L(\tau+))\ \le\
       \liminf_{\substack{n\to\infty\\2\mid n}}
             \frac{-\log P}{2b}
      \ \le\ H_c(L(\tau-)).\quad}                                \tag{2}
$$
The monotonicity of L makes this an equality except possibly
at countably many $\kappa$, simultaneously for every c.
Thus at a continuity point of L, the dependence on c recovers
$L(\tau)$. For example the rate is below 1 just when
$$
           c<\frac{L(\tau)-a}{L(\tau)+a}.
$$
If $L(\tau)=0$ the rate is always 1. This last case also gives
relative agreement, with the necessary right limit specified in
§6. No positive growth rate is established here. Fast but finite
excursions could affect L even under universal convergence.

## 2. Cutting at the first maximum

Take $\beta=11/20$. Use the notation
$$
 R(m,h)=2^m3^{-h},\qquad \pi_m(h)=2^{-m}\binom mh,\qquad
 D_i(x)=\beta i-q_i(x)
$$
with zero binomial probabilities off the grade range. A strict
prefix of length m has $D_m>D_i$ for every $i<m$. For a target
z define the measure $B_{m,h}(z,\cdot)$ by giving mass
$R(m,h)^{-1}$ at each displacement $z-x/R(m,h)$ for those
strict prefixes from x ending at z with grade h. This includes
the empty prefix. We use the following facts.

* Displacements lie in $[0,C_0]$ for an absolute $C_0$, since
  every nonempty suffix has odd fraction below $\beta$.
* By [JETS (2)](../renewal/JETS.md), uniformly over z and all
  intervals I, for each fixed $\eta>0$ and
  $|h-m/2|\le m^{1-\eta}$,
  $$
            B_{m,h}(z,I)=\pi_m(h)(\Lambda_z(I)+o(1)).
                                                                    \tag{3}
  $$
  The measure $\Lambda_z$ is the limit of $\sum_h B_{m,h}$.
  Write $A(z)=\|\Lambda_z\|$. It is bounded, and $A(z)\gg1$
  uniformly for $3\nmid z$, by [TAO §4](../harmonic/TAO.md).
  It vanishes at multiples of three. In fact at any positive
  grade the last odd step makes the endpoint a unit.
* For $0\le m\le n$ and any grade h we have
  $$
    \|B_{m,h}(z,\cdot)\|\ll_C
       (1+m)^{-1/2}\exp\{m\log\cosh(t/2)-t(h-m/2)\}
           \qquad (|t|\le C d/n).                               \tag{4}
  $$
  Indeed take the circle of radius $r=e^t$ and the expansion
  just before coefficient extraction in JETS §6, with any
  fixed $\eta<1-\kappa$. Its normalized integrand is
  $O(e^{-cm v^2}+m^{-2})$ for $|v|\le\pi$ with an absolute
  positive constant in the exponent. The circle can be used
  for every h since the proof before extraction only needs
  $|r-1|\le6m^{-\eta}$. Undoing the normalization gives
  $((1+r)/2)^m r^{-h}$ as displayed. At bounded m use the
  uniform boundedness of the finite rows.

For each start take m to be the **first** maximum date of
$D_i$ on $0\le i\le n$. Put
$$
 j=n-m,\qquad z=T^m x,\qquad h=q_m(x),\qquad u=q_j(z).
$$
The prefix is strict and the suffix satisfies
$$
            z\in E_j=\{v\ge1:q_i(v)\ge\beta i,\ 0\le i\le j\}.
$$
Conversely these two requirements specify the cut uniquely.
For fixed j,h define
$$
      Y_h=X/R(m,h)=3^{h-m/2+a j+cd}.
$$
Use $1/X$ in place of $1/\lfloor X\rfloor$ until the end,
a relative error $O(1/X)$. The exact sum for P with that
normalization consists of
$$
      \frac{1}{Y_h}\,
      B_{m,h}\big(z,[z-Y_h,\infty)\big)
   \quad (z\in E_j,\quad 0\le j\le n,\quad h+u\ge k).             \tag{5}
$$
Necessarily $z\le Y_h+C_0$. If $j\ge2$ we also have
$z>2$ since neither member of the standard pair belongs to $E_j$.
Here the strict prefix is simple. A repetition would give a
full extra lap as a suffix of that prefix, of odd fraction
$>.59$ by [WINDOW §1](../renewal/WINDOW.md). The simple-path
bound there implies
$$
          x/R(m,h)\ge e^{-9} z,\qquad z\le e^9 Y_h
                             \quad(j\ge2).                       \tag{6}
$$
The first inequality holds for any strict prefix ending above
two. In particular $\Lambda_z$ for such z is supported on
$[0,(1-e^{-9})z]$.

## 3. The fair contribution

Fix j and u. Put $p_{j,u}$ equal to the probability of the
condition defining $E_j$ and grade u for j independent fair
bits. Write $\ell$ for the probability that the fair walk
$D_i$ stays strictly positive at every positive time. Then
$$
 \frac1V\sum_{\substack{z\le V\\z\in E_j,\ q_j(z)=u}} A(z)
                         \longrightarrow \ell p_{j,u}.
$$
Indeed $A(z)$ is a uniform limit of the finite row sums
of [TAO §4](../harmonic/TAO.md), periodic with powers of
three as periods. Their means converge to $\ell$ by reversing
the fair steps. The condition on z is periodic modulo $2^j$
with proportion $p_{j,u}$ by the parity bijection, giving the
assertion by coprimality.

Fix also $K>0$. For $k\le q=h+u\le k+Kn/d$ we have
$Y_h\to\infty$ uniformly, since
$$
                   Y_h=3^{q-k+(1+c)d+\alpha j-u}.
$$
Thus at each such q the total in (5) for j,u equals
$\pi_n(q)(\ell p_{j,u}+o(1))$, uniformly. The displacement
restriction changes the sum over $z\le Y_h$ by at most $O(1)$
extra sites, (3) applies and $\pi_m(q-u)/\pi_n(q)\to1$
by the binomial formula with j fixed.

We justify the sum over all q and j. For $Y\ge1$,
$$
     \#\{z\le Y+C_0:z\in E_j\}
                \ll Y \exp\{-c_1\min(j,\log Y)\}                 \tag{7}
$$
with $c_1>0$. Use the grade condition at
$i=\min(j,\lfloor\log_2 Y\rfloor)$ and count full binary
periods plus at most one more by the fair binomial tail.
Fix $\delta=a(\log3)/2$. We claim that the range
$Y_h\ge e^{\delta j}$ in (5) has total
$$
                              (1+o(1))P_0 .                        \tag{8}
$$
For the upper bounds put $t=\log(k/(n-k))\asymp d/n$.
By Stirling at the tilted mean and the adjacent binomial ratios,
$$
  n^{-1/2}\exp\{n\log\cosh(t/2)-td\}\asymp\pi_n(k),
               \qquad P_0\asymp \pi_n(k)/t .
$$
For the second comparison the first $\lfloor1/t\rfloor$
ratios have product bounded below, since $nt^2\to\infty$,
and every ratio is at most $e^{-t}$. In (4) use
$h-m/2=d+q-k+j/2-u$. For fixed j,u,q in the indicated
range, (4), (5) and (7) bound the contribution by
$$
        \ll \pi_n(k)\sqrt{n/(1+m)}
               \exp\{-t(q-k)+tj/2-c_2j\}
$$
for some $c_2>0$. There are at most $j+1$ choices of u.
The square root is bounded for $j\le n/2$ and at most
$\sqrt n$ otherwise. Thus the total for $j>J$ is
$O(e^{-c_3J}P_0)$ with $c_3>0$, and the total for
$q>k+Kn/d$ is $O(e^{-c_4K}P_0)$ with $c_4>0$.
The analogous binomial tail beyond this last cutoff is
also negligible as $K\to\infty$.

It remains to use $\ell\sum_{j,u}p_{j,u}=1$. Indeed the
same first-maximum cut for a fair walk of length n gives
$1=\sum_{j=0}^n\ell_{n-j}\sum_u p_{j,u}$, where $\ell_m$
is the survival probability through m, by reversal of
the prefix. Now $\sum_u p_{j,u}$ decreases at least
exponentially by the bound at the last date. Dominated
convergence proves the identity. Sending J and K to
infinity proves (8).

## 4. Which late cuts can still contribute?

Choose a constant C sufficiently large in terms of c.
In the rest of (5), where $Y_h<e^{\delta j}$,
$$
                    h-m/2<-aj/2-cd .
$$
For $j>Cd$ use (4) with $t=-d/n$ and
$\log\cosh(v)\le v^2/2$. The exponent is at most
$(1/8-c-aC/2)b$. Take C large enough to make it less
than $-5b$. By (6) the number of possible z divided by
$Y_h$ is bounded, so even after summing $O(n^2)$ labels
the total is $o(P_0)$, since $b/\log n\to\infty$.

For $j\le Cd$ the remaining range implies
$$
  (1+c)d+\alpha j-u\ \le\ \log_3 Y_h\ <\ aj/2,
                       \qquad j\gg_c d.                          \tag{9}
$$
In particular (6) again applies. Define the set
$$
 \begin{split}
 \mathcal A=\{(j,z):\ &0\le j\le Cd,\quad z\in E_j,\quad
                              3\nmid z,\quad\\
                    &W=W(j,z)=\max(z,3^{(1+c)d+\alpha j-q_j(z)})
                                                \le e^{Bb}\},
 \end{split}
$$
where B is a sufficiently large constant. The relevant h obey
$h\ge m/2-aj-cd-9/\log3$, by (6), hence are positive.
A multiple of three cannot contribute. Outside $\mathcal A$
we have $Y_h>e^{Bb-9}$, again by (6) and the grade threshold.
So (7) and (4) at zero give at most
$O(n^2\exp(-c_1(Bb-9)))$ in total, since $\log Y_h<j$.
This is $o(P_0)$ for sufficiently large B.

Thus only $\mathcal A$ remains. Every one of its pairs has
$j\gg_c d$, since $q_j(z)\le j$ and $b=o(d)$. One can
include **all** the h for these pairs in the remaining
sum, even those with $Y_h\ge e^{\delta j}$. The double count
is $o(P_0)$ by the exponential j tail in the proof of (8).

## 5. A positive sum over short trajectories

For each pair in $\mathcal A$ write $u=q_j(z)$ and put
$$
 \begin{split}
 h_*&=\lceil m/2-aj-cd+\log_3 W\rceil,\\
 S(j,z)&=\sum_{h\in\mathbb Z,\ h\ge k-u}
        \frac{\Lambda_z([z-Y_h,\infty))}{Y_h}.
 \end{split}
$$
Then $W\le Y_{h_*}<3W$, $h_*\ge k-u$, and
$$
           S(j,z)\asymp W^{-1}.
$$
Indeed the full mass $A(z)\gg1$ contributes at $h_*$.
The summands vanish for $Y_h<e^{-9}z$ by the support
condition, so a geometric sum gives the upper bound.
Here $j\ge2$ and $z>2$ throughout for large n.

The precise result underlying (1) and (2) is
$$
 \boxed{\displaystyle
 P=(1+o(1))\left(P_0+
         \sum_{(j,z)\in\mathcal A}\pi_{n-j}(h_*) S(j,z)\right).}   \tag{10}
$$
To prove it, $m\sim n$ and $|h_*-m/2|=O_c(d)$ uniformly,
with the chosen constants B,C fixed. For $h=h_*+i$ with
bounded i, (3) applies, and $\pi_m(h)/\pi_m(h_*)=1+o(1)$.
There are no contributions for $i$ below an absolute
negative constant by (6) and $Y_h\ge3^{(1+c)d+\alpha j-u}$.
For $i\ge0$, (4) at $t=\log(h_* /(m-h_*))=O_c(d/n)$ and
Stirling bound the true summands in (5) by
$$
               \ll \frac{\pi_m(h_*)}{W}\,(e^{|t|}/3)^i.
$$
Thus the truncation to bounded i has a uniformly vanishing
relative tail as the bound grows. The same holds for S,
and $h_*$ is far from the grade endpoints. This proves the
claimed asymptotic on each pair with uniform relative error.
Combining §§3–4 gives (10).

## 6. Extracting the growth rate

On $\mathcal A$ we have
$$
 \begin{split}
 \pi_{n-j}(h_*)&=\exp\{-2b(c+a j/d)^2+o(b)\},\\
 q_j(z)-\alpha j&\ge (1+c)d-O(b).
 \end{split}                                                       \tag{11}
$$
The first line is Stirling with $h_*-m/2=-aj-cd+O(b)$,
uniformly since $d=o(n)$ and $\log n=o(b)$. The second
follows from $W\le e^{Bb}$. The total of $1/W$ over all
pairs is polynomially bounded by the harmonic sum at each j.
Thus if $c>3-4\alpha$, the bound $q_j(z)\le j$ gives
$$
  c+a j/d\ \ge\ c+a(1+c)/(1-\alpha)-o(1)>1
$$
with a fixed margin, proving (1) by (10).

More generally $q_j(z)-\alpha j\le\log_3 T^j z$ by the
positive additive terms. For any $\tau'>\tau=2-1/\kappa$
less than one, $\log z\le Bb<j^{\tau'}$ eventually since
$j\gg_c d$ and $b\sim d^\tau$. Therefore the second line
of (11) implies
$$
             (1+c)d\le (L(\tau')+o(1))j .
$$
If $L(\tau')=0$ the set is eventually empty. Otherwise,
minimizing $(c+a j/d)^2$ over the allowed range and then
taking $\tau'\downarrow\tau$ proves the first inequality
of (2). The proof also gives **relative agreement**
$P=(1+o(1))P_0$ whenever
$c>(L(\tau+)-a)/(L(\tau+)+a)$.

For the converse fix $0<\tau'<\tau$ and $0<v<L(\tau')$.
There exist arbitrarily large J and $w\le\exp(J^{\tau'})$
with $\log_3 T^Jw>vJ$. We may take the first time this
endpoint is reached in place of J while retaining $vJ$
as the lower bound. The resulting simple path has length
comparable with J since no step multiplies $x+1$ by more
than $3/2$. Remove the initial steps up to and including
the first odd departure, costing $O(1+\log w)=o(J)$ steps.
The new start and all later states are units modulo three.
Cut this shortened path at the first maximum of its own D,
leaving j final steps from z. Then $z\in E_j$ and
$\log z=O(1+J^{\tau'})$ since the removed strict prefix
has bounded displacement and inverse multiplier at least one.
The last path is simple, so by WINDOW
$$
       q_j(z)-\alpha j\ge vJ-O(1+J^{\tau'}),\qquad j\asymp J.
$$
For any $0<v'<v$ this is at least $v'j$ for large J.

If $H_c(v')=1$ the desired upper rate bound follows already
from $P\ge(1-o(1))P_0$. Otherwise let
$$
                 r=\max((1+c)/v',-c/a).
$$
It is positive and $(c+ar)^2=H_c(v')<1$, so
$r<(1-c)/a$. Increase the original C if needed so this
whole range is included. Choose even n with $d=j/r+O(1)$,
possible since the increments of $n^\kappa$ tend to zero.
Then
$$
       (1+c)d+\alpha j-q_j(z)\le O(1),\qquad \log W=o(b)
$$
because $\tau'<\tau$. Thus $(j,z)\in\mathcal A$.
This one term of (10) has size at least
$\exp(-2bH_c(v')+o(b))$ by (11). Taking $v'\uparrow L(\tau')$
and then $\tau'\uparrow\tau$ proves the other inequality
of (2), with the zero case supplied by the fair lower bound.

In particular any fixed orbit with positive upper exponential
growth gives a large-deviation excess at some $c>-1$. The
converse only requires fast segments from small varying starts.
The argument does not rule either out, and it gives no test
for a bounded nonstandard cycle.
