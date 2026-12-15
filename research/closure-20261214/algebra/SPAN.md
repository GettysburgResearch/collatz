# Dyadic spacing and the distance distribution at an exact corrected height

**Proposed written theorem.** The range of an entire synchronized level of positive starts can be read on the scale of its largest power of two. The elementary part gives an exact duality of the shortcut and odd minima and recovers a growth exponent from the **diameters** of finite sets. The pressure part gives the cost of imposing a macroscopic power of two on the source, and of asking how far below the corrected height it lies.

Use [FLOOR](../weights/FLOOR.md) and the simple-path estimates in [WIDTH](../coordinator/WIDTH.md). The count without the extra constraints is covered by [PR 233, MINIMA (2)][M], WIDTH and [TYPICAL](../coordinator/TYPICAL.md). For §§3–5 we use [PR 237, PRESSURE (1)–(3)][P] with its hypotheses and the critical cut of WIDTH. All statements concern a *hypothetical escaping component* on the positive integers.

## 1. One level sees both clocks

Use $T(2x)=x$, $T(2x+1)=3x+2$. Choose a date zero on an escaping component, incrementing the date by one at every shortcut. Thus starts of the same date merge after equal numbers of shortcuts. Use the corrected height
$$
      P(x)=x\prod_{n\ge0,\ T^n x\ {\rm odd}}
                  (1+1/(3T^n x)),\qquad P_j=\min_{d(x)=j}P(x).
$$
It is finite, $P(x)\asymp x$, $P(Tx)=3^{x\bmod2}P(x)/2$, and $P(x)-x>1$. For the strict inequality observe that $(T^n x+1)/P(T^n x)$ is unchanged on odd steps and strictly increases on even ones, with limit one. There must be future even steps since consecutive odd steps use up the factors of two in $x+1$.

Define the odd grade $g(x)$ by $P(x)=P_0 3^{g(x)}2^{-d(x)}$. These grades are integral by eventual merging. Put
$$
 \begin{split}
   q_j&=\min_{d(x)=j}g(x)=\log_3(2^jP_j/P_0),\qquad \ell_j=\log_2 P_j,\\
   X_k&=P_0 3^k,\quad L_k=\log_2 X_k,\quad
   E_k=\{x:d(x)=0,\ g(x)=k\},\qquad k\ge0 .
 \end{split}
$$
As in FLOOR, $q_0=0$ and $q_{j+1}-q_j$ is zero or one. Indeed the even lift of a next minimizer and the successor of a current one give both bounds. As $P_j\ge1$, $q_j\to\infty$ towards positive dates. Put
$$
                           r_k=\max\{j:q_j=k\}.
$$

Then $E_k$ is finite nonempty, and
$$
 \boxed{\quad
       \max_{x\in E_k}v_2(x)=r_k,\qquad
       \min_{g(x)=k,\ x\ {\rm odd}}P(x)=2^{-r_k}X_k=P_{r_k}.
       \quad}                                                     \tag{1}
$$
In fact for each $j\ge0$, division by $2^j$ gives a bijection
$$
       \{x\in E_k:2^j\mid x\}\ \longleftrightarrow\
                       \{u:d(u)=j,\ g(u)=k\}.
$$
No such u exists at $j>r_k$, and at $r_k$ all of them are odd, since an even one would continue at the same grade. This proves the formulas, including the odd minimum over all dates, as a later date gives a smaller height at fixed grade. Thus the **unfilled** odd clock of [LAYERS](LAYERS.md) is read from the gaps $r_{k+1}-r_k$.

## 2. An elementary diameter exponent

Set
$$
     \gamma=\log_2 3,\qquad
     a=\liminf_{j\to\infty}\ell_j/j,\quad
     b=\limsup_{j\to\infty}\ell_j/j .
$$
Thus $0\le a\le b\le\gamma-1$. Write $\Delta(x)=P(x)-x$. Then
$$
 \boxed{\quad
      \frac1{1+b}\ \le\
      \liminf_k\frac{\log_2\operatorname{diam} E_k}{L_k}
          \ \le\ \limsup_k\frac{\log_2\operatorname{diam} E_k}{L_k}
          \ =\ \limsup_k\frac{\log_2\max_{x\in E_k}\Delta(x)}{L_k}
          \ =\ \frac1{1+a}.
       \quad}                                                     \tag{2}
$$
The same limsup is attained by $r_k/L_k$. When $a>0$ either displayed exponent involving the sets has a full limit if and only if $\ell_j/j$ does.

For the lower side take a grade-k minimizer z at $t=r_k\ge2$. The ordinary starts
$$
                          2^t z,\qquad 2^{t-2}(4z+1)
$$
are in $E_k$ and differ by $2^{t-2}$. Indeed $T^3(4z+1)=Tz$ since z is odd, with one odd step in each history. As $L_k=t+\ell_t$, the lower liminf follows. For any j with $q_j=k$ we have $L_k=j+\ell_j$ and $r_k\ge j$. Taking j along the lower rate gives the claimed lower limsup. The converse for $r_k$ follows from the same identity at $r_k$.

For the upper side, telescoping $T^j x/P(T^j x)$ gives
$$
   \Delta(x)
     =\frac13\sum_{j\ge0,\ T^j x\ {\rm odd}}\frac{P(x)}{P(T^jx)}
     \ \le\ \frac13\sum_{j\ge0}\min(2^j,2^{L_k-\ell_j})
                  \qquad (x\in E_k).                              \tag{3}
$$
If $a>0$, use $\ell_j\ge(a-\epsilon)j-O_\epsilon(1)$ and sum the two geometric bounds on the two sides of $L_k/(1+a-\epsilon)$. At $a=0$ use $\Delta(x)<X_k$. The diameter is bounded by the largest deficit, proving (2).

Suppose $a>0$ and either exponent has a full limit. Then for every large k there is a $j\ge0$ with
$$
           \min(j,L_k-\ell_j)\ge L_k/(1+a)-o(L_k).
$$
Indeed the terms in (3) beyond a sufficiently large multiple of $L_k$ have exponentially small sum and there are $O(L_k)$ other terms. The lower rate of $\ell_j$ forces $j=L_k/(1+a)+o(L_k)$ and $\ell_j=aj+o(j)$. The $L_k$ form an arithmetic progression, and the increments of $\ell_j$ are bounded. Thus $\ell_j/j\to a$ on the full sequence. The reverse direction follows from (2).

## 3. Cost of a prescribed divisibility

Let $H_2$ denote binary entropy in bits. Write
$$
      r(s)=\log_2(1+3^{s-1})-s,\qquad
      \sigma\in(0,1],\qquad r(\sigma)=a\sigma .
$$
Take any $0\le c<1/(1+a)$, put $m=\lfloor cL_k\rfloor$ and $U=1-(1+a)c$. Then
$$
 \boxed{\quad
 \limsup_k\frac1{L_k}\log_2\#\{x\in E_k:2^m\mid x\}
                    =\sigma U .
 \quad}                                                          \tag{4}
$$
If $\ell_j/j\to a$ the limsup is a limit. We take $\log 0=-\infty$. Thus each initial forced halving costs $(1+a)\sigma$ bits in the exponent, including when large portions of the allowed length are fixed.

## 4. Cost of a prescribed distance

Assume $a>0$. For $p\in[0,1/2]$ put
$$
       z_p=\frac{1-\gamma p}{1+a-\gamma p},\qquad
       d_p=c+U z_p,\qquad
       s_p=U\frac{H_2(p)-\gamma p}{1+a-\gamma p} .
$$
At the same divisibility as in (4), let $M_k(d,\eta)$ count those x for which
$$
                 \left|\frac{\log_2\Delta(x)}{L_k}-d\right|<\eta .
$$
Then
$$
         \boxed{\quad
          \lim_{\eta\downarrow0}\limsup_k
                \frac{\log_2 M_k(d_p,\eta)}{L_k}=s_p .
              \quad}                                              \tag{5}
$$
If $\ell_j/j\to a$ one may use the lower limit in k as well. At $p=1/2$ the exponent $s_p=d_p-c$ saturates the trivial integer interval bound after division by $2^m$. At $p=0$ we reach the outer distance exponent $d_p=1/(1+a)$ of (2), with zero counting exponent. The range closer to the corrected height than $d_{1/2}$ is not determined here.

## 5. Proof of the counts

For a critical record of length t into a positive integer u, require the multiplier $3^q/2^l<1$ on each nonempty suffix of length l and odd count q. At any fixed real $s<1$ we use, uniformly in u,
$$
         \sum_{\rm records}(3^{Q_t}2^{-t})^s
                         \ \le\ 2^{t(r(s)+o(1))}.                 \tag{6}
$$
This includes negative s. To recall the proof of [EXCESS §2](EXCESS.md), first restrict the suffix fractions to be below $\beta$ with $1/2<\beta<1/\gamma$. The tangent at $p=3^{s-1}/(1+3^{s-1})<1/2$ meets the PRESSURE (1) hypothesis, since its value at $\beta$ is at least $1-\gamma\beta>(1-\gamma\beta)H_2(\beta)$. Multiplying that bound by the weights cancels the grade term. For the critical records cut at the first maximum of $\beta i-Q_i$. The prefix obeys this smaller-cone bound. At residual length h and fixed residual grade, its terminal integer lies in an interval of length $O_\beta(2^{(1-\gamma\beta)h})$ since the remaining path has odd fraction at least $\beta$ at every prefix. Each integer gives at most one continuation. The remaining multiplier lies between $2^{-(1-\gamma\beta)h}$ and one. Choose $\beta$ close enough to $1/\gamma$ that $(1+|s|)(1-\gamma\beta)<r(s)$, then sum over h and grade. This proves (6).

**The cut.** Assume $a>0$ and divide any counted x by $2^m$. From this new start at date m cut at the first subsequent minimum of P along its trajectory, including the current site. Call the root u and its date t. It is a critical root, meaning its future multipliers are at least one, and the path of length $t-m$ into it is a critical record. Write q for the grade gained on that record. Then
$$
    \log_2 P(u)=L_k-t+\gamma q\ge\ell_t,\qquad
    W=X_k/P(u)=2^{t-\gamma q}.
$$
In particular $t=O(L_k)$ since $P(u)\le X_k$. For a root of this height the telescoping bound of (3) uses ratios $\le\min(1,P(u)/P_{t+i})$ at distance i. It gives $\Delta(u)=O(1+L_k)$ by the positive lower rate. Hence for fixed $t,q$ only $O(1+L_k)$ possible integers u occur. Also
$$
                W\le\Delta(x)=W(\Delta(u)+\beta_f)
                            \ll(1+L_k)W,                           \tag{7}
$$
where $\beta_f$ is the affine intercept on the record into u. It is bounded by $(t-m)/3$ by summing the suffix multipliers, and the initial m zeros add nothing.

**Upper bounds.** For (4) use (6) at $s=\sigma<1$. This bounds the log count at fixed $t,q$ up to $o(L_k)$ by
$$
          \sigma(L_k-m-\log_2P(u))+r(\sigma)(t-m)
                    \le \sigma U L_k+o(L_k).
$$
Here $\ell_t\ge at-o(L_k)$ uniformly for $t=O(L_k)$. There are only polynomially many cells. For (5), along cells tending to d in distance exponent, (7) gives $t/L_k\le (1-d)/a+o(1)$. Thus any fixed $s<1$ bounds the exponent by
$$
                      s(d-c)+r(s)((1-d)/a-c).
$$
Equivalently one may include $O_s(\eta)$ for the window and then send $\eta$ to zero. At $d=d_p$ use $s=1+\log_3(p/(1-p))$ to obtain exactly $s_p$, taking limits from the interior at the two endpoints.

**Supply for $a>0$.** Fix $0<p\le1/2$. Take
$$
               j\sim \left(c+\frac{U}{1+a-\gamma p}\right)L_k
                       \quad\text{with}\quad \ell_j=aj+o(j).
$$
For the upper-limit assertion choose j on a sequence attaining the lower rate, then round k so the displayed scale holds. For a full limit take the nearest j at every k. Among all units at dates $\ge j$ choose one of least P, called u at date t. A minimum at j supplies a unit at a date $\ge j$ of height at most $3P_j/2$, by taking even steps until odd and then an odd step. Hence $t=j+o(j)$ and $\log_2P(u)=a t+o(t)$. This u is a critical root since forward images of units remain units.

The required grade $q=(t+\log_2P(u)-L_k)/\gamma$ is an integer by the height lattice. We have $q/(t-m)\to p$. Into u take records of length $t-m$ and exact q using any fixed smaller cone as above. PRESSURE (3) supplies
$$
                 2^{(t-m)(H_2(p)-\gamma p+o(1))}
$$
starts. Prepend m even steps, giving members of $E_k$ with the required divisibility. By (7) the distance exponent tends to $d_p$, and the count gives $s_p$. This proves the lower bound in (5), using continuity from $p>0$ at zero. Taking $p=3^{\sigma-1}/(1+3^{\sigma-1})$ gives $s_p=\sigma U$ by $r(\sigma)=a\sigma$, proving (4).

**Zero growth.** When $a=0$, (4) has the upper bound $1-c$ simply by divisibility. For supply use the same choice of j with $p=1/2$, and $\ell_j=o(j)$. Take a minimizing integer there and pass directly to a unit as above. The additional delay is at most $1+\ell_j$, so $t=j+o(j)$ and $\log_2P(u)=o(t)$. Apply the same strict-cone supply without requiring u critical. This proves (4) also in this case.

These estimates do not show the existence or absence of any escaping component. In particular, the starts supplied in the lower bounds are competitors at the given date. Their empirical parities do not give a law for the eventual common trajectory.

[M]: https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/horizon/MINIMA.md
[P]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/renewal/PRESSURE.md

[span.py](span.py) checks the divisibility bijection, paired witnesses and critical-cut identity on bounded inverse trees. It truncates the valuation test at the terminal date and gives the common terminal a deficit of two to replay (7).
