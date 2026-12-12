# Reciprocal multiplicities on one real octave

**Proposed written theorem.** This is a version for actual positive
integers of the small-class estimate of
[PR 230, iris/MAXWELL §§3–4](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/MAXWELL.md).
That proof treats the finite real and ternary affine walk. The
three-arm argument and the weighted moment below come from there.
Here the partners have different **starting dates**, specified by
a real rotation, and rounding at any one of the dates is allowed.
The estimates apply without knowing which grade reaches a target.
We use the written coalescing-path result of
[PR 212](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md)
in the finite-family form used in the cited argument.

Write $T(2x)=x,\ T(2x+1)=3x+2$, with $Q_s(x)$ odd departures
in the first s steps. Write $\gamma=\log_2 3,\ \mu=1-\gamma/2$.
For large integers m, use Lebesgue probability on $0\le v<1$.
For any one integer d with $|d|\le m^2$, put
$$
 j_k=\lfloor v+\gamma k\rfloor,\quad v_k=\{v+\gamma k\},\qquad
 x_k=\lfloor 2^{m+v_k}\rfloor+d .
$$
The arm k starts at physical date $j_k$ with grade k. At date
$t\ge j_k$ its state and grade are
$$
       T^{t-j_k}x_k,\qquad k+Q_{t-j_k}(x_k).
$$
Let $C_m(v,d)$ be the set of integers $|k|\le\lceil\sqrt m\rceil$
whose state and grade agree with those of arm zero at date
$h=\lfloor m/3\rfloor$. Then for every $0<q<3$
$$
 \boxed{\displaystyle
       \sup_{m\ {\rm large},\ |d|\le m^2}
       \int_0^1\left(\frac{\sqrt m}{|C_m(v,d)|}\right)^q dv<\infty .}
                                                                    \tag{1}
$$
In particular the normalized reciprocal is uniformly integrable,
including with the offsets needed for a neighborhood of the
**whole** correction set. We do not condition on reaching any
point here.

## 1. One simultaneous residue experiment

Put $L=\lceil\sqrt m\rceil$ and write $2^{m+v}=x+u$ with x an
integer, $0\le u<1$. Split the v interval at the $O(L)$ possible
changes in the list of $j_k$. On each part the integers x range
over an interval, up to two end cells. Uniform real length on
$[2^m,2^{m+1})$ dominates dv up to an absolute factor.
For each fixed u and list of dates, replace x by a uniform
residue modulo $3^L2^h$, at total additive probability cost
$O((L+1)3^L2^{h-m})$ summed over the parts. This follows by
partitioning each interval into periods and a remainder.
Indeed a shift of x by $3^L2^h w$ changes
$$
       x_k=\left\lfloor3^k2^{-j_k}(x+u)\right\rfloor+d
$$
by $3^{L+k}2^{h-j_k}w$. Through the deadline the parities
are unchanged. At equal effective grade g the change in final
state is the same $3^{L+g}w$ for every such arm. Hence membership
in $C_m$ is periodic. The error is exponentially small and
even a factor $m^{q/2}$ is harmless. We henceforth work in this
residue experiment, separately for each fixed u and list.

Reveal first the ternary residue of x modulo $3^L$, then the
successive binary digits. Denote this filtration by $\mathcal F_t$
at binary depth t. At date $t\ge\max(j_k,0)$ the current state
in the remaining lift parameter w, where
$x=r+3^L2^t w,\ 0\le r<3^L2^t$, has odd slope
$3^{L+k+Q_{t-j_k}(x_k)}$. Every next parity is therefore fair
given the prefix, individually on each active arm. Use independent
additional high binary digits if calculations beyond h are wanted.
Equality of two effective grades and states is persistent.

For $j_k<0$ the $-j_k$ parities before date zero are already
known at $\mathcal F_0$. **Before** revealing that residue their
word is dominated by an absolute multiple of fair probability.
In fact for $k=-a$, $J=-j_k$, with $x\bmod 3^a$ uniform, the
starting integer modulo $2^J$ is
$\lfloor 2^J((x\bmod 3^a)+u)/3^a\rfloor+d$ modulo $2^J$.
The ratio $2^J/3^a$ is between $1/2$ and 2. The atom bound
and the parity bijection prove the claim. Thus a whole individual
tape through any specified active date is dominated by a constant
times the fair law. This last assertion need not hold conditionally
on $\mathcal F_0$.

## 2. Three arms in a time block

Fix K a large integer and $B=K^\eta$, with small fixed $\eta>0$.
At $t\ge1$ test indices $k_-,k_+$ of opposite signs, each of
absolute value between $B\sqrt t$ and $2B\sqrt t$, with
$K^2t\le h$. They belong to the allowed range for K large.
Let A be the event that neither has joined arm zero by $K^2t$.
For each k let $Z_t(k)$ be the absolute centered count in its
fresh part, from $\max(0,j_k)$ to t, divided by $\sqrt t$.
Use zero when not yet started. For some absolute $\delta>0$,
say $\mu/16$, if all three $Z_t$ are at most $\delta B$, then
outside an $\mathcal F_t$-measurable exception E,
$$
              \Pr(A\mid\mathcal F_t)\le C(B/K)^3,\qquad
              \Pr(E)\le C_K e^{-c_K\sqrt t}.                       \tag{2}
$$
Here and in (2) require $t\ge t_*(K)$ and
$t\ge C_*\log(2+m)$ with sufficiently large absolute $C_*$.

To check this, put into E any negative-date prehistory on the
tested arms whose centered count exceeds $\delta B\sqrt t$ in
absolute value. Its length is $O_B(\sqrt t)$ and §1 gives
the claimed tail. At t the three effective grades are
$$
     t/2+\mu k+O(1)+e_k,\qquad |e_k|\le2\delta B\sqrt t .
$$
Thus arm zero is in the middle with adjacent gaps between
$c B\sqrt t$ and $C B\sqrt t$. For a parity word in the
iteration formula $T^s y=3^{Q_s}2^{-s}y+D_s$, put into E
also the event that any of the three $D_s$, $s=t-j_k$,
exceeds $\exp(\sqrt t)$. This costs $O(e^{-\sqrt t/2})$ by
the bounded half moment under a fair tape, transferred by §1.
The recursion $D'=(3^bD+b)/2$ contracts the half moment up to an
additive constant.

Writing $g_k=k+Q_s$, the state at the current date is
$$
       3^{L+g_k}w+3^{g_k}2^{-t}(r+u)+
         3^{Q_s}2^{-s}\left(d-\{3^k2^{-j_k}(r+u)\}\right)+D_s .
$$
The term involving d is bounded by one on the good grades for
large t, since its multiplier is $2^{-\mu t+O_B(\sqrt t)}$.
Take $g_*=\min g_k$ on this triple. In the new common Haar
variable
$$
                3^{L+g_*}w+\lfloor 3^{g_*}2^{-t}(r+u)\rfloor
$$
the states have slopes $3^{g_k-g_*}$ and integer offsets with
log absolute size $O_B(\sqrt t)$, by taking w zero and using
the last display. Thus PR 212 applies on the next $(K^2-1)t$
dates. As in PR 230, pass along any subsequence with the
successive gaps divided by $\sqrt{(K^2-1)t}$ tending to a,b.
The chance in the limit is
$$
    1-\operatorname{erfc}(a)-\operatorname{erfc}(b)
                       +\operatorname{erfc}(a+b).
$$
This is $O((B/K)^3)$ by cancellation of constant and linear
terms. Compactness gives (2) with an absolute constant and
an onset allowed to depend on K, even with m and d varying.

## 3. Iteration

Fix $q<p<3$. Take integer $s\ge1$, set
$S=\max(s,\lceil\sqrt{C_*\log(2+m)}\rceil,\lceil\sqrt{t_*(K)}\rceil)$
and use $t_i=S^2 K^{2i}$ up to h. Independently of the residue,
choose a uniform index on each side in the ranges of §2 at
each i with $t_{i+1}\le h$, all choices independent.
If $|C_m|<s$, the conditional probability of missing that set
at all choices is bounded below by an absolute positive constant.
Indeed it is at least the product of $(1-2/(BK^i))^2$ for
$B\ge8$. This implies all the corresponding events $A_i$
by persistence.

Now fix the choices. For a large integer b and exponent l put
$$
 V_i=1+Z_{t_i}(0)^l+
       \sum_{j\ge i}2^{i-j}
          \big(Z_{t_i}(k_{j,-})^l+Z_{t_i}(k_{j,+})^l\big)
$$
with only chosen indices included. The conditional moment bound
and its unconditional version are
$$
 \|V_{i+1}\|_{L^b\mid\mathcal F_{t_i}}\le C_{l,b}(1+K^{-l}V_i),
      \qquad \|V_i\|_{L^b}\le C_{l,b}.
$$
Indeed an active centered deviation is divided by K and receives
a fresh sum with bounded normalized moments. A newly starting
arm receives only the latter. Omitting the negative-date bits
in this definition is necessary. Each remaining weight at most
doubles. On failure of the fresh grade bound one has
$V_i\ge(\delta B)^l$. On good grades outside E use (2) and
conditional Hölder. Thus off E the bound on
$\mathbb E[{\bf1}_{A_i} V_{i+1}\mid\mathcal F_{t_i}]$ is
$$
          C_{l,b}'[(B/K)^{3(1-1/b)}+B^{-l}+K^{-l}] V_i .
$$
Take $\eta$ small, b large and then l large enough so
$3(1-\eta)(1-1/b)>p,\ \eta l>p$. Take K large enough to make
this at most $K^{-p} V_i$. The unconditional cost on E is
$O_K(e^{-c_K S K^i})$ by Hölder. Iterating from $V_0$ gives
$\Pr(\bigcap A_i)\ll_p(S/\sqrt m)^p$, also trivially if there
are no tested blocks. Indeed the errors after multiplying by
$K^{pi}$ are summable and the last time is within a factor
$K^2$ of h. Averaging the choices proves
$$
          \Pr(|C_m|<s)\ll_p
          \left(\frac{s+\sqrt{\log(2+m)}}{\sqrt m}\right)^p
$$
up to the exponentially small residue error of §1. Below
$s\asymp\sqrt{\log m}$ the contribution to (1) is at most
$O_p(m^{(q-p)/2}(1+\log m)^{p/2})$ by $|C_m|\ge1$.
Above that threshold integrate the power tail to obtain (1).
