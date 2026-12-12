# One odd count in one interval of ratio four thirds

**PROPOSED written theorem.** Use the shortcut map
$T(2u)=u,\ T(2u+1)=3u+2$ on positive integers. Let $q_n(x)$
count odd departures among the first n steps. All unmarked logs
are natural. Put
$$
 a=\log(4/3),\qquad \nu=a/2,\qquad L=\log X,\qquad
 t_*=L/\nu .
$$
Let $d_1$ be the logarithmic density of starts reaching 1. For
any even integer $n\ge12L$, uniformly as $X\to\infty$,
$$
 \boxed{\displaystyle
 \sqrt{\frac{\pi L}{2\nu}}\!
    \sum_{\substack{X<x\le4X/3\\q_n(x)=n/2}}\frac1x
                   \ \longrightarrow\ a\,d_1 .}                  \tag{1}
$$

Thus **one grade, with no test after it**, gives a positive
lower-bound target. It would suffice for full convergence to reach
$a-o(1)$ along any unbounded sequence of X, using for instance
$n=2\lceil6\log X\rceil$. There is no assertion that this lower
bound holds. The method separates the affine correction by running
past the time when a path with this odd count must already be in
the standard pair. The ratio $4/3$ then removes the dependence of
the leading term on the distribution of that correction.

In fact for any fixed D, uniformly at $|2k-n|\le D\sqrt{t_*}$,
replace $n/2$ by k in the sum in (1). Then the right hand side
becomes
$$
              a d_1 \exp(-(2k-n)^2/(2t_*))+o_D(1).                \tag{2}
$$
Evenness of n may be dropped in this extension.

Compare the full-period [middle count of PR 230](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/noether/RENEWAL.md)
and the positive excess test in [SHORT_SUFFIX](../harmonic/SHORT_SUFFIX.md).
We use [CURRENT §§2–4](../harmonic/CURRENT.md), the finite identity
[PROFILE (6)](../harmonic/PROFILE.md), and the one-trit input
[TAO (1)](../harmonic/TAO.md). The analytic dependency is Tao's
Proposition 7.3 as stated there. Existence of $d_1$ and positivity
of $1-d_1$ in case of any failure follow from those inputs.
For the boundary estimate we give the proof in
[INTERVALS](INTERVALS.md), using the same input.

## 1. The joint limit at four

Write $R(t,h)=2^t3^{-h}$ and $\pi_t(h)=2^{-t}\binom th$, extended
by zero outside the grade range. Let $\phi$ be the standard normal
density. On $T^tx=4,\ q_t(x)=h$ put $U=x/(4R(t,h))$. Then
$$
 U=\prod_{\substack{0\le i<t\\T^ix\ \mathrm{odd}}}
                    \frac{3T^ix}{3T^ix+1}\in[c_*,1] .
$$
Here $c_*>0$ is absolute. Until the visit to 4 each state is
distinct, and the simple-path reciprocal estimate in CURRENT §4
applies uniformly to these finite paths. Indeed on each octave
the states with at least a full octave-index length left have
distinct images at that length. The remaining states on that
octave number at most its index.

There is a positive measure $\sigma$ on $[c_*,1]$, of mass
$\nu d_1$, such that
$$
 \sqrt{t}\sum_{\substack{T^tx=4\\q_t(x)=h}}\frac{g(U)}x
 = 2\phi\left(\frac{2h-t}{\sqrt t}\right)\int g\,d\sigma+o(1)
                                                                    \tag{3}
$$
uniformly for $|2h-t|\le C\sqrt t$ and indicators g of arbitrary
intervals, including intervals depending on t,h.

First take a fixed bounded Lipschitz g on positive reals, extended
off the support as necessary. Apply PROFILE (6) with
$f_j(v)=\mathbf1_{T^jv=4}$ and test $g(\cdot/4)$, cutting it off
beyond 4 if necessary. Every argument used lies at most 4.
The recursion only needs $f_{j+1}=f_j\circ T$. Each v has at
most one hitting time j because 4 never returns to itself.
With $V(v)=3^{q_j(v)}2^{-j}v/4$ on that class, define
$$
 B_g(v)=b(v)g(V(v))+
  \frac{3\mathbf1_{v\equiv2\pmod3}}{2v-1}
   \left[g\left(V(v)(1-1/(2v))\right)-g(V(v))\right],\qquad
 b(v)=\frac{3\mathbf1_{v\equiv2\pmod3}}{2v-1}-\frac1{2v}.
$$
The unscaled sum in (3) is exactly
$$
 \pi_t(h)\frac{g(1)}4+
 \sum_{\substack{v\ge1\\j=j(v)<t}}
                \pi_{t-1-j}(h-1-q_j(v)) B_g(v),                  \tag{4}
$$
with nonvisitors omitted. In particular the half-integer edge
is included in the real argument.

Here are details of the uniform truncation after multiplying
by $\sqrt t$. The second term of $B_g(v)$ is $O_g(v^{-2})$.
On $2^i\le v<2^{i+1}$ with i large put $r=\lfloor i/4\rfloor$.
No hit can precede r. The hitting time, if finite, and grade
are readable from $(q_r,T^rv)$. The value V can be recovered up
to $O(2^{r-i})$ from the same data by omitting the first r
factors of the product, since $T^l v\ge 2^{-l}v$.
On any subinterval of the octave, for any multiplier of
absolute value at most M depending only on j and its grade, the
sum of the multiplied $B_g(v)$ is
$$
                O_{A,g}\big(M(1+i)^{-A}\big)
$$
for any fixed A. Apply TAO (1) to the readable test, using
partial summation with $b(v)=(3\mathbf1_{v\equiv2\pmod3}-1)/(2v)
+O(v^{-2})$. The discarded factors and edge have exponentially
small octave cost. This includes the case of the constant
multiplier one on all finite hits.

For $j\le t/2$ the scaled binomial gives bounded M. For $j>t/2$
and $i>\epsilon t$ take $M=\sqrt t$ and increase A. On the
remaining octaves $i\le\epsilon t$ with $j>t/2$, the bound
$q_j(v)\ge\rho j-O(i+1)$, $\rho=\log 2/\log(10/3)>1/2$,
makes the binomial exponentially small for small fixed
$\epsilon>0$. Indeed every departure before hitting 4 starts
outside the pair, and an odd departure multiplies by at most
$5/3$. The required binomial grade is below its center by a
fixed multiple of t. Absolute values cost $O_g(1)$ on each
octave before the binomial factor.

Thus truncate v, use Stirling's formula at each fixed v, and
then remove the truncation. The limiting functional in (3) is
$$
                  g\longmapsto g(1)/4+\sum_v B_g(v)
$$
in increasing v. It is positive on the compact support by (4),
and at $g=1$ it has value $\nu d_1$ by CURRENT §3. This gives
the measure and convergence against continuous tests by uniform
approximation. The uniform interval estimate in
[INTERVALS (1)](INTERVALS.md) makes the measure atomless,
by applying it to continuous minorants of open intervals.
Partitioning the support at a finite mesh of small measure
and using the continuous-test limit yields (3) uniformly for
all intervals.

## 2. Two translates of one lattice

Put $m=2k-n$. A start in $(X,4X/3]$ with $q_n(x)=k$ must be
in the pair at n for large X. Otherwise
$$
      1\le T^n x\le(4X/3)\,2^{-n}(10/3)^k
       \le \exp\big(L-\tfrac12 n\log(6/5)+O_D(\sqrt L)\big)=o(1).
$$
It must have passed 4 once, at time $t<n$. From 4, the number
of odd inputs through $2j$ further steps is $j-1$ for $j\ge1$,
and through $2j+1$ steps is j. Hence there are two cases.

| Remaining length | $2h-t$ at the hit | $\log(4R(t,h))$ |
|---|---|---|
| $n-t$ even | $m+2$ | $ah-m\log 2$ |
| $n-t$ odd | $m+1$ | $ah+(1-m)\log 2$ |

Conversely each hit satisfying its row gives the tested grade
at n. In each row h runs through integers, with $t=2h-(2h-t)$
determined by that row. Since $\log x=\log(4R(t,h))+\log U$,
only boundedly many h are relevant in either row. Each has
$t=t_*+O_D(\sqrt L)$, so $0<t<n$ and the required parity of
$n-t$ holds automatically.

Use (3) for these h, selecting
$$
   L-\log(4R(t,h))<\log U\le L+a-\log(4R(t,h)).
$$
These intervals partition the real line **exactly once per row**
as h runs through the integers. For every relevant h the Gaussian
factor is $2\phi(m/\sqrt{t_*})+o_D(1)$. Thus the sum multiplied
by $\sqrt{t_*}$ tends, up to $o_D(1)$, to
$4\phi(m/\sqrt{t_*})\nu d_1$. This proves (2) and (1).

The method also gives a profile for shorter intervals by retaining
the two translated copies of the law of $\log U$ modulo a.
A single narrower window generally has no reason to average out
this law. Proving the necessary lower bound for the full period
remains open.
