# An earlier parity test with a vanishing power on the output

**PROPOSED written theorem.** Let $T(2x)=x,\ T(2x+1)=3x+2$.
Take even n, $d=\lfloor n^\kappa\rfloor$ for a fixed
$1/2<\kappa<1$, and set
$$
 k=n/2-d,\qquad X=(4/3)^{n/2}3^d,\qquad
 t=\log((n-k)/k),\qquad L=\log3.
$$
Thus $t\sim4d/n\to0$, but $t\sqrt n\to\infty$.
Sample uniformly on $1\le x\le X$ and observe only $y=T^n x$.
For any fixed $\rho>1$ the weighted odd fraction satisfies
$$
 P_\rho=\frac{\mathbb E[y^{-s}\mathbf1_{y\text{ odd}}]}
                    {\mathbb E y^{-s}},\qquad s=\rho t/L,
 \qquad
 \boxed{\begin{aligned}
        P_\rho\to 1/2&\quad\text{under positive Collatz},\\
        \liminf P_\rho>1/2&\quad\text{under any failure}.
 \end{aligned}}                                                    \tag{1}
$$
In particular one may take $\kappa=3/4$ and $\rho=2$.
There is no grade test or hard terminal cutoff. The power
matters. At this date we have no such unweighted theorem.
See [UNWEIGHTED](UNWEIGHTED.md) for a later date.

There is also a borderline statement. Define
$$
 E(y)=2\mathbf1_{y\text{ odd}}-1,\qquad
 M=\frac{\pi_n(k)}{t},\qquad \pi_m(h)=2^{-m}\binom mh .
$$
For every fixed $\rho\ge1$,
$$
 \boxed{\begin{aligned}
 \mathbb E[y^{-s}E(y)]/M\to0
                           &\quad\text{under positive Collatz},\\
 \liminf \mathbb E[y^{-s}E(y)]/M>0
                           &\quad\text{under any failure}.
 \end{aligned}}                                                     \tag{2}
$$
The normalized statistic is bounded. The normalizer
$M\sim\Pr(\operatorname{Bin}(n,1/2)\le k)$ has log size
$-(2+o(1))d^2/n$, as in the
[lower tail](../renewal/LOWER_TAIL.md). Indeed the first
$\lfloor C/t\rfloor$ lower neighbors of k have relative masses
$(1+o(1))e^{-tj}$ at distance j by the ratio formula and
$1/t^2=o(n)$, with all later terms bounded by $e^{-tj}$.
Use a geometric sum and Stirling.

The date precedes $(\log X)/(\tfrac12\log(4/3))$ by order d.
We use [JETS](../renewal/JETS.md) on strict prefixes and
[TAO](../harmonic/TAO.md) via
[Tao, Proposition 7.3](https://arxiv.org/pdf/1909.03562v7).
The endpoint $\rho=1$ requires cancellation over positive
integers z of a periodic approximation to every coefficient
of the expansion in JETS. We give that argument in §4.

## 1. A positive trajectory formula

Use $\alpha=\log_3 2,\ a=\alpha-1/2,\ \beta=11/20$.
Write $q_j(z)$ for the odd departures through j steps and
$$
 E_j=\{z\ge1:q_i(z)\ge\beta i\ (0\le i\le j)\},\qquad
 E_\infty=\bigcap_j E_j .
$$
The sets $E_j$ are as in [UPPER_TAIL §§2–3](UPPER_TAIL.md).
In particular
$$
 \#\{z\le Y+C_0:z\in E_j\}\ll
           Y\exp(-c\min(j,\log Y))\qquad(Y\ge1)                    \tag{3}
$$
for any fixed $C_0$, so $\sum_{z\in E_\infty}1/z<\infty$.

Use the strict displacement measure $\Lambda_z$ from UPPER_TAIL,
the limit of the strict rows at z. Write
$$
 B(v)=\tfrac32 L\,3^{v-\lceil v\rceil},\qquad
 H_z(u)=\int\frac{B(\log_3(z-b)-u)}{L(z-b)}\,d\Lambda_z(b).
$$
Use $H_z$ only for $z>2$. On the support,
$e^{-9}z\le z-b\le z$ by UPPER_TAIL (6).
The measure is atomless by [MOMENTS (5)](../renewal/MOMENTS.md).
Thus $H_z$ is continuous of period one, by dominated convergence,
and has mean
$$
           A_z^*=\int\frac{d\Lambda_z(b)}{L(z-b)} .
$$
Both quantities are $O(1/z)$, and both $\gg1/z$ for units
$3\nmid z$, since $\|\Lambda_z\|\gg1$ and B is bounded below.
Neither member of the standard pair belongs to $E_\infty$.

We claim the following expansions. Take either $F=1$ with
$\rho>1$, or $F=E$ with $\rho\ge1$. Put $C_F=1/(\rho-1)+d_1$
in the former case and $C_F=0$ in the latter. Here $d_1$ is
the logarithmic density of starts reaching one. Then
$$
 \boxed{\displaystyle
 \frac{\mathbb E[y^{-s}F(y)]}{M}
   = C_F+
      \sum_{z\in E_\infty} t\sum_{j\ge0} e^{-atj}
        (T^j z)^{-s} F(T^j z) H_z(\alpha j) +o(1).}                \tag{4}
$$
The entire double sum is bounded in absolute value since
$T^j z\ge1$ and $\sum_{z\in E_\infty}1/z<\infty$.
The sign on an escaping trajectory is addressed in §5.

## 2. The cut and the part from small targets

Take the first maximum of $\beta i-q_i(x)$ over $0\le i\le n$.
Use the exact cut of UPPER_TAIL (5). Let m be the cut date,
$j=n-m$, $h=q_m(x)$, $z=T^m x$, and set
$$
 Y=Y_{j,h}=2^j3^{h-k}=3^{h-m/2+aj+d},\qquad y_j=T^j z .
$$
With the strict measures $B_{m,h}$ of that note the expectation
in (4), normalized by $1/X$ instead of $1/\lfloor X\rfloor$,
is exactly the sum of
$$
       \frac1Y y_j^{-s}F(y_j)\,
               B_{m,h}\big(z,[z-Y,\infty)\big)
       \qquad (0\le j\le n,\ 0\le h\le m,\ z\in E_j).            \tag{5}
$$
The harmless normalization change costs $O(1/X)=o(M)$.
Set $p=t/L$. The tilted bound UPPER_TAIL (4) with argument
$-t$, and Stirling at k, give
$$
 \|B_{m,h}(z,\cdot)\|\ll
       \pi_n(k)\sqrt{n/(1+m)}\,e^{-atj}Y^p .                     \tag{6}
$$
Indeed $h-m/2+d=\log_3Y-aj$ and a factor
$(\cosh(t/2))^{-j}\le1$ was dropped.

Separate all the terms with $y_j\le2$ first. We prove in
§3 that their sum divided by M tends to $d_1$ for $F=1$
and to zero for $F=E$. In the rest we impose $y_j>2$.
Then $z>2$, the prefix is simple and $z\le e^9Y$.

Fix $\delta>0$ sufficiently small, say
$\delta=(\log 2)/4$. First keep $Y<e^{\delta j}$. Summing
$Y^{p-1}$ over the geometric progression $Y\ge e^{-9}z$
costs $O(z^{p-1})$. For the possible $z\le e^{9+\delta j}$
in $E_j$, the sum of these costs over $z>Z$ is
$O(Z^{-\eta})$ for some fixed $\eta>0$, by (3) on dyadic
intervals since $p\to0$. For $j=0,1$ in this range both Y
and z are bounded above.

Consequently we can truncate in the order $z\le Z$, $j\le C/t$,
then $Y\le V$, with arbitrarily small errors after division by M.
Indeed (6) gives the $Z^{-\eta}$ tail times a bounded geometric
sum after multiplying by t. The factor $\sqrt{n/(1+m)}$ is
bounded for $j\le n/2$, and absorbed by half of $e^{-atj}$
otherwise since $nt\gg d$. The j tail now costs $O(e^{-aC/2})$
and the Y tail at fixed z costs $O(V^{-1/2})$ for large n.

For fixed z one may discard bounded j after division by M.
Thus only $z\in E_\infty$ remain since the sets are nested.
Such z never enter the standard pair by the odd counts.
We can drop the restriction $Y<e^{\delta j}$ within the
truncations for large j. Uniformly there,
$$
                 \pi_m(h)=(1+o(1))\pi_n(k)e^{-atj}.
$$
Indeed tilt both binomial laws by $e^{-t}$ so the success
probability is $k/n$. The length-m grade differs from its
tilted mean by $O_{C,V}(1+1/t)=o(\sqrt n)$ since
$Y\ge e^{-9}z$. Thus the tilted probabilities have ratio
$1+o(1)$ by Stirling. The remaining factors in (6) have
$Y^p=1+o(1)$ and $(\cosh(t/2))^{-j}=1+o(1)$.
By UPPER_TAIL (3) this calculation also applies to the
interval in (5) with the displacement limit $\Lambda_z$,
with absolute $o(\pi_n(k))$ error at each retained date and
grade. The grade h is $m/2+O(d)$, within the range of JETS.

Sum over h and remove the truncations. On the limiting side
all tails obey the same bounds by the support of $\Lambda_z$
and the boundedness of its total mass. At each fixed b in
its support the sum of $1/Y$ over the progression
$Y=3^{h-k+\alpha j}\ge z-b$, now with $h\in\mathbb Z$, equals
$$
       \frac{B(\log_3(z-b)-\alpha j)}{L(z-b)} .
$$
Thus this range gives exactly the double sum of (4), up to
$o(1)$.

## 3. The standard pair

We show that the contributions of $y=1,2$ to the probability,
divided by M, tend to $d_1/2$ each. Their weights $y^{-s}$
tend to one. Use [LOWER_TAIL §§2,4–5](../renewal/LOWER_TAIL.md)
with $b=0$ in its notation. We verify the needed adjustments
since the general hypothesis (2) there does not include zero.
Only its computation for visits to the pair is used.

Let $q=q_n(x)$, and write $V_i(q)$ for the count divided by X
at $y=2$ for $i=1$, $y=1$ for $i=2$. Ignore $x=1,2$ at total
cost $O(1/X)$. All the others hit 4 at $n-j$ for
$j=2l+i$ and $l\ge0$. Thus with $H_{m,h}$ the reciprocal
first-hit law at 4 of LOWER_TAIL, $A=\log(4/3)$,
$a_1=2,\ a_2=1$, and $f(v)=e^v\mathbf1_{v\le0}$,
$$
       V_i(q)=\sum_{l:\ 2l+i\le n}
          \int f((k-q)L+\log(a_i U)-lA)\,dH_{n-2l-i,q-l}(U).
$$
By $x\le2R(n,q)$ the total for $q>n/2-1$ costs
$O(3^{-d})=o(M)$. At every $q\le n/2-1$ the proof of
LOWER_TAIL (10), using its (5) with tilt $e^{-t}$, gives
$$
         V_i(q)\ll\pi_n(k)e^{t(q-k)}\min(1,3^{k-q}).
$$
Indeed $q-l\le(n-j)/2$ as required there. The extra factor
for $q>k$ comes from summing the geometric translates of f,
whose sum there is $O(3^{k-q})$. Hence only $q=k-u$ with
$u\to\infty$ and $0\le u\le C/t$ need be treated, up to
$O(e^{-C}M)+o(M)$ in total.

At these grades $uL\to\infty$ and $t^2uL\to0$.
The proof of LOWER_TAIL (11) therefore applies to each row
separately, since the retained l satisfy $|lA-uL|\le K$
for a fixed large K and the omitted cost is $O(e^{-K}\pi_n(q))$.
It gives $V_i(q)=\pi_n(q)(F_i(uL)+o(1))$ with
$$
    F_i(v)=\int\sum_{l\in\mathbb Z}
                       f(v+\log(a_i U)-lA)\,d\sigma(U).
$$
Here $\sigma$ is the first-hit limit at 4 of LOWER_TAIL (7)
and $\|\sigma\|=Ad_1/2$. The mean of the bounded variation
periodic function $F_i$ is $d_1/2$. The ratio $L/A$ is
irrational. Uniform averaging over longer and longer runs,
then summation by parts with the decreasing binomial weights
as in LOWER_TAIL §5, proves the assertion.

## 4. Large ranges of z

We treat (5) at $Y\ge e^{\delta j}$ with $y_j>2$. For given
j,h we have $z\le Y+C_0$ with a fixed displacement bound.
By (3) and $y_j\ge2^{-j}z$, for sufficiently large n,
$$
            \sum_{z\le Y+C_0,\ z\in E_j} y_j^{-s}
                         \ll Y^{1-s} e^{-c_1 j}
$$
for some fixed $c_1>0$. For example the number of terms is
$O(Ye^{-c_2 j})$, so sum $2^{sj}z^{-s}$ over that many
smallest positive z and use $s\to0$. By (6) the cost at j,h is
$$
    \ll \pi_n(k)\sqrt{n/(1+m)} e^{-c_1j}Y^{p-s}.                  \tag{7}
$$

**When $\rho>1$.** The sum over h in (7) is geometric of
size $O(1/t)$ at fixed j, since $p-s<0$. Thus one may
consider fixed j and $\varepsilon\le t\log_3Y\le C$, then
let $\varepsilon\downarrow0$ and $C\to\infty$, with
vanishing relative error at scale M. In this range
$Y\to\infty$ uniformly and $h=m/2-d+O(1/t)$.
Use JETS (2) and Stirling as in §2, now keeping $Y^p$,
to get the factor $\pi_n(k)Y^p(1+o(1))$ multiplying the
limiting measure $\Lambda_z$. For fixed j one has
$y_j^{-s}=z^{-s}(1+o(1))$ uniformly, and only bounded z
can end at $y_j\le2$. The displacement truncation allows
only $O(1)$ extra terms after $z\le Y$.

Write $p_j$ for the fair probability of the condition
defining $E_j$, and $\ell$ for the strict survival probability
in UPPER_TAIL §3. As there, $A(z)=\|\Lambda_z\|$ is a
uniform limit of periodic functions with periods powers
of three and has mean $\ell$. On $E_j$, the mean of
$F(T^j z)$ in a full binary period of length $2^{j+1}$
is one for $F=1$ and zero for $F=E$, by the parity bijection.
Thus the mean of
$\mathbf1_{E_j}(z)A(z)F(T^j z)$ is $\ell p_j$ or zero.
Multiplying by $z^{-s}$ gives sums through Y equal to
$Y^{1-s}$ times this mean plus $o(Y^{1-s})$ by partial
summation and $s\to0$. Therefore in (5) after division by M
the h sum at each j gives that mean times the limit of
$$
   t\sum_{h:\ \varepsilon\le t\log_3Y\le C}Y^{p-s}
          \longrightarrow
             \int_{\varepsilon}^C e^{-(\rho-1)v}\,dv .
$$
Use $\ell\sum_jp_j=1$ proved in UPPER_TAIL §3. This gives
$1/(\rho-1)$ or zero as needed in (4).

**At $\rho=1$ for the sign.** Here $Y^{p-s}=1$ and (7) by
itself is insufficient. We prove a bound $O(\pi_n(k))$
for this entire range, which is $o(M)$. If
$j\ge\eta\log Y$ for any small fixed $\eta>0$ then there
are $O_\eta(1+j)$ such h per j and (7) suffices. We may also
discard $j>n/2$ by (7).

For $j\le n/2$ first restrict to $|h-m/2|\le Kd$ with K
sufficiently large. Indeed, outside this range replace $-t$
in (6) by $-t+t\operatorname{sgn}(h-m/2)$ in the proof
from UPPER_TAIL (4). The envelope in (6) gains the factor
$O(\exp(Cnt^2-tKd))$, hence a saving smaller than any
inverse power of n for K large. This absorbs the number
of terms in (7).

On the retained grades use JETS (1) to arbitrary fixed
precision $O(n^{-4}\pi_m(h))$. Replace the interval by the
full mass at $z\le Y$, dropping the $O(1)$ extra sites.
Their cost at j,h is $O(\pi_n(k)Y^{p-1})$ by (6), summable
over $j<\eta\log Y$ and h. The terms with $y_j\le2$ in the
full range cost $O(\pi_n(k)Y^{p-1}2^j)$ since $z\le 2^{j+1}$
there, summable as well for sufficiently small $\eta$.

For each coefficient $c_r(z,\mathbb R)$ in JETS and any
fixed N we have
$$
 \frac1Y\left|\sum_{z\le Y,\ z\in E_j}
           c_r(z,\mathbb R)y_j^{-s}E(y_j)\right|
        \ll_{r,N} Y^{-s}(1+\log Y)^{-N}
                           \qquad(j<\eta\log Y).                 \tag{8}
$$
To see this, approximate the coefficient by the derivative
at 1 in JETS §2 at row $v=\lfloor\eta\log Y\rfloor$.
It is uniformly bounded, periodic modulo $3^v$ by the
word rule for full masses, and the uniform error is
$O_{r,N}((1+\log Y)^{-N})$. The weight sum bound before
(7) suffices for this error. Below $z\le\sqrt Y$ use
$y_j^{-s}\le1$. Above it replace $y_j^{-s}$ by
$(3^{q_j(z)}2^{-j}z)^{-s}$ at a relative cost
$O(3^j/\sqrt Y)$ by the affine formula. After taking out
$z^{-s}$, the remaining product with the periodic coefficient
has period $3^v 2^{j+1}$ and mean zero. Indeed the first
j bits determine $q_j$ and membership in $E_j$, and the
next bit has equal signs. Coprimality separates the trit
factor. Take $\eta$ so small that $3^v 2^{j+1}\ll Y^{1/4}$
and $3^j\ll Y^{1/4}$. The factors left after removing
$z^{-s}$ are bounded by $O_r(2^{sj})$, at most $O_r(Y^{1/8})$
for large n. Summation by parts and $s\to0$ now give (8),
bounding the finite range of small Y by constants.

Each binomial difference in the finite expansion of JETS
is $O_r(\pi_m(h))$ by the adjacent ratios in the retained
range. The estimate (6) applies also to $\pi_m(h)$ by the
ordinary tilted binomial maximum bound. Consequently (8)
costs $O_N(\pi_n(k)(1+\log Y)^{-N})$ at j,h. This is
summable for $N>2$ since $j<\eta\log Y$ and the h steps
have fixed positive log spacing. The JETS remainder costs
$O(n^{-4})$ times the envelope in (7) by the positive
weight sum. Summing proves the claim and finishes (4).

## 5. Why the terminal weighting preserves a strict odd excess

Fix $z\in E_\infty$ with $3\nmid z$. No such z reaches one.
If the trajectory is eventually periodic, write $p_z$ for
its limiting odd frequency. This is $>.59$ by WINDOW.
On the periodic tail $y_j^{-s}\to1$ uniformly. Equidistribution
of the irrational rotation $\alpha j$ along every residue class
of dates, with exponential weights, gives
$$
       t\sum_{j\ge0} e^{-atj}y_j^{-s} E(y_j)H_z(\alpha j)
               \longrightarrow (2p_z-1)A_z^*/a>0 .
$$
The weighted form follows by partial summation or summing
the geometric series for each fixed Fourier mode.

Otherwise the orbit is simple. Put $e_j=y_j\bmod2$ and
$w_j=e^{-atj}y_j^{-s}$. The simple-path product gives
$\log_3 y_j=q_j(z)-\alpha j+O_z(1)$. Hence
$$
   w_j=(1+O_z(t))\widetilde w_j,\qquad
   \widetilde w_j=\exp\{-t(aj+\rho(q_j(z)-\alpha j))\}.
$$
Let $W=t\sum_{j\ge0}w_j$. Since $1\le y_j\le(3/2)^j(z+1)$,
$W\gg_{z,\rho}1$ and $W\le1/a+O(t)$.
The increment of the exponent in $\widetilde w_j$ is
$-t(a+\rho(e_j-\alpha))$. Telescoping from
$\widetilde w_0=1$ to zero and using the uniform quadratic
Taylor error yields
$$
        t\sum_{j\ge0}(e_j-\alpha)w_j
                          =\frac{1-aW}{\rho}+O_z(t)\ge-O_z(t).
                                                                    \tag{9}
$$
In particular biasing by terminal size preserves the lower
threshold $\alpha$ for the weighted fraction of odd dates.
The normalized weights $tw_j/W$ also give uniform distribution
of $-\alpha j$ on the circle as $t\to0$. Their maximum
and total variation are $O_z(t)$, since the successive
weight ratios are $1+O(t)$ by bounded one-step size ratios.
Use partial summation of every nonconstant Fourier mode.

The function $H_z(-u)/A_z^*$ is the average of $B(u+v)$
against the probability measure obtained by sending
$d\Lambda_z(b)/(LA_z^*(z-b))$ to $v=\log_3(z-b)\bmod1$.
It is atomless because the map is finite-to-one on the
support. By [UNWEIGHTED §3](UNWEIGHTED.md) the integral
of this function on its lowest $\alpha$ fraction is at least
$1/2+\Delta_z$ with some $\Delta_z>0$. Recall that a single
unsmeared B integrates to exactly $1/2$ there, and distinct
rotations have different minimizing intervals. The weighted
version follows from (9) and equidistribution by testing at
the level cutting off this lowest fraction, exactly as in
UNWEIGHTED. We obtain
$$
     t\sum_{j\ge0} w_j E(y_j)H_z(\alpha j)
                   \ \ge\ 2\Delta_z A_z^* W-o(1).
$$
Thus every such z contributes a strictly positive lower limit
in (4) for $F=E$. The nonunits contribute zero.

Finally a failure supplies at least one unit in $E_\infty$.
Move past its first odd departure. All later states are
units and at least five. On this path
$2^j\le z(3+1/5)^{q_j(z)}$ from any start z on it, so
$\beta j-q_j(z)\to-\infty$. Cutting at its first global
maximum gives the desired root. Conversely if all positive
orbits reach one the set is empty. Use the summable $O(1/z)$
bounds in (4) to conclude (2), and for $\rho>1$ the unsigned
expression in (4) is bounded above and bounded away from
zero. This proves (1).
