# A slope that forces the two inverse optimizations to agree

**PROPOSED.** Sections 1–2 are elementary finite statements. Section 3 uses the phase results stated in [Align](ALIGN.md). In particular, it uses the existence theorem for permanent winners in [PR 248][prod]. It gives a restriction on an escape even without any assumption on a specific forward orbit's speed.

## 1. The finite test

Fix an odd unit endpoint v and a depth $l\ge1$. Let $c_i$ be the least number of halvings for i odd returns from an odd unit to v, and $c_0=0$. Let m be the least launch at the minimum clock $c_l$. Write
$$
    B_t=c_l-c_{l-t}\quad(0\le t\le l),\qquad
              F_l=\sum_{t=1}^{l-1} 2^{B_t}/3^t .
$$
Each increment of B lies in $[1,4]$ by deleting the first odd step of a cheapest word and by prepending a unit predecessor of gap at most four. A minimum-clock launch exists since the clock is a positive integer and predecessors always exist.

**Claim.** If
$$
        B_t\le 4t/3\qquad(1\le t<l),                              \tag{1}
$$
then m also wins the **intercept** at depth l. More generally, for $l\ge2$, it suffices that
$$
        B_1=1,\qquad F_l+3(2/3)^l<38/9.                           \tag{2}
$$
This uses the savings relative to optimal suffixes. A prefix bound on the gaps of m alone would not justify (1). At depth one the two optimizers agree outright.

To deduce (2) from (1), extend the sum with the maximal allowed terms for $t\ge l$. These added terms sum to at least $3(2/3)^l$. Summing by triples gives
$$
      \sum_{t\ge1}\frac{2^{\lfloor4t/3\rfloor}}{3^t}
       =\frac{2/3+4/9+16/27}{1-16/27}=\frac{46}{11}<\frac{38}9 .
$$

## 2. Why a competing clock must pay for missing odd steps

Suppose m loses. Take w from Align (1) with $A=c_l$. Its deficit j is at least one since stripping an equal-count w would improve the lexicographic optimum. Also $j<l$. Write
$$
     w=3^j m-q,\quad q\ge1,\quad r=v_2(w).
$$
For $t=j,\ldots,l$ let $C_t$ be the clock spent by w through stripping and $t-j$ odd returns. In particular $C_j=r$, $C_l=c_l$, and $C_t\le B_t$ since the remaining launch is an odd unit.

The same endpoint evaluated from both paths gives
$$
 \frac{2^{c_l}v}{3^l}-m
  =\sum_{t=0}^{l-1}\frac{2^{A_t(m)}}{3^{t+1}}
  =-\frac q{3^j}+\sum_{t=j}^{l-1}\frac{2^{C_t}}{3^{t+1}} .
$$
The first sum is at least $1-(2/3)^l$. Hence
$$
 F_l\ \ge\
  3(1-(2/3)^l)+
  \underbrace{\sum_{t=1}^{j-1}\frac{2^{B_t}}{3^t}
       +\frac q{3^{j-1}}+\frac{2^{B_j}-2^r}{3^j}}_{E}.             \tag{3}
$$
When $B_1=1$, the first gap of m is one, so $m\equiv3\bmod4$. This forces $E\ge11/9$.

* If $j=1$, $q=1$ would make $w=3m-1$ divisible by four, contradicting $r\le B_1$. Thus $q\ge2$.
* If $j=2$, $q\ge2$ already gives $E\ge4/3$. For $q=1$, $9m-1$ has valuation exactly one. As $B_2\ge2$, the last term is at least $2/9$, and $E\ge2/3+1/3+2/9$.
* If $j\ge3$, use $\sum_{t=1}^{j-1}(2/3)^t+3^{1-j}$. At three this is $11/9$ and it increases thereafter.

This contradicts (2). In particular the two smallest deficits cannot be costed by a continuous height approximation alone.

## 3. On a hypothetical escape

Use the unit phases and heights $h_i$ of Align §2. Put $\gamma=\log_2 3$, $\kappa=\gamma-1$, $\rho=\gamma-4/3$ and $f_i=\log_2 h_i$. By [PR 249, Clocks][cl] with a unit predecessor in place of an unrestricted one, $f_{i+1}-f_i=\gamma-b_i$ for an integer $1\le b_i\le4$. Indeed a minimizing launch moves to a unit, and one may prepend a unit gap at most four to the next minimizer.

At any index i satisfying
$$
                         f_{i+t}\ge f_i+\rho t\quad(t\ge1),         \tag{4}
$$
the least launch m attaining $h_i$ is the permanent intercept winner. Apply §1 to every $v=S^l m$. We have $c_l=A_l(m)$. A minimum-clock suffix in phase $i+t$ has corrected height $2^{c_{l-t}} H(v)/3^{l-t}\ge h_{i+t}$. Consequently $B_t\le \gamma t+f_i-f_{i+t}\le 4t/3$. This proves the assertion.

If $\alpha=\liminf_{i\to+\infty}f_i/i>\rho$, these indices have lower asymptotic density at least
$$
                         \frac{\alpha-\rho}{\kappa-\rho}.
$$
In fact $s_i=f_i-\rho i$ tends to infinity. Its future minimum $u_i=\min_{j\ge i}s_j$ increases only at indices satisfying (4), and there by at most $\kappa-\rho$. Now $\liminf u_i/i\ge\alpha-\rho$. The same lower exponent results from taking all odd launches for the minimum, since $4x+1$ has corrected height $4H(x)$ and is a unit whenever $3\mid x$.

At sufficiently late such indices **all smaller positive odd unit partners in that component have strictly earlier phase**. Indeed the height correction tends uniformly to one on phases at least i, by $D_j\to0$ in [Incoming §4][in]. Thus (4) excludes all later phases, and in the same phase the dyadic height ratios and the least representative exclude smaller units. Every forward odd iterate of m is larger. The positive clock cone of PR 249 follows for those partners by multiplying the $b_i$ factors. The new requirement is simultaneous intercept optimality at these points. No growth lower bound $\alpha>\rho$ is asserted.

### Transfer of lower exponential speed, including zero

There is also an identity without a lower bound hypothesis. With $z_i$ the permanent winners, $D_i=D(z_i)$ and $Z_i=H(z_i)$,
$$
  \liminf_{i\to\infty}\frac{\log_2 Z_i}{i}
   =\liminf_{i\to\infty}\frac{-\log_2 D_i}{i}
   =\alpha .                                                       \tag{5}
$$
Indeed
$$
      \frac1{h_i}\le D_i\le\frac13\sum_{j\ge i}\frac1{Z_j}.
$$
The first bound follows by following a minimizer forward, since its height increases at most by $3/2$ at each step and $D(x)=\sum_{t\ge0}1/(3H(S^t x))$. For the second use $D_i-D_{i+1}\le1/(3Z_i)$ by deleting the first step, and telescope to zero. Since $Z_i\ge h_i$, summing any eventual exponential lower bound on $Z_j$ proves (5) by taking its exponent up to the liminf. At zero the same comparison rules out a strictly positive exponent for the winners. Multiplying by a uniformly bounded height correction leaves these exponents unchanged.

## 4. Finite replay

Run **python3 -B check.py 10** here with assertions enabled. [Code](check.py) and [counts](tables.txt) compare three calculations on the least positive odd representatives of every unit residue modulo $3^{l+1}$, depths 1 through 10. The first recursion minimizes the halving count, breaking ties by ordinary value. The second maximizes the intercept by $V_i(v)=\max_b 2^{-b}(1+3 V_{i-1}((2^b v-1)/3))$. Both prices use only the indicated residues by induction. Enumerating $b\le3i+1$ suffices for the cheapest clock by $c_i\le4i$ and the minimum of one per other step. It suffices for the intercept as well: for $b>3i+1$, the bound $V_{i-1}\le(3/2)^{i-1}-1$ gives strictly less than the available $1/16$ (at i equal to one use $V_0=0$). The third calculation searches the raw synchronized inverse tree of Align up to the first witness, verifying a prepended witness forward.

Of 177144 endpoints the two optima disagree in 101294 cases. Condition (1) applies in 546 cases and (2) adds 2040 further cases with no disagreement. The last column gives a first discrepancy as $(v,m,c_l,j,w)$ when present. The script also checks a family of lifted launches through depth five. The tests do not certify infinite-time optimality or the occurrence of (4).

[prod]: https://github.com/GettysburgResearch/collatz/blob/53e2364c888d9e88967a981e0a744b37adb21180/research/complexity-20261220/incoming/PRODUCT.md
[cl]: https://github.com/GettysburgResearch/collatz/blob/c47976b92804bc5cba8504d6ce9405892adf6564/research/circuit-memory-20261220/CLOCKS.md
[in]: https://github.com/GettysburgResearch/collatz/blob/53e2364c888d9e88967a981e0a744b37adb21180/research/complexity-20261220/incoming/README.md
