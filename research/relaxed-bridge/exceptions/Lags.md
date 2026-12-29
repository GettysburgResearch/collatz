# Exact upper counting exponents across an escaping component

**Explore · PROPOSED, source-qualified.** This extends the small-speed
formula [PR 248, Fourier (20)][fourier] to the full possible speed
range and to an array indexed by two clocks. Here an upper counting
exponent uses a **limsup**, and “exact” means matching upper and
lower bounds on that limsup. The upper arguments use the trit
comparison in [Cone](Cone.md). The matching lower bounds use
[Supply](Supply.md), including the supplied-state results of
[Weaver 127 v1][weaver]. None of this asserts an escape exists,
forces a positive speed or excludes another cycle.

## 1. Two coordinates for every launch

Let $T(2v)=v,\ T(2v+1)=3v+2$, with $Q_n$ the count of odd
departures in $n$ steps. Suppose an odd positive unit $z$ has
a nonrepeating forward trajectory. Use its entire component,
consisting of the positive starts meeting it at possibly different
times. If $T^n x=T^m z$, assign
$$
                   i=m-n,\qquad j=Q_m(z)-Q_n(x).
$$
These are independent of the meeting chosen because the trajectory
never repeats. Under $T$, the shortcut index $i$ increases by one
and the odd phase $j$ increases by the departure parity. Write
$A(i,j)$ for the number of starts at this pair.

For each $j$, let $m_j$ be the least odd unit at that phase. Set
$$
 \gamma=\log_2 3,\qquad
 \lambda=\liminf_{j\to+\infty}\frac{\log_2 m_j}{j},\qquad
 \sigma=\gamma-\lambda .
$$
We have $0\le\lambda\le\gamma-1$. For the upper bound follow $z$
for $j$ odd returns, using $Sx+1\le(3/2)(x+1)$ for the odd return
$S$. Define $s$ by
$$
        2^{\sigma s}=3(2^s-1),\qquad \gamma-1\le s\le1.            \tag{1}
$$
Existence and uniqueness follow from the strict monotonicity
in [Cone §1](Cone.md).

The two counting laws are as follows. Each holds also if all starts
are required to be units.

* For each fixed odd phase $k$, the upper counting exponent of its
  starts is $s$. The exponent of a set $E$ means
  $\limsup_{X\to\infty}\log(1+\#(E\cap[1,X]))/\log X$.
  This first assertion also holds restricting to odd units.
* For any real $\eta<\sigma$ and integer $c$,
  $$
   \boxed{\displaystyle
    \limsup_{j\to+\infty}
       \frac{\log_2(1+A(\lfloor\eta j\rfloor+c,j))}{j}
                                      =s(\sigma-\eta).}          \tag{2}
  $$
  The corresponding exponent by **physical size**, on the union
  of these entries with $j\ge0$, is $s(\sigma-\eta)/(\gamma-\eta)$.

For example the following exponents at fixed clock difference apply
with no bound on how long it takes to meet.

| Clock difference fixed | Exponent |
|---|---:|
| Odd departures $j$ | $s$ |
| Shortcut steps $i$ | $s\sigma/\gamma$ |
| Unshortened steps $i+j$ | $s(\sigma+1)/(\gamma+1)$ |
| Even departures of the shortcut $i-j$ | $s(\sigma-1)/(\gamma-1)$ |

For the last row when $\sigma=1$ use the zero-exponent boundary
argument in §4. Negative phases do not alter any of the last three
exponents, since $3^j/2^i$ would tend to zero in that direction.
Unshortened steps count an odd operation and its first halving
separately. To align a meeting append the path through the next
odd state, which is an endpoint on the shortcut clock as well.
In particular if $d$ is the fixed-shortcut exponent then
$2^s=1+3^{d-1}$. Every row has exponent one if $\lambda=0$.
This does not assert positive natural density.

## 2. Heights

For the proof first use units only. Every phase contains odd units,
by following $S$ forward and taking unit predecessors backward as
in [Both §5](Both.md). The $m_j$ have summable reciprocals over
**all** integer phases. The parity packing in
[Rivals §2](Rivals.md) applies to these launches with one extra
factor $k+1$ on an octave of $k$ free bits. Indeed images at time
$k$ are distinct among the minima with the same $Q_k$, since
otherwise the phases would agree.

Define the corrected height as before,
$$
 W(x)=x\prod_{t\ge0:\,T^t x\ {\rm odd}}
                (1+1/(3T^t x))= W(z)3^j2^{-i}.
$$
The product is bounded uniformly in the component since odd
departures use each phase at most once. The identity follows from
$W(Tx)=3^{x\bmod2}W(x)/2$. Let $h_j$ be the minimum $W$ among
odd units at phase $j$ and $I_j$ their maximum shortcut index.
Then
$$
          m_j\le h_j\ll m_j,\qquad I_j=\gamma j-\log_2 h_j+O(1).
$$
For any fixed $j$ all corrected heights are dyadic multiples
$2^r h_j$ with $r\ge0$ integral. Evens are obtained by doubling.
All entries $A(i,j)$ are finite since $x\le W(x)$.

If nonunits are allowed, an odd nonunit $y$ maps injectively to
the unit $4y+1$ with the same odd return, two more shortcuts
to it and corrected height multiplied by four. Apply this to
the odd part of any launch, preserving its initial power of two.
The phase is unchanged and the shortcut index decreases by two.
Thus unit bounds on the original line and the line shifted by two
suffice for the general upper bounds. Also $W(x)\ll x$ remains
uniform, since the image is at most five times the source.

## 3. Cutting at a minimum with positive slope

Suppose first $\lambda>0$. Fix $0<b<b'<\lambda$, and write
$\sigma_b=\gamma-b$ and $s_b$ for the solution of (1) with
$\sigma_b$ in place of $\sigma$. We claim the following estimate
uniformly for all $k\ge0$, with finiteness also for any fixed
negative $k$:
$$
        F_k(s_b):=\sum_{x\ {\rm unit},\ j(x)=k}W(x)^{-s_b}
                         \ll_{b,b',z} 2^{-s_b b' k}.              \tag{3}
$$
For the negative indices a constant may depend on $k$. It suffices
to use odd launches and then sum a geometric series for doublings.

For an odd launch $x$ in this sum let $d$ be the first global
minimizing date of
$$
                        W(S^t x)2^{-bt}\qquad(t\ge0).
$$
It exists because $h_{k+t}\gg_k2^{b't}$. Write $y=S^d x$.
For all $l\ge0$, $W(S^l y)\ge 2^{bl}W(y)$. Therefore the additive
correction of the chosen record is uniformly bounded:
$$
                 W(y)-y=\frac13\sum_{l\ge0}
                           \frac{W(y)}{W(S^l y)}
                        \le\frac1{3(1-2^{-b})}.                  \tag{4}
$$
The identity telescopes $D(y)=1-y/W(y)$ as in Rivals, one term
per odd step. In each dyadic corrected level at phase $k+d$ only
$O_b(1)$ integers can be such records. Hence their total weight
$W(y)^{-s_b}$ is $O_b(h_{k+d}^{-s_b})$. This use of a positive
slope avoids an upper count restricted to exponents near one.

Read the inverse gaps from $y$ back to $x$, writing $S_l$ for
their first $l$ total, as in Cone. The minimum condition says
$2^{S_l}3^{-l}W(y)\ge2^{-bl}W(y)$, exactly the cone
$S_l\ge\sigma_b l$. For a fixed record $y$ the weight of all its
contributing launches is at most
$$
 W(y)^{-s_b}2^{s_b b d}
       \sum_{\rm legal\ cone} 2^{-s_b(S_d-\sigma_b d)}
             \le W(y)^{-s_b}2^{s_b b d+o(d)}
$$
by [Cone (1)](Cone.md), uniformly in the record. Now sum over
records and $d$, using $h_{k+d}\gg_z 2^{b'(k+d)}$ for $k\ge0$
with constant depending also on $b'$. This proves (3).

## 4. Upper bounds

By (3) and $W(x)\ll x$ the fixed-phase upper exponent is at most
$s_b$. Take $b\uparrow\lambda$. At $i=\lfloor\eta j\rfloor+c$,
the fixed corrected height is $2^{(\gamma-\eta)j+O(1)}$. Thus (3)
bounds the number of unit launches by
$O(2^{s_b(\gamma-\eta-b')j})$. Taking $b,b'\uparrow\lambda$
gives the upper half of (2), exponent zero at $\eta=\sigma$,
and eventual emptiness at $\eta>\sigma$. If $\lambda=0$ the
upper bounds follow from $s=1$ and $x\le W(x)$, including a
bounded count at the boundary.

For $\eta<\sigma$, $x\asymp 2^{(\gamma-\eta)j}$ uniformly along
the line. Geometric summation gives the upper exponent by physical
size, and any subsequence attaining (2) supplies the corresponding
lower bound. If $\eta=\sigma<\gamma$ the same summation with
arbitrarily small positive exponents suffices. When
$\eta=\sigma=\gamma$ all starts on the line are bounded.

## 5. Sharpness by supplying the terminal state

Choose $D\to\infty$ along a subsequence with
$\log_2 h_D=\lambda D+o(D)$ and $I_D=\sigma D+o(D)$.
Use an odd unit $y$ at this corrected height. Put
$$
   a=\frac{1}{1-2^{-s}}\in[2,3],\qquad
   H_2=a\log_2 a-(a-1)\log_2(a-1).
$$
By (1), $H_2-\gamma=s(a-\sigma)$. The mean $a$ is always
strictly greater than $\sigma$. For each small $\varepsilon>0$,
[Supply (1)](Supply.md) gives, uniformly at this prescribed
$y$ and for each sufficiently large length $d$, at least
$$
               2^{d(H_2-\gamma-\varepsilon)}
$$
distinct odd unit starts at phase $D-d$, each with shortcut
index $I_D-u$ for a total $u$ with $|u/d-a|\le\varepsilon$.
Adjust the tolerance in Supply to convert natural logarithms
to bits.

For fixed phase $k$ take $d=D-k$. These launches have
$\log_2 x\le (a-\sigma+\varepsilon)D+o(D)$. Their number gives
the claimed exponent $s$ as $\varepsilon\downarrow0$.

For (2), take
$$
           d=\left\lfloor
                \frac{\sigma-\eta}{a-\eta+2\varepsilon}\,D
              \right\rfloor,\qquad j=D-d .
$$
Both $d$ and $j$ tend to infinity. For large $D$,
$$
 I_D-u-\lfloor\eta j\rfloor-c
        \ge (\sigma-\eta)D-(a-\eta+\varepsilon)d+o(D)>0 .
$$
Double each odd launch the required number of times to place it
exactly on the requested line. Distinct odd parts keep the results
distinct. Taking the lower bound on the number, dividing its log
by $j$ and letting $\varepsilon\downarrow0$ gives
$(H_2-\gamma)(\sigma-\eta)/(a-\sigma)=s(\sigma-\eta)$.
This proves (2) without an exact-total hypothesis.

## 6. Connection to permanent optima

Let $s_*$ be the unique solution in $[\gamma-1,1]$ of
$2^{26s_*/17}=3(2^{s_*}-1)$, so $s_*=0.8983392\ldots$.
Under the supplied-state input, if a fixed odd phase has upper
counting exponent **below** $s_*$, then (1) gives
$\sigma<26/17$. By [Both (1)–(2)](Both.md), on a positive lower
density of forward phases one launch is the least unit and the
permanent score winner on both clocks. Thus absence of those
coincidences at positive lower density would force at least
$X^{s_*-o(1)}$ launches on a sequence of scales for each fixed
odd phase. The speed here is that of the phase minima. This
alternative leaves the ordinary escape problem open.

## 7. Finite checks

Run `python -B check_lags.py` in this directory. It verifies
the inverse numerators over 22,818 words, the reverse block bound
on 56,433 admissible word and slope pairs, exact trit calculations
through four levels at three geometric parameters and finite
corrected-height identities on odd paths. The parameter formulas
are also checked numerically. These are finite diagnostics. The
uniform subexponential estimate, supplied-state theorem and escape
conclusions are outside their scope.

[fourier]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/strike/FOURIER.md
[weaver]: https://rstation.ai/problems/collatz/papers/127/v1
