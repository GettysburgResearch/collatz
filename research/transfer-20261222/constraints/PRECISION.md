# How often can the state have an unusually simple low residue?

**PROPOSED.** Write $\gamma=\log_2 3$, $d=\gamma-1$. Use the shortcut map $x\mapsto(3x+1)/2$ at odd x and $x\mapsto x/2$ otherwise, and write $h_i=\log_2 x_i$. Use one of the following samples.

* The first N odd departures on a fixed escaping trajectory.
* The N odd departures of a whole primitive positive cycle along any sequence with $N\to\infty$.

Fix $0\le a<\theta<1$. Mark any odd dates i for which some integers $D_i>0,c_i$ satisfy
$$
       v_2(D_i x_i-c_i)\ge\theta h_i,\qquad
           \log_2 D_i=o(h_i),\qquad \log_2(1+|c_i|)\le a h_i+o(h_i).                       \tag{1}
$$
The common bound in the little-oh must tend to zero relatively at high dates, uniformly over the chosen marks. It may also depend on the sample if it tends to zero along the samples. Then the number M of marks satisfies
$$
               \boxed{\displaystyle \frac MN
               \le \frac d\gamma(1-\theta)+o(1).}                 \tag{2}
$$
The bound is **independent of a**. Thus, for instance, at precision half the bit length the bound is about $18.45\%$, even when the error numerator is allowed to have $0.499 h_i$ bits. The proof uses the classical [p-adic Subspace Theorem][ST]. Compare [PR 247, EscapeTest][ET], with its broader class of polynomial tests and its random bands argument. For the linear dyadic test (1) we keep the precision in the estimate by comparing the normalized approximations directly.

## 1. A bounded segment

First work in a segment of shortcut length $L\le KH$ with
$$
                    H\le h_i\le qH,\qquad 0\le i\le L ,
$$
for fixed $K,q>1$ and $H\to\infty$. Mark dates among $0\le i<L$. Write $Q_i$ for the number of odd departures before i within the segment. Put
$$
    U_i=2^i3^{-Q_i}x_i,\qquad
    Z_i=2^i3^{-Q_i}(x_i-c_i/D_i)
$$
with Z used only at marked dates. Uniformly,
$$
    h_i=h_0+\gamma Q_i-i+o(1),\qquad
    U_i=x_0(1+O_K(H2^{-H})),\qquad
    U_{i+1}-U_i=(x_i\bmod 2)2^i3^{-Q_{i+1}} .
$$
In particular $Z_i=x_0(1+O(2^{-(1-a)H+o(H)}))$. For rational $z\ne0$ define
$$
           w(z)=\log_2|z|+\log_2|z|_2+\log_2|z|_3 .
$$
Absolute values are normalized by $|p|_p=1/p$. Denominators of the Z's away from two and three have log size $o(H)$, as do those of each difference. The product formula therefore gives $w(z)\ge-o(H)$ for each such nonzero difference.

For marked $i<j$ with $Z_i\ne Z_j$ we have
$$
       w(Z_j-Z_i)\le (1-a)\bigl(j-i+d(Q_j-Q_i)\bigr)+a\gamma(Q_j-Q_i)-(\theta-a)h_i+o(H).              \tag{3}
$$
Indeed its real log size is at most
$$
 \max_{i\le r\le j}(r-\gamma Q_r+a h_r)+o(H)
     =a h_0+(1-a)\max_{i\le r\le j}(r-\gamma Q_r)+o(H)
$$
by the increment formula and (1). At three it is at most $\gamma Q_j+o(H)$. At two the valuation is at least
$$
      \min(i+\theta h_i,j+\theta h_j)-o(H)=i+\theta h_i-o(H),
$$
since shortcut height falls by at most one per step. Now $r-i+\gamma(Q_j-Q_r)\le j-i+d(Q_j-Q_i)$. Combining this with $h_0=h_i+i-\gamma Q_i+o(1)$ proves (3). The same calculation with $x_0=U_0$ in place of the earlier Z gives, whenever $Z_j\ne x_0$,
$$
                   w(Z_j-x_0)\le (1-a)(j+dQ_j)+a(h_0+\gamma Q_j)+o(H).                    \tag{4}
$$

Group the ordered list of marks into maximal consecutive groups having identical Z. Within one such group let s,t be the first and last dates. Then
$$
               \gamma(Q_t-Q_s)\le(1-\theta)h_t+o(H).              \tag{5}
$$
In fact $v_2(Z_s)\le s+h_s+o(H)$ by the size of the nonzero integer $D_s x_s-c_s$, whereas $v_2(Z_t)\ge t+\theta h_t-o(H)$. Use equality of Z and the formula for $h_t-h_s$.

Two successive groups with endpoints t and next start u have $u-t\ge(\theta-a)H/\gamma-o(H)$ by (3) and the product formula. Thus the number of groups is bounded in terms of K, a and $\theta$.

## 2. Saving at the last marked date

Assume there is at least one mark, put $s_1$ for the first and $t_*$ for the last, and use the list of rational numbers
$$
         x_0,\quad Z_{s_1}-x_0,\quad
              Z_u-Z_t\quad\text{for consecutive groups as above}.
$$
Drop zero entries. Its sum is $Z_{t_*}$. We claim
$$
       t_*+\theta h_{t_*}
       \le h_0+W_0+\sum_{t,u}W(t,u)+o(H),
                                                                    \tag{6}
$$
where $W_0$ denotes the main term on the right of (4) at $s_1$, and $W(t,u)$ that of (3) for the gap from t to u. Each term bounds the corresponding w, and those terms are nonnegative up to $o(H)$. The extra point is that their **sum** pays the full terminal valuation.

If (6) fails by a fixed multiple of H, pass to a sequence with fixed list length, then to a diagonal subsequence where each fixed rational linear relation on the list either holds eventually or fails eventually. Choose a basis of list entries modulo the relations holding eventually, starting with $x_0$. This means a basis in the finite-dimensional space of rational formal combinations modulo eventual zero. In this basis the sum $Z_{t_*}$ has coefficient exactly one on $x_0$, since every other entry is $o(x_0)$ in real size while $Z_{t_*}/x_0\to1$.

Use coordinate forms on the basis vector at infinity and three. At two replace the $x_0$ coordinate by this sum, giving independent fixed rational forms. The total log product of all forms is bounded above by the right side of (6) minus $t_*+\theta h_{t_*}+o(H)$, since $x_0$ is an integer and its real log was charged at $h_0$. In particular it is at most $-cH$ for some $c>0$.

Clear denominators by a common multiplier. The factors at two and three in the multiplier cancel in the product and the part away from them costs $o(H)$ since there are boundedly many entries. The resulting integral vector has height $2^{O(H)}$ by the displayed formulas, and division by its gcd cannot increase the product. The Subspace Theorem gives a fixed nontrivial rational relation on an infinite subsequence, contradicting basis selection and stabilization. In dimension one use the product formula directly. This proves (6).

Let $Q_{\rm in}=\sum_{s,t}(Q_t-Q_s)$ over the groups. Telescoping (6) gives
$$
  \sum_{s,t}\bigl((1-a)(t-s)+(\theta-a)h_t\bigr)+a\gamma Q_{\rm in}
      \le h_0+(1-a)d(Q_L-Q_{\rm in})+o(H).
$$
Indeed the complement up to $t_*$ consists of the initial interval and the gaps. Combine the $a\gamma$ terms with $a h_0$ using $h_0+\gamma Q_{t_*}=t_*+h_{t_*}+o(1)$. By (5), the left side is at least
$$
       \left(1-a+\frac{(\theta-a)\gamma}{1-\theta}+a\gamma\right)Q_{\rm in}-o(H).
$$
Adding $(1-a)dQ_{\rm in}$ to both sides makes the coefficient $\gamma(1-a)/(1-\theta)$. There are at most $Q_{\rm in}+O_{K,a,\theta}(1)$ marks, allowing the last odd date of each group. Thus the segment estimate is
$$
              \frac{\gamma}{1-\theta}M\le \frac{h_0}{1-a}+d Q_L+o(H).         \tag{7}
$$
The error is uniform with the fixed parameters and a prescribed vanishing relative coefficient bound, by the subsequence argument.

## 3. Passing to entire paths

In the samples of the theorem total shortcut duration is $O(N)$ by the log recurrence, since all but negligible initial heights tend to infinity on an escape, and the terminal height equals the initial one on a cycle. The minimum over any sequence of growing primitive cycles tends to infinity since a state determines its cycle. Repeat a cycle sufficiently many times that its starting height is negligible relative to the number of sampled odd departures. Counts in one period are recovered by dividing by the number of periods.

As in [EscapeTest §2][ET], choose q large and $K$ large compared with q. For a uniform $v\in[0,1)$ group the heights in bands $[R,qR)$ where $R=q^{n+v}$ for integral n. Cut at band changes and subdivide each run at intervals of $\lfloor KR\rfloor$ steps. The sum of starting heights of all pieces has expectation
$$
                o(N)+O(N/\log q)+O(qN/K).
$$
Indeed for consecutive high heights $h,h'$ the probability of crossing a boundary is at most $|\log(h'/h)|/\log q$, and $h'|\log(h'/h)|=O(1)$. Each extra subdivision can be charged to the preceding full piece of length $\lfloor KR\rfloor$. On an escape we may remove any fixed initial segment first.

Apply (7) piecewise, including each departure exactly once. A final endpoint can lie one unit outside its band, harmless by using $H=R/2$ and tripling the fixed ratio and length bounds. The local error is arbitrarily small relative to the starting height for fixed q,K by taking the heights sufficiently large. Summing and taking expectations gives (2) on sending q and then $K/q$ to infinity. No bound on the ratio of maximum to minimum state is used.

[ST]: https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf
[ET]: https://github.com/GettysburgResearch/collatz/blob/1004626615d25b52e78d050f9a4abe781f77db35/research/rigidity-20261217/radicals/ESCAPETEST.md
