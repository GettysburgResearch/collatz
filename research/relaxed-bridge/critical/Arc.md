# An energy trichotomy on every arc for one holomorphic iteration

**Explore · PROPOSED, source-qualified.** This uses the three
estimates from [PR 248, Renewal §§1–7][renew] specified in
[Flux](Flux.md). No trit density, conjectural time bound, cycle
finiteness or inverse entropy formula is assumed. The sharp
distinction below leaves the required sublinear estimate open.

[renew]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/flip_audit/RENEWAL.md

## 1. An iteration on the disk

Begin with $F_0(z)=-\log(1-z)-z-z^2/2$ and iterate
$$
 F_{n+1}(z^2)=
   \frac{F_n(z)+F_n(-z)}2+
   z\frac{F_n(z^3)-F_n(-z^3)}2
                  -([z^4] F_n)z^4 .                              \tag{1}
$$
Here $[z^4]$ extracts the fourth Taylor coefficient. The right
side is even. Use the boundary functions in $L^2$ with normalized
arc length $dt$ at $z=e(t)=\exp(2\pi i t)$. For **any** nonempty
open arc $I$, however short, put $E_n(I)=\int_I |F_n|^2\,dt$.
Exactly one of the following holds, on **every** such arc.

| Positive ordinary dynamics | $E_n(I)$ |
|---|---|
| Every launch reaches 1 | $o(n)$ |
| Some trajectory escapes, no other cycle besides $1,2$ | $\asymp_I n$ |
| At least one other cycle, with or without escape | $\asymp_I n^2$ |

In fact ordinary Collatz is equivalent to either one of
$$
 \liminf_n E_n(I)/n=0,\qquad
 \liminf_n \int_I |F_{n+1}-F_n|\,dt=0.                           \tag{2}
$$
Even a bounded subsequence of $\int_I|F_n|\,dt$ is sufficient.
Conversely the stronger assumption of a bound by a fixed power
of $1+\log x$ on all first times gives global $L^2$ convergence.
We give no such upper bound.

A component consists of all positive integers whose shortcut
orbits meet each other at possibly different dates. Let $p_C$ be
its natural density, $g=\log 2-\frac12\log 3>0$, and $\mathbb T$
the full circle. There are exact constants
$$
 \begin{aligned}
 \lim_n E_n(\mathbb T)/n^2
   &=g^2\sum_{C\text{ other cyclic}}p_C^2/P_C,\\
 \lim_n E_n(\mathbb T)/n
   &=g^2\sum_{C\text{ escaping}}p_C^2
                      &&\text{if there is no other cycle}.
 \end{aligned}                                                   \tag{3}
$$
$P_C$ is the **shortcut** period. The first limit includes zero.
A cyclic component here includes all launches feeding into its
cycle.

## 2. Integer transport

Write $T(2v)=v$, $T(2v+1)=3v+2$. Let $A$ move each atom at an
integer $x\ge3$ to $Tx$, discarding it if $Tx=2$. Then $F_n$
has coefficient vector $u_n=A^n u_0$ with $u_0(x)=1/x$ on these
sites. This follows by separating the even and odd powers.
$A$ is bounded on $\ell^2$ since each site has at most two incoming
edges. Series manipulations at any fixed date are therefore valid.
The sole loss in (1) occurs at 4.

Set $d=(A-I)u_0$ and let $d_k$ be its restriction to the octave
$[2^k,2^{k+1})$. We have
$$
 \begin{aligned}
 d(y)&=\frac{3{\bf1}_{y\equiv2\ (3)}}{2y-1}-\frac1{2y},\\
 \|A^{L_k}d_k\|_1&\ll_B (1+k)^{-B}\quad\text{for all } B>0,\\
 \sup_{0\le i<L_k}\|A^i d_k\|_2&\ll e^{-ck}
                 \quad\text{for some }c>0,\qquad L_k=\lfloor k/16\rfloor .
 \end{aligned}                                                   \tag{4}
$$
For the second line the leading numerator against $1/(2y)$ is
$3{\bf1}_{y\equiv2\ (3)}-1$. Use [Renewal (14)][renew] on
length $2^{\lfloor k/3\rfloor}$ intervals with the test evaluated
at $T^{L_k}y$, zero on $\{1,2\}$. Freezing the denominator costs
$O(2^{-2k/3})$ in total, and the remainder costs $O(2^{-k})$.
The last line follows from $\|A\|_{2\to2}\le\sqrt2$ and
$\|d_k\|_2\ll2^{-k/2}$. In particular
$$
 u_n=u_0+\sum_{k\ge1}\sum_{i<n} A^i d_k .                         \tag{5}
$$
The part with $i<L_k$ converges in $\ell^2$ as $n\to\infty$.
The remaining terms are sums of forward paths from the charges
$\eta_k=A^{L_k}d_k$ with lengths $(n-L_k)_+$.
Their initial total variations are summable in $k$.

For each failing component $C$, (4) gives absolute convergence
after octave grouping, and
$$
 \sum_k\sum_{x\in C}\eta_k(x)
  =\lim_{X=2^K\to\infty}\sum_{x\in C}
           \frac{{\bf1}_{Tx<X}-{\bf1}_{x<X}}x
  = g p_C.                                                     \tag{6}
$$
Indeed the even cutoff doubles and the odd cutoff becomes
$(2X-1)/3$. The relative density within each parity is $p_C$
by the natural mean and invariance under doubling. The existence
and positivity of that mean are from [Renewal (2),(13)][renew],
as in [Flux §3](Flux.md). These uses of a density concern a
**fixed** component.

## 3. Full-circle asymptotics

On each failing cyclic component write $K_C$ for its cycle,
and on each escaping component choose one forward ray $x_{C,i}$
with $i\ge0$. Then, with the second statement restricted to when
there are no failing cycles,
$$
 \begin{aligned}
  u_n/n &\longrightarrow
          \sum_{C\text{ other cyclic}}\frac{g p_C}{P_C}
                     {\bf1}_{K_C}\qquad\text{in }\ell^2,\\
  u_n &=\sum_{C\text{ escaping}}g p_C
                  \sum_{i=0}^{n-1}\delta_{x_{C,i}}+o_{\ell^2}(\sqrt n).
 \end{aligned}                                                  \tag{7}
$$
For the first line the sum of consecutive positions of one
atom, divided by $n$, has norm at most one. It tends to zero
for a killed path or an escaping path, and to the uniform
distribution on the eventual cycle otherwise. For the second,
each surviving segment has distinct sites, so its norm is at
most $\sqrt n$. A killed path has bounded length for each fixed
start. An escaping path eventually agrees with the chosen ray
up to a fixed time shift. Its length-$(n-L_k)_+$ occupation vector
therefore differs from the first $n$ terms on that ray by a
vector of bounded norm for each fixed $k$ and start.
Use dominated convergence over the summable charges of (5),
then (6). The supports from distinct components are disjoint.
This proves (3) by Parseval.

## 4. A uniformly sparse set of frequencies can be observed on any arc

Let $\Lambda$ be the union of the chosen rays and the cycles
$K_C$. Every $T^j$ is injective on $\Lambda$, including across
different components. Consequently, uniformly for every interval
of $H\ge2$ consecutive integers,
$$
                     \#(\Lambda\cap [M,M+H))\ll H^{1-\delta}    \tag{8}
$$
for an absolute $\delta>0$. In fact take $k=\lfloor\log_2 H\rfloor$.
The parity bijection on complete periods of size $2^k$ leaves
$O(H e^{-k/50})$ inputs with more than $.6k$ odd departures.
For each remaining odd count $j$, the images are distinct
integers in an interval of length at most
$3^j H/2^k+(3/2)^k$. This follows by expanding the affine map
with the largest additive term coming from the all-odd word.
Sum over $j$ and use $3^{.6}<2$. Neither the speed along a
single ray nor the number of components enters (8).

We give the analytic detail to make the local assertion uniform.
For every arc $I$, there are smooth functions $B_\lambda$
supported inside $I$, for $\lambda\in\Lambda$, with
$$
 \widehat B_\lambda(m)={\bf1}_{m=\lambda}\quad (m\in\Lambda),
 \qquad
 |\widehat B_\lambda(k)|\le C_{I,D}(1+|k-\lambda|)^{-D}
                    \qquad(k\in\mathbb Z,\ D>0).                \tag{9}
$$
Here $\widehat B(k)=\int B(t)e(-kt)\,dt$. To see this, choose
$1-\delta<\alpha<1$. Convolve normalized uniform measures on
intervals centered at zero of lengths $c j^{-1/\alpha}$ for
$j\ge1$, where $c$ is so small that their total length is less
than that of $I$. The infinite convolution exists by summability
of the interval lengths. Translate its center into the middle
of $I$. The Fourier coefficients decay as
$O(\exp(-c'|k|^\alpha))$ because the first
$\lfloor c''|k|^\alpha\rfloor$ sinc factors have absolute value
at most $1/2$. Hence we have a smooth bump $b$ of integral one.

Form the product
$$
         P_\lambda(z)=\prod_{m\in\Lambda\setminus\{\lambda\}}
                         (1-z/(m-\lambda)).
$$
It converges absolutely on compact sets by (8). For every finite
subproduct the logarithm of the modulus is at most
$C(1+|z|)^{1-\delta}$, by summing $\log(1+|z|/|m-\lambda|)$
on dyadic annuli about $\lambda$. Take the inverse Fourier series
of
$P_\lambda(k-\lambda)\widehat b(k-\lambda)$.
For finite products this is a modulation by $e(\lambda t)$ of
a polynomial in $(2\pi i)^{-1}d/dt$ applied to $b$, hence is
supported in the same closed subarc. Dominated convergence
with all derivatives proves (9).

For $G(t)=\sum_{\lambda\in\Lambda}v_\lambda e(\lambda t)$
with $v\in\ell^2$, (9) gives
$$
 \|v\|_2\le C_I\|G\|_{L^2(I)},\qquad
 \|v\|_\infty\le C_I\|G\|_{L^1(I)}.                              \tag{10}
$$
Indeed $v_\lambda=\langle {\bf1}_I G,B_\lambda\rangle$.
Use convolution domination by the summable envelope in (9)
on the Fourier coefficients of $\mathbf1_I G$ for the first bound
and uniform boundedness of the dual functions for the second.
Applying (10) to the leading terms in (7) proves the trichotomy.

## 5. The small-increment criterion and the bounded-subsequence test

By (4), $A^n d$ is approximated uniformly in $\ell^2$ by using
only finitely many initial octaves. For each failing component
$C$ use phases $j$ given by the shortcut time along its chosen ray,
extended by the difference of meeting times as in [Flux §3](Flux.md).
Use phases modulo $P_C$ on a cycle. Define
$$
       q_{C,j}=\sum_k\sum_{x\in C\text{ of phase }j}d_k(x).
$$
This is an $\ell^1$ array by (4), since one can collect the inner
sums after $L_k$ steps with a phase shift. The sum over $j$ is
$g p_C$ by (6). Every finite truncation, after sufficiently many
steps, is supported on $\Lambda$ and has exactly the corresponding
truncated coefficients shifted by $n$ phases, with the convergent
charges removed. Thus
$$
 \lim_n\|F_{n+1}-F_n\|_2=\|q\|_2,\qquad
 \liminf_n\|F_{n+1}-F_n\|_{L^1(I)}\ge C_I^{-1}\|q\|_\infty .
$$
For the second inequality first apply (10) to a finite truncation
at all sufficiently late dates, then send the cutoff to infinity
using the uniform $L^2$ tail. This proves (2).

Now suppose $\|F_n\|_{L^1(I)}$ stays bounded on a subsequence.
A failing cycle is impossible by dividing by $n$ and applying
(7), (10). Without such cycles, the coefficients $u_n$ are
uniformly bounded and converge at every fixed site to a vector $u$ with
$$
          u-\sum_{C\text{ escaping}}g p_C{\bf1}_{\{x_{C,i}:i\ge0\}}
                           \in c_0.                              \tag{11}
$$
Indeed the early contributions of (5) converge in $\ell^2$.
Each later path has no repeats before killing. Its limiting
occupation vector differs from the indicator of the chosen ray by
a finitely supported vector, or is itself finitely supported on a
killed path. The errors sum uniformly by summability of the charges.

Let $U$ be the distribution with coefficients $u$ and negative
frequencies zero. Then $F_n\to U$ distributionally. The local
$L^1$ bound implies that on every smaller arc the distribution
is a finite complex measure, by the sup-norm bound on test
functions. For a smooth cutoff $\chi$ supported inside $I$, the
Fourier coefficients of $\chi U$ tend to zero at negative infinity
by convolution with the one-sided bounded sequence $u$. They
must also tend to zero at positive infinity. Indeed for any
finite complex measure $\mu$ with the first property the conjugate
measure has the same property. Approximate
$d\overline\mu/d\mu$ in $L^1(|\mu|)$ by trigonometric polynomials,
using the polar decomposition. Each polynomial times $\mu$ retains
the decay, and the error is uniform over frequencies.

Take $\chi=1$ on the closed subarc supporting the dual functions
in (9). Thus $\langle U,B_\lambda\rangle\to0$ as
$\lambda\in\Lambda$ tends to infinity, by the uniform summable
envelope and positive-frequency decay of $\chi U$. The contribution
of the $c_0$ error in (11) tends to zero by the same envelope.
On the remaining part, (9) gives precisely $g p_C$ for every
$\lambda$ on a fixed escaping ray in $C$. This contradicts
positivity along that ray, proving the bounded-subsequence claim.

Conversely, if all launches reach 1 in $O((1+\log x)^D)$ steps,
each charge in octave $k$ has lifetime $O((1+k)^D)$ from its
initial position. The sum in (5) then converges in $\ell^2$
by (4) with $B>D+2$, proving the final assertion of §1.

## 6. The open inequality

In the full-circle energy, the exact update is
$$
 E_{n+1}(\mathbb T)-E_n(\mathbb T)
  =2\sum_{\substack{x\ge3\\x\ {\rm odd}}}u_n(x)u_n(3x+1)
                                      -u_n(4)^2.                \tag{12}
$$
The cross terms come from two incoming edges with the same image.
These terms are nonnegative. The remaining question is whether
their cumulative contribution can exceed the loss at 4 by a
positive multiple of $n$. Boundedness of the individual projections
in (1) does not give the required cancellation. A local bound on
one fixed arc would suffice even if all information near the
initial singularity $z=1$ had to be discarded.

## 7. Replaying the finite identities

Run [check_arc.py](check_arc.py) using Python with assertions
enabled. It compares 30 polynomial updates on a finite launch
set against direct forward iteration and checks (12) with 338
merges. It also compares two enumerations of the finite odd
boundary flux in Flux, using a common cap on the incoming
valuation sum and omitting the site 1. The 21 comparisons use
1,863 inverse pairs. This is an arithmetic test, with no
inference about a norm limit from finite depths.
