# Pointwise trace at the first passage through a remote surplus level

**Proposed written theorem with analytic inputs.** The critical operator K of [BALLOT](BALLOT.md), iterated at a fixed trit target, recovers the entire stationary trace of [PR 231, TERNARY_TRACE](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/TERNARY_TRACE.md). We use those two notes with their dependencies, including [SWAPS](SWAPS.md). We give the extra argument for the joint barriers here. In particular no assertion of a uniform invariance principle in a moving unconditioned target is needed.

## 1. Statement

Read binary words w in inverse order from $z\in\mathbb Z_3$. The legal moves are
$$
       x\mapsto 2x,\qquad x\mapsto(2x-1)/3\quad(x\equiv2\bmod3).
$$
Write $z_w$ for the resulting point. The corresponding outer-first composition, with maps $s\mapsto s/2$ and $s\mapsto(3s+1)/2$, is
$$
       F_w(s)=\beta_w+A_w s,\qquad A_w=3^{q}2^{-t},
       \qquad R(w)=2q-t,\qquad D(w)=22t-35q,
$$
where t is the length and q counts ones. Set $M(w)=\max_{v\preceq w}R(v)$ using all prefixes including the empty one. For $h>0$ put
$$
       \mathcal P_h=\{w:R(w)=h,\ R(v)<h\text{ for every proper prefix }v\},
       \qquad
       W_h(z)=\sum_{w\in\mathcal P_h}A_w\delta_{\beta_w}.
$$
Sums at z always use only legal words. In particular $W_h(z)(1)=K^h1(z)$, since R is upward skip-free. In the ordinary dynamics a source x at positive integer target z satisfies $T^t x=z$ with surplus $2q_i(x)-i>0$ at every nonempty forward prefix and total surplus h. Here $T(2u)=u,\ T(2u+1)=3u+2$ and $q_i(x)$ counts odd departures. All summands are counted with their paths, including repeated returns to the target.

Write H for the ternary trace and $\mathcal F^z$ for the unnormalized real fibre of TERNARY_TRACE. Then
$$
 \boxed{\quad \lim_{h\to\infty}K^h1(z)=H(z)
                    \quad\text{at every trit point, including }H=\infty.\quad}       \tag{1}
$$
When H is finite we have weak convergence $W_h(z)\to\mathcal F^z$, with
$$
 \begin{split}
      \sum_{h\ge1}|K^{h+1}1(z)-K^h1(z)| &\ll H(z),\\
      \sum_{h\ge1}\|W_{h+1}(z)-W_h(z)\|_* &\ll H(z)\log(2+H(z)).
 \end{split}                                                            \tag{2}
$$
The norm uses real tests bounded by one with Lipschitz constant at most one.

There is a more precise positive approximation. Let $\mathcal N$ consist of the words u on which D attains a weak global minimum at its endpoint, including the empty word. With $\Lambda$ the strict mass of TERNARY_TRACE define
$$
        V_h(z)=\sum_{u\in\mathcal N,\ M(u)<h} A_u\Lambda(z_u).
$$
These are increasing truncations of H. Indeed $R(u)\ge9q/22$ on $\mathcal N$, so only finitely many words enter each truncation. Uniformly in z and $h\ge1$,
$$
  \boxed{\quad K^h1(z)\asymp V_h(z),\qquad
          \sum_{h\ge1}|K^h1(z)-V_h(z)|\ll H(z).\quad}                     \tag{3}
$$
The second estimate is informative at finite H. For instance the sum of $|K^h1(z)-H(z)|$ there is finite exactly when
$$
                    \sum_{u\in\mathcal N} q(u) A_u\Lambda(z_u)<\infty.     \tag{4}
$$
This follows by summing $H-V_h$, since $9q/22\le M(u)\le q$.

## 2. The two simultaneous barriers

Say w is strict if $D(v)>0$ for every nonempty prefix v. For the empty word set $\beta=0$, $A=1$. TERNARY_TRACE §1 supplies the uniformly bounded strict measure
$$
       \mu_z=\lim_{t\to\infty}\sum_{|w|=t,\ w\ {\rm strict}} A_w\delta_{\beta_w}
$$
of mass $\Lambda(z)\asymp{\bf1}_{3\nmid z}$. We prove, for every $B>0$,
$$
       J_h(z):=\sum_{w\in\mathcal P_h,\ w\ {\rm strict}} A_w\delta_{\beta_w},
       \qquad \sup_z\|J_h(z)-\mu_z\|_*\ll_B h^{-B}.                      \tag{5}
$$

At time t retain the strict words with $M(w)<h$. Write $B_t$ for their measure. Let $C_{t+1}$ be the measure of the strict words in $\mathcal P_h$ of length $t+1$. We need
$$
            \|B_{t+1}+C_{t+1}-B_t\|_*\ll_B(1+t)^{-B}                     \tag{6}
$$
uniformly even in h. Extending by a zero contributes half the old weight. Extending by a one contributes $3/2$ times the old weight when $z_w\equiv2\bmod3$ and $D(w)>13$. The mark changes by $A_w/2$ at a one. On strict words $A_w\le e^{-\gamma t}$ with $\gamma=\log2-(22/35)\log3>0$, so this change costs exponentially little.

The old cells with $0<D(w)\le\delta t$ for some absolute $\delta>0$ have exponentially small total mass, as in [LADDER §3](LADDER.md). To recall the estimate, at each fixed t,q choose a large positive integer y representing z modulo $3^{t+1}$. Every path gives an actual source $x=(y-\beta_w)/A_w$ in an interval of length $C_0/A_w$, since $\beta_w\le C_0=1/(2(1-e^{-\gamma}))$. Forward iteration from x determines the path. Every proper forward prefix of length i has $22i-35q_i(x)<D(w)$, by reading off the complementary inverse prefix. At $i=\lfloor\delta t\rfloor$ this forces $q_i(x)>.55i$ for large t. On whole binary periods this is an exponentially rare binomial tail. A remaining incomplete period costs at most $2^i A_w$, also exponentially small for $\delta\log 2<\gamma/2$. Sum over q.

In each remaining cell, for a bounded Lipschitz test g, it suffices to cancel the centered sign
$$
        \tfrac12(3{\bf1}_{x\equiv2\bmod3}-1)
$$
with the weight $A_w g(y-A_w x)$ and the two path conditions. Take $\ell=\lfloor\delta t/44\rfloor$. The forward strictness inequalities are automatic through time $\ell$. The upper barrier on inverse surplus becomes
$$
           2q_i(x)-i\ge R(w)-h+1\qquad(0\le i\le t).
$$
Keep this exact test through $\ell$. All further tests, both barriers and the endpoint cell, are determined by $(q_\ell(x),T^\ell x)$. Apply SWAPS (1) on complete blocks of $2^\ell$ consecutive sources, with allowance $h-1-R(w)$. The weight without the factor $A_w$ varies there by at most $2^\ell A_w$ and can be frozen at that cost. The incomplete block costs at most $2^\ell A_w$. Since the whole interval has length $O(1/A_w)$, this proves (6) after summing cells.

For fixed h the surviving mass $B_t(1)$ tends to zero. Even without strictness the words which have not reached h cut uniquely at their successive first visits to levels $1,\ldots,k$ up to the maximum $k<h$. Their remaining tail stays nonpositive relative to k. The mass of the prefixes at level k is $K^k1(z)<\infty$ by the operator norm bound of BALLOT. The unrestricted nonpositive tail at length n has mass $\ll(1+n)^{-1/2}$ uniformly by that same note. Dominated convergence in these finitely many prefix sums gives the assertion.

Telescoping (6) therefore computes $J_h$ as the empty mass plus the sum of the errors in (6). Without an upper barrier the same telescope computes $\mu_z$. The errors are identical for $t<h$, since even a crossing on the very last bit is counted in $C_{t+1}$. The two remaining tails give (5).

We will also use the two-sided bound
$$
          J_h(z)(1)\asymp{\bf1}_{3\nmid z}\qquad(h\ge1).                \tag{7}
$$
For large h this follows from (5), including exact vanishing at nonunits since no one can occur there. For the remaining h, first take a fixed sufficiently large odd t in BALLOT (2),(7). At each unit, first passages to level one at t ending at a unit have mass bounded below by a positive constant. They are strict, since $2D=9t-35R$ at the endpoint and at each earlier prefix of its corresponding length. Their concatenations give the required bound for any bounded h.

## 3. The last minimum cut

For $u\in\mathcal N$ write $I_u(h)={\bf1}_{u\in\mathcal P_h}$. Cutting at the last minimum of D gives the exact equality
$$
 W_h(z)=\sum_{u\in\mathcal N} A_u\left[
          I_u(h)\delta_{\beta_u}
           +{\bf1}_{M(u)<h}(F_u)_* J_{h-R(u)}(z_u)\right].             \tag{8}
$$
The first term covers a cut at the endpoint. In particular each u contributes such a term at most once in h. For the second term $h-R(u)\ge1$ and increases by one as h increases.

For use at finite truncations,
$$
          \sum_{u\in\mathcal N,\ M(u)<h} A_u\ll V_h(z),\qquad
          \sum_{u\in\mathcal N} A_u I_u(h)\ll V_h(z)                   \tag{9}
$$
at units. The second inequality holds at all targets. Indeed for each nonempty contributing u remove everything after the last **earlier** weak minimum v. The removed block ends in a one, so $z_v$ is a unit. Its proper prefixes are strict and its last D is nonpositive, hence removing its last one leaves score at most 13. The small-score estimate in §2 bounds the total raw weight of all possible such blocks by a constant, uniformly at $z_v$. Also $M(v)<h$ in both sums. This proves (9), including the possible empty word in the first sum since $\Lambda$ is bounded below on units. Letting h grow gives $\sum_{\mathcal N} A_u\ll H(z)$ at units. At nonunits H and every $W_h$ vanish.

Now (7)–(9) give the two-sided comparison in (3). Its summable error follows from (5) in the second term of (8), since for each u the sum over h costs $O(A_u)$, and the first term has the same bound. This proves (1) for finite H. For infinite H the comparison in (3) implies divergence. The first estimate of (2) follows by monotonicity of $V_h$.

At finite H, replace $J_{h-R(u)}$ by $\mu_{z_u}$ in (8). The result without the first term increases to the finite measure
$$
             \sum_{u\in\mathcal N} A_u (F_u)_*\mu_{z_u}
                              =\mathcal F^z
$$
by TERNARY_TRACE §2. The removed first term has summable masses. In the second term, since the affine slope is $A_u$, the error on any of our tests before the outside factor $A_u$ is bounded by
$$
             O_B\big(\min(1,(1+A_u)(h-R(u))^{-B})\big).
$$
Using that bound alone would give a power loss when summing in h. To get the logarithm, refine (5) on real tests of Lipschitz constant L and supremum at most one. The proof of (6) gives, with absolute $c>0$,
$$
       O_B((1+t)^{-B})+O((1+L)e^{-ct}).
$$
Indeed only the changes of the mark and the freezing over a block use the Lipschitz constant. Summing both tails from $t\ge h$ gives the same type of bound at h with a smaller power if necessary. Thus the error before $A_u$ can be summed over h at cost $O(1+\log(1+A_u))$ by using the trivial bound first. Since $A_u\ll H(z)$ at units this proves the second assertion in (2) and the stated weak convergence.

## 4. Scope

There is a useful uniformity on the **excess above the final trace**. At all finite targets,
$$
                \sum_{h\ge1}\big(K^h1(z)-H(z)\big)_+\ll H(z).
$$
There is no such conclusion here for the opposite sign. The unresolved mass in that direction is exactly the late minimum sum in (4). Neither (1) nor (2) bounds the trace divided by z at a growing sequence of positive integer targets. In particular they do not preclude concentration on an escaping orbit.

[height_trace.py](height_trace.py) checks the two-barrier telescope and the last-minimum decomposition at finite horizons by exact arithmetic. No computational rate of convergence in h is claimed.

