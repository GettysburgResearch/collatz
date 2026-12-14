# A single escape forces a large cohort at prescribed finite times

**Proposed theorem.** The first part is elementary. The large-interval
conclusions use two stated estimates from PR 231. None of the conclusions
rules out escape. A cycle alone need not supply the witnesses here.

Let $T$ be the shortcut, $Sx=(3x+1)/2^{v_2(3x+1)}$ on odd $x$, and
$u$ the odd part of $n$. Measure the accumulated loss at the first
$N$ **odd** departures by
$$
 B_N(n)=1-\prod_{i=0}^{N-1}\frac{3 S^i u}{3 S^i u+1}.
$$
This takes values in $[0,1)$, is nondecreasing in $N$ and is a finite
rational observable. Use natural logs and put
$\nu=\log 2-(\log 3)/2$. Fix any $0<\rho<2/3$.

Suppose there is an unbounded positive trajectory. The following
hold for $0<\epsilon<\epsilon_0$ where $\epsilon_0$ can depend on the
trajectory. All other constants in conclusions 1 and 2 depend at most
on $\rho$.

1. At **every** integer $N\ge N_0$, there are distinct odd starts
   $x$ on that very trajectory, all in
   $[c/\epsilon,C N/\epsilon]$, with
   $\rho\epsilon\le B_N(x)\le\epsilon$, and
   $\sum_x 1/x\ge c\epsilon$. They can all be selected from one
   block of $N$ consecutive odd visits.
2. At any sufficiently large $X$, for **all but**
   $O(\epsilon^{-1}\log X)$ integers $N$ in
   $[N_0,c\epsilon X]$, at least $c\epsilon X$ starts
   $n\in[X,2X]$ satisfy
   $$
              \rho\epsilon\le B_N(n)\le\epsilon.                 \tag{1}
   $$
   They can all be taken in the same escaping component.
3. There are no exceptional times if we enlarge the source interval to
   $[X,4X]$ and require, for any fixed $A>0$,
   $$
        \frac{\log X}{2\nu}+3\sqrt{\log X}\le N,
        \qquad \log(N/\epsilon)\le A\sqrt{\log X}.             \tag{2}
   $$
   In this version the lower bound is $c_{\rho,A}\epsilon X$, for
   sufficiently large $X$ in terms of $\rho,A$.

In particular, to exclude escape it suffices to prove that at
$\epsilon=X^{-1/3}$ the average number satisfying (1) for
$n\in[X,2X]$, $X^{3/5}\le N\le 2X^{3/5}$, is $o(X^{2/3})$
along some unbounded sequence of $X$. Or take just one time
$N=\lfloor e^{\sqrt{\log X}}\rfloor$, $\epsilon=1/N$, and prove
$o(X/N)$ on $[X,4X]$. These upper bounds are **open**. They concern
an interval of *positive* losses, so arbitrarily small losses do not
count. A trajectory that eventually reaches one can still contribute at
finite times.

## 1. The last downward crossing

Write $x_i=S^i x_0$ for the escaping odd orbit. Its entries are distinct,
hence $x_i\to\infty$. All $x_i$ with $i\ge1$ are ternary units.
Set $b_i=B_N(x_i)$. We need an estimate uniform even if the last loss
of an $N$-step observation is unusually large.

For odd $x$ write $L_i=\sum_{j<i}v_2(3 S^j x+1)$. The affine
iteration gives
$$
 \frac{1}{1-B_N(x)}
 =\frac{2^{L_N}S^N x}{3^N x}
 =1+\frac1x\sum_{i<N}\frac{2^{L_i}}{3^{i+1}}
 \ \ge\ 1+\frac{d_N}{x},\qquad d_N=1-(2/3)^N .
$$
As $B_{N-1}\le B_N$,
$$
 b_i\le b_{i+1}+\frac{1-b_{i+1}}{3x_i+1}
     \le b_{i+1}\left(1+\frac1{2d_N}\right),                    \tag{3}
$$
where $2x_{i+1}\le3x_i+1$ was used. No growth assumption other
than escape was made.

Choose $\eta>0$ small and $N_0$ large enough that
$(1-\eta)/(1+1/(2d_N))>\rho+4\eta$ for $N\ge N_0$.
Take $\epsilon_0<1/(3x_0+1)$. Since $b_0>\epsilon$ and $b_i\to0$
at each fixed $N$, let $j_0$ be one plus the last index with
$b_i>(1-\eta)\epsilon$. By (3),
$$
 b_{j_0}>(\rho+4\eta)\epsilon,\qquad
 b_j\le(1-\eta)\epsilon\quad(j\ge j_0).
$$
Put $a_j=1/(3x_j+1)$. Starting at $j_0$, take the shortest block
with $\sum a_j\ge 2\eta\epsilon$. It has at most $N$ terms since
$B_N$ is bounded above by the sum of the losses of its factors.
By $b_i\le b_{i+1}+a_i$, throughout this block
$$
             (\rho+2\eta)\epsilon < b_j\le(1-\eta)\epsilon.       \tag{4}
$$
Discard terms with $x_j>N/(\eta\epsilon)$. Their total $a_j$ is
at most $\eta\epsilon/3$. Since $a_j\le b_j$ we also have
$1/x_j\le4\epsilon$. This proves 1, with the margins (4).
The selected indices may depend on $N$.

## 2. Attaching disjoint families with small extra losses

Here and below use [PR 231, RECORD_CONES, (1)–(3), (7) and the
consequence of (10)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md),
including the signed mixing input specified there. We state the exact
consequences used. A source $n$ is in the cone at $r\ge3$ if it
hits $r$ after $t$ shortcuts with $q$ odd steps, every nonempty
suffix having odd fraction strictly below $22/35$. Include date zero.
Write $R=2^t/3^q$ and $\gamma=\log 2-(22/35)\log 3>0$.
On each such path
$$
 R\ge e^{\gamma t},\qquad (r-C_0)R\le n\le rR,\qquad
                    1-B_q(n)=n/(rR)                             \tag{5}
$$
with $C_0=1/(2(1-e^{-\gamma}))$. For $r$ prime to three,

* the cone has $\gg X/r$ members in $[X,2X]$ uniformly once
  $X/r$ exceeds an absolute constant, by subtracting the two
  uniform counting asymptotics;
* for any fixed $D$ and sufficiently large $t$, the cell $(t,q)$
  has $\gg_D R/\sqrt t$ members if $|q-t/2|\le D\sqrt t$.
  Indeed in (2) of the cited note use the test $g(u)=u$ to
  count without weights, use the positive lower bound for
  $\eta_r(u)$ there, and compare the binomial mass to $t^{-1/2}$
  by Stirling. The $O(t^{-1})$ error is uniform in the target.

To each retained $x_j$ attach one fixed odd predecessor
$$
                    r_j=(2^{e_j}x_j-1)/3
$$
prime to three, distinct from $x_{j-1}$. Choose $e_j$ from
$[e_0,e_0+11]$ with $2^{e_j}x_j\equiv4\pmod9$. There are two
choices before excluding the predecessor since two has order six.
Make the choice once per ray point, independent of $N$. Then
$r_j\asymp_\eta x_j$, and $e_0$ can be taken sufficiently large that
$r_j>2C_0+2$ and
$$
              C_0/r_j+1/(3r_j+1)\le \eta\epsilon
$$
for every retained point, by $1/x_j\le4\epsilon$.

Every member $n$ of the cone at $r_j$ first joins the odd ray at
$x_j$ after exactly $h=q+1$ odd steps. Indeed $r_j$ is off the ray
by simplicity and the excluded predecessor, and once on the ray no
orbit can leave it. In particular the families are disjoint across
all pairs $(j,h)$. By (5), $B_h(n)\le\eta\epsilon$.
Consequently
$$
 B_M(x_j)\le B_{M+h}(n)\le B_M(x_j)+\eta\epsilon\quad(M\ge0).
                                                                    \tag{6}
$$
This is why estimates on large sets of independently chosen targets
can be added here. The branch used at each target avoids every
earlier point of the particular escaping ray.

## 3. Almost every time, up to a linear scale

Apply §1 with its given $N$. For $N\le c\epsilon X$ with
sufficiently small $c=c(\rho)$, the retained $r_j$ obey
$X/r_j\gg_\eta \epsilon X/N$, large enough for the first
counting estimate. The cones therefore contribute at least
$c_1\epsilon X$ distinct $n\in[X,2X]$ by §1. By (5),
$h\le H=1+\lceil\log(2X)/\gamma\rceil$. By monotonicity,
(4) and (6), all of these satisfy
$$
                  B_N(n)\le\epsilon,\qquad
                  B_{N+H}(n)\ge\rho\epsilon.
$$
If fewer than $c_1\epsilon X/2$ satisfy (1), charge at least
$c_1\epsilon X/2$ pairs $(N,n)$ with
$B_N(n)<\rho\epsilon\le B_{N+H}(n)$. Each $n$ permits at most
$H$ charges because the loss increases with time. This proves 2.

## 4. Prescribing a time, including superpolynomial functions of log X

Put $L=\log X$. Use all integers $h$ with
$|h-L/(2\nu)|\le\sqrt L$. For each $h$ separately run §1 with
$M=N-h$ in place of $N$. This is at least $N_0$ by (2) at large
$X$. For each retained $r_j$ put $q=h-1$ and choose the unique
$t$ with
$$
                       2X\le r_j 2^t/3^q<4X .
$$
By $r_j\ll_\rho N/\epsilon$ we have
$\log r_j\le A\sqrt L+O_\rho(1)$. Thus
$t=L/\nu+O_{\rho,A}(\sqrt L)$ and
$|q-t/2|=O_{\rho,A}(\sqrt t)$, in the range of the second
counting estimate. Every member of the cell lies in $[X,4X]$ by
(5) and $r_j>2C_0$. Equations (4) and (6) give (1) at exactly
time $M+h=N$. For this $h$ the count is
$$
                \gg_{\rho,A} \frac X{\sqrt L}\sum_j\frac1{r_j}
                \gg_{\rho,A}\frac{\epsilon X}{\sqrt L}.
$$
There are $\gg\sqrt L$ choices of $h$. The first-joining property
in §2 ensures disjointness even though the selected points changed
with $h$. This proves 3.

## 5. Infinite losses and multiplicity

Write $U(n)=1-\lim_N B_N(n)$. On an escaping ray $U(x_i)\to1$.
For an elementary check, in an octave $[2^k,2^{k+1})$ the first
$k$ shortcut parities are in bijection with the residues. At most
$O(2^{k H_2(.6)})$ starts have over $.6k$ odd steps by the
binomial bound, with $H_2$ binary entropy. The remaining starts on
the simple ray have distinct images after $k$ shortcuts, all at most
$2\cdot3^{.6k}+(3/2)^k$ by the affine expansion. The reciprocal
sum on the ray thus converges, proving the assertion.

Repeat §1 with $B_\infty=1-U$ and without the large-height deletion.
The shortest block exists by $B_\infty\le\sum a_j$, and (3) holds
by limits. Use §2 with the first counting estimate, then let $X$ tend
to infinity for the fixed finite block. On every escaping component
$C$ and for every sufficiently small $\epsilon>0$,
$$
 \liminf_{X\to\infty}\frac1X
 \#\{n\in[X,2X]\cap C:\rho\epsilon\le1-U(n)\le\epsilon\}
                        \ge c_\rho\epsilon.                       \tag{7}
$$
In particular, for any finite selection of $k$ escaping components,
taking $\epsilon=1/p$ and $p\to\infty$ gives
$$
                 \liminf_{p\to\infty} p\,d(U^p)\ge c k
$$
with an absolute $c>0$, using existence of the ordinary means in
RECORD_CONES (19). All the finite conclusions also add across
distinct components, using the minimum of their finitely many
$\epsilon_0$ and, in conclusion 2, the union of the exceptional
time sets. No absolute continuity of the loss distribution is
asserted by (7).
