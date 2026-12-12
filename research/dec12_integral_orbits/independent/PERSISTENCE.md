# Counting ordinary starts that keep a positive imbalance forever

**PROPOSED written theorem.** Write $T(2x)=x$, $T(2x+1)=3x+2$,
$Q_t$ for the number of odd departures in t shortcuts and
$U_t=2Q_t-t$. Consider the set

$$
             \mathcal S=\{x\ge1:U_t(x)>0\text{ for every }t>0\}.
$$

This is an **infinite-time** condition on ordinary integers.
It includes many points reaching one, such as 27. The count
through X satisfies, with $\nu=\log2-\tfrac12\log3$,

$$
 \boxed{\displaystyle
   \#(\mathcal S\cap[1,X])
     =\sqrt{\frac{\nu}{2\pi}}\frac{X}{\sqrt{\log X}}
                            +O\left(\frac{X}{(\log X)^{3/2}}\right).}      \tag{1}
$$

A component means eventual meeting of positive forward trajectories,
allowing different dates. Let $\mathcal B$ be **any union** of
components and write $d(\mathcal B)$ for its ordinary natural
density. All such densities exist under the estimates used here.

* Sampling uniformly among $\mathcal S$ through X gives mass
  $d(\mathcal B)+o(1)$ to $\mathcal B$, uniformly over the unions.
  Thus a sample of density zero recovers the ordinary proportions.
* The component label, the first b trits of the source for
  $b\le B\log\log X$, and any fixed number of its first physical
  parities have an asymptotic product law in total variation.
  The component weights are ordinary densities, the trits are
  uniform, and a prescribed d-bit word p ($d>0$) has probability
  $2^{1-d}U_d(p)$ if every positive-date prefix has positive U,
  and zero otherwise.
* On a failure component, mark the first time t of the global
  maximum of $D_t=22t-35Q_t$, and put $k=U_t$, $z=T^t x$.
  Under the same sampling, conditional on **all** failures if
  there are any, or any fixed positive-mass union of them,
  $k/\sqrt{\log X/\nu}$ has the Rayleigh limit with density
  $r e^{-r^2/2}$ on $r>0$. The root z has the same limiting
  probabilities as in unrestricted ordinary counting within
  those failures, independently of this Rayleigh variable.
  The true clock satisfies
  $$
   \frac{t-\log X/\nu}{\sqrt{\log X/\nu}}
      -\frac{\log3}{2\nu}\frac{k}{\sqrt{\log X/\nu}}
                   \longrightarrow0
                  \quad\text{in probability}.                     \tag{2}
  $$

The inputs are [CATALAN §§1–4](CATALAN.md) and
[FIRST_PASSAGE §§1–2](FIRST_PASSAGE.md), including their stated
analytic dependencies. The increasing-depth input of WEAK_DESCENT
is unnecessary for (1)–(2). We use the strict cut from
[PR 231, RECORD_CONES](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md)
and include the two local counts needed to take their ratio.
The complementary word factorization is in
[WEAK_DESCENT](WEAK_DESCENT.md).

## 1. The total count by exclusion of finite first contacts

For m positive let $P_m(y)$ be the mass of primitive Dyck words
of length $2m$ ending at y, with each legal word weighted by
$a_m=(3/4)^m$. Primitive means that all interior heights are
strictly positive and the last height is zero. The Haar mean is
$p_m=C_{m-1}/4^m$ with C the Catalan numbers. We use
$$
  P_m(y)\ll p_m,\qquad
  |P_m(y)-P_m(y')|\ll_A p_m(1+b)^{-A}\quad(y\equiv y'\bmod3^b).
                                                                    \tag{3}
$$
To see the uniform **relative** variation, first consider the
Dyck mass $D_m(y)$ of CATALAN and divide by $d_m=C_m/4^m$.
In the killed-walk representation there, the signed sources
$E_y(r,l)$ agree through $r=b$ for those two endpoints.
At $b<r\le m$ the heat kernel carrying the source to height
zero at time $2m$ is bounded by $C(l+1)m^{-3/2}$ by reflection.
At $r>m$ use the trivial bound one. CATALAN (6) absorbs both
tails after division by $d_m\asymp(1+m)^{-3/2}$. Now
$P_m(y)=\tfrac12 K_{m-1}(2y)=\tfrac14 D_{m-1}(2y)+O_A(m^{-A})$
by CATALAN (2). When $b<m$ this error is sufficient, and at
$b\ge m$ the primitive mass is identical by ternary legality.
This proves (3).

Summing full trit periods after truncation to
$b=\lfloor\tfrac12\log_3 Y\rfloor$ yields, uniformly for $Y\ge1$,
$$
          \sum_{1\le y\le Y}P_m(y)
              =p_m Y+O_A\big(p_m Y(1+\log Y)^{-A}\big).             \tag{4}
$$
Indeed the normalized functions have uniformly bounded sup norms,
and at most one incomplete period costs $O(\sqrt Y)$.

A first weak contact with zero is either a single zero or a
primitive Dyck word. These possibilities are disjoint on the
source side. For a word of the latter kind,
$y=a_m x+\beta$ with $0\le\beta\le1-a_m$.
For $m\ge2$ its final two bits are zero, improving the upper bound
to $1-a_m-1/8$ by the last-odd summand in CATALAN §2.
Thus the number of these sources through X is
$$
        a_m^{-1}\sum_{y\le a_m X}P_m(y)+O(p_m/a_m).
$$
Only one additional integer y can occur. If $m\ge2$ and
$a_m X<1/8$ there is no contribution, by the improved intercept
bound. Put $M=\lfloor\log X/\log(4/3)\rfloor$. The endpoint
errors through $M+O(1)$ sum to $O(X M^{-3/2})$, using the
geometric weights and $p_m\ll m^{-3/2}$. The errors from (4)
through M sum to the same bound, since for $A\ge3$
$$
       \sum_{m=1}^M p_m(1+M-m)^{-A}\ll M^{-3/2}.
$$
The singleton zeros account for $\lfloor X/2\rfloor$ sources.
Since $\sum_{m\ge1}p_m=1/2$, what remains is
$$
          \#(\mathcal S\cap[1,X])
                 =X\sum_{m>M}p_m+O(XM^{-3/2}).
$$
By Stirling $p_m=(4\sqrt\pi)^{-1}m^{-3/2}+O(m^{-5/2})$,
giving (1). This argument counts the complement of a disjoint
family of **finite** words without assuming finite contact.

## 2. A marked local estimate for the cut

For a strict word ending at z require $D>0$ on every nonempty
physical suffix. Write $\ell=\tfrac12\log3$ and
$$
        H(t,k)=\nu t-\ell k,\qquad A=e^{-H(t,k)},\qquad
                  k=2Q_t-t.
$$
The intercept variable $\beta=z-Ax$ lies in $[0,C_0]$ with
$C_0<200$, and $H(t,k)\ge\gamma t$ for an absolute $\gamma>0$,
by FIRST_PASSAGE §1. For any test g on this compact interval
with sup and Lipschitz norms at most one let $B_z(k,t;g)$ be
the strict mass with weight $A g(\beta)$ and with every positive
physical prefix having strictly positive U. This is exactly
first hitting k at step t in reverse. In the free version
$L_z(t,(t+k)/2;g)$ drop the U restriction. For $t\ge1$ and
$k\equiv t\bmod2$ one has
$$
\begin{split}
 B_z(k,t;g)
   &=\sqrt{2/\pi}\,k t^{-3/2}e^{-k^2/(2t)}\Lambda_z(g)
       +O_J\left(t^{-3/2}(1+k/\sqrt t)^{-J}\right)\quad(k\ge1),\\
 L_z(t,(t+k)/2;g)
   &=\sqrt{2/\pi}\,t^{-1/2}e^{-k^2/(2t)}\Lambda_z(g)
       +O_J\left(t^{-1}(1+|k|/\sqrt t)^{-J}\right).
\end{split}                                                        \tag{5}
$$
Here $\Lambda_z$ is the positive finite measure defined by the
free row limit of FIRST_PASSAGE. A positive bounded functional on
Lipschitz tests extends to continuous functions by uniform
approximation, so the measure formulation is equivalent.

We give the error argument since clock sum-norm convergence alone
would be insufficient for a strip of bounded width. For the
unrestricted fair walk at step t the point kernel on the parity
lattice is
$$
 p^{\rm free}(t,k)=\sqrt{2/\pi}\,t^{-1/2}e^{-k^2/(2t)}
       +O_J(t^{-3/2}(1+|k|/\sqrt t)^{-J}).
$$
For example on $|k|\le t^{1/2+1/16}$ Stirling gives relative
error $O((1+(k/\sqrt t)^4)/t)$ after factoring the Gaussian,
and the complement follows from the binomial tail.
The hitting kernel at positive distance j is
$(j/t)p^{\rm free}(t,j)$, with the distance-zero law supported
at time zero. For a signed insertion at time $r\le t/2$
and the corresponding displacement $|j-k|\le r$, one may replace
its shifted kernel by the main kernel at $(t,k)$. The error
is bounded by
$$
       C_J (1+r)^{J+4}(1+|k|/\sqrt t)^{-J}
       \begin{cases}t^{-3/2}&\text{hitting},\\t^{-1}&\text{free}.
       \end{cases}
$$
This follows by differentiating the displayed Gaussians in
time and position, including the multiplier $j/t$ for hitting.
Use $1+|k|/\sqrt t\le(1+r)(1+|j|/\sqrt t)$ along the
position change with the analogous inequality at intermediate
points. The parity lattice matches because each step changes
the height by one.

Sum against the signed insertions of FIRST_PASSAGE (6).
Later insertion times $r>t/2$ cost an arbitrary power of $1/t$.
The sum of the free insertions is $\Lambda_z(g)$. For a target k
the hitting insertions agree with those free insertions up to
$r<k$, after changing the indices. Their summed discrepancy
is therefore $O_B((1+k)^{-B})$ for every B. Multiplication
by $k t^{-3/2} e^{-k^2/(2t)}$ gives an admissible error in
(5), also when k stays bounded. The arbitrary-power late
estimate applies directly for $|k|\le t$, and beyond that range
the Gaussian alone is negligible. All constants are independent
of z.

## 3. Natural counting on a fixed cone

For $z>400$ let $\mathcal A_z$ be all ordinary sources with a
strict path to z, including the empty path. If z is a terminal
root ($D_t(z)\le0$ at every positive date), the path is unique
since its endpoint is the **first** global D maximum. The root
then has strictly positive U at all positive dates. Consequently
an $x\in\mathcal A_z$ belongs to $\mathcal S$ exactly when
its strict path satisfies the first line of (5), also allowing
the empty path. Put
$$
                \lambda_z=\int\frac{z}{z-\beta}\,d\Lambda_z(\beta).
$$
We claim
$$
\begin{split}
 \frac{\#(\mathcal A_z\cap[1,X])}X&\longrightarrow
                          \frac{\lambda_z}{\nu z},\\
 \frac{\sqrt{\log X}}X
  \sum_{\substack{x\in\mathcal S\cap\mathcal A_z\\ x\le X}}
             f\left(\frac{k}{\sqrt{\log X/\nu}}\right)
    &\longrightarrow
       \frac{\lambda_z}{z\sqrt{2\pi\nu}}
               \int_0^\infty f(r)r e^{-r^2/2}\,dr                 \tag{6}
\end{split}
$$
for bounded continuous f, where k denotes the marked height.
We include bounds uniform in z for summation over the roots.

Put $Y=\log(X/z)$, $n=Y/\nu$ and $v=H(t,k)-Y$. The contribution
of a path to the count multiplied by $z/X$ is its mass times
$$
           e^v 1_{v\le-\log(1-\beta/z)}.                          \tag{7}
$$
For $Y\to\infty$ the free rows in $(\beta,k/\sqrt n,v)$
converge on compact sets to
$$
     d\Lambda_z(\beta)\,
            \frac{e^{-r^2/2}}{\nu\sqrt{2\pi}}\,dr\,dv ,
$$
and the hitting rows multiplied by $\sqrt n$ converge to
$$
      d\Lambda_z(\beta)\,
         1_{r>0}\frac{r e^{-r^2/2}}{\nu\sqrt{2\pi}}\,dr\,dv .
$$
Indeed on such sets $t=n+O(\sqrt n)$, and the errors of (5)
are negligible even after summing the $O(\sqrt n)$ pairs.
For each k the v-grid has step $2\nu$ and offset
$(\nu-\ell)k-Y$. The ratio
$(\nu-\ell)/(2\nu)=\log(2/3)/\log(4/3)$ is irrational by
unique factorization. The offsets are uniformly distributed
modulo the step on any increasing consecutive k range, uniformly
in the starting phase. For trigonometric polynomials this is
the finite geometric sum bound. Uniform approximation and
subdivision of $k/\sqrt n$ into fixed small intervals give the
claim for continuous compact tests. Products with a Lipschitz
test of $\beta$ suffice by approximation. The two limiting
measures give zero mass to the boundary in (7) since v has
Lebesgue measure there conditionally on $\beta$.

For the tails, all counted pairs have
$t\le(Y+\log 2)/\gamma$. The contribution of $H<Y/2$ costs at
most a polynomial in $(1+Y)$ times $e^{-Y/2}$ by the row bounds.
Otherwise $t\asymp Y$ since $H\le t\log2$. For each k the sum
of $e^v$ on $v\le\log 2$ is bounded. By (5) the sum over k
is thus bounded in the free case and $O(Y^{-1/2})$ for
hitting, with arbitrarily small relative-scale bounds for
$|k|>M\sqrt Y$ as $M\to\infty$ and for $v<-M$.
These estimates are uniform in z. Integration in (7) gives
$z/(z-\beta)$, proving (6). The same proof gives tightness
of v, which proves (2) on the cone by its definition.
For $Y$ in a bounded range use $Y\ge-\log2$ on any counted path
and the resulting bounded t. In particular the free count
divided by X is at most $C/z$ and the hitting count divided
by X is at most
$$
                \frac{C}{z\sqrt{1+\max(0,\log(X/z))}} .           \tag{8}
$$

## 4. Combining the cones

Every failing trajectory stays above 400, by the finite check
in [check_levels.py](check_levels.py). On such a trajectory
$$
 \log(T^t x/x)\le Q_t\log3-t\log2+t/1200 .
$$
Since $T^t x\ge1$ and $\gamma>0.0025$, the score D tends to
minus infinity. Conversely a terminal root cannot reach one
since the cycle $10$ gains nine units of D per lap. Every
failure therefore belongs to exactly one terminal cone by
the first-maximum cut, and every terminal cone consists of
failures. Each cone is contained in a single component.

The sum of $1/z$ over terminal roots above R is $O(R^{-c})$ for
some absolute $c>0$. On each dyadic interval $[Y,2Y)$ take the
first $\lfloor\frac12\log_2 Y\rfloor$ departures. The root
must have proportion of ones at least $22/35$, and the
binary parity bijection on full periods with the binomial
tail gives $O(Y^{1-c})$ such starts. The free bound after (8)
therefore proves existence of each desired density and the
formula given by summing $\lambda_z/(\nu z)$. This includes the
complementary component of one by subtraction from the total.
For the hitting count use (8) on $z\le\sqrt X$, now after
multiplication by $\sqrt{\log X}$. The larger roots cost
$O(\sqrt{\log X}\,X^{-c/2})$. Thus (6) sums with convergence
of the weights in sum norm over all failure roots.
This proves the component and Rayleigh assertions and allows
passage in (2). In particular restriction to the rare set
$\mathcal S$ incurs no loss of any positive-mass component.

## 5. Prefixes and trits

For $h\ge1$ let $F_h(X)$ count ordinary starts in
$\mathcal B$ through X with $\min_{t\ge0} U_t>-h$, and set
$F_0=0$. Write $S_{\mathcal B}(X)$ for the strict positive
count in $\mathcal B$. For every h the residue test at the
source is uniform with sum-norm error $O_A(X(1+\log X)^{-A})$
for $b\le B\log\log X$. Indeed membership is determined by
the terminal state, grade and minimum through
$t=\lfloor\log X\rfloor$, together with the actual future
from the terminal state. The component is also determined
there. Apply CATALAN (3) by duality with the bounded residue
tests. For simultaneous component labels apply the estimate
separately for each prescribed residue and sum over the
polynomially many individual residues, using sum norm on the
terminal observables.

Stripping the first odd letter, and splitting unrestricted
starts by their first bit, respectively, gives
$$
\begin{split}
 S_{\mathcal B}(X)&=\tfrac13 F_1((3X+1)/2)+O_A(X(1+\log X)^{-A}),\\
 F_h(X)&=F_{h-1}(X/2)+\tfrac13 F_{h+1}((3X+1)/2)
                                      +O_A(X(1+\log X)^{-A}).
\end{split}
$$
The factor $1/3$ prescribes the legal trit at the new source.
Use (1) and §4 in the first line and induct in the second to
get for each fixed h
$$
          F_h(X)=\left(2h\,d(\mathcal B)
                         \sqrt{\nu/(2\pi)}+o(1)\right)
                         X/\sqrt{\log X}.
$$
The same induction holds in sum norm over components.
For a prescribed prefix p staying positive, put $h=U_d(p)$.
The new source is bounded by $A_p X+\beta_p$. Inverting p
prescribes one class modulo $3^{Q_d(p)}$, and fixing the
first b original source trits prescribes another b trits
of the new source. A legal inverse of a positive
integer is positive. Apply the last display and the joint
residue bound, noting $A_p3^{-Q_d(p)}=2^{-d}$. This proves
the stated prefix and trit law.

These conclusions use ordinary counting on a set defined by
an infinite condition. They do not prove that the ordinary
weight of failures on this set vanishes.

## Finite replay

[Persistence.lean](Persistence.lean) proves the first-maximum
equivalence and uniqueness on actual trajectories, reduces
infinite persistence to the marked prefix at a terminal cut or
at the first cycle, checks the two one-step identities behind §5
and certifies $27\in\mathcal S$. It uses Std. The limiting counts
are written arguments. [check_persistence.py](check_persistence.py)
tests two independent implementations of the membership test,
an inverse primitive enumeration and the stronger intercept bound.
Its sample counts illustrate (1) without assuming a rate for
the error constant. From this directory run

~~~sh
lean -DwarningAsError=true Persistence.lean
python -X utf8 -B check_persistence.py
~~~
