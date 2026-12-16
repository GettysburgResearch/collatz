# Maximal count deviations and the ordinary separation exponent

**PROPOSED.** A polynomial prefactor in the maximal bound below needs only elementary parity counting. Removing the prefactor uses the affine binary merger bound [Two groups (2)](../dual/TWOGROUP.md), denoted by (P). No trit input is needed for these bounds. The displacement exponent in §5 also uses the stopped mixed-clock estimate through [Replica law](REPLICA_LAW.md) and [Levels](../dual/LEVELS.md). All external estimates are taken as hypotheses.

For related work on the distribution of counts on short intervals see [Lean Assurance Lab 355, C1355](https://rstation.ai/problems/collatz/papers/355). For passage through many decreasing thresholds see [Shaik, *Polylogarithmic Descent for Almost All Collatz Orbits in Natural Density*](https://shaikidris.github.io/polylog/paper/). Here we stop at any fixed fraction of the logarithmic descent clock and allow critical deviations of order the square root of the log length. The elementary part gives exponential savings in the log length at fixed proportional deviations. No optimal constants or priority are claimed.

## 1. Statements

Let $T$ be the shortcut, $p_j(x)$ its count of odd departures in j steps, and
$$
    S_j(x)=2p_j(x)-j,\qquad M_n(x)=\max_{0\le j\le n}|S_j(x)|,
       \qquad \alpha=\log_2 3,\qquad \lambda=1-\alpha/2 .
$$
For convenience the parity rule can be used on every integer. Let x be the floor of a uniform real number on **any** interval of length $2^L$, $L\ge1$. This includes uniform integers in any interval of consecutive integers of cardinality $2^L$. Fix $0<c<1/\lambda$ and take $n\le cL$.

There are positive constants K and b depending only on c such that for every $z\ge1$,
$$
 \Pr(M_n(x)>z\sqrt L)\ \le\
   \begin{cases}
      K L^K e^{-b z^2} &\text{by elementary counting},\\
      K e^{-b z^2} &\text{assuming (P)} .
   \end{cases}                                                     \tag{1}
$$
The constants may differ on the two lines. Both bounds hold also for a progression of $J=2^L$ integers of the form $A+mj$, $0\le j<J$, with **odd** positive step $m\le 2^{(\lambda-\epsilon)L}$ for any fixed $0<\epsilon<\lambda$. For this extension replace L by $H=L+\log_2 m$ throughout (1), including in $n\le cH$ and the normalization. The constants may then also depend on $\epsilon$.

For example, among $X\le x<2X$ the number failing to enter $[1,X^\epsilon]$ by $\lfloor(1-\epsilon/2)(\log_2 X)/\lambda\rfloor$ steps is $O_\epsilon(X^{1-b_\epsilon})$ for some $b_\epsilon>0$ and fixed $0<\epsilon<1$. This instance follows from the elementary line. Indeed a bound $M_n\le\eta\log_2 X$ implies the final log multiplier is $-\lambda n+O(\eta\log X)$, and all suffix multipliers are at most $2^{\alpha\eta\log_2 X}$ by subtraction of the prefix counts. The total affine offset is at most n times that bound. Take $\eta$ small enough relative to $\epsilon$.

## 2. A finite induction on the time ratio

We first prove the two interval bounds simultaneously. Fix the desired upper time ratio $c_0<1/\lambda$. For $c\le1/2$ both claims follow from complete binary periods and the fair random walk maximal inequality. The residue law through $\lfloor L/2\rfloor$ steps is dominated by twice the uniform one, by counting periods, and each parity word occurs once. We increase c in finitely many steps up to $c_0$.

To give the margins, assume $c_0>1/2$, and let $1/2<c\le c_0$. It suffices to bound $n=\lfloor cL\rfloor$ and large L. Take $q=\lfloor L/4\rfloor$, $u=\lfloor L/2\rfloor$. For an integer p define
$$
        G_p=3^p2^{-q},\qquad
        L_p=L+\log_2 G_p=L-\lambda q+\tfrac{\alpha}2(2p-q).
$$
For all $0\le p\le q$ satisfying $|2p-q|\le \delta L$, we have
$$
         L/2\le L_p\le 2L,\qquad n-q\le(c-\eta)L_p ,             \tag{2}
$$
with fixed $\delta,\eta>0$ depending only on $c_0$. Indeed
$cL_p-(n-q)\ge (1-c_0\lambda)q-c_0\alpha\delta L/2$.
First choose $\delta$ small and then $\eta$ small. We may assume both conclusions of (1) with time ratio $c-\eta$. This proves the induction since the constants are uniform for steps ending at $c\le c_0$.

Write y for the uniform real variable, $x=\lfloor y\rfloor$, $P=p_q(x)$. Up to u the full fair-word law dominates the interval probabilities with factor two. We can assume $1\le z\le c_0\sqrt L$ since the event is empty above this. Exclude
$$
                   M_u(x)> z\sqrt L/2
         \qquad\text{or}\qquad |2P-q|>\delta L .                 \tag{3}
$$
The cost is $O(e^{-b_1z^2})$ by the fair-walk maximal inequality, using $z\le c_0\sqrt L$ in the second bound. At q write
$$
                       T^q x=G_P y+B_q .
$$
The floor error is bounded by one initially. At each step of a full period the next multiplier has conditional mean one and the additive term is at most one. Thus $\mathbb E |B_q|\ll 1+L$, also on the interval by domination, since $B_q$ is a function of the fractional part and first q bits. On the retained set the possible P satisfy (2).

## 3. Exact and approximate lists of later launches

**Exact list, no pair input.** Discard $|B_q|>\exp(\beta z^2)$ at cost $O(L e^{-\beta z^2})$, for a fixed $\beta>0$ to be chosen. The true integer at q is then one of
$$
            \lfloor G_p y\rfloor+j,\qquad
     |2p-q|\le\delta L,\quad |j|\le 1+\exp(\beta z^2),
                    \quad 0\le p\le q .                          \tag{4}
$$
Each candidate for fixed p and j, **without conditioning on its selection**, is the floor of a uniform real variable on an interval of length $2^{L_p}$. If the requested maximum exceeds $z\sqrt L$ after u, the suffix from q must have a maximum exceeding $z\sqrt L/2$ by (3). Apply the elementary induction bound to each candidate separately. Since $L_p\le2L$, this costs $O(L^{K'} e^{-b' z^2/8})$ apiece, enlarging the constant for bounded z, for the preceding constants $K',b'$. There are $O(L e^{\beta z^2})$ candidates. Take $\beta<b'/16$ and include (3) and the truncation cost. This gives the elementary line with finite constants, completing this part of the induction.

**Approximate list, using (P).** The elementary line just proved implies the second line for $z^2\ge A\log L$, for a sufficiently large fixed A depending on the current constants. Here and in this paragraph $\log$ is natural. In the remaining range restrict to $|B_q|\le L^5$ with cost $O(L^{-4})$. Cover the grades satisfying $|2P-q|\le\min(\delta L,z\sqrt L/2)$ by an integer grid in the same range, with spacing
$$
                 h=\max(1,\lfloor\sqrt L e^{-a z^2}/16\rfloor),
$$
for a small fixed $a>0$. The grid can start at the first feasible integer, with the last partial interval assigned to the last grid point. The number of points is $O(1+z e^{a z^2})$, including when $h=1$. For each P select a grid point p with
$$
                     |P-p|\le \sqrt L e^{-a z^2}/16 .
$$
Use just the candidate $\lfloor G_p y\rfloor$ at q and give it grade p.

On a complete period, conditional on the fractional part and the first q bits of y, the two endpoints have slopes $3^P$ and $3^p$ in the unused quotient. The selection is known. At gap $g=|P-p|$, writing the higher endpoint as $3^g$ times the lower plus an integer, the absolute intercept divided by $3^g$ is at most $|B_q|+1$ since their terms in y cancel. Estimate (P) through the $u-q$ remaining steps therefore bounds failure to merge in grade and value by
$$
         O\!\left(e^{-a z^2}+\sqrt{(\log L)/L}\right).
$$
The current bounds and choice of p are used only at q. Earlier or later parts of (3) can be charged separately. This event is read by date u, so the interval probability costs at most twice this upper bound. Choosing $a<1/(4A)$ makes both this cost and the correction tail $O(e^{-a z^2})$.

On merger the subsequent true position $S_j(x)$ equals
$$
               (2p-q)+S_{j-q}(\lfloor G_p y\rfloor),\qquad j\ge u .
$$
The initial grid position has magnitude at most $z\sqrt L/2$. Apply the second induction bound at the preceding time ratio to the suffix maximum for each candidate, again on the entire interval. If the preceding Gaussian exponent is $b''>0$, the union costs $O((1+z e^{a z^2})e^{-b''z^2/8})$. Choose also $a<b''/16$. This is bounded by a constant times $e^{-b_2z^2}$ for some $b_2>0$, proving the induction.

The two lists serve different purposes. The exact list avoids any merger assumption at large deviations, while the coarser list avoids a power of the interval logarithm in the central range.

## 4. Progressions of growing odd step

Use $x=A+mj$ with j uniform over $0\le j<2^L$. Take
$$
 \theta=\epsilon/(4\lambda),\quad
 q=\lfloor(1-\theta)L\rfloor,\quad
 u=\lfloor(1-\theta/2)L\rfloor,\qquad H=L+\log_2 m .
$$
Through u the parity law has the same domination as before since m is odd. It suffices to consider $n>u$ as $n\le u$ follows directly. For $|2p-q|\le\delta L$ with sufficiently small fixed $\delta>0$, let
$$
     H_p=H+\log_2 G_p=\log_2(2^L m G_p).
$$
Then $mG_p\le 2^{-\epsilon L/2}$ for large L by the restriction on m and the choice of $\theta$. We also have $H_p\asymp H$ and $n-q\le cH_p$ by $cH_p-(n-q)\ge(1-c\lambda)q-c\alpha\delta L/2$. The input at date q is exactly x times its gain plus a correction of mean absolute value $O(L)$.

The same proof with (3)–(4) and the coarser grid now applies using H in the deviation thresholds and **the interval results** for each suffix. Indeed the candidate $\lfloor G_p(A+mj)\rfloor+k$ for fixed p,k has step $mG_p\le1$ before flooring. Each integer has at most $1+(mG_p)^{-1}$ preimages, and the range is contained in an interval with at most $2^{H_p}+2$ integers. Its law is thus dominated by a constant times the uniform law on an enclosing interval of that length, which has log length at least $H_p$ on choosing the enclosure. All suffix time ratios and normalizations meet the interval bounds up to absolute factors in the deviations. For the use of (P), condition on the first q bits of the **index** j. The two slopes in the unused quotient are now $m3^P$ and $m3^p$, both odd, and the very same normalized intercept bound holds. The allowance $u-q\gg_\epsilon H$ suffices. Thus (1) holds on these progressions as claimed.

## 5. Counting individual displacements by ordinary count separation

Let $n\to\infty$, $X\ge 2^{(\lambda+\epsilon)n}$ with fixed $\epsilon>0$, and take uniform integer x in $[c_1X,c_2X)$ for fixed $0<c_1<c_2$. Define
$$
       C_n(D)=\mathbb E_x|p_n(x+D)-p_n(x)|,\qquad
       C_n^{(2)}(D)=\mathbb E_U|p_n(U+D)-p_n(U)|
$$
with U binary Haar. Assuming the two binary estimates of Two groups,
$$
       \sup_{1\le D\le 2^{\lambda n}}
                       |C_n(D)-C_n^{(2)}(D)|=o(\sqrt n).
                                                                    \tag{5}
$$
Indeed the joint distributions of the exact counts differ by $o(1)$ in total variation by [Final bits (1)](FINAL_BITS.md), taking $R=(\lambda+\epsilon/2)n$ and $B=X2^{-R}$. Equivalently, the bounded Lipschitz comparison in Replica law suffices after truncation. When $\log_2 X\le 2n$ the sub-Gaussian line of (1) applies to each ordinary arm, since the log interval length is between $(\lambda+\epsilon)n+O(1)$ and $2n+O(1)$. Thus the centered counts divided by $\sqrt n$ are uniformly integrable. The binary counts have the same property by the binomial law. When $\log_2 X>2n$, direct counting on the period of length $2^n$ costs $O(n2^n/X)$ in (5).

For any fixed $0<a<1$ and integers $1\le H\le 2^{\lambda n}$,
$$
 \boxed{\quad
  \log_2\!\left(1+\#\{1\le D\le H:C_n(D)\le a\sqrt{n/\pi}\}\right)
           = \min(\log_2 H, a^2\lambda n)+o(n).
       \quad}                                                     \tag{6}
$$
For the upper bound take $a^2<u<1$. The actual estimate in [Levels §§2–4](../dual/LEVELS.md) at height $\lfloor 2^{\lambda n}\rfloor$ gives $C_n^{(2)}(D)\ge(\sqrt u-o(1))\sqrt{n/\pi}$ outside $2^{u\lambda n+o(n)}$ displacements. Indeed the mixed time by n exceeds $(u-o_{\Pr}(1))n/2$ there, and stopping the absolute walk as in Levels gives this inequality already at n. A bounded change of date has cost $O(1)$. Apply (5) and let u decrease to $a^2$. For the reverse, take fixed $0<v<a^2$. By the submartingale identity and [Sharp (1)](../renewal/SHARP.md), for **every** $D\le2^{v\lambda n}$ the binary mean at n is at most its infinite-time limit, bounded by $(\sqrt v+o(1))\sqrt{n/\pi}$. Now (5) places all these D below the threshold. Intersect with $[1,H]$ and increase v to $a^2$.

The count in (6) uses an ordinary finite date, while Levels uses the infinite-time binary capacity. Neither statement bounds a specified positive trajectory from its initial value alone.

