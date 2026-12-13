# One stationary trit depth, one annulus of ratio four thirds

**PROPOSED written theorem.** Keep **one** density $D_J$ of
[SHIFT](SHIFT.md), with $s=(R-Z)/3^J\bmod1$. Put
$$
   \lambda=\log_2(4/3),\qquad \nu=\tfrac12\ln(4/3),\qquad
   \kappa=2-\log_2(10/3).
$$
Let $n=2J-l$ for any real l with $l\to\infty$ and
$\kappa J-l\to\infty$. Then
$$
 \boxed{\displaystyle
   \frac1{\ln(4/3)}\int_{2^{-n}}^{(4/3)2^{-n}}
             (D_J(-s)-D_J(s))\,\frac{ds}{s}
                           \ \longrightarrow\ d_1 .}             \tag{1}
$$
Here $d_1$ is the natural density of positive ordinary starts
reaching one. A lower bound $1-o(1)$ on this fixed-ratio band
along any such sequence would prove the conjecture. We do
not obtain the sharp lower bound.

In fact the positive-side density on the band satisfies
$$
               D_J(s)= D_J(0)-w_1+o(1)                               \tag{2}
$$
uniformly, with $D_J(0)$ the Jth weighted gap in TORSION
and $w_1$ the stationary success probability in
[ASYMMETRY](ASYMMETRY.md). Thus the same limit in (1) results
if $D_J(s)$ in the integral is replaced by $D_J(0)-w_1$.
The sign convention in (1) is essential.

We use the inputs of ASYMMETRY, including its local modulus
(2) and clock estimate (7), together with [LOCAL](LOCAL.md)
and [BINS](BINS.md) for the ordinary correction measure.
The fixed ratio appears here from the variation of the
initial real coordinate at **one** trit depth, with no
averaging over depths or over choices of n.

## 1. The correction law at a fixed number of odd departures

For every successful positive integer x let t be its first
hitting time of one, r its number of odd departures up to
that hit, and set
$$
     D(x)=t-2r,\qquad U(x)=3^r2^{-t}x,\qquad
                \log_2 x-D(x)=\lambda r+\log_2 U(x).            \tag{3}
$$
These are the clock difference and the simple-path correction
of ASYMMETRY and LOCAL. In particular $c_*\le U(x)\le1$ for
an absolute constant. Use $\sigma$ for the correction law in
LOCAL for $P=\{1\}$ restricted to the hitting label. It
has mass $d_1$ and is atomless by BINS. We need the following
fixed-r statement, with $r(x)$ the count in (3):
$$
      M_r=\sum_{x\text{ odd},\ x\to1,\ r(x)=r}
                     x^{-1}\delta_{U(x)}
                           \ \Longrightarrow\ \nu\sigma.        \tag{4}
$$

First, each mass is finite. Up to time t an inverse word
ending at 1 with r odd steps determines at most one start,
and that start has $1/x\le c_*^{-1}3^r 2^{-t}$. The sum
of $2^{-t}\binom tr$ converges for fixed r. Including also
even x gives exactly twice $M_r$ by doubling the odd starts
any number of times.

We claim that $M_r$ converges weakly. For $r\ge1$ an odd
predecessor of x with count $r+1$ is $(2x-1)/3$, available
precisely at $x\equiv2\pmod3$. Taking $r\ge1$ avoids the
spurious predecessor 1 as a new first arrival. Thus for
any sequence of tests $g_r$ with modulus and Lipschitz
constant bounded by one, the difference
$(M_{r+1}-M_r)(g_r)$ is the sum over all successful x with
$r(x)=r$ of
$$
 \frac{3\mathbf1_{x\equiv2\bmod3}-1}{2x}\,g_r(U(x))
                              + O(x^{-2}).                       \tag{5}
$$
Indeed the new correction equals $(1-1/(2x))U(x)$.
We may extend the test to the left by constant values.
Summed over r these differences are absolutely summable
**as differences of measures tested on the $g_r$**. To see
this, choose phases per r and initially sum over any finite
set of r. On $2^i\le x<2^{i+1}$ take $b=\lfloor i/4\rfloor$.
The hit cannot precede b; in fact it cannot occur at b for
large i. Thus success and the exact r are readable from
$(Q_b(x),T^b x)$. Also $U(x)$ is recovered from $U(T^bx)$
up to $O(2^{b-i})$ by dropping the first b factors, since
$T^a x\ge2^{-a}x$. Apply TAO (1) from ASYMMETRY on the
octave, using partial summation with $1/x$ (or using the
same comparison on each initial subinterval). The bound
is $O((1+i)^{-2})$ on this octave after increasing the
TAO exponent. For very short subintervals of length below
$2^{i/2}$ the trivial estimate suffices. Hence the sum over
all octaves is bounded uniformly in the finite set, phases
and tests. In particular the masses stay bounded and all
Lipschitz tests have limits. This proves weak convergence
on the compact correction interval.

To identify the limit consider the sum of the first R measures.
Up to $o(R)$ on any fixed bounded test, the restriction
$r(x)\le R$ can be replaced by $\log_2 x\le\lambda R$.
Here are details. For $x>2^{C R}$, $r(x)\le R$ implies
$t>C R$ by (3) and $U\le1$. Their total reciprocal weight
is at most
$$
          c_*^{-1}3^R\sum_{t>C R} 2^{-t}\sum_{r\le R}\binom tr,
$$
exponentially small for sufficiently large fixed C. Up to
$2^{C R}$ the exceptional points of ASYMMETRY (7) have
reciprocal mass $o(R)$, on summing the ordinary density
bound over octaves. Thus $|D(x)|\le\epsilon\log_2 x$
apart from that mass, for each fixed $\epsilon>0$.
By (3) a mismatch of the cutoffs now lies in
$|\log_2 x-\lambda R|\le C\epsilon R+O(1)$, of reciprocal
mass $O(1+\epsilon R)$. Let $\epsilon$ tend to zero.

By LOCAL, the logarithmic measure of successful x up to
$2^{\lambda R}$ on the product U is
$\lambda R(\ln2)\sigma+o(R)$ on continuous tests.
Restricting to odds halves this, by subtracting the even
measure which equals one half of that at half the cutoff.
This identifies the Cesàro limit and proves (4).

## 2. Which summands see the annulus?

For brevity let
$$
             g=\kappa J-l,\qquad s=2^{-n+u},\qquad 0\le u\le\lambda .
$$
For large J only positive odd y enter (4) of ASYMMETRY
on either side. Subtracting two consecutive depths there
gives
$$
         D_J(\pm s)=\sum_{y>0\ {\rm odd}}
             \sum_{L_{J-1}(y)<h\le L_J(y)} f(y\pm2^h s).         \tag{6}
$$
For unsuccessful y, and for successful y with $r(y)\ge J$,
all h in this sum satisfy
$$
              h-n+u\le\log_2 y-g+\lambda .
$$
Indeed $L_J(y)\le\log_2 y+(2-\kappa)J$ by the pre-hit
bound. The total error for these y on either side in
replacing $f(y\pm2^hs)$ by $f(y)$ is $o(1)$ uniformly in u.
For $2^hs\le1/2$ this follows from the summable modulus
ASYMMETRY (2) by grouping the displacements in dyadic
intervals. Each y occurs at most once per interval and
for fixed y all displacements tend to zero. For
$2^hs>1/2$ we have $y\gg2^g$, at most $O(1+\log y)$
terms per y and an $O(y^{-2})$ bound per term.

Every remaining y has precisely two dates,
$h=2J+D(y)-i$, $i=0,1$. The positive-side contribution
of these terms tends to zero uniformly in u by the
inverse-square envelope and $l\to\infty$ for each fixed y.
At $s=0$ they contribute $w_1+o(1)$. This proves (2).

## 3. A negative-side crossing

It remains to integrate the negative side for $r(y)<J$.
Put $z=U(y)$ and
$$
             b=2^{l-i-\lambda r(y)}/z .
$$
Then $2^h s=y b2^u$. For each i the required integral
before division by $\ln(4/3)$ is the sum over these y of
$$
  \int_0^\lambda f(y-yb2^u)(\ln2)\,du
       =\int_{y(1-2^\lambda b)}^{y(1-b)}
                            \frac{f(v)}{y-v}\,dv .                 \tag{7}
$$
Terms with $b\ge1$ vanish. Those with $2^\lambda b<1/2$
are $O(y^{-2})$ and contribute $o(1)$ by dominated
convergence, since every fixed y eventually has $b>1$.

In the remaining compact range of b, (7) is $O(1/y)$.
Away from $b=1$ and $2^\lambda b=1$, multiplying it by y
gives
$$
                      \mathbf1_{b<1<2^\lambda b}+o(1)             \tag{8}
$$
as $y\to\infty$, uniformly at each fixed positive separation
from these boundaries. This follows from $\int f=1$ and
the bound $y/(y-v)\le2^{1+\lambda}$ throughout (7).
Only a bounded number of $r=l/\lambda+O(1)$ are relevant
here. They tend to infinity, stay below J because
$\kappa<\lambda$, and the smallest y at those r tends to
infinity. By (4) and atomlessness of $\sigma$, the mass
within a shrinking fixed distance of either moving boundary
can be made arbitrarily small, uniformly for large r. This
follows from a finite partition into intervals of small
limiting mass. Thus after summation (7) may be replaced
by $y^{-1}$ times the indicator in (8), at cost $o(1)$.

For each fixed i, replacing $M_r$ by $\nu\sigma$ on the
resulting intervals is justified by the same uniform
convergence. For a given z in the support those intervals
test
$$
                 2^{l-i-\lambda r}<z<2^{l-i-\lambda(r-1)} .
$$
As r varies they tile the positive line except for endpoints,
which have zero mass. Thus each i contributes
$\nu\sigma([c_*,1])+o(1)=\nu d_1+o(1)$. The two terms add
to $2\nu d_1+o(1)$, proving (1).

## 4. The phase inside the annulus

In fact for every continuous $\lambda$-periodic test W the
same argument gives
$$
 \begin{aligned}
  &\frac1\lambda\int_0^\lambda W(u+l)
         \big(D_J(-2^{-n+u})-D_J(2^{-n+u})\big)\,du\\
  &\hspace{25mm}\longrightarrow
       \tfrac12\sum_{i=0}^1\int W(\log_2 z+i)\,d\sigma(z).
 \end{aligned}                                                     \tag{9}
$$
Indeed in (7), when $b<1<2^\lambda b$ away from the boundaries,
the mass in (8) is asymptotically at $u=-\log_2 b$.
This follows by first restricting v to a bounded set,
then using uniform continuity of W and the integrable tail.
At that u, $u+l=\lambda r(y)+\log_2 z+i$. The rest of
the proof of (1) is unchanged, with $2\nu=\lambda\ln2$
fixing the normalization. In particular (9) determines
the law of $\log_2 U$ modulo $\lambda$ on the ordinary
successful population. On the mth character its multiplier
is $(1+e^{2\pi i m/\lambda})/2$, nonzero for every integral
m by irrationality of $\lambda$.
