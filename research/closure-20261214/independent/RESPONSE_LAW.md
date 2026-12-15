# The full imbalance law at a moving output

**Proposed written theorem using [PR 231, RECORD_CONES (1), (2), (5)][r].** This gives the constants in [RESPONSE](RESPONSE.md). The entire conditional statistic travels on one ordinary orbit per escaping component, with an amplitude that can depend on an individual signed date. On a cycle the limiting distribution instead fills an interval. We compare finite measures with their original normalization, so rare outputs with tiny mass cause no conditional-probability problem.

Use $T,Q_n,P_n,A_k$ as in RESPONSE. Set
$$
 R_j(x)=2Q_j(x)-j,\qquad \nu=\ln 2-\tfrac12\ln 3,\qquad
    \mu_{n,y}=\sum_{x:T^n x=y}\frac1x\,\delta_{R_n(x)/n}.
$$
Here R denotes the imbalance, unrelated to the trit rows in TRACE. Write $d_C$ for natural density of a component C. Use the following data.

* For each escaping component C let $v_C=\min C$. Set $d(x)=j-t$ if $T^t x=T^j v_C$. The synchronized masses of [DATES](../coordinator/DATES.md) are
  $$
     M_i(C)=\sum_{x\in C:d(x)=i}\frac1x,\qquad M^*(C)=\sup_i M_i(C).
  $$
  They are finite, tending to $0$ as $i\to+\infty$ and to $\nu d_C$ as $i\to-\infty$.
* For each component C with an extra cycle let $L_C$ be the period and $c_C$ twice the cycle odd fraction minus one. Then $c_C>0$.

## 1. Uniform formulas

For every continuous function f on $[-1,1]$, uniformly over **nonperiodic** $y\ge3$,
$$
 \boxed{\displaystyle
  \int(f-f(0))\,d\mu_{n,y}=
     M_{j-n}(C)\big[f\big(R_{\min(j,n)}(v_C)/n\big)-f(0)\big]+o(1)
             \quad (y=T^j v_C,\ C\ {\rm escaping}).}                \tag{1}
$$
For all other nonperiodic y the right side is just $o(1)$. Thus on a moving ray near date n even the particular finite date masses can be visible. Uniformly over **periodic** $y\ge3$, with C its component,
$$
 \boxed{\displaystyle
        \frac1n\int f\,d\mu_{n,y}
             =\frac{\nu d_C}{L_C}\int_0^1 f(c_C t)\,dt+o(1).}       \tag{2}
$$
See [PEAKS](../coordinator/PEAKS.md) for the central-grade Gaussian on another scale. The proof here also uses the record decomposition there. Close to n the remaining strict piece can have bounded length, requiring its full mass in (1).

For $k\ge1$, if any extra cycle exists,
$$
       \lim_n\frac{A_k(n)}{n^{k+1}}=
                  \frac{\nu}{k+1}\max_{C\ {\rm extra\ cycle}}
                              \frac{d_C c_C^k}{L_C}.                \tag{3}
$$
If none exists, write $H_n(v)=\max_{0\le j\le n}R_j(v)$. Then
$$
 \boxed{\displaystyle
 \frac{A_k(n)}{n^k}=\sup_{C\ {\rm escaping}}
   \max\left\{M^*(C)\Big(\frac{R_n(v_C)}n\Big)_+^k,\ 
              \nu d_C\Big(\frac{H_n(v_C)}n\Big)^k\right\}+o(1).}     \tag{4}
$$
Use zero for an empty supremum. The first term allows the largest synchronized mass at any fixed date. The second uses the largest earlier imbalance and the limiting mass in the distant past. No limiting odd frequency is assumed.

## 2. Cutting the paths

For this proof use $\beta=22/35$ as in RECORD_CONES. A strict path has all its nonempty suffixes below this odd fraction. A root pair $(u,l)$ has $Q_i(u)\ge\beta i$ for $1\le i\le l$, and $E$ denotes the $u\ge3$ for which this holds forever. Write $V_u(t,h)$ for the sum of $u/x$ for strict paths to u of length t and grade h, and $V_u(t)=\sum_h V_u(t,h)$. The input gives, uniformly over $u\ge3$,
$$
   \sum_h |V_u(t,h)-\lambda_u 2^{-t}\tbinom th|\ll(1+t)^{-1/2},
     \qquad V_u(t)\ll1,\qquad
          \sum_{u\in E\cap C}\lambda_u/u=\nu d_C
$$
for every component outside the standard basin. Cutting at the first maximum of $22i-35Q_i$ gives exactly
$$
 \int f\,d\mu_{n,y}=
    \sum_{\substack{(u,l)\ {\rm root},\ l\le n\\T^l u=y}}
      \frac1u\sum_h V_u(n-l,h)
               f\left(\frac{R_l(u)+2h-(n-l)}n\right).              \tag{5}
$$
One may replace the inner sum by $V_u(n-l) f(R_l(u)/n)+o(1)$ uniformly over all the displayed indices. Indeed if $n-l<\sqrt n$ use uniform continuity, otherwise use the input and binomial variance. No approximation of the mass itself is made here.

The sum of $1/u$ in (5) is $O(1)$ on nonperiodic targets, and $O(n+1)$ on all targets. The same bounds restricted to $u>B$ have a further factor $O(B^{-\eta})$ for some $\eta>0$. To see this in the octave $U\le u<2U$, take $a=\lfloor(\log_2 U)/2\rfloor$. The $l<a$ terms use at most $2^a$ paths. All others require $Q_a(u)\ge\beta a$, selecting $O(U^{1-\eta})$ values by the parity bijection and binomial tail. Each u occurs at most once for a nonperiodic target, and at most $n+1$ times generally. The same tail bound holds on E without any multiplicity factor.

On an escape the same cut at the first global maximum gives exactly
$$
      M_i(C)=\sum_{\substack{u\in E\cap C\\d(u)\ge i}}
                           \frac{V_u(d(u)-i)}u .                    \tag{6}
$$
Indeed the score tends to negative infinity on escape by corrected-height growth. This proves the two limits of the date masses by dominated convergence. It also gives $M^*(C)\ll v_C^{-\eta}$ after adjusting the constant at small minima.

## 3. Keeping the bounded prefix length

First retain $u\le B$ in (5) for nonperiodic y and test against $f-f(0)$. Each such u outside E admits only bounded l and gives $o_B(1)$. Each with bounded orbit admits only finitely many nonperiodic outputs and gives the same. A remaining u belongs to an escape. Outside a fixed initial segment its outputs coincide with the reference ray of its component, with $l=j-d(u)$. The imbalances $R_l(u)$ and $R_j(v_C)$ differ by a bounded amount depending on the two initial segments. Since $l\le n$, clipping j at n changes this by at most another $O_B(1)$. For large j the retained terms are exactly the $u\le B$ terms in (6) with $i=j-n$, since $d(u)\ge j-n$ is precisely the condition $l\le n$. Bounded j gives negligible centered test on both sides. This proves (1) after sending B to infinity by the uniform tail bounds, including the case of rays without any retained origins.

For periodic y divide by n and retain the same finite set. Outside E only bounded l matter. For each retained u in E eventually reaching this cycle, the admissible l after first arrival run through one residue modulo $L_C$, and $R_l(u)=c_C l+O_B(1)$. In the average one may replace $V_u(n-l)$ by $\lambda_u$, since only a bounded number of l have bounded remaining time and the convergence is uniform. Riemann summation gives (2) after removing the cutoff. Uniformity follows since only finitely many cycles are reached from the retained origins.

## 4. Maximizing

For fixed k the kth derivative of each polynomial factor at zero is $R_n(x)^k+O_k(n^{k-1})$ by selecting k distinct positions. The total mass bounds from (5) absorb this error after the respective normalizations. Thus (2) gives (3), since every fixed cycle is eventually inside the cutoff and nonperiodic targets have uniformly bounded mass. A positive supremum is attained by summability of the component densities.

With no extra cycle use (1) at $f(t)=t^k$. Only finitely many components need be kept for any fixed accuracy by the bound on $M^*$. Fix one. For $j-n$ in a fixed bounded range the imbalance differs by $O(1)$ from $R_n(v_C)$ after clipping. For $j-n$ sufficiently positive the mass is arbitrarily small. For $j-n$ sufficiently negative it is arbitrarily close to $\nu d_C$, and the imbalance is bounded by $H_n(v_C)$. These give the upper bound in (4). For the lower bound take $j=n+i$ at a fixed i approaching the supremal mass. For the second term take a maximizing j for $H_n$ and truncate it if necessary at $n-\lfloor\sqrt n\rfloor$. This loses only $O(\sqrt n)$ imbalance and puts the mass in the limit at $-\infty$. All these sites lie below $4^n$ for large n by $T^j v_C\le(3/2)^j(v_C+1)$. This proves (4).

[r]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
