# A uniform concentration bound for the real coordinate

**PROPOSED written theorem.** Use the notation of
[ONE_GRADE](ONE_GRADE.md). For **any** target $y\ge1$ let
$\tau_y(x)$ be the first visit time, allowing zero or infinity.
Set $R(t,k)=2^t3^{-k}$ and $U=x/(yR(t,k))$ at that hit.
Write $\alpha=\log_3 2$ and use binary entropy $H_2$ in bits.

Fix $1/2<\beta'<\alpha$ and $0<\eta<1-H_2(\alpha)$.
There is a $c>0$ such that uniformly in y, $t\ge0$, $0\le k\le\beta't$
and every real interval I of length $\delta\le1$,
$$
 \boxed{\displaystyle
  \sqrt{1+t}\sum_{\substack{\tau_y(x)=t,\ q_t(x)=k\\ U\in I}}\frac1x
             \ \ll\ (\delta+e^{-ct})^\eta.}                       \tag{1}
$$
In particular a single clock pair is allowed, even with an
exponentially shrinking interval. For any fixed $\beta'<\alpha$
the additional input of [FLOOR §1](../slopes/FLOOR.md) gives the
alternative exponent $0.06538$ when its slope can be chosen above
$\beta'$, in particular on the central grades.

We adapt the [PR 231 record calculation](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md)
and [FLOOR §2](../slopes/FLOOR.md). For (1) at the first exponent
we need only [TAO (1)](../harmonic/TAO.md) beyond elementary
estimates. The key is that the signed error can be charged
**in proportion to interval length**, up to an exponentially
small term. We do not need a tail bound for the hitting times of
small integers.

## 1. A strict cone in one real interval

Choose $\beta$ with $\beta'<\beta<\alpha$ close enough to
$\alpha$ that $\eta<1-H_2(\beta)$ and
$\gamma=\log2-\beta\log3<(\log2)/4$. Put $D_i=\beta i-q_i$.
A strict cell $A_z(m,h)$ consists of the starts w with
$T^mw=z,\ q_m(w)=h,\ D_m>D_i$ for $0\le i<m$.
This includes the empty path for $m=0$. For a nonempty cell
every nonempty suffix has odd fraction less than $\beta$.
Writing $R=R(m,h)$, we have $R\ge e^{\gamma m}$ and
$$
                    z-C_\beta\le w/R\le z .                       \tag{2}
$$
Indeed the contribution of each additive half is at most
$\tfrac12 e^{-\gamma l}$ with l steps remaining after that half.

For an interval J use the normalized count
$$
        S_m(h)=R^{-1}\#\{w\in A_z(m,h):w/R\in J\}.
$$
Let $\Delta=\min(1,|J|)$. Constants may depend on $\beta$,
and the case of larger J uses intersection with (2) first.
For every A and some $c_0>0$,
$$
  R^{-1}\left|\sum_{w\in A_z(m,h),\ w/R\in J}
            (3\mathbf1_{w\equiv2\pmod3}-1)\right|
      \ll_A \Delta(1+m)^{-A}+e^{-c_0m}.                           \tag{3}
$$
Here is the proof. Take $r=\lfloor a_0m\rfloor$ with $a_0>0$
small enough that $2^r/R$ is exponentially small. If
$D_m\le b_0m$ for sufficiently small fixed $b_0>0$, then
$q_r>\beta r-b_0m>(1/2+\epsilon)r$ for large m. The parity
bijection on full periods and a binomial tail bound give
$O_\beta(R\Delta e^{-c_1m}+2^r)$ possible starts in the
interval. If $D_m>b_0m$, take $r'=\lfloor a'm\rfloor$ with
$0<a'<\min(a_0,b_0)$. The record condition before $r'$ is
automatic, making cell membership readable from
$(q_{r'},T^{r'}w)$. Partition the integer interval into pieces
of length $2^{r'}$ and a shorter remainder. Apply TAO (1) on
each full piece and bound the remainder trivially. This gives
(3), including arbitrary interval endpoints.

Prepending one step to a strict word preserves all its suffix
conditions except possibly the new full length. For an upper
bound we drop this last condition. An even predecessor gives
half the count and preserves $w/R$. An odd predecessor can
occur just at $w\equiv2\bmod3$, has weight $3/(2R)$ in the new
cell and uses $(w-1/2)/R$ instead. Changing that interval test
costs $O(1/R)$ per old cell by integrality of w. With zero
counts off the possible grades this gives the pointwise bound
$$
 S_{m+1}(h)\le\tfrac12(S_m(h)+S_m(h-1))+E_m(h),\qquad
 \sum_h |E_m(h)|\ll_A\Delta(1+m)^{-A}+e^{-c_2m},                  \tag{4}
$$
where $E_m$ can be taken nonnegative. This follows from (3),
absorbing the number of grades by adjusting A and $c_2>0$.

Suppose $0<\Delta\le1$ and set $m_0=\lceil C\log(2/\Delta)\rceil$.
Take C so large that both $e^{-\gamma m_0}$ and $e^{-c_2m_0}$
are at most $\Delta$. By integer counting,
$\sum_h S_{m_0}(h)\ll (1+m_0)\Delta$. Iterating (4), with the
binomial supremum bound for each convolution length, gives
$$
   \sup_h S_m(h)\ll
     \frac{\Delta(1+\log(1/\Delta))}{\sqrt{1+m}}
                   \qquad(m\ge 2m_0).                             \tag{5}
$$
For the error sum one can take $A=3$, using the supremum
bound before $m/2$ and the sum-norm bound thereafter. By
monotonicity we may enlarge J to length at least $e^{-c_3m}$
with sufficiently small fixed $c_3>0$ to guarantee the
condition on $m_0$ for large m. For bounded m enlarge the
implied constant. This also covers singletons.

## 2. Stopping at the last portion of the first hit

For an x contributing to (1), cut at the **first** maximum of
$D_i$ over $0\le i\le t$. Denote this cut date by m,
$z=T^mx$, and $r=t-m=\tau_y(z)$. The prefix is in a strict
cell at z. On the rest,
$$
                  q_i(z)\ge\beta i,\qquad 0\le i\le r.           \tag{6}
$$
In particular $m\ge(1-\beta'/\beta)t$. For fixed y,t,k,z both
the prefix length m and grade $h=k-q_r(z)$ are fixed.

Uniformly in y the number of possible z in $[Z,2Z)$ is
$O(Z^{1-\eta})$ for $Z\ge1$. Indeed if $r\ge\lceil\log_2 Z\rceil$,
use (6) at that horizon and the elementary binomial bound on
a full binary period. If $r<\lceil\log_2 Z\rceil$, the affine
formula gives
$$
          0\le yR(r,q_r(z))-z
            =\sum_{\substack{0\le i<r\\ T^iz\ \mathrm{odd}}}
                   2^i3^{-q_{i+1}(z)}\ll_\beta e^{\gamma r}.
$$
There are only $O((1+\log Z)^2)$ choices of the two labels.
Each leaves $O(Z^{1/4}+1)$ integer candidates. For the optional
larger exponent instead use the translated count of FLOOR (3)
at its prescribed horizon, with its own choice of $\beta$.
Its short-horizon affine estimate has the same $O(Z^{1/4})$
cost as in FLOOR §4.

All first-hit paths are simple through their target, including
first visits to periodic y. Apply the simple-path correction bound
from ONE_GRADE §1 to both parts. We have $x\ge c_* zR(m,h)$,
and the interval for $x/R(m,h)$ has length
$$
                \delta yR(r,q_r(z))\le \delta z/c_* .
$$
Thus (5) bounds the contribution from each z to the left
of (1) by
$$
          \ll z^{-1}\,v_z(1+\log(1/v_z)),\qquad
          v_z=\min\{1,(\delta+e^{-ct})z\}
$$
after choosing c small enough. Summing over dyadic Z below
and above $(\delta+e^{-ct})^{-1}$ gives (1) by geometric
summation. The logarithm in (5) does not cost a loss in the
final exponent.
