# The constant term of a nonlinear trit sum

**Explore · PROPOSED, written proof using the inputs below.** The
formal calculation with a finite periodic table gives the same
constant $-1/9$ at all sufficiently large depths, even at depths
growing almost to the number of trits in the observation scale.
In the full ordinary sum **each escaping component costs exactly
one more unit** in the limit. The order of summation is essential.

Use $h_n,h$ of [Representatives](Representatives.md), both for
ternary addresses with normalized Haar probability $m$ and for
ordinary positive integer addresses with their specified pointwise
values. Use $T(x)=(3^e x+e)/2$ with $e=x\bmod 2$. Logs in this
note are natural unless marked otherwise. Put
$$
 \begin{aligned}
   A(y)&=h(2y)/2,&
   B(y)&=\tfrac32\mathbf1_{y\equiv2\bmod3}h((2y-1)/3),\\
   F(v)&=1-e^{-v},&
   J(t)&=\sum_{y\ge1}F(t A(y)/y)F(t B(y)/y),\quad t>0 .
 \end{aligned}
$$
Define $A_n,B_n,J_n$ with $h_n$ in place of $h$. These tables
require only the ternary law of [Representatives §1](Representatives.md).
Define $E(a,b)=(a+b)\log(a+b)-a\log a-b\log b$ with
$0\log0=0$, and $c_n=\int E(A_n,B_n)\,dm$.

Let $C$ run over escaping components of positive integers, two
starts equivalent when their trajectories meet at possibly
different dates. Let $H_C=\nu d(\mathbf1_C U)>0$ be their
weights in [Rounding](Rounding.md), where $d$ denotes the
ordinary natural mean, $\nu=\log 2-\tfrac12\log3$ and
$U(x)$ is the product of $3v/(3v+1)$ over odd departures on
the infinite trajectory from $x$. We use [Nonlinear flux (1)–(3)][old]
and [PR #246, Flux (4)][flux], including their stated inputs,
in addition to Representatives. In particular
$\sum_C H_C\le\nu$.

**Theorem.** As $t\to\infty$, for every $M>0$,
$$
 \boxed{\displaystyle
   J(t)=\nu t-\frac19-\sum_C(1-e^{-t H_C})
                              +O_M((\log t)^{-M}).}                 \tag{1}
$$
In particular $J(t)-\nu t$ tends to $-1/9$ minus the number of
escaping components, with $-\infty$ allowed. In contrast, for
every fixed $0<\epsilon<1$ and $M>0$,
$$
 \boxed{\displaystyle
   J_n(t)=c_n t-\frac19+O_{\epsilon,M}(t^{-M}),\qquad
           n_0\le n\le (1-\epsilon)\log_3 t.}                     \tag{2}
$$
Here $n_0$ is absolute and $c_n\to\nu$.
Both leading coefficients are the corresponding trit integrals.
The limit in (1) does not count extra cycles.

## 1. Binary splitting of the earlier nonlinear identity

Write $p_y=h(y)/y$ and $w_x=3x/(3x+e)$ for $e=x\bmod2$.
Then
$$
           p_y=\sum_{Tx=y}w_x p_x=(A(y)+B(y))/y.                 \tag{3}
$$
This follows from Flux (4) by assigning each visit after time
zero to its immediate predecessor with the last multiplier $w_x$.
The single time-zero exception has zero natural mean. This
identity holds on periodic points with the full weighted count of
visits from that input.

Use the convex Lipschitz function $\Psi(v)=tv-F(tv)$ in
[Nonlinear flux (2)][old]. The incoming defect there at odd $y$
can be split into binary defects at $y,2y,4y,\ldots$. Indeed the
individual odd incoming masses $w_x p_x$ are indexed by legal
gaps $g$ with $2^g y=3x+1$. By the full odd recursion there and
(3), $p_{2^r y}$ is the sum over $g>r$. Thus
$p_{2^r y}\to0$, and the telescoping binary split is exact.

The binary defect for a sum $a+b$ is
$\Psi(a+b)-\Psi(a)-\Psi(b)=F(ta)F(tb)$. Hence the earlier
identity with the earlier linear balance gives
$$
 J(t)+D(t)=\nu t-\sum_C F(tH_C),\qquad
 D(t)=\sum_{x\ {\rm odd}}
       \left[F\left(\frac{th(x)}x\right)
          - F\left(\frac{th(x)}{x+1/3}\right)\right].              \tag{4}
$$
All series here are finite sums or convergent sums of
nonnegative terms. The claimed new asymptotic in (1) amounts
to evaluating $D(t)$ to additive $o(1)$ with the specified rate.

## 2. An absolute estimate for the damping term

For $a\ge0$ put
$$
 L_x(a)=F(ta/x)-F(ta/(x+1/3))
       =\int_x^{x+1/3}\frac{ta}{v^2}e^{-ta/v}\,dv .
$$
By Representatives (1)–(2) there is $c>0$ such that the
values of $h,h_n$ for $n\ge n_0$ are either zero on nonunits
or at least $c$ on units. For $a\ge c$ the integral gives
$$
       0\le L_x(a)\ll x^{-1}e^{-ct/(4x)},\qquad
                      |L_x'(a)|\ll_c x^{-1}.
$$
For the derivative use boundedness of $z(1-z)e^{-z}$ on
$z\ge0$. The first inequality also holds for $L_x(0)$.

Take $n=\lfloor (\log_2 t)/16\rfloor$ and define $D_n$
with $h_n$ replacing $h$. (For small $t$ this notation is
unneeded.) Below $t^{1/2}$ the total cost in either series
is negligible by the first inequality. For
$t^{1/2}\le X\le t^2$, compare on $[X,2X)$ using
Representatives (3) and the derivative estimate there on the
generic set. On the exceptional set charge the first bound for
both terms. This costs
$O_K((\log t)^{-K}+X^{-\delta})$ per octave for every $K>0$
and an absolute $\delta>0$.

Above $t^2$ use $L_x(a)\ll t a/X^2$ on each generic set.
There $\sum h(x)=O(X)$ by the same estimate of Representatives,
since $h_n$ is nonnegative periodic of mean one and period
$3^n\le X$. For $h_n$ this works on the entire octave.
The exceptional set again costs $O(X^{-\delta})$. Summing
the tails and the $O(\log t)$ central octaves, with $K>M+2$,
gives
$$
                   D(t)=D_n(t)+O_M((\log t)^{-M}).               \tag{5}
$$

For each odd unit class modulo $m_0=2\cdot3^n$, take $a=h_n$
on that class. The density $v\mapsto ta\,v^{-2}e^{-ta/v}$
on the positive half-line has mass one and total variation
$O(1/(ta))=O(1/t)$. Keeping the intervals of length $1/3$
to the right of the members of the class therefore gives
$1/(3m_0)+O(1/t)$ by integration against a periodic mask.
Indeed the primitive of the centered mask is bounded by one.
A fraction $1/3$ of the classes are odd units. This proves
$D_n(t)=1/9+O(3^n/t)$ and completes (1). Monotone convergence
applies to $\sum_C F(tH_C)$.

## 3. The periodic comparison

For a single residue $r=1,\ldots,q$ modulo $q=3^{n+1}$ use
$a=A_n(r)$, $b=B_n(r)$. The class contributes zero unless
$r\equiv 2,8\bmod9$ once $n\ge n_0\ge1$, by the unit
criterion. In those two classes $a,b$ are uniformly bounded
below by a positive constant. Put
$$
             f(v)=F(a/v)F(b/v),\qquad f(0)=1.
$$
For every integer $j\ge1$, $f^{(j)}(0)=0$ and
$\int_0^\infty |f^{(j)}(v)|\,dv\ll_j1$ uniformly. Indeed
each nonconstant exponential term is $e^{-u/v}$ with
$u=a,b$ or $a+b$, and its derivative integral of order $j$
scales by $u^{1-j}$.

We have $\int_0^\infty f(v)\,dv=E(a,b)$ by integration by
parts or differentiation in $a$ followed by integration from
zero. Euler–Maclaurin with shift $r/q$ gives for $j\ge2$
$$
 \sum_{\ell\ge0} f((r+\ell q)/t)
     =\frac{t}{q}E(a,b)+\left(\frac12-\frac rq\right)
                                  +O_j((q/t)^{j-1}).
$$
Summed over the eligible classes the constant is
$(1/2-2/9)+(1/2-8/9)=-1/9$. Taking $j$ sufficiently large
in terms of $\epsilon,M$ proves (2).

Finally the Haar assertions in Representatives §5 give
$L^1$ convergence with a bounded $L^{1+\eta}$ norm also for
$A_n,B_n$ and their sum, by change of variables. Hence the
integrals of $u\log u$ converge by uniform integrability.
The identity $h=A+B$ holds almost everywhere. To see this,
split the first inverse gap in $h_{n+1}$ according as its
length is one or greater than one, giving
$$
 h_{n+1}(y)=\tfrac12 h_{n+1}(2y)
       +\tfrac32\mathbf1_{y\equiv2\bmod3}h_n((2y-1)/3),
$$
then pass to the limit. Since $\int h\,dm=1$, changing
variables gives
$$
  \lim_n c_n=\int E(A,B)\,dm
       =-\tfrac12\log(1/2)-\tfrac12\log(3/2)=\nu .
$$

## 4. What would suffice

An eventual escaping component requires
$\limsup_{t\to\infty}(J(t)-\nu t)\le -10/9$. Thus a
subsequence with a bound strictly above $-10/9$ by any
fixed margin would exclude all positive escapes. Equivalently,
using (2), it suffices that on some such sequence the **signed**
difference
$$
                   J_n(t)-c_n t-J(t)+\nu t
$$
stay below one by a fixed margin. This is open. In particular,
weak comparison of $h_n$ and $h$ on ordinary intervals as
in Representatives does not give that estimate. The damping
term has an extra factor $1/x$ on an octave, whereas changing a
single address in the product sum near $y=t$ can cost order one.

[check_constant.py](check_constant.py) checks the finite trit
recursion, the periodic mask and the Euler constant exactly,
and finite truncations of the exponential test
numerically. It does not estimate the missing signed difference.

[old]: https://github.com/GettysburgResearch/collatz/blob/bb8ef9cc2c76231ef0338935ce6ac222f0927862/research/ordinary-descent-20261212/riemann/FLUX.md
[flux]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/FLUX.md
