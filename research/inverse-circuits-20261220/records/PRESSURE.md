# A tilt bound to every order and the linear record clock

**PROPOSED, SOURCE-QUALIFIED.** Use [Tilt](TILT.md) and its inputs. This note concerns J, the last strict record above the cutoff, **before** adding the remaining time to hit 1. All logarithms without subscripts are natural.

## 1. A uniform positive comparison for both signs of the bias

Let
$$
   w_p(t,j)=(2p)^j(2(1-p))^{t-j},\qquad
   M_t^p(y)=\sum_{j,z}w_p(t,j)y/z,
$$
over all length-t strict record paths to $y>L$ of grade j from a positive launch z. Let $M_t^{p,*}$ keep only unit launches $3\nmid z$. Put $\delta=|p-1/2|$. For every fixed integer B there are positive constants $C_B,\delta_B$ such that for $0\le\delta<\delta_B$, every t and every **unit** $y>L$,
$$
    C_B^{-1}\exp(-C_Bt\delta^B)
        \le M_t^{p,*}(y)\le M_t^p(y)
        \le C_B\exp(C_Bt\delta^B).                               \tag{1}
$$
The upper bound holds for nonunits too. We do not assume existence of a limiting exponential rate as t grows.

Here is the proof. For $0<\delta$ put $d=\lfloor1/\delta\rfloor$. On $0\le t\le d$ the weight is bounded above and below by positive absolute constants for sufficiently small $\delta$. Thus $M_t^p$ is uniformly bounded above, and on units uniformly bounded below by Flux §3, using the all-even path at bounded dates. At $\delta=0$ this holds for every date.

For the upper bound use Tilt (5) with this d. Writing $\xi_B=C_B'\delta^B$, we have $\sum_{i>d}|D_i|\le\xi_B$. Since $1_{t>d}E^p=G^pD$,
$$
     m_t\le\sum_{i\le t}|E^p_i|\le C+\xi_B\sum_{u<t}m_u,\qquad
     m_t=\sup_{y>L}M_t^p(y).
$$
Induction gives $m_t\le C(1+\xi_B)^t$.

For the lower bound let $h(y)=M_d^p(y)$ on units and zero otherwise. Use the scalar positive operators $F_l^p$ from Tilt (3) summing over grades, acting on mass functions of y without translating the real coordinate. They have uniformly exponential norm tails. We claim
$$
                 \left\|h-\sum_{l\ge1}F_l^p h\right\|_\infty
                                \ll_B\delta^B.                  \tag{2}
$$
In fact $\|M_r^p-M_{r-1}^p\|_\infty\ll_A(1+r)^{-A}$ for $1\le r\le d$ by summing the tilted errors there. Hence $M_{d-l}^p$ is within $O_B(d^{-B})$ of $M_d^p$ for $l\le d/2$. On nonunits $M_d^p=(1-p)^d$ by the all-even path. Use the exact identity $M_d^p=\sum_{l\le d}F_l^p M_{d-l}^p$, making these replacements and paying the exponential tail for longer l. This proves (2).

For $t\ge d$ it follows that $\sum_{l\le t}F_l^p h\ge(1-\xi_B)h$, increasing the constant and using the uniform positive minimum on units. For $0\le t\le d$, $M_t^{p,*}\ge c_2 h$ with a uniform $c_2>0$. To justify this for growing d, the unweighted-in-p record mass from unit starts differs from $(2/3)M_t^{1/2}$ by $O_A((1+t)^{-A})$. Apply exactly the interval proof of Flux (7) to the actual starts at time t, using the discrepancy for the class 0 modulo three from [Renewal §7][renew]. The low-score deletion bound there applies unchanged. On bounded t the all-even path from a unit suffices. The weights for $t\le d$ stay comparable. This also settles $\delta=0$.

Now induct on $t>d$ in the positive recursion for $M_t^{p,*}$ with the unit mask at time zero. Substituting $c_2e^{-2\xi_B(t-l)}h$ at earlier dates gives at least $c_2e^{-2\xi_Bt}h$, since $l\ge1$ and $e^{2\xi_B}(1-\xi_B)\ge1$ for small $\xi_B$. This proves (1).

## 2. Comparing a slow clock with a fair binomial

For the remaining sections take $11/20,L=2$, $\gamma=\log_2 3$, $\mu=1-\gamma/2$. Let $T_0>n/\mu$ be an integer date, $p_0=(1-n/T_0)/\gamma$, $\Delta=p_0-1/2$, and
$$
                 I(p)=p\log(2p)+(1-p)\log(2(1-p)).
$$
For any fixed positive integer b, whenever $\Delta$ is sufficiently small, the following upper bound holds,
$$
       \Pr(J\ge T_0)\le C_b n
                   \exp(-T_0 I(p_0)+C_b n\Delta^b).              \tag{3}
$$
For the lower bound we allow a small additional bias $w>0$ with $w\le\Delta$. If $T_0w^2$ is sufficiently large and $C_B\Delta^B$ sufficiently small compared with $w^2$ for a selected B and its constants (including for biases up to $3\Delta$), then
$$
  \Pr(J\ge T_0,\ Y=4)\ \ge\
     c_B\exp\left(-T_0 I(p_0)-C_B T_0(\Delta w+\Delta^B)\right).   \tag{4}
$$
The event on this lower side consists only of successful inputs.

For (3), at $J=t\ge T_0$ and terminal y, Flux §2 gives $X\ge 2^{t-\gamma j}y\,e^{-C/y}$, so $j\ge(t-n)/\gamma-O(1)$. The weight $w_{p_0}(t,j)$ is increasing in j and along this lower line its logarithm is at least $T_0 I(p_0)-O(1)$. Indeed its derivative along the line is
$$
       I(p_0)+(1/\gamma-p_0)I'(p_0)>0.
$$
Each launch in the octave has probability at most $2/X$. Apply (1) for the upper bound, sum $1/y$ over the terminal set using Flux (3), and use $J=O(n)$.

For (4), fix the unit endpoint $4$, which is terminal since $S(4)=2$. Consider the strict incoming row of length $T_0$ with unit starts z, tilted by $p=p_0+w$. At least half its tilted mass lies in
$$
                        |j/T_0-p|\le w/2.                        \tag{5}
$$
Indeed on the upper tail compare $w_p$ with $w_{p+w/2}$. At and above the boundary the ratio is at most $\exp(-c_3T_0 w^2)$ by Taylor expansion of the binary relative entropy on a compact interval. Use $p-w/2$ on the lower side. The upper and lower bounds (1) prove the claim under the displayed size conditions. On (5) the logarithm of the tilt is at most $T_0 I(p_0)+O(T_0\Delta w)$ by Taylor's formula. Removing it supplies the right side of (4), up to a constant, for $\sum 1/z$ over the chosen unit starts.

These z may be much smaller than the desired octave. Crucially, $\log_2 z\le n+2-\gamma T_0 w/2$ on (5). Attach **all** strict incoming prefixes from the octave to each z. The proof of [Octaves (1)](OCTAVES.md) gives total probability $\gg 1/z$ uniformly once $n-\log_2 z$ is sufficiently large. For a nonterminal z the formula here counts visits as a strict record rather than a last record. It still holds because the proof sums the exact incoming rows, and a given z can be visited as a strict record at most once by Flux (5). Concatenation gives a strict record at 4. No double counting is possible since its date is J and the state $T_0$ steps before that date is z. This proves (4).

## 3. Consequences

* With $T_0=\lceil An\rceil$ for fixed $A>1/\mu$ sufficiently close to $1/\mu$, both upper and lower limiting values of $-n^{-1}\log\Pr(J\ge T_0)$ differ from
$$
                        A I((1-1/A)/\gamma)
$$
by $O_b((A-1/\mu)^b)$ for every fixed b as $A\downarrow1/\mu$. This holds also on adding $Y=4$ to the event. Choose $w=\Delta^{b+1}$ in (4) and then $B>2b+2$. The order of limits matters. The estimate gives no exact equality for any fixed A.
* If $T_0=n/\mu+m$ with $\sqrt{n\log n}\ll m=o(n)$ and $m^2/(n\log n)\to\infty$, (3)–(4) give
$$
     \log\Pr(J\ge T_0)\sim -T_0 I(p_0)
                   \sim -\,2\mu^3 m^2/(\gamma^2 n).
$$
Take $w=\epsilon\Delta$ and $B>2$, then send $\epsilon$ to zero. See [Tails](TAILS.md) for the remaining range and a relative asymptotic.
* [Deadlines](DEADLINES.md) treats the full time $\tau(X)=J+\tau(Y)$. Even a very accurate upper estimate for J cannot on its own rule out large $\tau(Y)$.

[renew]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/RENEWAL.md
