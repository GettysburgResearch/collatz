# A positive source with arbitrarily few trits and rapid quadrature

**PROPOSED written construction using (S) of
[DENOMINATORS](../backward/DENOMINATORS.md).** We refine
[BARRIER](../backward/BARRIER.md) in two ways. We insert the
survival factor on the odd branch, so the missing mass detects
escape, and give a quantitative bound on the number of trits of
the source. This gives absolute quadrature error smaller than
every inverse power of the denominator. [SURVIVAL](SURVIVAL.md)
compares this source to the original stationary trace **at all
depths**. The quadrature estimate here concerns the source before
its subsequent transport.

Let $0<\epsilon<1$ be arbitrary, and take natural logs. For
$v>0,\ z\in\mathbb Z_3$ set
$$
 V M(v,z)=M(2v,2z)+
   \left(1-\frac1{2v}\right)1_{z\equiv2\bmod3,\ v>1/2}
                         M((2v-1)/3,(2z-1)/3),
$$
omitting the entire second term unless indicated. Extend all
functions below by zero at nonpositive v. Put $c(v)=3v/(3v+1)$.
There exist smooth nonnegative functions M and $r=VM-M$,
both zero below some constant, with the following properties.

* On each octave $[Y,2Y]$ for $Y\ge2$ they use at most
  $O_\epsilon((1+\log Y)^\epsilon)$ trits. Uniformly in z
  and for each integer $j\ge0$ their j-th real derivatives
  are bounded by $Y^{-1-j+o(1)}$ as $Y\to\infty$.
* $M(v,z)\le K(v,z)/v$ for the strict-column disintegration
  in DENOMINATORS. At all sufficiently large v,
  $r(v,z)\gg_\epsilon 1_{3\nmid z}/(v(\log v)^6)$.
* For every q coprime to six write
  $Y_q=\{m/q:m\ge1\}$, $X_q=\{m/q:m\ge1\text{ odd}\}$.
  Sample a function at $(x,x)$ when writing just x. Then
  $$
   \sum_{x\in Y_q}r(x)+\sum_{x\in X_q}(1-c(x))M(x)
                   =q\nu,\qquad \nu=\log2-\tfrac12\log3.         \tag{1}
  $$
  The continuum identity replaces the first sum by
  $q\int r(v,z)\,dv\,dz$ and the second by
  $(q/2)\int (1-c(v))M(v,z)\,dv\,dz$, where dz is Haar
  probability. Each separate sum differs from its continuum
  counterpart by $O_A(q^{-A})$ for every A. This estimate
  remains true after averaging either function over any
  prescribed number of initial trits, meaning conditional
  expectation given those trits. The exact sum identity is
  asserted only for the original functions.

## 1. A cutoff on length as well as score

Use the reverse words of BARRIER, with length t, grade d, score
$D_w=22t-35d$, slope $A_w=3^d2^{-t}$, intercept $\beta_w$,
and $z_w=(z-\beta_w)/A_w$. Include only legal words, that
is $z_w\in\mathbb Z_3$. Write $\mathcal N$ for words whose
last score is a weak minimum, including the empty word.
Denote by $\Lambda$ the limiting strict mass. We use three
direct facts from BARRIER §§1–2.

1. The total weight of legal words in $\mathcal N$ with
   $D_w>-22$ and $t\ge T$ is $O(e^{-c_1 T})$, uniformly
   in z. Indeed apply its improved cell bound with fixed
   allowance 22 and $d\ge22t/35$.
2. $\Lambda(z)=\tfrac12\sum_{w\in\mathcal N,\,D_w>-22}
   A_w\Lambda((2z)_w)$, with legality in this formula at
   $2z$. Indeed, strict survival **above zero** to positive grade
   forces the first bit zero. The rest has strict allowance
   exactly 22, hence $D_w>-22$. This also follows directly
   at finite grade by this first step, then taking the limit.
3. With $a=127/4$, $u=a\log(v/H)$ and H sufficiently large
   the change of u at the two predecessor inputs
   $2v,(2v-1)/3$ is at least the first bit score (22 or
   $-13$) plus $\delta=1/200$ whenever $v\ge H$.

Choose a smooth increasing function F, zero on $(-\infty,0]$,
with derivative proportional to $e^{-1/u}(1+u)^{-6}$ on
the positive axis and limit one. In particular
$F(u+\delta)-F(u)\gg (1+u)^{-6}$ for $u\ge0$.
Choose a smooth nonincreasing $\chi$ on $[0,\infty)$
equal to one up to 1 and zero from 2 on, taking values in
$[0,1]$. For $u\ge0$ put $l(u)=(B+u)^\epsilon$, B a
large constant. Define $\lambda_l$ by smoothly interpolating
between the minima of $\Lambda$ on the cylinders containing
the argument of depths $\lfloor l\rfloor$ and $\lfloor l\rfloor+1$.
Use a fixed smooth increasing transition flat at both ends.
Since (S) gives the oscillation on each such cylinder,
$$
  0\le\lambda_l\le\Lambda,\qquad
  \lambda_{l(u)}\ge(1-C_A(B+u)^{-A})\Lambda
                         \qquad(A>0),                             \tag{2}
$$
using the uniform positive floor on units. On nonunits both
sides vanish. Set $M(v,z)=0$ at $v\le H$, and otherwise set
$$
 vM(v,z)=
  \sum_{w\in\mathcal N}
          A_w \chi(t/l(u))F(u+D_w)\lambda_{l(u)}(z_w).           \tag{3}
$$
The trit depth is bounded by $3l(u)+2$. There are at most
$\exp(O(l(u)))$ terms, each with the same bound on any
fixed number of u-derivatives, by the smooth cutoffs.
This gives the asserted derivative estimates for M and r.
The extension at H is smooth by flatness of F and $D_w\le0$.

Take B large first and H sufficiently large afterwards.
At a contributing word, the strict suffix marks in K are
bounded by an absolute constant, and
$\beta_w+A_w C\ll (3/2)^{2l(u)}<v$ for all $u\ge0$ after
this choice of H. Thus these terms are fully present in K,
which proves the pointwise domination.

## 2. Positivity after the new cutoff

At $v\ge H$, multiplying $VM$ by v gives the precise factors
$1/2$ and $3/2$ on the expression (3) at the predecessor.
For a nonempty w in (3), remove the first bit. The remaining
word is in $\mathcal N$. Its new F factor has argument at
least $u+D_w+\delta$. Its $\chi$ factor is at least the old
one. Indeed the predecessor changes u by bounded size,
so changes l by less than $1/3$ for B large, and for
$t\le2l$ one has $(t-1)/(l-1/3)\le t/l$. If the new u
is nonpositive, the old F factor was zero. By (2), and
$D_w\le0$, the increase in F absorbs the relative error
of $\lambda$ uniformly: when $u+D_w>0$ the absolute gain
in F alone is at least $c(1+u)^{-6}$.

The remaining predecessor terms for the empty word are
exactly the strict first-zero terms from fact 2, since their
overall final score is positive. They are disjoint from
those just used. Their F argument is at least $u+\delta$.
Ignoring lengths above $l(u+\delta)$ and using (2) shows
their total is at least
$$
       F(u+\delta)(1-O((B+u)^{-10}))\Lambda(z)
                              -O(\exp(-c_2 l(u))).
$$
Here the length cutoff costs fact 1 and the error vanishes
identically on nonunits. On units this is at least
$F(u)\Lambda(z)+c_3(1+u)^{-6}$ by making B sufficiently
large. This proves both positivity and the claimed floor.
For $v\le H$ only positivity is required and is immediate.

## 3. Shells, flux and precision

Write $\bar h(v)=\int v M(v,z)\,dz$. The Haar mean of
$A_w1_{\rm legal}\Lambda(z_w)$ equals $2^{-t}\int\Lambda$.
Over $\mathcal N$ these means sum to one and their tail at
length t is exponentially small, by last minima and the
binomial estimate in DENOMINATORS. In (3) every $t\le l(u)$
has $u+D_w\ge u-13l(u)$, and $1-F(b)\ll (1+b)^{-5}$ for
$b\ge0$. Thus
$$
               0\le 1-\bar h(v)\ll(1+\log v)^{-5}
                                      \qquad(v\to\infty).
$$
In particular M has harmonic shell mass in the continuum.
On $[Y,2Y]$ for $Y\to\infty$, after fixing parity of m, group
$m/q$ by m modulo $3^k$ with k the common trit depth.
Since q and 2 are units there, ordinary summation on the
resulting progressions gives the shell sum equal to $q/2$
times its Haar integral, with absolute error
$O(3^k Y^{-1+o(1)})=Y^{-1+o(1)}$. Use the supremum plus
variation on each progression. This also holds for arbitrary
subintervals.

Summing $VM-M$ on $Y_q$ up to height X counts each even
predecessor through $2X$ and each odd predecessor through
$(2X-1)/3$, the latter with multiplier c. The difference of
shell masses tends to $q\nu$, with the loss on odd
predecessors summable by the decay already proved. This
gives (1). For the integral, the change of variables in the
two branches gives factors $1/2$ and $1/2$ (including the
trit Jacobian), and c again on the latter branch. The same
two shells give the continuum formula.

For the final assertion split the real variable by a smooth
dyadic partition of unity. On each shell apply smooth
summation to r or $(1-c)M$, with or without the prescribed
trit averaging. Averaging does not increase the trit depth
needed on the shell or any derivative bound. In each residue
class of m, the spacing of the samples in v is $P/q$ with
$P=3^k$ or $2\cdot3^k$. With j integrations by parts,
$j\ge2$, Poisson summation bounds the error on this class by
$$
         O_j\big((q/P)(P/q)^j Y^{-j+o(1)}\big).
$$
Here the $L^1$ norm of the j-th derivative includes the
smooth cutoff. Sum over at most P classes and over dyadic
Y, using $P=Y^{o(1)}$, then take j arbitrarily large.

## 4. Odd inputs

For positive v put
$$
       s(v,z)=\sum_{a\ge0}r(2^av,2^az).
$$
This nonnegative sum is finite pointwise by decay. It
converges uniformly on every compact positive real interval.
On the odd lattice $X_q$ write
$$
       (\mathcal V M)(y)=\sum_{x\in X_q:\ Sx=y} c(x)M(x)
$$
for the weighted transfer through a full odd gap. Expanding
$VM=M+r$ along the doubling predecessor and using decay gives
$\mathcal V M=M+s$ there. Indeed every odd predecessor of
$2^a y$ is an odd start whose next odd state is y.
Every positive numerator is a power of two times a unique
odd numerator. Therefore
$$
       \sum_{x\in X_q} s(x)+\sum_{x\in X_q}(1-c(x))M(x)
                              =q\nu .                            \tag{4}
$$
The sum of s has the same rapid quadrature as r, with
continuum factor $q/2$ on the odd lattice. The trit depth
bound was for M and r. We do not require finite depth for s.
