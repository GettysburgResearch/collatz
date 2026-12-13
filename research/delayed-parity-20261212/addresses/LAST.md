# Last visits over all time, entropy and collisions

**PROPOSED written theorem.** Use [EXITS](EXITS.md) and
its dependencies. For the assertions involving labels use also
the component laws and fixed progression case of
[APPLICATIONS](../slopes/APPLICATIONS.md) and
[CURVES](../slopes/CURVES.md). As there, $C(x)$ is the
component under eventual meeting at possibly different dates.
Let $d_C$ denote its ordinary density and put
$$
             e=\sum_{C\ \mathrm{escaping}}d_C .
$$
All components have positive densities with total one. We
do not know whether e vanishes.

Take the **actual last visit** to $I_Y=[Y,2Y)$ for a
positive integer x. Write $J_Y(x)$ for its value, or
$\partial$ if there is no such last visit. Let $p_Y$ be its
law with the same convention $X\to\infty$ first as in EXITS.
The law exists since for any $y\in I_Y$
$$
   p_Y(y)=\delta_y\ \mathbf1_{\{T^iy\notin I_Y\ \forall i\ge1\}} .
                                                                    \tag{1}
$$
The cemetery probability tends to zero. Indeed for starts
above the interval an orbit not entering it cannot get below
Y, by halving. Such starts have probability $O(Y^{-0.03})$
by FLOOR. Infinitely many visits mean a cycle in contact
with the interval. A finite list of bounded components
misses this possibility for all large Y, and the omitted
bounded components can have arbitrarily small total density.

## 1. Two parts of the law

* Conditional on **each fixed bounded component**, (2)
  of EXITS holds unchanged for this actual last visit.
  In particular $\nu J_Y\,p_Y(J_Y)$ converges in law
  to $D(Z)$ with Z distributed as $D\,dm$, an almost
  surely finite positive random variable.
* For **each fixed escaping component** C there is a
  state $a_C(Y)$ in the octave for all sufficiently large Y,
  such that $p_Y(a_C(Y))\to d_C$. This captures asymptotically
  the entire component. This state is odd and its next
  step reaches $[2Y,\infty)$. Hence $\nu J_Y\,p_Y(J_Y)$
  tends to infinity in probability on C. Every bounded
  component on the first bullet has even last state once its
  cycle is below Y.

Thus the unconditional law of the normalized amplitude on
$[0,\infty]$ has just one extra atom, of size e at infinity,
besides the first law with weight $1-e$. The odd last state
has probability tending to e.

For the entropy in nats and every fixed real $s>1$ we get
$$
 \boxed{\displaystyle
    \frac{H(p_Y)}{\log Y}\longrightarrow 1-e,\qquad
   \sum_{y\in I_Y}p_Y(y)^s\longrightarrow
                 \sum_{C\ \mathrm{escaping}} d_C^s.}              \tag{2}
$$
In particular two independent starts with the same last
state have limiting probability exactly the squared masses
of the escapes added up. The entire list of escaping
densities with multiplicity can be recovered from the
limits for integer $s\ge2$, since they determine the moments
of $\sum_C d_C^2\delta_{d_C}$ over the escaping C on $[0,1]$.
None of these tests would rule out an extra bounded component.

## 2. Why later returns can be ignored on bounded components

First attach $C(y)$ to the stopped law EXITS (2). The
joint limit is its product with the ordinary component
law. Here are details since mere marginal information
would be insufficient. Test fixed parity and trit
cylinders and position intervals, and first cap the weights
at a fixed large level. The weak quadratic bound in EXITS §2
controls the cost uniformly as the level increases. One
can replace the local no-return condition up to h in
EXITS (4) by the corresponding condition up to any fixed
$H\le h$, with a loss tending to zero as H grows. Indeed
drop the component restriction in bounding this difference
in the model sums. The calculation in EXITS §4 gives the
difference of the two finite walk masses, up to $o(1)$.
They have a common limit as H and h grow.

Likewise replace the amplitude and the capped weight in
the model sums by the functions of a **fixed** number j
of trits obtained by using $U_j$ in place of $U_k$.
Their difference in mean is small as j grows. On Haar
inputs $U_i\to D$ in $L^1$ by the relative estimates and
weak quadratic tail, and comparison of the two finite
functions on the octave is bounded by twice their Haar
difference for $k\ge j$. For a bounded continuous amplitude
test use truncation and uniform continuity. The remaining
conditions are fixed residue classes modulo $2^H3^j$
on intervals of macroscopic length, up to negligible
endpoints. On each class CURVES (3) with a single affine
input gives ordinary frequency $d_C$. Consequently the
component factors out. The selected state has the same
component as the original start. The argument works for
a fixed component, then jointly for all by truncating
the component list.

To compare this stopped selection with the full one,
fix a large B. The number of integer sites y in the octave
with a visit to $I_Y$ after date h **before** reaching
$[1,B]$ is
$$
                \ll Y(Y^{-1/10000}+ B^{-0.003}) .                 \tag{3}
$$
Use exactly the record argument in EXITS §3. The last
record z preceding this late visit now lies above B.
For $z>M$ the same estimate applies. At $B<z\le M$,
to return to the octave takes at least
$\log((Y+1)/(z+1))/\log(3/2)$ steps from z. This is
at least $\lfloor(\log_2 z)/2\rfloor$ for large Y.
Count such roots in each dyadic range of z as in SAMPLE
(3) and use the bound $O(Y/z)$ for record multiplicity.
The geometric sum gives (3).

After a visit to $[1,B]$ in a bounded component the whole
future lies below Y for all sufficiently large Y. Indeed
there are finitely many bounded orbits starting at or below B.
If the stopped selection differs from the true one, besides
its failure event there must be a later visit to the octave
after hitting $[1,M]$. This takes more than h steps from
the stopped selection by halving. By (3) and EXITS (3)
the probability of a difference on bounded components
therefore tends to zero, first taking Y large and then
B large. This proves the first bullet. The proof does
not give a power rate for true last visits.

## 3. The part leaving upwards and the entropy computation

Fix one reference start in each escaping C. Its trajectory
tends to infinity by injectivity along a simple path.
Because an upward step cannot skip the entire octave,
it has a last state $a_C(Y)$ there for large Y. This is
an odd state stepping above the octave. Every individual
start in C shares a tail with this trajectory. To pass to
densities, for each fixed B all the starts at most B
in C share the reference trajectory by a common finite
point of that trajectory. For large Y any start reaching
one of them will therefore hit $a_C(Y)$. The remaining
starts in C have minimum bigger than B with probability
$O(B^{-0.03})$ by FLOOR. This proves the second bullet.

Under $J_Y\sim p_Y$, the random variable
$-\log p_Y(J_Y)/\log Y$ tends in law to one with probability
$1-e$ and zero with probability e, by the bullets and
truncation of the component list. These variables are
uniformly integrable as $Y\to\infty$. For example all
atoms of mass smaller than $Y^{-K}$ together contribute
at most $(Y+2)K Y^{-K}$ to the normalized entropy for
$K\ge2$ and large Y. The first assertion in (2) follows.
The second follows by taking expectations of
$p_Y(J_Y)^{s-1}\mathbf1_{J_Y\ne\partial}$, bounded by one.
