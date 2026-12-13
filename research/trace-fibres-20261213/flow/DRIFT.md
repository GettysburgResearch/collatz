# An angular difference at the scale of the ordinary clock

**PROPOSED written theorem, source-qualified.** Use the stationary
odd-grid experiment of [ANGLE](ANGLE.md), together with
[TRIADIC][T], [PULSES][P], [FLOW](FLOW.md) and their inputs.
The projected measures in [PR 229, Tangent][D] and
[PR 229, Scenery][S] test for drift of the ordinary clock at
the zero trit residue. We give a sharp change of scale for an
inverse difference of two such measures. It includes a
quadratic formula for the average clock defect at one
ordinary grade N. This leaves a bound on the quadratic
expression open.

## 1. Two projections and an observable

Use the **unrestricted** odd grid from ANGLE §3 and let A
be its infinite trit angle. One description using the
real and trit stationary pair is the odd integer section
in [PR 229, Tangent §1][D]. For $N\ge0$ define
$$
     R_N=\mathcal L\left(4^N A/3^N\mid v_3(A)=N\right)
                            \quad\text{on }\mathbb Z_3^\times .
$$
At precision $k\ge1$ write $P_{N,k}$ for its density relative
to uniform probability on the group $U_k$ of units modulo $3^k$.
These two finite projections $P_{N,k},P_{0,k}$ suffice to
form all the observables below. On this group let
$R g(a)=g(2^{-1}a)$. Define $G_{N,k}$ for $N\ge1$ by
$$
  (R-1)G_{N,k}=\frac{P_{N,k}-P_{0,k}}{N},
                      \qquad \mathbb E G_{N,k}=0.
$$
The right side has mean zero and 2 generates the group,
giving a unique solution by summation. Use Fourier coefficients
with probability normalization and define
$$
  \mathcal E_{N,k}=\frac{N}{N+\sqrt k}\|G_{N,k}\|_2^2
    =\frac1{N(N+\sqrt k)}
       \sum_{\chi\ne1}
        \frac{|\widehat P_{N,k}(\chi)-\widehat P_{0,k}(\chi)|^2}
             {|1-\chi(2)|^2}.                                    \tag{1}
$$
The equality follows from diagonalizing the rotation and
Parseval. The unweighted norm bounds in this note are with
respect to uniform probability on $U_k$.

For the odd map S with shortcut time $L_N$ put
$$
     b_N(y)=2N-L_N(y),\qquad
     m_N=\sum_{y>0\ {\rm odd}}\pi_*(y)b_N(y)/N,
$$
where $\pi_*$ is the one-input landing law on the unit section.

**Theorem.** Let $N,k\to\infty$.
* If $k/N^2\to\infty$, then
  $$
      \boxed{\displaystyle
           \mathcal E_{N,k}=4\sqrt{2/\pi}\ m_N+o(1),\qquad
           \|G_{N,k}\|_1=2m_N+o(1).}                             \tag{2}
  $$
* If $N/\sqrt k\to c\in(0,\infty)$, take any subsequence
  on which $b_N(y)/N\to d_y$ for every odd y. Put
  $m=\sum_y\pi_*(y)d_y$. In the notation of [WINDOW §1][W],
  use the coalescing Brownian map W run for time two with
  independent labels $Y(v)$ of law $\pi_*$ at its distinct
  values. Set
  $$
                Z=\frac1c\int_{\mathbb R}
                    1_{\{-c d_{Y(v)}<W(v)\le0\}}\,dv .
  $$
  Then $G_{N,k}\Longrightarrow Z-m$ with convergence of
  second moments, so
  $$
               \mathcal E_{N,k}\to\frac{c}{1+c}\operatorname{Var} Z,
                \qquad \operatorname{Var} Z\ge 2\Phi(-c/2)m^2,     \tag{3}
  $$
  where $\Phi$ is the standard normal distribution function.
* If $k/N^2\to0$, then $\|G_{N,k}\|_2\to0$ regardless of
  the ordinary trajectories.

The subsequences in (3) always exist by countability and
$-\log_2 y\le b_N(y)\le N$. Each $d_y$ lies in $[0,1]$.
On the basin of one $b_N(y)$ eventually stays constant.
Every failure has $b_N(y)\ge (2-\log_2(10/3))N-\log_2 y$
by TRIADIC. The failure set has the same mass under
$\pi_*$ and $\pi$, hence strictly positive mass if nonempty.
It follows that for **any** $k(N)$ with $\liminf k/N^2>0$,
$$
        \boxed{\ \liminf_N\mathcal E_{N,k}=0
           \quad\Longleftrightarrow\quad
                \text{every positive start reaches 1}.\ }       \tag{4}
$$
Indeed pass to subsequences in (2) or (3) and use the finite
log moment. In the absence of failures the limit is zero.
The inverse difference in (1) matters. The two measures
themselves can have different limits even if all ordinary
starts converge.

## 2. The finite identity

For the remainder write $(U,Y)$ for the **unit** experiment
of ANGLE §1. Use $p_k(a,y)$ for the density of
$(U\bmod3^k,Y=y)$ and $p_k=\sum_y p_k(\cdot,y)$.
Then $P_{0,k}=p_k$. Equation (6) in ANGLE gives the exact
identity
$$
                 P_{N,k}=\sum_y R^{b_N(y)} p_k(\cdot,y).
$$
For an integer b put $I_b=[0,b)\cap\mathbb Z$ if $b\ge0$ and
$I_b=[b,0)\cap\mathbb Z$ otherwise. Define
$$
  J(a)=\sum_y\operatorname{sgn}(b_N(y))\sum_{s\in I_{b_N(y)}}
                                  p_k(2^{-s}a,y).
$$
The sum converges absolutely by the finite log moment,
first in mean and hence at every point of this finite group.
Telescoping in s gives
$$
               G_{N,k}=J/N-m_N.                                  \tag{5}
$$
Thus a signed difference of two sections measures the
occupations of entire intervening intervals, up to a constant.

We record tail bounds used in all three ranges. By
[ANGLE (3)](ANGLE.md), under the law of U we have
$\|p_k(U)\|_q\ll_q\sqrt k$ for every fixed $q\ge1$,
where the trit reduction is implicit. In particular
$\mathbb E_{a\sim m_k} p_k(a)^3\ll k$.
For any set D of labels write $p_k^D=\sum_{y\in D}p_k(\cdot,y)$.
Cauchy–Schwarz gives
$$
           \|p_k^D\|_2\ll k^{1/4}\pi_*(D)^{1/4}
$$
using $\int(p_k^D)^2\le(\int p_k^D\int p_k^3)^{1/2}$.
In J discard labels $y>2^N$. For $|s|\le N$ each such
shift costs $O(k^{1/4}2^{-N/4})$ in norm. For $|s|>N$
the bound uses the stronger restriction $y\ge2^{|s|}$
from the bound on $b_N$. Thus the cost in $\|J\|_2$
is $O((N+1)k^{1/4}2^{-N/4})$, negligible even on the
$\sqrt{N\sqrt k}$ scale. Denote the truncated sum by $J_0$.

## 3. High precision

Assume $N=o(\sqrt k)$. Expand one factor in
$\int J_0^2$ and change variables to get
$$
   \frac{\int J_0^2}{N\sqrt k}=
   \mathbb E\left[
         1_{Y\le2^N}\frac{\operatorname{sgn}(b_N(Y))}{N}
             \sum_{s\in I_{b_N(Y)}}\frac{J_0(2^s U)}{\sqrt k}
            \right] .                                             \tag{6}
$$
In each summand the intended entry of $J_0(2^s U)$ is
$\operatorname{sgn}(b_N(Y))p_k(U,Y)$. Simultaneously for
all these s the absolute error is at most
$$
                 \sum_{|l|\le2N} p_k(2^l U)-p_k(U,Y).
$$
Indeed each other term has either a different shift or a
different label. By ANGLE (3) with history length zero this
bound divided by $\sqrt k$ tends to zero in mean. There
are at most N terms for each retained Y. Conditional on
each fixed label with positive mass, $p_k(U,Y)/\sqrt k$
converges in law and mean to twice the Maxwell variable
of PULSES, of mean $4\sqrt{2/\pi}$ after doubling.
This uses the joint assertion of PULSES §3 and the identity
in ANGLE §2. Consequently (6) equals
$$
          4\sqrt{2/\pi}\ \mathbb E |b_N(Y)|/N+o(1).
$$
To pass beyond fixed labels, first truncate the label at
a large fixed threshold and use the uniform second moment
after division by $\sqrt k$ and $|b_N(Y)|/N\le1$ on
$Y\le2^N$. The remaining tail in the last display is
negligible by $|b_N(y)|\le N+\log_2 y$. The expected
negative part of $b_N/N$ is $O(1/N)$. Equation (5),
$N/\sqrt k\to0$ and §2 now prove the first part of (2).

Also $J/N\to0$ in probability under the **uniform** law.
To see this take $E_k=\{a:p_k(a)>\epsilon\sqrt k\}$.
The union of its $2N+1$ relevant rotations has probability
$O(N/(\epsilon\sqrt k))=o(1)$ at fixed $\epsilon$.
Outside this union the mean of $|J_0|/N$ is at most
$3\Pr(p_k(U)\le\epsilon\sqrt k)$, with $\limsup$ tending
to zero as $\epsilon\downarrow0$ by ANGLE. For this use
of $L^1$ the discarded labels cost at most
$\mathbb E[(1+\log_2 Y/N)1_{Y>2^N}]=o(1)$.
The negative terms of $J/N$ cost $O(1/N)$ in mean.
Hence the negative part of $J/N-m_N$ has mean $m_N+o(1)$
by boundedness of $m_N$, convergence in probability and
the negligible negative tail. Since the function has
mean zero, this proves the second part of (2).

## 4. A window of shifts

Here are the estimates at $N\gg\sqrt k$. For an integer
interval I contained in $[-N,N]$ and a set D of labels, put
$$
         C_{I,D}(a)=\sum_{s\in I}p_k^D(2^{-s}a).
$$
Write $X_k(u)$ for the **row** of all positive odd-grid
states at unit u as in TRIADIC. Formula (4) of ANGLE gives
$$
        C_{I,D}(a)=2\sum_{t\in\mathbb Z}\sum_{x\in X_k(2^t a)}
             f(x)1_{\{S^k x\in D,\ L_k(x)-t\in I\}}.              \tag{7}
$$
As usual a given x, s selects precisely $t=L_k(x)-s$.
For each fixed $q\ge1$,
$$
                \|C_{I,D}\|_q\ll_q N+\sqrt k .                    \tag{8}
$$
Indeed use boundedness of each t contribution through
$|t-2k|\le 2N$. At distance $u>2N$ a contribution requires
$|L_k(x)-2k|\ge u/2$. Averaging the t contribution over a
gives at most the corresponding probability under $\nu_k$,
using (7) and uniform rotation. By TRIADIC (5), with moment
order $2q$, its q-norm is $O_q(\min(1,k/u^2))$.
Summing proves (8). At $N\gg\sqrt k$, $C_{[-N,N],D}/N$
has expectation at most $3\pi_*(D)$. Interpolation with
(8) at $q=4$ shows that labels above a large **fixed**
cutoff can now be discarded in $J_0/N$ with arbitrarily
small second-moment cost, uniformly. At the fixed labels
any negative $b_N$ has bounded size, and its cost vanishes
after normalization, by the bound in §2 or (8) and
interpolation.

If $N/\sqrt k\to c\in(0,\infty)$, retain any finite list
of labels y with $d_y>0$. For each take $I=I_{b_N(y)}$,
$D=\{y\}$. In (7) use $|t-2k|\le B\sqrt k$, with vanishing
norm error in $C_{I,D}/N$ as B increases by the same tail
estimate. By the proof of [WINDOW §2][W] the scaled sum
converges jointly over these labels to
$$
              \frac1c\int_{\mathbb R}
                    1_{\{Y(v)=y,\ -c d_y<W(v)\le0\}}\,dv.
$$
Specifically the shifted clock here is $t-L_k(x)$, with
the opposite window from WINDOW and a factor two in (7).
Fixed even translates merge with the same exact clock,
the masses of the rows average to $1/2$ by short rotations,
and the finite-dimensional limit at $t=2k+v\sqrt k$ is
FLOW (2). Each fixed threshold is a null boundary under
the normal marginal. Bounded convergence on powers of
the truncated interval gives the joint integral moments.
For labels with $d_y=0$ use the vanishing expectation of
their scaled intervals and interpolation. Removing the
label cutoff gives the stated Z, by monotone convergence
and domination by the full unmarked interval of length c,
whose moments are finite by WINDOW §3. The fourth-moment
bound in (8) also gives convergence of the second moments
for $J_0/N$. Its mean tends to m. The event of no terminal
value in $(-c,0]$ has probability $2\Phi(-c/2)$ by the
killed Brownian law of WINDOW §3. On this event $Z=0$.
Together with (5) this proves (3).

Finally take $N/\sqrt k\to\infty$. In (7) replace
$L_k(x)$ by $2k$ at cost $O(\sqrt k)$ in second norm for
each fixed label. To see this, sum the previous single-date
bound by distance from either endpoint of $2k-I$.
The new sum over t is twice the row average sum of
TRIADIC (6). For each $d_y>0$ the interval length is
much larger than $\sqrt k$, giving limit $\pi_*(y)d_y$
after division by N. For $d_y=0$ the bounded contributions
per date give limit zero. This argument on every subsequence
with limits $d_y$, followed by the label truncation estimate,
proves $J/N-m_N\to0$ in second norm with no subsequence
assumption. This finishes the proof.

[D]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/pointwise/Pointwise63Tangent.md
[S]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/weights/SCENERY.md
[T]: ../sampling/TRIADIC.md
[W]: ../sampling/WINDOW.md
[P]: ../sampling/PULSES.md
