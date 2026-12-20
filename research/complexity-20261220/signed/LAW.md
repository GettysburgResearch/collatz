# One signed count and the growth rate on every individual trajectory

**PROPOSED.** The inputs are the one-arm comparisons in [Renewal](../flip_audit/RENEWAL.md) and [Window §§2–3](../flip_audit/WINDOW.md), plus [Uniform (1)](../response/UNIFORM.md) for convergence of moments. No two-arm law is used. These analytic steps are written arguments awaiting review. This note proves an equivalence under those inputs. It does **not** establish either side.

Take the positive shortcut $T(2a)=a$, $T(2a+1)=3a+2$, $Q_t(x)$ the number of odd departures before t and $X$ uniform on the integers in $[2^n,2^{n+1})$. Put
$$
 \gamma=\log_2 3,\quad \mu=1-\gamma/2,\quad
 k=\lfloor n/\mu\rfloor,\quad b=\gamma/(2\mu),\qquad
             R_n=\frac{2Q_k(X)-k}{\sqrt k}.
$$

## 1. A population test with an implication for every start

The following assertions are equivalent under the stated inputs.

1. $R_n$ has a weak limit as $n\to\infty$.
2. Just its **positive part** has a weak limit.
3. For every fixed positive integer x, $\log_2(T^t x)/t$ has a limit as $t\to\infty$.
4. For every fixed positive integer x, $Q_t(x)/t$ has a limit as $t\to\infty$.

There is no prescription of the limit in 1 or 2. Even smooth population averages could in principle hide moving contributions from different trajectories. We use the whole sequence of octaves to undo the averaging in the date, then use positive component masses and continuity to rule out permutation of the contributions.

When these conditions hold let C be a component drawn according to the natural densities $p_C$, with two launches in one component when they ever meet, allowing different dates. Set
$$
    d_C=\begin{cases}
       -(1-\gamma q/P)/\mu &\text{for a cycle of period P and count q},\\
       \displaystyle\lim_{t\to\infty}\frac{\log_2 T^t y}{\mu t}
                             &\text{for an escaping representative }y\in C .
       \end{cases}
$$
Thus $d_C=-1$ on the usual basin. For an independent standard normal Z the limit is
$$
      R_\infty=
      \begin{cases}
         Z & Z\ge0,\\
         |Z|d_C & Z<0 .
      \end{cases}                                                  \tag{1}
$$
An atom at zero records exactly half the mass of escapes of zero exponential speed. Existence of a limit would allow a positive mass of escapes and other cycles. [Gap](GAP.md) gives an additional sign test even in the absence of convergence.

## 2. The profile before taking a limit

Choose one positive representative $y_C$ in each component. By Renewal §§3,6,7, as detailed in [Shortfall §2](../response/SPECTRUM.md), the asymptotic component weights $p_C$ exist, **every** component has $p_C>0$ and their sum is one. Indeed the chance to miss an arbitrarily large fixed floor tends to zero in the successive limits, and the components meeting that floor are finite in number. Two representatives in the same component have odd counts differing at equal times by a bounded amount, by aligning their tails. Extend $Q_t(y)$ to real $t\ge0$ by linear interpolation. Define
$$
  d_C(u)=\frac{\gamma Q_u(y_C)/u-1}{\mu},\qquad
  M_m(u)=\sum_C p_C d_C(u)^m,\qquad u>0,\quad m=1,2,\ldots .
$$
All the $d_C$ are bounded in $[-1/\mu,(\gamma-1)/\mu]$ and uniformly Lipschitz in $\log u$. For $u\ge v>0$ the change in the ratio $Q_u/u$ is at most $(u-v)/u$ by $0\le Q_u-Q_v\le u-v$. Thus the $M_m$ are also Lipschitz in $\log u$ for each fixed m.

For a cyclic component $d_C(u)\to d_C$ as displayed above. On any escaping trajectory, the states are distinct so the base-two log of the affine correction through t is $O(\log(t+1))$, even using only the harmonic sum of distinct reciprocals. Consequently $d_C(t)=\log_2(T^t y_C)/(\mu t)+o(1)$ on each escape, and 3 and 4 are equivalent. A cycle has positive correction, so $1-\gamma q/P>0$ there.

Let $\phi$ be the standard normal density and $c_m=\int_0^\infty z^m\phi(z)\,dz$. We claim, without a speed assumption, that
$$
        \mathbb E R_n^m =
             c_m+\int_0^\infty z^m\phi(z) M_m(b\sqrt k\,z)\,dz+o(1).
 \tag{2}
$$

Here are details of the moving-function assertion. In Window's notation $S_0$ and S are the elapsed dates of reaching a growing and a fixed terminal width in the block calculation. With $Z_n=(S_0-k)/(b\sqrt k)$, that argument gives
$$
   (Z_n,C(X))\ \Longrightarrow\ (Z,C),\qquad
   S=S_0+o_{\Pr}(\sqrt k),\qquad
               (2Q_S-S)/\sqrt k=Z_n+o_{\Pr}(1).
$$
As in Window first work with errors of arbitrarily small probability at a fixed large floor, then send the floor up. The endpoint at S belongs to a fixed finite list outside these errors. If $S\ge k$, the block prefix bound in Window (7) gives $R_n=Z_n+o_{\Pr}(1)$. If $S<k$, put $u=k-S$. Replace the u-step count from the endpoint by the count from $y_{C(X)}$. The bounded alignment error is uniform on this finite list. With $z=-Z_n$ we have $u=b\sqrt k z+o_{\Pr}(\sqrt k)$. For $z>0$ the exact algebra at this last time is
$$
       -z+\frac{2Q_{b\sqrt k z}(y_C)-b\sqrt k z}{\sqrt k}
                           = z d_C(b\sqrt k z).
$$
The substitution costs $o_{\Pr}(1)$ by the unit Lipschitz bound on $2Q_u-u$. A disagreement between the signs of $k-S$ and $-Z_n$ has vanishing effect by the same bound. This proves the approximation in probability by the function of $(Z_n,C(X))$ on the right of (1) with $d_C$ replaced by $d_C(b\sqrt k |Z_n|)$ on the negative half.

That family of functions is uniformly Lipschitz in its real variable, including at zero, by the displayed algebra. For bounded Lipschitz tests we may therefore substitute the independent limit $(Z,C)$ even though the functions vary with n. Truncate to a finite set of components and a compact real interval and use a finite uniform net of functions there. For powers use truncation again, since Uniform (1) bounds every fixed absolute moment of $R_n$ uniformly, and the transformed normal is bounded in magnitude by $|Z|/\mu$. This proves (2). In particular 4 implies 1 by dominated convergence on the bounded tests.

The negative part already converges in distribution by Shortfall (2). Together with convergence of the positive part this gives 1, since every bounded continuous test $g$ satisfies $g(r)=g(r_+)+g(-r_-)-g(0)$ for $r_\pm=\max(\pm r,0)$. Hence 1 and 2 are equivalent.

## 3. Undoing the averaging over the date

For each fixed positive integer m we have the separate equivalence
$$
      \mathbb E R_n^m\text{ converges}
         \quad\Longleftrightarrow\quad
      M_m(u)\text{ converges as }u\to\infty.                       \tag{3}
$$
If the limit on the right is L, the one on the left is $c_m(1+L)$ by (2). Conversely suppose the latter limit exists and define L by that formula. The arguments $b\sqrt k$ tend to infinity with ratios tending to one. Since $M_m$ is bounded and Lipschitz in log scale, the integral in (2) has the same limit $c_m L$ with $b\sqrt k$ replaced by **any** real parameter tending to infinity.

From any $u_j\to\infty$ extract a subsequence on which $M_m(u_j v)$ tends locally uniformly on $v>0$ to a bounded continuous function G, by compactness on successive log intervals. Substitute $u_j a$ in the integral for every $a>0$. After changing variables $v=az$,
$$
      \int_0^\infty v^m e^{-v^2/(2a^2)}(G(v)-L)\,dv=0
                                   \qquad(a>0).
$$
For completeness push the finite signed measure $v^m e^{-v^2}(G(v)-L)\,dv$ forward by $v\mapsto e^{-v^2}$. The last display gives all its nonnegative integer moments zero by taking $1/(2a^2)=1,2,\ldots$. Polynomial approximation on $[0,1]$ gives the zero measure. The map is one-to-one with continuous inverse on its image, and G is continuous, so $G=L$ everywhere. Every sequence thus has a subsequence with $M_m(u_j)\to L$. This proves (3).

## 4. Individual components cannot trade places indefinitely

Assume 1. By the moment bound all the moments converge. By (3) the measures
$$
                         \sum_C p_C\delta_{d_C(u)}
$$
converge weakly to a unique probability measure on the fixed compact interval, by polynomial approximation. Every subsequential limit v of one particular $d_C(u)$ has mass at least $p_C$ in this limiting measure. Indeed use continuous cutoffs supported near v and equal to one on a smaller neighborhood, then shrink the neighborhoods. There are at most $\lfloor1/p_C\rfloor$ such points. But the cluster set at infinity of a bounded continuous real function on a half-line is an interval, by the intermediate value theorem. It must therefore be a singleton for **each** C, proving 4.

If there are at most J escaping components, the first $2J-1$ signed moments alone suffice for this implication when $J\ge1$. Subtract the convergent cyclic part, whose convergence follows by bounded convergence. Every weak subsequential limit of the remaining measures has support of size at most J and the same known total mass. Two such measures agreeing through degree $2J-1$ are equal by interpolation at their at most $2J$ combined support points. The same argument with the moments of the positive part works since the negative part has convergent moments. No bound on the actual number of escaping components is asserted.

## 5. Limits of the conclusion

The histogram would determine the distribution of the numbers $d_C$ by compact moment inversion. It need not identify which launch carries which rate. A proof only of tightness, a proof about the negative part, or convergence after averaging in the logarithm of the octave loses a step used in §3. If an individual positive trajectory has oscillating exponential growth, (3) and §4 force **some fixed moment** of the ordinary one-count histogram to oscillate.

[Checks](check_law.py) verify the scaling identity on integer paths, the interpolation argument on finite atomic measures and the sign and normalization of (2) on explicit mixtures. They do not address existence of the limit.
