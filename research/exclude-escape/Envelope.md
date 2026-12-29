# The lower envelope and all tangents of ordinary correction measures

**Explore · PROPOSED, source-qualified written proof.** Use
the positive integer shortcut $T(2u)=u,T(2u+1)=3u+2$.
For an odd positive integer b prime to three let
$\lambda_b$ be the unnormalized natural limiting measure of
$$
     z_b(x)=\log_2 x+\gamma q_b(x)-\ell_b(x),
              \qquad \gamma=\log_2 3,\quad \mu=1-\gamma/2 ,
$$
on all x visiting b. Here $q_b,\ell_b$ are the odd
departure count and date at the first visit. Write
$B(z,r)=[z-r,z+r]$.

### Theorem

Take $\lambda=\lambda_b$. Both assertions below hold also
for the natural limiting measure of $\log_2 U$ on any union
of escaping components as in [Radial](Radial.md). Assume
positive total mass. For each nonincreasing positive
function $\psi$ on $[1,\infty)$, for $\lambda$-almost
every z, with $n=\log_2(1/r)$,
$$
 \boxed{\displaystyle
     \liminf_{r\downarrow0}
       \frac{\lambda(B(z,r))}{r\sqrt n\,\psi(n)}
      =
      \begin{cases}
       0,&\sum_{k\ge0}\psi(2^k)=\infty,\\
       +\infty,&\sum_{k\ge0}\psi(2^k)<\infty .
      \end{cases}}                                               \tag{1}
$$
For example $\psi(n)=(\log(2+n))^{-p}$ has critical power
one, with liminf zero there. Also, for almost every z,
for each finite $R>0$,
$$
 \boxed{\displaystyle
  \lim_{r\downarrow0}
       \sup_{I\subset [-R,R]\ {\rm interval}}
   \left|\frac{\lambda(z+rI)}{\lambda(B(z,r))}
                 -\frac{|I|}{2}\right|=0 .}                       \tag{2}
$$
In particular the measures are singular but their nonzero
tangent measures are exactly the positive multiples of
Lebesgue measure at almost every point. This describes
all small scales, beyond convergence in probability at
one resolution or on one compact interval of rescaled
times.

For the ordinary phase modulo one, [Palm (2)][palm] and
[Track][track] already give the zero lower limit at
$\psi=1$. Here we resolve the lower limit for general
decreasing factors on the real line and determine the
local shape at almost every point over all small radii.

We use [Content][content], [Maxwell][max], [Gauge][gauge],
[Transfer][transfer], [Mixed families][mixed], and for
escaping components [Flux][flux], with
their stated inputs. Compare the upper-envelope Hausdorff
gauge in Gauge (2), and the process limit of Radial.
We prove the lower-envelope test directly. It needs
information at shrinking amplitudes. We make no priority
claim.

## 1. The summable case

For now work at b. Use half-open dyadic cells and let
$J_j(z)$ be the cell at depth j containing z. By Content
the union of all positive-mass cells has length
$O(1/\sqrt j)$, since it lies in the $2^{-j}$-neighborhood
of the compact correction set up to endpoints. Under
$\mathbb P=\lambda/\lambda(\mathbb R)$ the reciprocal of
$V_j=2^j\lambda(J_j(z))$ is a nonnegative supermartingale
for the dyadic filtration. Indeed the next child is sampled
proportionally to its mass. Its expectation at depth j is
$O(1/\sqrt j)$ by the length bound.

For fixed $L>0$ and $2^k\le n\le 2^{k+1}$ the event
$\lambda(B(z,2^{-n}))\le L2^{-n}\sqrt n\psi(n)$ forces
$V_{\lceil n\rceil}\le 2L\sqrt{2^{k+1}}\psi(2^k)$.
The maximal inequality from depth $2^k$ bounds the
probability of any such event in that range by
$O(L\psi(2^k))$. Borel–Cantelli proves the second case
of (1). In particular
$$
     \lambda(B(z,2^{-j}))\ \ge\ 2^{-j}j^{0.49}
                 \quad\text{eventually almost surely}.            \tag{3}
$$

## 2. A common approximation above and below

We will construct finite measures $\lambda'_J\le\lambda$,
for large integers J, with omitted masses summable in J.
Fix J and a positive integer R. At every sufficiently
large integer depth j let $r=2^{-j}$. Apart from a set
of dyadic j-cells of total length $O_{A,J,R}(j^{-A})$
for every A, there is a number $a_L\ge0$ assigned to each
cell L such that **every** interval I in its Rr-neighborhood
satisfies
$$
 \begin{split}
     \lambda'_J(I)&\le a_L |I|+O_R(r j^{0.47}),\\
     \lambda(I)&\ge a_L |I|-O_R(r j^{0.47}).
 \end{split}                                                      \tag{4}
$$
In addition, the exceptional cells have
$\lambda'_J$-mass summable in j. We need neither a bound
for the omitted mass separately at each scale nor any rate
of return from a large finite floor to b.

### 2.1. Retaining central clocks on every large octave

We adapt the nested coupling of Gauge §§2–4. Use base-two
logarithms for all heights here. At the top level K take
$w_K=K$. At level m the scale $w_m$ is in $(m-1,m]$,
and the marginal sample at that scale is
$$
                    x_m=\lfloor2^{w_m+v_m}\rfloor ,
                    \qquad v_m\ \text{uniform on }[0,1).
$$
Fresh uniformity is conditional on the fair tapes at
higher levels. For each transition run a fresh fair walk
from $w_m$ with increments $-1+\gamma e$, e a fair bit,
until first reaching or falling below $m-1$. The new
height is $w_{m-1}$, the duration and number of ones
are $l_m,q_m$. This definition ensures the stated
overshoot range. Use a fresh tape at each transition.

The coupling can be chosen so that except with probability
$O_A(m^{-A})$ for every A, at transition m the two hit
indicators agree, and on hits
$$
 \begin{gathered}
   q_b(x_m)=q_m+q_b(x_{m-1}),\qquad
   \ell_b(x_m)=l_m+\ell_b(x_{m-1}),\\
       |v_m-v_{m-1}|\le 2^{-m+m^{0.005}} .
 \end{gathered}                                                    \tag{5}
$$
To verify this partition the unit phase interval into equal
cells of length between half and one times that bound.
Keep the cell fixed. At any encountered scale including the
bottom scale the corresponding physical interval has
base-two log length $u\ge m^{0.005}-O(1)$. Conditional on
the cell one can replace the rounded log-uniform integer
by a uniform integer in this interval at cost
$O(2^{-u}+2^{-m+m^{0.005}})$ in total variation, including
partial end cells.

For this uniform integer, the one-step substitution of
Gauge §3 compares the two clocks and hit status with
one fair bit followed by a fresh integer in the same
cell at the shifted scale, adding back the step and bit
on hits. Indeed the even branch is uniform up to rounding
and the odd branch has just a progression modulo three
and a bounded endpoint shift. For the latter, compare the
grade and endpoint after $h=\lfloor u/1000\rfloor$
additional steps by [Transfer (9)][transfer], subdividing
into blocks of $2^{4h}$ consecutive integers as in Gauge §3.
This costs $O_D(h^{-D}+2^{4h-u}+2^{-4h})$ for any D.
All genuine states up to that observation exceed b by
the halving bound. Hence the hit indicator and exact
remaining clocks are functions of the observed data.
No approximation of a lattice clock by a continuous
variable is required.

Iterate to crossing. The expected duration is uniformly
bounded by the negative drift and bounded overshoot (stop
first at a finite horizon). Summing the substitution errors
and coupling the final joint record, including cell index,
gives (5) as in Gauge §3. In this coupling sample the whole
fair experiment with its correct marginal, including a
uniform cell and uniform position within it at the new
scale conditional on its tape. Use successive conditional
kernels downwards. The fresh conditional law given prior
tapes, and therefore independence of the fair innovations,
follows inductively. The kernels need not give independence
conditional on the prior integers.

For $m\ge J$ the concatenation from $w_m$ down to $w_J$
is a fair walk stopped at the first crossing of J from
above when $m>J$. Write Q for the number of ones in it.
Except with probability $O_A(m^{-A})$ for every A,
$$
             \left|Q-\frac{m-J}{2\mu}\right|\le m^{0.505}.
$$
Indeed outside an exponentially small event the duration
is $O(m)$, by the binomial tail. On this range the maximal
deviation of the grade from half the time is at most
$(\mu/2)m^{0.505}$ except with probability
$O(\exp(-c m^{0.01}))$, by the maximal Hoeffding bound.
Substitute duration $=m-J+\gamma Q+O(1)$.

Retain top hits on which all comparisons to J and all these
fair grade bounds hold. Their lost mass is $O_A(J^{-A})$
for every A, uniformly in K. On retention, for every
$m\ge m_0(J,b)$ up through K,
$$
     q_b(x_m)\in\mathcal Q_m=
       \{q\in\mathbb Z:|q-m/(2\mu)|\le m^{0.51}\}.                 \tag{6}
$$
Indeed only finitely many bottom integers can hit b and
their remaining grades are bounded for fixed J. This use
of a fixed bottom is important.

Use the real output $Z_m=w_m+v_m+\gamma q_b(x_m)-\ell_b(x_m)$
on hits. It differs from the ordinary log residual by
$O(2^{-m})$, so the full top-hit measures converge weakly
to $\lambda$ by natural density and partial summation.
The supports are in a fixed compact interval by simple-path
packing. Choose a subsequential weak limit $\lambda'_J$
of the retained top measures. This gives the domination and
summable loss stated before (4). On successes above any m,
by (5),
$$
      |Z_K-Z_m|\le \Delta_m=C 2^{-m+m^{0.005}}
$$
on hits, by summing the geometric tail.

### 2.2. What this gives at a fixed depth

For each j take $m=j+\lceil j^{0.01}\rceil$.
Consider the full marginal of $Z_m$ **restricted just to**
hits with (6), discarding the conditions at every other
level. For fixed height $w\in(m-1,m]$ its density
$D_w$ counts preimages, at most $|\mathcal Q_m|$, because
there is just one possible v per grade. After averaging
over $w_m$ the density for the experiment starting at K
is $D^{(K)}$. On the subsequence above take weak limits
of these measures for every fixed j by diagonal extraction.
Write the limits as $D\,dz$, depending on j, retaining
the pointwise bound $O(m^{0.51})$ almost everywhere.

For each j and every interval I we have
$$
 \begin{split}
    \lambda'_J(I)&\le \int_{I^{+\Delta_m}} D\,dz,\\
    \lambda(I)&\ge \int_{I^{-\Delta_m}} D\,dz -e_j(I^{-\Delta_m}),
 \end{split}                                                      \tag{7}
$$
where $I^{\pm\Delta_m}$ enlarges or shortens I at each end,
with a possibly empty shortening.
 Here $0\le e_j\le D\,dz$
has mass $O_A(j^{-A})$ for every A. Indeed in the upper
bound each retained top hit is represented in the central
list. For the lower bound omit only the central hits for
which a comparison **above m** failed, represented by
$e_j$ after further extraction. Such failures have the
claimed total probability by summation. All measures
are atomless in the limits by domination, the density
bound and Maxwell (1). Thus both inequalities pass to
each interval, with no endpoint qualification.

### 2.3. Oscillation on nearby real arguments

We need a uniform statement for a fixed $w\in(m-1,m]$.
On any fixed compact z range, except on a set of Lebesgue
length $O_{A,R}(j^{-A})$ for every A,
$$
         \sup_{|z'-z|\le (2R+4)r}|D_w(z')-D_w(z)|
                                              \le j^{0.47}.       \tag{8}
$$
Use the explicit half-open convention for the densities.
For $q\in\mathcal Q_m$ the proposed input is
$$
    v_q=\{z-w-\gamma q\},\qquad
    y_q=\lfloor2^{w+v_q}\rfloor,\qquad
    \ell=-\lfloor z-w-\gamma q\rfloor .
$$
It contributes one exactly on a visit to b with the two
prescribed clocks $q,\ell$. Remove the $(2R+4)r$ margins
of all phase wrap points, of negligible total length.
Now changing z as allowed preserves $\ell$ and changes
$y_q$ by at most $H=\lceil 2^{2j^{0.01}}\rceil$ for
sufficiently large j.

Call this grade bad if the full family
$y_q+i,\ |i|\le H$, fails to merge with equal odd
counts by $h=\lfloor j^{0.3}\rfloor$ steps. Throughout
those steps the halving bound keeps the family above b,
so only bad grades can change their contribution. The test
depends just on $y_q\bmod 2^h$, since shifting by $2^h$
adds the same integer at the deadline to all endpoints
having the same count. Under a uniform residue its failure
probability is $O(j^{-0.14})$ by
[Mixed families (1)][mixed], applied at one grade.

Split the z interval at all wraps into $O_R(m^{0.51}+1)$
pieces. On any one piece, take a fixed number p of grades
whose pairwise gaps exceed $j^{0.4}$. Their h-bit records
are jointly uniform up to negligible **absolute** error
in length on that piece. Here is the digit calculation,
extending [Pairs §1][pairs]. Put $q_*$ equal to the
largest selected grade and $X=2^{w+v_{q_*}}$. Every
selected input is
$$
           \lfloor 3^k2^{-d_k} X\rfloor,\qquad
        k=q_*-q,\quad d_k=\gamma k+O(1)\in\mathbb Z,
$$
with $d_0=0$, constant on this piece. The required binary
blocks $[d_k,d_k+h)$ are disjoint in increasing k order.
Fix the fractional part of X. For the integer part uniform
modulo $2^{\max d_k+h}$, the k-th block is uniform
conditional on all lower digits, because multiplication
by $3^k$ is odd and the floor of the contribution from the
fraction is fixed. This gives exact independence on each
whole period under uniform X.

The period is $2^{O(m^{0.51})}$, so integrating with
$dz=dX/(X\log 2)$ adds error $2^{-m+O(m^{0.51})}$
by partial summation, including partial periods.
Sum the common uniform probability times piece length
and the exponentially small errors over the polynomially
many pieces. The total length where all p are bad is
$O_p(j^{-0.14p})$.

If more than $j^{0.47}$ grades are bad, there are
$\gg_p j^{0.47p}$ ordered selections of p such bad
grades with the required separation, by greedy selection.
Summing over $O_p(j^{0.51p})$ possible selections bounds
the exceptional length by $O_p(j^{-0.10p})$. Taking p
arbitrarily large proves (8).

### 2.4. The cells in (4)

Use a fixed compact interval containing the supports with
a margin. For each dyadic j-cell L therein let $N_L$ be
its $(R+1)r$-neighborhood. For fixed w, cells containing
even one good point in (8) have oscillation of $D_w$
on $N_L$ at most $2j^{0.47}$. The remaining cells have
total length $O_{A,R}(j^{-A})$ for every A. On them the
oscillation is $O(m^{0.51})$. Thus after averaging over
$w_m$, the sum over L of
$$
        r\left(\operatorname{osc}_{N_L}D^{(K)}
                                     -2j^{0.47}\right)_+
$$
is $O_{A,R}(j^{-A})$. This bound persists with essential
oscillation for D. Indeed at fixed j there are finitely
many cells, and after extracting limits of the lower and
upper bounds on each neighborhood, the limiting density
lies between them almost everywhere there.

Discard cells with essential oscillation greater than
$3j^{0.47}$ or $e_j(N_L)>r$, at the claimed length cost
by bounded overlap. Their total $\lambda'_J$-mass is still
$O_{A,J,R}(j^{-A})$ for every A, by the upper bound (7)
on each such cell and $D\ll m^{0.51}$. On every other
cell take $a_L$ to be the average of D on L. Since
$m^{0.51}\Delta_m=o(r)$, (7) proves (4). Cells outside
the chosen compact range are immaterial.

## 3. The divergent sum forces arbitrarily small mass

Assume the sum diverges and the first conclusion of (1)
fails on a set of positive measure. By (3), using only
integer depths, we can take a positive-measure compact
set A and $c>0$ on which
$$
     \lambda(B(z,2^{-j}))\ge
        c\,2^{-j}\sqrt j\,\max(\psi(j),j^{-0.01})
$$
for all sufficiently large j, uniformly in z. By shrinking
A while retaining positive mass, choose J large and arrange
$$
       \lambda'_J(B(z,2^{-j}))\ge
                 \tfrac12\lambda(B(z,2^{-j}))
$$
there for all sufficiently large j as well. This follows
from $\lambda'_J\le\lambda$, the small lost mass, and
differentiation of finite measures. Take A inside the
support, omitting dyadic endpoints, by atomlessness and
regularity.

Let $L_j$ be the union of dyadic cells at depth j meeting A.
Then
$$
                  c_A/\sqrt j\le |L_j|\le C/\sqrt j               \tag{9}
$$
for large j. The upper bound follows from Content. For
the lower bound, by the grid form of Maxwell (1), a fixed
positive mass of A has cell density at most $C_A\sqrt j$,
with $C_A$ sufficiently large. Integrate on these cells.

Use (4) with $R=2$. On every nonexceptional parent cell
L meeting A the first inequality of (4) on the ball of
radius r centered at a point of A in L forces
$$
             a_L\gg_c \sqrt j\,\max(\psi(j),j^{-0.01}) .
$$
Indeed the error exponent $0.47$ is strictly below $0.49$.
The second inequality in (4) then puts mass at least
$c'|I|\sqrt j\,\psi(j)$ on **each** child I, even one
disjoint from A.

All children in $L_j\setminus L_{j+1}$, over all j,
are disjoint. Choose a fixed power of two B so large
that $C/\sqrt B<c_A/2$. Between depths N and $BN$
these exiting children have total length at least
$c_A/(2\sqrt N)$ by (9). The exceptional-parent lengths
in (4) summed through this block are $o(N^{-1/2})$.
Thus the mass of all exits in the block is at least
$c''\psi(BN)$ by monotonicity. Sum over $N=B^l$
with l large. Since the terms $\psi(2^k)$ are
nonincreasing, this sum diverges too. This contradicts
finiteness of $\lambda$ and proves (1).

## 4. All small scales

For almost every z, $d\lambda'_J/d\lambda(z)\to1$
as J increases, by summable loss. At such a point apply
differentiation to each $\lambda'_J$ and (3). Also,
simultaneously for every J for which this derivative
is positive, the point lies in an exceptional cell of
(4) only finitely often, for every fixed integer R.
Indeed this holds $\lambda'_J$-almost surely by summability,
hence $\lambda$-almost surely where the derivative
is positive.

Fix $\epsilon\in(0,1/2)$, choose J so large that
$\lambda'_J(B(z,s))\ge(1-\epsilon)\lambda(B(z,s))$
for all small s, and take any fixed $R\ge2$ integral.
Let $r=2^{-j}$ and L the cell containing z. As in §3,
$a_L\gg j^{0.49}$ eventually, by (3) and (4).
On the whole $B(z,Rr)$ the omitted mass is at most
$$
 \frac{\epsilon}{1-\epsilon}\lambda'_J(B(z,Rr))
                        \ll_R\epsilon a_L r .
$$
Now (4) gives
$$
     \lambda(I)=a_L |I|+
             O_R\!\left((\epsilon+j^{-0.02})a_L r\right)
                 \qquad(I\subset B(z,Rr)).
$$
Use this simultaneously for the normalizing ball of
any radius between $r/2$ and r and all intervals on that
scale. Letting $\epsilon$ decrease proves (2) for every
R. Convergence on compact intervals implies vague
convergence of the normalized magnifications. Any other
normalizations giving a nonzero locally finite vague
limit must be asymptotically proportional along that
sequence, by testing against a nonnegative continuous
function of compact support with positive limiting
integral. This proves the tangent assertion.

## 5. Escape laws

On an escaping component C the measure of $\log_2 U$
is the increasing limit of translated first-hit laws
at odd units on its ray, by [Flux §§1–3][flux] as in
[Radial §5](Radial.md). On a union of such components
the total measure is a countable sum, since component
densities exhaust ordinary integers. Each translated
measure is dominated by this total measure, and the
regions where some such measure has positive derivative
cover it almost everywhere.

Both assertions transfer immediately. At almost every
such point the chosen measure and the total measure have
ball masses in ratio tending to a finite positive number.
This gives (1). For (2), write f for the derivative of
the chosen measure relative to the total measure. Its
mean absolute deviation from $f(z)$ on $B(z,Rr)$ under
the total measure tends to zero. The total masses of
$B(z,Rr)$ and $B(z,r)$ have bounded ratio, since this is
true for the chosen measure by (2) there. Thus replacing f
by $f(z)$ on every indicated interval has negligible error
relative to the normalizing ball, proving (2) for the
total measure. Mutual singularity between components is
not needed in this argument.

The conclusions concern almost every real sample. In
particular they do not assert (2) at $U=1$ for an escaping
component or imply exclusion of that component.

## 6. Uniform lower bounds inside a typical ball

There is a stronger one-sided statement. For every
$0<\delta<1/4$ and almost every z, for all sufficiently
small r, **every** subinterval $I\subset B(z,r)$ of length
at least $r2^{-n^\delta}$, $n=\log_2(1/r)$, satisfies
$$
          \lambda(I)\gg \frac{|I|}{r}\lambda(B(z,r)).              \tag{10}
$$
The implied constant can be taken absolute. In particular
every gap of the closed support inside the ball is shorter
than that scale. The same holds simultaneously for all
$\delta$ in the stated range by countable exhaustion.

We give the details, since (7) has an additive error
too large to imply this directly. First work at b. Choose
$\delta<\alpha<1/4$ and
$2\alpha<\beta<\xi<1/2$. Repeat §2 with the following
parameters:

* $m=j+\lceil j^\alpha\rceil$ and phase allowance
  $2^{-m+m^{\alpha/2}}$ in (5).
* Grade window $m^{1/2+\epsilon}$ in (6) with the fair
  bound using $m^{1/2+\epsilon/2}$, for small fixed positive
  $\epsilon$.
* Shift range $\lceil2^{2j^\alpha}\rceil$, deadline
  $\lfloor j^\beta\rfloor$ and grade separations above
  $j^\xi$ in §2.3.

Take $\epsilon$ so small that
$2\epsilon<\beta/2-\alpha$ and $\xi<1/2-\epsilon$.
The proof there now bounds the number of bad grades by
$j^{1/2-\epsilon}$ outside an exceptional set of length
$O_A(j^{-A})$ for every A. Indeed the p-selection exponent
is $p(2\epsilon+\alpha-\beta/2)<0$. Include wraps in
that exceptional set. All coupling errors still decay
faster than any power.

Use dyadic cells L with $j=\lfloor n\rfloor$ and $R=2$.
For the cell containing a typical point z we can take J
so that $\lambda'_J(B(z,r))\ge\lambda(B(z,r))/2$ eventually.
Say a height w is usable on L if L contains a point outside
the just-defined exceptional set at w. By integration, the
probability for $w_m$ of unusability, times cell length
and summed over L, is $O_A(j^{-A})$, uniformly in K.
Extract limits of these probabilities for all fixed j and L.
Discard cells where the limit exceeds $j^{-2}$. As in §2.4
these costs are summable for $\lambda'_J$. Therefore at
almost every such z the cell is retained for all large j.

Put $a=\lambda(B(z,r))/r$. We have
$a\ge j^{1/2-\epsilon/2}$ eventually by §1, using a slightly
smaller loss exponent. By (7) the integral of D over
the enlarged ball is at least $ra/2$, so along arbitrarily
large K the same integral of $D^{(K)}$ is at least $ra/3$.
Heights unusable on L contribute at most
$O(rj^{-2}m^{1/2+\epsilon})$ there. Choose an actual usable
height w with average density on the enlargement at least
$a/20$. At a good point in L all but $j^{1/2-\epsilon}$
of the grade contributions remain constant throughout
$N_L$ by the merger test. Thus $\gg a$ distinct grades
contribute throughout $B(z,r)$ with no phase wraps.

For each of these grades the middle half of I gives an
interval of $\gg2^m |I|$ consecutive integers y in the
same real octave $[2^w,2^{w+1})$, rounding inward and
retaining only full cells. Indeed $2^m|I|\to\infty$ by
$\delta<\alpha$. Retain the odd y prime to three, still
in this order of magnitude. All visit b, have $z_b(y)$
in the middle half of I, and are distinct across grades
by their exact first-visit counts.

For each selected y take the central arrivals of
[Transfer (8)][transfer] with residual below $1/8$,
as in [Gauge §5][gauge]. These supply starts of lower
band density $\gg1/y$ with all earlier sites above y.
Their residual shifts the mark $z_b(y)$ by $O(1/y)$,
within I for large j. The starts are disjoint even when
one target visits another. Indeed suppose one start is
counted first at $y_1$, later at $y_2$. Write
$y_2=A y_1+B'$ for that segment. Since $y_1$ is odd,
its own contribution gives
$$
       B'\ge A/3=(y_2-B')/(3y_1),
        \qquad B'\ge y_2/(3y_1+1)>1/8 .
$$
This contradicts the residual bound on arrival at $y_2$.
Summing the lower densities on this finite family, then
taking the ordinary limit on the interval I (endpoints
are atomless), proves $\lambda(I)\gg a|I|$.

For escape laws select a translated single-target measure
whose derivative relative to the full law at z exceeds
$1/2$, possible almost everywhere by [Mutual](Mutual.md)
and increasing exhaustion on each component. Its ball
mass is eventually at least a third of the full mass.
Use (10) for that measure and domination on every I.
This proves the claim.

## Finite checks

Run `python -B check_envelope.py` in this directory. Nine
complete periods covering 67,584 binary records give exact
joint uniformity in the separated-block test. The 12-bit
check has 53 simultaneous joins among 4,096 five-input
families, unchanged by the tested period translation.
The disjointness inequality is checked on 5,712 segments
with odd first state and both ends in one octave. These
controls do not verify the infinite estimates.

[content]: https://github.com/GettysburgResearch/collatz/blob/0599976860d7e1038086a4d59bd1afc5650f3806/research/integer-fibres-20261212/spectrum/CONTENT.md
[max]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/fiber/MAXWELL.md
[gauge]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/GAUGE.md
[flux]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/FLUX.md
[transfer]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/TRANSFER.md
[mixed]: https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md
[pairs]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/PAIRS.md

[palm]: https://github.com/GettysburgResearch/collatz/blob/50806d37f93df04410d817a745c0e24e60eef156/research/trace-fibres-20261213/phase/PALM.md
[track]: https://github.com/GettysburgResearch/collatz/blob/50806d37f93df04410d817a745c0e24e60eef156/research/trace-fibres-20261213/phase/TRACK.md
