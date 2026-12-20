# A binary calculation independent of the landing law

**PROPOSED.** This uses only [Ties](TIES.md). It gives an alternative interpretation of the constant in [Local](LOCAL.md). In particular its rate of truncation does not assume any rate in the trit-grid theorems.

Use the binary chart $X,3^h X+D$ throughout. Let $d_i$ be the signed difference of grades at date i, second minus first, and let $\sigma$ be the first equality of classes. Define
$$
 H_m(h,D)=\mathbb E|d_m|,\quad H(h,D)=\lim_m H_m(h,D),\quad
                      V_0=|D|/3^h.
$$
For each fixed chart,
$$
\begin{split}
   0\le H-H_m&=O_{h,D}((1+m)^{-1/2}),\\
   \lim_{N\to\infty}\sqrt N\,\Pr(\sigma>N)&=
                                          2H/\sqrt\pi .          \tag{1}
\end{split}
$$
For example the distinct-record coefficient for adjacent landings in Local equals $1/\sqrt2$ times the survival coefficient of this tape started at $(0,3)$. The two events use different time horizons.

## 1. Remaining local time

Exactly as in Local §2, $H_m-h$ is the expected number of dates $i<m$ at which the grades tie and the displacement is odd. Write $V_i$ for the absolute normalized displacement after ordering by grade at i. The expected remaining number, given the prefix at m, is at most
$$
        C\mathbf1_{\sigma>m}(1+\sqrt{V_m})
$$
by the stopped displacement and tie bounds of Ties §2. In particular $0\le H-h\le C(1+\sqrt{V_0})$, with no dependence in C on h.

To obtain the stated rate, use real shadows starting at fixed positive values satisfying the affine chart, with $W_i$ the sum of their square roots. Then $\sqrt{V_i}\le W_i$ and
$\mathbb E(W_{i+1}\mid\mathcal F_i)\le\chi W_i+2$ with $\chi=(1+\sqrt3)/(2\sqrt2)<1$. Set $l=\lfloor m/2\rfloor$. Hence
$$
 \mathbb E[\mathbf1_{\sigma>m} W_m]
 \le \chi^{m-l}\mathbb E W_l+
                 \frac{2}{1-\chi}\Pr(\sigma>l)=O_{h,D}((1+m)^{-1/2}).
$$
This proves the first line without assuming independence between survival and displacement. The bound is asymptotic and does not give a numerical error bar with an evaluated constant.

## 2. Exact leading coefficient of survival

Fix m and condition on the first m bits. On surviving prefixes apply the last two first-passage estimates in Ties (1) for the $N-m$ remaining dates. Survival of the grade gap gives a lower bound. The scaled liminf and limsup are therefore sandwiched between
$$
   \frac{2}{\sqrt\pi}H_m
 \quad\text{and}\quad
   \frac{2}{\sqrt\pi}H_m+
      C\mathbb E[\mathbf1_{\sigma>m}(1+\sqrt{\log(2+V_m)})].
$$
The same shadow bound makes the error tend to zero. Send m to infinity.

For the particular chart $(0,3)$ this identifies a second estimator for the landing coefficient, namely $\sqrt{m/2}$ times the survival fraction. Its variance and its approach to the limit differ from those of the tie count. No rate for the second limit follows just from the rate for the first.

## 3. Uniqueness in a growth class

Order the chart after a fresh bit, and let P be this one-bit transition on $(h,D)$. The finite-horizon formula shows $PH=H$, since there are only two successors at each step. Among functions satisfying
$$
        Pu=u,\qquad u(0,0)=0,\qquad
        |u(h,D)-h|\le C(1+\sqrt{|D|/3^h})
$$
H is unique. Indeed, iterate P on the difference $u-H$ and use the bound in §1 on surviving prefixes. Finite truncation from the initial function h always gives a lower bound. A rigorous numerical upper bound could instead use a supersolution with an explicitly certified tail.
