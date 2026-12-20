# The rare-event law for a fixed adjacent pair

**PROPOSED, source-qualified.** The main result uses [Current](CURRENT.md) for signed comparisons, [Ties](TIES.md) on a binary tape, and [Small shifts](SMALLSHIFTS.md). In particular it assumes the real signed estimate and the two-address law in PR 239. The statement retaining the halving clocks additionally uses that PR's joint flow theorem. All three inputs have their own written dependencies. The proof below does not require the separated-link second moment in Window.

## 1. Result for one fixed interval

Fix any bounded interval $I\subset(0,\infty)$ of positive length. Let $x=a/3^n$ be uniform with $a$ prime to six and $x\in I$. Write
$$
        Y=S^n x,\quad Y'=S^n(x+2),\qquad L,L'
$$
for the two positive odd integer landings and the respective totals of the n halving gaps. The positive finite constant in the result is
$$
  H_3=\lim_{m\to\infty}\mathbb E|Q_m(U+3)-Q_m(U)|,\qquad
                         C_3=\sqrt{2/\pi}\,H_3 ,                   \tag{1}
$$
where $U$ is a fair binary tape and Q counts odd departures through m shortcuts. This is an ordinary finite binary average at every m. In §2 we show $H_3\ge1$ and convergence.

With $\pi_*$ the unit landing law, we get the following convergence of finite measures in **total variation**:
$$
 \boxed{\displaystyle
   \sqrt n\,\mathcal L(Y,Y';\ Y\ne Y')
           \ \longrightarrow C_3\,(\pi_*\otimes\pi_*)|_{y\ne z}.}     \tag{2}
$$
Here the left hand side is a subprobability multiplied by $\sqrt n$, without division by the probability of inequality. This includes the **ordered** pair of each two distinct prescribed odd integers with positive mass, in any such I. The two endpoints have the product law restricted to unequal values after rescaling. Conditioning on inequality also requires normalizing that restriction.

Write $M_{n,I}(b)$ for no meeting by b further odd returns, allowing separate dates in $[0,b]$. If $w_C=\pi_*(C)$ for each ordinary component, then for every $b_n\to\infty$,
$$
 \boxed{\quad
    \sqrt n\,M_{n,I}(b_n)\longrightarrow C_3
                        \left(1-\sum_C w_C^2\right).\quad}         \tag{3}
$$
Indeed use (2) on those pairs, then dominated convergence for two independent draws. The same holds at infinite budget. A test for missing 1 by any growing deadline, compared across the two landings, instead gives the limit $2C_3p(1-p)$, where p is the mass of eventual failure. Here use the **same** deadline and map for both tests so equal inputs agree. The all-component and two-label coefficients may differ.

With clocks retained let $\mathcal D=\{Y\ne Y'\text{ or } L\ne L'\}$. Weakly as finite measures, using discrete marks,
$$
 \sqrt n\,\mathcal L\!\left(Y,Y',\frac{L-L'}{\sqrt n};\mathcal D\right)
 \ \Longrightarrow\ C_3\,\pi_*\otimes\pi_*\otimes
                   \left[\frac{|v|}{8} e^{-v^2/8}\,dv\right].      \tag{4}
$$
In particular $\sqrt n\Pr(\mathcal D)\to C_3$. Here the limiting probability of each sign is $1/2$, independent of both marks. The surviving clock can be different even for the same integer. The test of a future merger does not charge such a pair.

## 2. The binary constant for a chart

More generally use the two arms $U,3^h U+D$ of [Ties](TIES.md), with initial grades $0,h$. Write $d_m$ for the second grade minus the first at date m, with the **original order** preserved. Define
$$
 H(h,D)=\lim_m\mathbb E|d_m|,\qquad
                  H_\pm=(H(h,D)\pm h)/2 .
$$
The signed gap is a martingale with increments of magnitude at most one. The expected absolute gap increases by exactly the probability of a grade tie with odd displacement at the current date. After fusion the increase is zero. The expected number of visits to a tie before absorption is finite by Ties §2. Thus H is finite, $H_\pm=\lim_m\mathbb E(\pm d_m)_+$, and $H(0,3)\ge1$ by the first transition. One may also compute $H_3$ as the expected number of departures from a tie before absorption.

After the forced first odd step from the original two arms the states are $z=(3x+1)/2$ and $z+3$, at grade one. The first fills the entire unrestricted-at-two unit grid on $(3I+1)/2$ at denominator depth $n-1$, up to endpoints. Both clocks have spent one step. This explains the choice $h=0,D=3$ and why the constant is independent of I.

## 3. Calibrating a signed test

Use tests $f_n(y,z,d)$ of two terminal values and the signed **unscaled** difference $d=L_1-L_2$, with $|f_n|\le1$ and $f_n(y,y,0)=0$. We need two cases.

* For (2), use arbitrary tests depending only on the ordered marks, zero at equality. Extract a subsequence on which the integral of $f_n$ under the product converges to b.
* For (4), use a fixed bounded continuous function of $(y,z,d/\sqrt n)$, setting the test to zero at the identical record. Let b be its integral under $\pi_*\otimes\pi_*$ and an independent **positive** Rayleigh variable with density $v e^{-v^2/8}/4$.

For records $Z_i=(q_i,Y_i,L_i)$ of Current, take
$$
 \Phi_n(1,2)=
 \begin{cases}
 f_n(Y_1,Y_2,L_1-L_2)&q_1<q_2,\\
 -f_n(Y_2,Y_1,L_2-L_1)&q_2<q_1,\\
 0&q_1=q_2 .
 \end{cases}
$$
This is antisymmetric even when $f_n$ is not. Extract limits as in [Current (1)](CURRENT.md) for this test and the reversed test $f_n^{\rm op}(y,z,d)=f_n(z,y,-d)$. We claim the scalar for the first test is
$$
                             c=\sqrt{2/\pi}\,b .                    \tag{5}
$$

To see this, first take a **fixed** angular shift r. Use the starts $X(u),X(2^r u)$ in Window §2 and run the second arm r steps before starting the common tape. Its remaining time is $L_2-r$, so the gap in the test is $L_1-L_2+r$. After the common forced bit the starting grade gap has mean $r/2$ and is nonnegative. For fixed r, the offsets are selected on finitely many real pieces. Given a piece the lower input after the forced bit fills a physical interval on a whole grid and the other input is in the appropriate affine chart. Therefore the scaled expectation of the signed test tends to $c r/2$.

At the halfway observation the signed test differs from the actual ordered test only if the grades have tied and there has still been no fusion by $\lfloor3n/4\rfloor$. The scaled limsup of this probability is at most an **absolute** constant, uniformly over fixed r. Indeed stop at the first tie by the halfway date. Apply the moment bound at that tie and the remaining uniform fusion estimate in Ties (1), using at least $n/5$ further dates. The normalized starting displacement has bounded square-root expectation by the marginal real shadows in Window §2, independent of r. This uses the aligned time convention throughout, so both full terminal records would coincide after fusion, including the shifted clocks.

For $r=1,2,\ldots$ take n successively sufficiently far out along the extracted sequence that the scaled discrepancy from $cr/2$ for the ordered test remains bounded by a fixed constant and $r/\sqrt n\to0$. [Small shifts (1) or (2)](SMALLSHIFTS.md) now gives the ordered expectation times $\sqrt n/r$ tending to $b/\sqrt{2\pi}$. This proves (5). The same calculation gives $c^{\rm op}=\sqrt{2/\pi}\,b^{\rm op}$ for the reversed test. In the first case $b^{\rm op}=b$. In the second it uses a negative Rayleigh gap and the two independent marks.

## 4. From signed to ordered at a fixed chart

Use an unrestricted-at-two initial chart as in Current and stop after m fresh bits, m fixed in the n limit. On each prefix put the smaller grade first. Conditional on this prefix the input with the smaller grade is uniform on an interval of a whole unit grid, as verified at the end of Current. If the grades are equal choose either order. If the classes have fused all terminal tests are zero.

When the original order still puts the smaller grade first, replace the ordered test by $\Phi_n$ in that order. When the order has reversed use the signed test for $f_n^{\rm op}$ with the arms exchanged. In both replacements the error is at most twice the indicator of a grade tie from m up to the halfway date followed by no fusion by $\lfloor3n/4\rfloor$. On an initial tie at m simply include that date. By Ties (1), the scaled limsup of the expected error is at most
$$
          C\,\mathbb E\big[\mathbf1_{\sigma>m}
                       (1+\sqrt{\log(2+V_m)})\big]=o_m(1),
$$
where $\sigma$ denotes fusion on the binary tape. This follows by stopping at the first such tie and using its displacement moment. The final little-oh follows from Cauchy–Schwarz, the shadow moment and the fusion tail in Ties. All assertions about this error use only the early tape. The tests being compared can depend on the **actual** terminal records.

Now (1) of Current applies on the finitely many fixed restart charts. The bounded change in the observation date is allowed there. After multiplying by $\sqrt n$ and taking the subsequential limit up to the error just bounded, we get
$$
           c\,\mathbb E(d_m)_+ +c^{\rm op}\,\mathbb E(-d_m)_+ .
$$
Let m grow. This proves the formula $\sqrt{2/\pi}(H_+ b+H_- b^{\rm op})$ for the scaled expectation, with the chart parameters of §2. For the adjacent case $H_+=H_-=H_3/2$. Every subsequence admits the indicated extraction. The arbitrary varying tests in the first case prove total variation by contradiction, and the second case proves (4).

## 5. Scope for convergence

This strengthens [Window](WINDOW.md) and [Prescribed](PRESCRIBED.md). In particular excluding even a single ordered pair of distinct positive odd landings by an argument valid on this entire grid would conflict with the stated analytic inputs, using positivity as in Prescribed. To resolve Collatz one still needs an independent upper bound making (3) zero. The product law itself accommodates several components. The finite Lean result in [Rotation](ROTATION.md) and the numerical checks do not certify this proof or the input theorems.
