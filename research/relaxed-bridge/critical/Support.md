# Counting distinct real gaps at a prescribed integer

**Explore · PROPOSED, source-qualified.** This addresses the
small-multiplicity issue left open immediately after [PR 252,
Fibres (2)][fib]. It uses the weighted theorem in that note with
all its inputs, and the finite-arm argument of [Hits §§2–4](Hits.md).
There is no uniformity assertion over growing targets.

[fib]: https://github.com/GettysburgResearch/collatz/blob/d391e10ff369ff9de9fcc2c48b39e9e8284f5221/research/survival-mixing-20261220/FIBRES.md

## 1. The unweighted measurement

Fix a positive integer $b$. Write $\tau_b$ for first shortcut
visit time to $b$, infinite on misses, and $Q_m$ for the odd count
through $m$ steps. Use
$$
 x_k=1+\lfloor 2^m t/3^k\rfloor,\qquad
 K_m^b(t)=\#\{0\le k\le m:\tau_b(x_k)=m,\ Q_m(x_k)=k\}.
$$
This is a finite test at each date. The support in $t$ is in
$[0,b]$. Let $\nu=\log(2/\sqrt3)$, and for each successful launch
$x$ ending at date $m$ set $a(x)=3^{Q_m(x)}2^{-m}x$. For bounded
continuous $g$ on $[0,b]$ write $P_g$ for the natural mean of
$\mathbf1_{\tau_b<\infty}\,a(x)g(a(x))$.

For **every bounded continuous** $\psi$ on $[0,\infty)$ we claim
$$
 \boxed{
 \lim_{M\to\infty}\frac1M\sum_{m=1}^M\sqrt m
   \int_{\{K_m^b>0\}} g(t)\psi(K_m^b(t)/\sqrt m)\,dt
       =\nu P_g\int_0^\infty\psi(z)\frac{4z e^{-z^2}}{\sqrt\pi}\,dz .
 }                                                                 \tag{1}
$$

For $\psi=1$ the right side is $2\nu P_g/\sqrt\pi$. The same
holds for $g(t)=1/t$ on deleting the start $x_k=1$, with $P_g$
the natural density $p_b$ of visits to $b$. In particular at
$b=4$ it is $2\nu p_1/\sqrt\pi$ because every positive start
other than 1 and 2 that reaches 1 must have passed through 4.
Thus ordinary Collatz is equivalent to the distinct-gap limit
there attaining $2\nu/\sqrt\pi$ by [Mean](Mean.md) and positive
basin mass. We do not determine that limit independently.

[Fibres (1)][fib] already proves (1) after inserting a cutoff
near zero in $\psi$, by using $\psi(z)/z$ there as the weighted
test. It suffices to show
$$
 \lim_{\epsilon\downarrow0}\limsup_{M\to\infty}
  \frac1M\sum_{m=1}^M\sqrt m\,
       |\{t:0<K_m^b(t)\le\epsilon\sqrt m\}|=0,                  \tag{2}
$$
with Lebesgue length. Work after removing the possible date of
the first visit of 1 to $b$. This removes only a bounded term
in the unnormalized sum. For every remaining witness the simple
path bound cited in Fibres §1 yields $a(x_k)\ge c b$ for some
absolute $c>0$, since all departures before a first visit are
distinct. Thus $c b/2\le t\le b$ since $x_k\ge2$. This also
justifies using a bounded extension for the harmonic test.

## 2. A bound for a family of launches on one interval

Let $N$ tend to infinity and $w$ be uniform Lebesgue on
$[c'2^N,C'2^N]$ with $0<c'<C'$ fixed. Take the simultaneous
integer inputs, up to null endpoints,
$$
          y_i=\lceil 3^i w\rceil,\qquad
            0\le i\le\lfloor4\sqrt N\rfloor ,
$$
with respective initial grades $i$.

Call two arms equivalent if at date $B=\lfloor N/2\rfloor$
both states and grades agree. Let $D_N$ be the number of
classes, and $D_N(\eta)$ the number containing an index between
$\frac12\sqrt N$ and $3\sqrt N$ and containing at most
$\eta\sqrt N$ indices in all. Then
$$
 \mathbb E D_N\ll1,\qquad
           \lim_{\eta\downarrow0}\limsup_N\mathbb E D_N(\eta)=0.
                                                                    \tag{3}
$$
Here are the details for adapting Hits. Write $w=X-v$ with
$X=\lceil w\rceil$ and $0\le v<1$. Enlarge the integration
interval to a bounded number of full blocks of $2^N$ unit
intervals, costing a fixed factor on these nonnegative quantities.
On each block $v$ and the low $N$ bits of $X$ are independent
uniform variables. Fix $v$. Then
$$
       y_i=3^i X-\lfloor3^i v\rfloor,\qquad
       y_{i+1}=3y_i-d_i,\quad d_i\in\{0,1,2\}.
$$
The estimates use only the low $B$ bits, since equal grades
give equal coefficients on the unread tape. Adjacent arms
use a single comparison of gap one with bounded integer
displacement, starting immediately, giving nonmeeting at
date $l$ of probability $O((1+l)^{-1/2})$ and the first
bound in (3).

At the cut $t=\lfloor\delta^2 N\rfloor$ of Hits §2 the grade
centers are now $i+t/2$ instead of $(r+t)/2$. Their variation
on a block of $\lceil\sqrt t\rceil$ indices is still at most
$\sqrt t$. The same initial and adjacent tests give (3) of
Hits for the maximum normalized deviation, uniformly in $v$.
The displacement estimate of Hits §3 holds with initial
intercepts $-\lfloor3^i v\rfloor$ of logarithmic size
$O(\sqrt N)$ and deterministic initial grades $i$.

The order at the cut, the three-arm argument, and bracketing
by a grid at spacing $\lceil\delta\sqrt N\rceil$ therefore
apply verbatim, since the centers now have slope one and
the interior range is padded on both sides by at least
$\frac12\sqrt N-O(1)$. The expected number of classes
at date $B$ meeting this interior range but missing the grid
tends to zero in the same iterated limit. A grid class with
at most $\eta\sqrt N$ indices costs $O(\eta+N^{-1/2})$ per
grid point by the adjacent estimate. This proves (3).

## 3. Amortizing one class over the possible dates

Write $\gamma=\log_2 3$. For each pair $m,t$ in (2), select
**one** witness $k$, for example the least, and put
$n=\lfloor m-\gamma k\rfloor$. We may discard $n$ below any
large fixed cutoff at a bounded unnormalized cost. Indeed then
$x_k$ is bounded, hence the finite first hit dates of those
launches form a finite set. Each date contributes a bounded
length. For every remaining pair use **all** integers
$$
  \lceil\sqrt n\rceil\le d\le\lfloor2\sqrt n\rfloor,\qquad
  k_0=k+d,\qquad N=\lfloor m-\gamma k_0\rfloor.
$$
There are $\gg\sqrt n$ choices, and $N=n+O(\sqrt n)$, so
assigning weight $C/\sqrt N$ to each covers the original
unit weight. No constraint $k_0\le m$ is necessary.

Change variables within each $m,k_0$ by
$w=2^{m-\gamma k_0}t$. Then $dt\le 2^{-N}dw$ in the integral
bound, and $w$ lies in the fixed range
$[(cb/2)2^N,2b\,2^N]$. The launch $x_k$ is $y_d$ from §2,
apart from null endpoints. Its index is interior there. No
$y_i$ in that family can hit $b$ by date $B$ for sufficiently
large $N$, since $y_i/2^B>b$.

Hence every member $y_i$ of the class of $y_d$ also has its
**first** visit at $m$ and satisfies $Q_m(y_i)+i=k_0$. In
particular $0\le k_0-i\le m$, and it supplies a distinct
witness in the original test, since $y_i=x_{k_0-i}$.
Consequently this whole class has size at most
$\epsilon\sqrt m$ in (2).

Most importantly, at fixed $N,w$ a given class can be charged
at most once. Its future determines both $m$ and $k_0$ by
the first visit and its adjusted grade. Those determine $t$,
then the selected $k$ and therefore $d$. This saves the sum
over the possible first-visit dates without any estimate for a
single terminal atom.

Using $\sqrt m\le\sqrt M$ and the Jacobian, (2)'s expression
is therefore at most a vanishing error plus
$$
       \frac{C_b}{\sqrt M}\sum_{1\le N\le M}\frac1{\sqrt N}
                   \mathbb E D_N(\epsilon\sqrt{M/N}).
$$
Below $N=\delta M$ use $D_N$ for a cost $O_b(\sqrt\delta)$.
Above that cutoff use (3) with $\eta=\epsilon/\sqrt\delta$,
first sending $M$ to infinity and then $\epsilon$ to zero.
Let $\delta\downarrow0$. This proves (2) and (1).
