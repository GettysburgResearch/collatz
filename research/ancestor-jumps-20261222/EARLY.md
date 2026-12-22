# Effective mixing with a short early block

**PROPOSED.** This supplies the digit estimate needed in
[the effective transfer](TRANSFER.md). It borrows the pair switch and
the timing test of [PR 248, Phase §§2,4][phase]. There are two changes.
We put the switches at sublinear dates and use Yu's theorem to make a
center expire. One test per scale then suffices. We do not use the
Subspace Theorem or a long list of simultaneous linear forms.

## 1. Claim

Take independent Bernoulli letters of fixed parameter $p\in(0,1)$ in a
word $w$ of length $n$. Write $q=q(w)$, $D=D(w)$ as in [Walk](WALK.md).
Let $X\in[0,2^n)$ be its unique binary launch for the shortcut map.
Fix $0<a<b<1$. Inside $[n^a,n^b]$ pair adjacent letters at even
starting dates, leaving any unmatched endpoints visible. Let $Z$ keep
everything except orientations of mixed pairs in this band, retaining
every pair sum. Given $Z$, a test $E$ may require any subset of the
two orientations separately at each mixed pair, and any test of $Z$.

For nonnegative $k,l,K$ with $2^{k+l} 3^K\le n^A$ for fixed $A$, put
$V=(\lfloor 2^k X/2^n\rfloor,T^n X\bmod 2^l,X\bmod3^K)$ and $m=2^{k+l}3^K$. For every
fixed $D_0>0$,
$$
 \sum_z\max_v\left|m\Pr(E,Z=z,V=v)-\Pr(E,Z=z)\right|
                         \ll_{a,b,p,A,D_0} n^{-D_0}.              \tag{1}
$$
All constants can be taken effective. This is a polynomial number
of cells. The stronger **linear** digit budget of [Phase][phase] is
outside this proof.

## 2. Phase and active dates

Let $[\,\cdot\,]_M$ denote least nonnegative residues, and put
$$
               \theta=\frac{[2^{-(n+l)}D]_{3^{q+K}}}{3^{q+K}}.
$$
For any nonzero integer frequency $|h|\le n^B$ with $B$ fixed, we
bound the average conditional modulus of the restricted Fourier
coefficient $\mathbb E[\mathbf1_E e^{2\pi i h\theta}\mid Z]$.
Index the pairs by their starting position $2i$. Set
$$
 a_i=n+l-2i,\quad b_i=1+K+Q_{2i},\quad
 g_i=[h2^{-a_i}]_{3^{b_i}}^{\rm centered},\quad U_i=2^{a_i}g_i
$$
where $Q_l$ counts ones before position $l$. The change in $h\theta$
from 10 to 01 is $g_i/3^{b_i}$ modulo one. The count $b_i$ is known
before the pair sum at $i$. Call $i$ active if $|g_i|>3^{b_i}/14$.
A mixed active pair contributes at most $\eta=\cos(\pi/14)<1$ in
modulus after averaging its two orders. A forced order contributes
only $1/2$ to the unnormalized average. Conditional independence
therefore bounds the modulus by $\eta^{N_*}$ with $N_*$ the number
of active mixed pairs. We now average over **unrestricted** pair sums.

At consecutive inactive dates the centers $U_i$ agree. Indeed
$g_{i+1}-4g_i$ is divisible by $3^{b_i}$ and has magnitude at most
$(9+4)3^{b_i}/14$. We will use throughout
$$
       2^{a_i}\mid U_i,\qquad 3^{b_i}\mid U_i-h,\qquad
                           |U_i|<2^{a_i}3^{b_i}/2.              \tag{2}
$$

## 3. One scale and an effective end to a center

Use pair indices in an interval $[R,\lfloor R(\log n)^4\rfloor]$
lying in the band, where $R\ge n^a$ and logs here are natural.
All estimates on this interval are uniform conditional on the
history before $R$. Require every interval within the scale of at
least $(\log n)^2$ pairs to contain at least $p$ times its length
in ones. Failure has probability $O(n^2\exp(-c_p(\log n)^2))$ by
binomial concentration.

At any date $d\in[2R,3R]$ we then have $pR\le b_d\le 7R$ for large
$n$, including the outside count. Thus $U=U_d$ is nonzero, $U\ne h$,
and $v_3(g_d)=v_3(h)$. We have
$$
                         B_*:=v_3(U-h)\ll R\log n.               \tag{3}
$$
Indeed apply [Yu, Acta Arith. 89 (1999), Theorem 1, pp. 337–339][yu]
to $2^{a_d}(g_d/h)-1$ over $\mathbb Q$ at 3, with two rational
3-adic units $2,g_d/h$ and exponents $a_d,1$. The field condition
(1.2) holds since $3\equiv3\bmod4$. The form is nonzero since
$2^{a_d}>|h|$. The two modified heights are $O(1),O(R)$ by (2),
and the exponent bound in Yu (1.8) can be $2n+3$. Add
$v_3(h)=O_B(\log n)$. In particular the last occurrence of $U$
within this scale must be before its midpoint by regularity. This
bound also applies across arbitrarily many returns to the same center.

Choose $D_*=\lfloor\delta\sqrt{\log n}\rfloor$,
$F=\exp(\delta\sqrt{\log n})$ with $\delta>0$ so small that
$(2F)^{2D_*+3}\le R^{1/10}$ for large $n$. Suppose at most $D_*$
active dates occur. Then there are at most $2D_*+1$ constant runs.
At least one intersection of a run with $[2R,3R]$ has length
$\ge R^{3/4}$. Take $d$ the first index of this intersection.
It is one of the first $2D_*+1$ run starts counted from $2R$,
including $2R$ itself. Let $x$ be the last occurrence of $U_d$
in the scale. Then $B_*-b_d\ge c_p R^{3/4}$.

After $x$, some run beginning at $y=x+w$ has length at least $Fw$
and $1\le w\le R^{1/10}$. Indeed starting with distance one, each
failure multiplies distance by less than $1+F$. The available runs
would otherwise end before the scale does. Its center $V$ differs
from $U$. Put $W$ the least power of two at least $w$. From (2),
$$
     2^{a_y}3^{b_x}\mid V-U,\qquad
              0<|V-U|\le 2^{a_y}3^{b_x}9^w .
$$
In particular $v_3(V-U)\le b_x+2w$. Regularity keeps $V$ congruent
to $h$ through at least $b_x+p(Fw-1)$ trits by the run's last date.
Consequently $B_*=v_3(V-U)$ and, with $M=\lfloor pFW/1000\rfloor$,
$$
 \begin{gathered}
 b_x\in[B_*-2W,B_*],\qquad V\equiv h\pmod {3^{B_*+100M}},\\
 2^{a_y}3^{B_*}\mid V-U,\qquad
              0<|V-U|\le 2^{a_y}3^{B_*}9^W,\qquad
                   B_*-b_d>M^2 .                               \tag{4}
 \end{gathered}
$$
The last inequality uses $W\le2R^{1/10}$ and $F=R^{o(1)}$.
No run length or last occurrence is assumed predictable.

## 4. Testing the timing

Fix in advance a run ordinal from $2R$ and one dyadic $W\le2R^{1/10}$.
The run start $d$ is a stopping time in the data known before a pair.
Require $d\le3R$, $U\ne0,h$, and $B_*-b_d>M^2$. Stop next at the
first $\tau\ge d$ with $b_\tau\ge B_*-M^2$. Missing stops count as
failure. Then $b_\tau$ is within one of that threshold and the
subsequent increments are fresh. We bound the probability of existence
of $x,y,V$ satisfying (4), with $1\le y-x\le W$ inside the scale.
The test permits hypothetical integers $V$ and does not need to see
a future run.

Except at cost $O_p(\exp(-c_p(\log n)^2))$, every possible $x$
lies within $M\log n+2$ of $\tau+M^2/(2p)$. Use monotonicity and
binomial tails at the two extremes, continuing the independent stream
if necessary. Here $W/M=O_p(1/F)$ and $M\gg_p F$.
Split this range into $O(\log n)$ intervals of length at most $M$.
In each, all solutions of the arithmetic conditions in (4), even
without the $b_x$ constraint, give the same $V$. For two solutions
their difference is divisible by $2^{\min(a_y,a_{y'})}3^{B_*+100M}$
and smaller in magnitude, by $2\cdot4^{M+2W}9^W<3^{100M}$.
With $V$ fixed, $a_y\le v_2(V-U)\le a_y+4W$ by (4), putting the
possible $x$ in a set of diameter $O(W)$.

Choose one arithmetic representative per nonempty interval at $\tau$.
Success requires its count to be within $O(W)$ of $B_*$ since a pair
adds at most two. The maximal binomial atom at each such deterministic
offset of order $M^2$ is $O_p(1/M)$. Hence the probability for this
ordinal and $W$ is $O_p((\log n)/F)$ plus the tail error. The union
over $O((1+D_*)\log n)$ choices and regularity failure gives
$$
  \Pr(\text{at most }D_*\text{ active dates on the scale}
                    \mid\text{prior history})\ll e^{-c\sqrt{\log n}}.
$$

On the other event the first $D_*$ active dates cost at most
$(1-2p(1-p)(1-\eta))^{D_*}$ in expected orientation factors.
For this predictable sampling argument, extend beyond the scale with
fresh pairs declared active to complete the list if necessary, then
drop the indicator of completion inside the scale for this upper bound.
Thus the conditional expected product on a scale is at most
$\exp(-c'\sqrt{\log n})$ for large $n$.

## 5. From products to labels

Take $\gg_{a,b}\log n/\log\log n$ disjoint scales by increasing $R$
from $\lceil n^a\rceil$ by a factor $(\log n)^5$ each time while the
scale fits. Iterating conditional expectations gives a bound
$\exp(-c(\log n)^{3/2}/\log\log n)$ for the mean modulus at each
specified frequency. The restricted law conditional on $Z$ is a
subprobability measure. The Erdős–Turán interval inequality, by
normalizing if nonzero and multiplying back, therefore gives
$$
 \mathbb E\sup_I
 \big|\Pr(E,\theta\in I\mid Z)-|I|\Pr(E\mid Z)\big|
                              \ll_{D_1} n^{-D_1}
$$
for every fixed $D_1$, taking $B>D_1+2$. The supremum ranges over
circular intervals. Constants may depend on $A,D_1,a,b,p$.

Finally, writing $Y=T^n X$, we have
$$
 2^l3^K\theta=X/2^n+d+R(w)/2^n,\quad
 d\equiv-2^{-n}X\pmod{3^K},\quad d\equiv-3^{-q}Y\pmod{2^l}.
$$
Indeed $2^{n+l}[2^{-(n+l)}D]_{3^{q+K}}=D+3^{q+K}J$ for some integer
$J$. Thus $d=(3^KJ-X)/2^n$ is integral by the endpoint equation,
which also gives $2^l[2^{-(n+l)}D]_{3^{q+K}}=Y+3^q d$.
At fixed count the label specifies one cell of length $1/m$ for
$(X/2^n+d)/(2^l3^K)$ modulo one, and conversely. Since the $r$th
one lies at position at most $n-q+r-1$, $R(w)/2^n\le2^{-q}$.
The case $q<pn/2$ has exponentially small probability. Enlarge and
shrink the cells by $2^{-pn/2}$ on the remaining records. The interval bound with
$D_1>D_0+A+1$ proves (1).

[phase]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/survive/PHASE.md
[yu]: https://doi.org/10.4064/aa-89-4-337-378
