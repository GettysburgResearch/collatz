# An almost sure logarithmic average at the entropy boundary

**Explore · PROPOSED.** The additive and derivative masses of
[CriticalTree](CriticalTree.md) have an exact averaged relation
under ternary Haar. The conclusion holds whether the derivative
limit is zero or positive. We use a single walk conditioned to
stay nonnegative and an elementary passage estimate. The proof
does not treat the inverse subtrees at different words as
independent.

## 1. Result

Use the notation of [CriticalTree](CriticalTree.md) and
[CriticalTail](CriticalTail.md). Under the independent gap law
$p_g=\beta^{-1}(1-1/\beta)^{g-1}$ with $\beta=a_*$, the increments
$\delta_g=\lambda(g-\beta)$, $\lambda=\log(\beta/(\beta-1))$,
are centered with variance $\sigma^2=\lambda^2\beta(\beta-1)$.
Write $V_n$ for their sum. For trit source $y$ use the two
masses
$$
   F_n(y)=\sum_{|w|=n\ \mathrm{admitted}}e^{-V_n(w)},\qquad
   D_n(y)=\sum_{|w|=n\ \mathrm{admitted}}V_n(w)e^{-V_n(w)} .
$$
Here admission is the congruence of
$\sum_{i\le n}3^{i-1}2^{-\sum_{j\le i}g_j}$ to $y$ modulo
$3^n$, and $V_0=0$. Put $D=\lim_n D_n$ under ternary Haar
probability $H$ and $l_N=\sum_{n\le N}1/n$ starting at one.

We prove
$$
 \boxed{\qquad
     \lim_{N\to\infty}\frac{1}{l_N}
          \sum_{n=1}^N\frac{F_n(y)}{\sqrt n}
                 = c D(y)\quad H\text{-almost surely},\qquad
           c=\frac{\sqrt{2/\pi}}{\sigma}.
       \qquad}                                                   \tag{1}
$$
This gives a common almost sure logarithmic average of
$\sqrt n F_n$, beyond the tightness results of CriticalTree.
It involves no assertion that the unaveraged normalized
densities converge. If $D$ is nonzero, §5 uses recurrence to
remove the growth condition on uniqueness of the nonnegative
fixed point in [CriticalTail](CriticalTail.md).

## 2. A quantitative survival probability

Fix $x\ge0$, set $X_j=x+V_j$ and use
$\tau=\min\{j\ge1:X_j<0\}$. Let
$$
        r_m(x)=\Pr_p(\tau>m),\qquad h(x)=x-\mathbb E_p X_\tau .
$$
Use $h(x)=0$ for $x<0$. As in [CriticalTail §5](CriticalTail.md),
$h$ is harmonic for the killed walk and $x<h(x)\le x+d_0$,
$d_0=\lambda(\beta-1)$. In fact $h(x)\asymp1+x$ on $x\ge0$,
since at $x<d_0/2$ a first gap one gives overshoot at least
$d_0/2$. We use $r_m(x)\ll h(x)/\sqrt m$ from
[CriticalTree (5)](CriticalTree.md) for $m\ge1$.

We claim, uniformly on $x\ge0$,
$$
            \left|\frac{\sqrt m\,r_m(x)}{h(x)}-c\right|
                         \ll m^{-1/8}+\frac{x}{\sqrt m}.          \tag{2}
$$
First use the heat equation. For the standard normal distribution
function $\Phi$ put
$u(t,x)=2\Phi(x/(\sigma\sqrt t))-1$ on the whole real line.
It satisfies $\partial_t u=(\sigma^2/2)\partial_{xx}u$ and
$\|\partial_{xxx}u\|_\infty\ll t^{-3/2}$,
$\|\partial_{tt}u\|_\infty\ll t^{-2}$.
At a step decreasing time from $t+1$ to $t\ge1$, Taylor
expansion, the heat equation and the finite third absolute
moment give
$$
      |\mathbb E_p u(t,x+\delta_g)-u(t+1,x)|\ll t^{-3/2}.
$$

Take $b=\sqrt m$ and compare $u(m+b,x)$ with the expectation
of $u(m+b-j,X_j)$ stopped at $j=m\wedge\tau$.
The accumulated error is $O(b^{-1/2})$ by summing the step
bounds. On an exit the value has absolute size $O(b^{-1/2})$
by bounded overshoot. On survival,
$1-u(b,X_m)\ll\exp(-c'X_m^2/b)$ for a constant $c'>0$.
The unconditional maximum atom of $X_m$ is $O(1/\sqrt m)$
by the negative binomial law, on a lattice of fixed spacing.
Thus the survivor error is $O(\sqrt{b/m})$ in expectation.
The difference between $u(m+b,x)$ and $u(m,x)$ is $O(b/m)$
by the time derivative bound. We obtain
$$
                   r_m(x)=u(m,x)+O(m^{-1/4}).
$$

Restart at $j=\lfloor m^{3/4}\rfloor$ for large $m$.
The approximation above costs $O(r_j(x)m^{-1/4})$ in
$r_m(x)$. On survival to $j$ use
$$
 u(m-j,X_j)=c X_j/\sqrt m
             +O(j X_j/m^{3/2}+X_j^2/m).
$$
By harmonicity,
$\mathbb E_p[X_j\mathbf1_{\{\tau>j\}}]=h(x)+O(r_j(x))$.
By stopping the square martingale,
$$
 \mathbb E_p[X_j^2\mathbf1_{\{\tau>j\}}]
          \le x^2+\sigma^2\mathbb E_p(j\wedge\tau)
          \ll x^2+h(x)\sqrt j .
$$
Multiplying by $\sqrt m/h(x)$ and using the survival bound
gives (2).

## 3. The conditioned walk and its observed trits

Fix $a\ge0$ and now start $X_j=a+V_j$. Use the conditioned
law of [CriticalTail §5](CriticalTail.md), writing $\mathbb E^+$
for its expectation. An initial word has its independent gap
probability multiplied by
$\mathbf1_{\{\tau>n\}}h(X_n)/h(a)$.
Let $Y$ be its trit address with law $\nu_a$ and $Y_n$ its
first $n$ trits. Set
$$
 F_n^a=\sum_{\substack{|w|=n\ \mathrm{admitted}\\\tau>n}}e^{-V_n},
 \qquad
 M_n^a=\sum_{\substack{|w|=n\ \mathrm{admitted}\\\tau>n}}
                                    e^{-V_n}h(X_n).
$$
Then $M_n^a/h(a)$ is the trit cylinder density of $\nu_a$,
and the variables
$$
 Z_n=\sqrt n/h(X_n),\qquad
 R_n=\sqrt n F_n^a/M_n^a
$$
satisfy $R_n(Y)=\mathbb E^+[Z_n\mid Y_n]$, with zero used
for $0/0$.

We will use
$$
         \mathbb E^+ R_n^2\le\mathbb E^+ Z_n^2\ll_a1,\qquad
         \mathbb E^+ X_n^2\ll_a n.                              \tag{3}
$$
For the first bound use
$\mathbb E^+ Z_n^2=(n/h(a))\mathbb E_p[\mathbf1_{\{\tau>n\}}/h(X_n)]$.
On $0\le X_n\le\sqrt n$ each possible height $x$ has surviving
probability $O_a((1+x)n^{-3/2})$ by
[CriticalTree (5)](CriticalTree.md), and there are $O(\sqrt n)$
possibilities. Above $\sqrt n$ use the survival bound and
$1/h(X_n)\le1/\sqrt n$.
For the second bound use $h(x)\ll1+x$ on nonnegative $x$,
the stopped second moment in §2 and
$$
       \mathbb E_p[X_n^3\mathbf1_{\{\tau>n\}}]\ll_a n .
$$
Indeed the stopped cube has expected increment at time $j$
equal to the expectation of
$\mathbf1_{\{\tau>j\}}(3\sigma^2 X_j+\mathbb E_p\delta_g^3)$,
bounded in absolute value by a constant depending on $a$.
At exit its negative value has bounded magnitude.

For $1\le i\le j/2$, by conditioning first on $Y_j$,
then on the first $i$ gaps, we have
$$
 \begin{aligned}
 \mathbb E^+[(R_i-c)(R_j-c)]
   &=\mathbb E^+[(R_i-c)(Z_j-c)]\\
   &=\mathbb E^+\left[(R_i-c)
           \left(\frac{\sqrt j\,r_{j-i}(X_i)}{h(X_i)}-c\right)\right].
 \end{aligned}
$$
The second line uses the conditioned transition applied from
the current height. Equations (2), (3) and Cauchy–Schwarz bound
the absolute value by $O_a(j^{-1/8}+\sqrt{i/j})$.
For $j/2<i\le j$ use $O_a(1)$.

Put $B_N=\sum_{j=1}^N R_j/j$. Summing the last estimates with
weights $1/(ij)$ gives
$$
             \mathbb E^+[(B_N/l_N-c)^2]\ll_a1/l_N .
$$
For $N_k=\lceil e^{k^2}\rceil$, $k\ge1$, the right sides
are summable, so along that subsequence the averages converge
almost surely and their supremum has finite second moment.
Since $B_N$ is nondecreasing and $l_{N_{k+1}}/l_{N_k}\to1$,
this gives
$$
            B_N/l_N\longrightarrow c\quad \nu_a\text{-a.s.},
            \qquad
            U=\sup_{N\ge1} B_N/l_N\in L^2(\nu_a).                \tag{4}
$$

## 4. Returning to Haar, including a singular law

Under Haar, $M_n^a$ converges almost surely to a finite
nonnegative $D^a$ by [CriticalTail §5](CriticalTail.md), with
$D^a\,dH\le h(a)\nu_a$. On $\{D^a>0\}$, (4) therefore holds
for Haar almost every point. There,
$$
  \frac1{l_N}\sum_{n=1}^N\frac{F_n^a}{\sqrt n}
           =\frac1{l_N}\sum_{n=1}^N M_n^a(B_n-B_{n-1})
           \longrightarrow cD^a
$$
by convergence of the factors $M_n^a$ and nonnegativity of
the increments, with $B_0=0$.

On $\{D^a=0\}$ the ratio $B_N/l_N$ need not be controlled
directly by (4). Instead take the finite measure
$h(a) U^2\,d\nu_a$. Its trit densities relative to $H$ form
a nonnegative martingale, bounded along almost every Haar path
by some $K^2$ depending on the path. At date $n$ they
dominate $M_n^a(B_n/l_n)^2$ since the ratio is known from the
first $n$ trits. For any $\epsilon>0$ choose $n_0$ so that
$M_n^a\le\epsilon$ for $n\ge n_0$ on the path in question.
For $n_0\le n\le N$ with $B_n>0$ we have
$$
      M_n^a\le\min\{\epsilon,(K l_N/B_n)^2\}.
$$
Hence by integrating a decreasing function,
$$
 \sum_{n=n_0}^N M_n^a(B_n-B_{n-1})
       \le\int_0^\infty\min\{\epsilon,(K l_N/t)^2\}\,dt
       = 2K l_N\sqrt\epsilon .
$$
Zero $B_n$ terms give zero increments. Dividing by $l_N$ and
letting $\epsilon$ decrease proves the same convergence with
limit zero.

Take countably many integer $a$. By [CriticalTree §2](CriticalTree.md),
for almost every Haar source some $a$ works at all depths with
no deletions, and $D^a=D$ there almost surely. This proves (1).

## 5. Recurrence and unrestricted uniqueness in the nonzero case

Suppose $D$ is positive on a set of positive Haar measure, hence
positive and finite almost everywhere on the units $U_3$ by
[CriticalTree §3](CriticalTree.md). Put $m=D\,dH$ there, an
infinite sigma-finite measure. Write $I_g y=(2^g y-1)/3$,
$f_g z=(1+3z)/2^g$ and define for nonnegative tests $b$
$$
 \begin{aligned}
   P b(y)&=\sum_{g:I_g y\in U_3}
                \frac{3p_gD(I_g y)}{D(y)} b(I_g y),\\
   Q b(z)&=\sum_g p_g b(f_g z).
 \end{aligned}
$$
These are Markov kernels almost everywhere, by the fixed point
equation. They are adjoint in $m$ by change of variables since
$f_g$ scales Haar by $1/3$ on its image. In particular both
preserve $m$.

For $b=1/D$ on the units we have $\int b\,dm<\infty$ and
$$
                    P^n b\ge F_{n+1}/(3D).
$$
Indeed after cancellation of intermediate densities the numerator
counts all admitted words with terminal unit using weights
$e^{-V_n}$. Only these words can be extended, with total extra
factor at most three. Thus (1) implies
$\sum_{n\ge0}P^n b=\infty$ almost everywhere for $m$.

For a measurable set $E$ of finite $m$-measure define
$k(z)=\mathbf1_E(z)$ times the probability under $Q$ from $z$
of never returning to $E$ after time zero. The last-visit
events are disjoint, so $\sum_{n\ge0} Q^n k\le1$. Integrate
against $b\,dm$ and use adjointness to conclude $k=0$ almost
everywhere. Thus almost every start in $E$ returns almost surely.
This holds for $P$ as well. Indeed for each $j\ge1$ the integrated
probability of first return at $j$ starting with
$\mathbf1_E\,dm$ is the same for both kernels by reversing
the product of the kernels with intervening multiplication by
$\mathbf1_{E^c}$. Summing and using $m(E)<\infty$ proves the
claim. Iterating returns gives infinitely many visits almost
surely, since invariance prevents hitting an exceptional null
set at any finite date from almost every start.

Let $u$ be a bounded nonnegative function with $Pu\le u$.
Then $d=u-Pu\ge0$ satisfies $\sum_{n\ge0}P^n d\le u$.
If $d>0$ on positive measure, some set $E$ of finite positive
measure has $d$ bounded below by a positive constant.
Infinitely many visits contradict the last inequality.
Thus $Pu=u$ almost everywhere.

Now let $f$ be **any** Haar almost everywhere finite nonnegative
function on the units satisfying
$$
             f(y)\ge\sum_{g:I_g y\in U_3}3p_g f(I_g y).
$$
Then $v=f/D$ satisfies $Pv\le v$. For
$\phi(t)=t/(1+t)$, Jensen gives
$P\phi(v)\le\phi(Pv)\le\phi(v)$. The bounded case forces
equality, so by strict concavity $v(I_g y)=v(y)$ almost
everywhere on each legal branch. A nonsingular change of
variables gives $v(f_g z)=v(z)$ for almost every unit $z$
simultaneously for all $g$. Every unit $y$ has some $g$
through six with $I_g y$ a unit, since two generates the units
modulo nine. Applying the identities to $g,g+1$ gives
$v(y/2)=v(y)$ almost everywhere. Halving is ergodic for Haar
on the units by transitivity at every finite precision.
Consequently $f$ is a scalar multiple of $D$ almost everywhere
on the units.

This removes the tail hypothesis for that uniqueness assertion
**if** $D$ is nonzero. It does not exclude a heavier fixed point
when $D=0$, decide the sign alternative or transfer Haar almost
sure convergence in (1) to a specified integer.
