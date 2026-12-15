# The sharp source scale for a Gaussian clock after a rare landing is selected

**PROPOSED, source-qualified.** Conditioning on the first landing in a set of probability at least $a^{-\theta}$ leaves the usual Gaussian clock intact when $\log(X/a)\gg(\log a)^2$ in the sense of a ratio tending to infinity. This can fail already at a fixed multiple of $(\log a)^2$, **for every fixed small positive $\theta$**. We construct ordinary finite examples with a positive proportion of the conditional mass delayed. They also force a logarithmic loss in any uniform individual landing estimate with a logarithmic final deadline.

We use [LANDINGS](LANDINGS.md) and its dependencies, including the time-restricted version of [PR 231, RECORD_CONES (3)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md). These inputs are treated as hypotheses. The construction of the long finite inverse histories is elementary.

## 1. The transition

Use positive integers, the shortcut $T(2x)=x,\ T(2x+1)=3x+2$ and the odd count $Q_t$. Choose $x$ uniformly through $\lfloor X\rfloor$, and write $\tau=\min\{t:T^t x\le a\}$ with infinity allowed. For an arbitrary subset $B\subset (a/2,a]\cap\mathbb Z$ define
$$
     E_B=\{x>a,\ \tau<\infty,\ T^\tau x\in B\},\qquad
     H=\ln(X/a),\quad \nu=\ln 2-\tfrac12\ln 3,\quad
     b=\frac{\ln 3}{2\nu^{3/2}},\qquad Z=\frac{\tau-H/\nu}{b\sqrt H}.
$$
Take any fixed $0<\theta<1-H_2(\log_3 2)$ and let $a$ tend to infinity through integers. The transition statements are as follows.

1. Uniformly over $B$ with $\Pr(E_B)\ge a^{-\theta}$, if $H/(\ln a)^2\to\infty$, then
$$
          \sup_z|\Pr(Z\le z\mid E_B)-\Phi(z)|\longrightarrow0.       \tag{1}
$$
   The standard normal distribution function is denoted by $\Phi$. The same limit holds jointly with the odd count, normalized by subtracting $H/(2\nu)$ and dividing by $(\ln2/\ln3)b\sqrt H$, and the two normalized variables agree in probability.

2. There are arbitrarily large floors and sets $B$ of the required probability for which, at $H\sim c(\ln a)^2$ for **any fixed** $c>0$,
$$
                 \limsup\Pr(Z\le0\mid E_B)<1/2.                    \tag{2}
$$
   For the same sets along $\ln a\ll H\ll(\ln a)^2$ with both ratios tending in the strict directions, the conditional distributions need not even be tight. One can use an interval intersected with a single trit cylinder. These are tests on the landing alone, without inspecting the time or conditioning on the trajectory beyond the landing.

3. For every sufficiently large $a$ there are $\gg_\theta a^{1-\theta}$ different unit sites $y\in(a/2,a]$ with
$$
            L_X(y;C\ln a)\gg_\theta\frac{\ln a}a
                  \qquad\text{for every }X\ge C_0 a .             \tag{3}
$$
   The deadline applies to the final stretch after first entering $[1,a^{20}]$ as in LANDINGS. The constants $C,C_0$ may be taken absolute. Thus a constant times $1/a$ upper bound cannot hold at all sites even at this deadline.

## 2. A uniform mixture formula

Write $\gamma=\log_2 3,\ \kappa=1/\gamma$. Choose a rational $\beta$ strictly between $22/35$ and $\kappa$ with $1-H_2(\beta)>\theta$. The first-maximum partition and cone estimates (7)–(10) in LANDINGS apply with this $\beta$. Neither the particular exponent 20 nor the bound (11) there is needed for the following argument. The partition (10) is also valid at nonunit landing sites, since it only uses the strict suffix bound (8). For a root $u\in\mathcal B(y)$ let $h(u)$ be its number of steps to $2y$. Put
$$
      \mathcal D=\bigcup_{y\in B}
          \{u\in\mathcal B(y):h(u)\le 4\log_2 a\},\qquad
      w_u=\rho_u^\beta/u,\qquad
      d_u=h(u)+1-\ln(u/a)/\nu .
$$
For $H/\ln a\to\infty$ and $\Pr(E_B)\ge a^{-\theta}$ we claim
$$
 \Pr(Z\le z\mid E_B)=
       \frac{\sum_{u\in\mathcal D}w_u\Phi(z-d_u/(b\sqrt H))}
            {\sum_{u\in\mathcal D} w_u}+o(1)                       \tag{4}
$$
uniformly in $z$ and $B$. Moreover there are positive constants $c_1,c_2$ depending at most on $\beta$ with
$$
                 c_1 h(u)-c_2\le d_u\le h(u)+1 .                 \tag{5}
$$

Here are the details. All roots over all sites are distinct as the landing is unique. If $h>4\log_2 a$, then
$$
              \log_2 u\le1+\log_2 a+(1-\gamma\beta)h<h .
$$
The initial $\lfloor\log_2 u\rfloor$ parities are therefore biased by the root condition. The binomial tail bound per octave shows that the sum of $1/u$ over **all** such roots is $O_\beta(a^{H_2(\beta)-1})=o(a^{-\theta})$. This also bounds their entire probability up to a constant by LANDINGS (7). For $h\le4\log_2 a$, $u\le a^{O(1)}$, giving $X/u\to\infty$ uniformly. All nonunit roots together, at these lengths, are negligible even without the binomial estimate. There are polynomially many roots and each has at most $1+\log_2 X$ even-chain ancestors in the source range. Their total probability is $o(a^{-\theta})$.

For a unit root the cone count in LANDINGS (7) retains the fraction
$$
              \Phi(z)+o(1)
   \quad\text{through length }\quad
              \nu^{-1}\ln(X/u)+z b\sqrt{\ln(X/u)} .               \tag{6}
$$
At slope $22/35$ this is the cited PR 231 estimate. Uniformity in real $z$ follows from monotonicity, continuity and fixed finite nets. For $\beta$ truncate the residuals in the proof of LANDINGS (9). Their fixed bounded lengths and the bounded ratios of intermediate endpoints change the center by a bounded amount, and the omitted tail is uniformly geometric in the truncation. The leading coefficients at units are bounded above and below, which preserves uniform *relative* error for the total and uniform absolute error in the conditional distribution.

Add $h(u)+1$ to the length in (6) and use $\ln(X/u)/H\to1$ uniformly. Replacing the standard deviation by $b\sqrt H$ changes the normal distribution function by $o(1)$ uniformly even when the center has a large shift. Summing positive weights gives (4), including $\sum_{\mathcal D}w_u=(1+o(1))\Pr(E_B)$. The preceding log bound on $u$ gives (5), since $(1-\gamma\beta)\ln2<\nu$. This proves (1) for the clock.

On the cones retained here, the total logarithmic affine correction up to the cut is bounded by (8) of LANDINGS. On the remaining $O(\ln a)$ steps it is $O(\ln a/a)$ since the states before the hit exceed $a$. Under the conditional law the variable $\ln(X/x)$ is $O(\ln a)$ with probability tending to one by the lower bound on $\Pr(E_B)$. Since the terminal site is comparable to $a$,
$$
               \tau\ln2-Q_\tau\ln3=H+O(\ln a)
$$
with conditional probability tending to one. This yields the joint assertion.

## 3. An inverse history of nearly constant height

Read parity bits in reverse from $2y$, taking $v\mapsto 2v$ at a zero and $v\mapsto(2v-1)/3$ at a one. Prescribe the infinite binary sequence with prefix sums
$$
                     q_j=\lfloor\kappa j\rfloor,\qquad j\ge0 .
$$
There is a unique trit address $z_*\in\mathbb Z_3$ legal for this whole history. Each additional one fixes one further trit by the elementary decoding in LANDINGS. Every inverse vertex is a trit unit, because a nonunit has no possible later one, and the prescribed word has infinitely many ones. In the real multiplier alone,
$$
                         1\le 2^j3^{-q_j}<3 .                      \tag{7}
$$
No infinite ordinary lift is assumed.

For a large integer $n$, take all $y$ satisfying
$$
   7/5\le 2y/a\le7/5+2^{-2n},\qquad
                  2y\equiv z_*\pmod{3^{n+1}} .                    \tag{8}
$$
We will take $a\ge2^{C_\theta n}$ with a fixed sufficiently large $C_\theta$. Then (8) selects $\gg a2^{-(2+\gamma)n}$ sites. At any prefix length $j\le n$ the ordinary inverse vertex $v_j$ of the specified word is in $(a,6a)$ by (7), since the additive corrections are negligible there. The length $h$ prefix gives a root $v_h\in\mathcal B(y)$ exactly when
$$
                   q_h-\beta h\ge q_j-\beta j\quad(0\le j\le h).  \tag{9}
$$
Indeed (9) is the forward prefix condition written backwards. There are $\gg_\beta n$ such lengths through $n$, by the positive final score $(\kappa-\beta)n+O(1)$ and the bound one on upward jumps. Each site is a unit using the extra trit of precision in (8). Different lengths give distinct vertices, because all of them first land at $y$ just one step after $2y$. Their full strict cones are disjoint by the landing partition.

With $\beta$ fixed independently of $\theta$, say $6309/10000$, take $n=\lfloor(\log_2 a)/C_\theta\rfloor$ with $(2+\gamma)/C_\theta<\theta$. The count of sites is then more than needed for (3). For each of these sites the cones just produced have $\gg X/a$ members each for $X\ge C_0 a$, by (7) of LANDINGS. At most $O(\log a)$ steps of any such cone remain after entry through $a^{20}$, by strictness, and $n+1$ more steps suffice for the last part. This proves (3).

## 4. A positive proportion of long residuals

For (2), use the $\beta$ selected in §2. We must control all the alternative short histories, since the existence of a single long one need not give it appreciable conditional weight. The following monotonicity argument avoids a sharp pointwise upper estimate.

For every finite inverse word of length $h$ from $z_*$ with prefix counts $k_j$, keep it when it is trit legal with a unit last vertex, satisfies (9) with $k$ in place of $q$, and obeys
$$
                    (7/5)2^j3^{-k_j}>1\qquad(0\le j\le h).
$$
Let $A(n)$ be the sum of $3^{k_h}2^{-h}$ over these words through length $n$. The empty word is included. The prescribed sequence gives $A(n)\gg_\beta n$ by (7)–(9). There are infinitely many dyadic $n$ with $A(n)\ge(3/2)A(n/2)$, since eventual failure would give $A(n)=O(n^{\log_2(3/2)})$ along powers of two.

For such $n$ take $a=\lceil 2^{C_\theta n}\rceil$ and use (8) as $B$. The retained words through length $n$ are **exactly** the unit roots of those lengths for each selected $y$. Trit legality and the terminal unit test use at most $n+1$ trits. The forward prefix test is (9). To check the intermediate height test, multiply by $3^{k_j}$ and compare $(7/5)2^j$ with $3^{k_j}$. Their separation is at least $1/5$. The perturbation in (8) costs at most $2^{-n}$ and the affine correction costs $O(3^n/a)$ in this comparison. Indeed the forward affine offset over $j$ steps from zero is at most $(3/2)^j$, by using all odd branches. The same estimate gives $v_h\asymp a\,2^h3^{-k_h}$ for every retained word. Reconstruction uses positive integers and different words cannot give the same root, by uniqueness of the first landing and determinism.

Thus the total $w_u$ at $h\le n/2$ is $\ll A(n/2)/a$ per site, and at $n/2<h\le n$ it is $\gg A(n/2)/a$ per site by the chosen growth step. The constants are uniform by (7) of LANDINGS. Any additional terms through $4\log_2 a$ only increase the proportion at $h>n/2$. Consequently that proportion is bounded below by a positive constant. Also $\Pr(E_B)\ge a^{-\theta}$ for large $a$ by the size of $B$ and the single empty residual at each unit, taking $(2+\gamma)/C_\theta<\theta$ strictly.

In (4) a positive proportion of the means are now shifted to the right by at least $(c_1 n/2-c_2)/(b\sqrt H)$, while the others shift left by at most $c_2/(b\sqrt H)$. At the scale in (2) the first amount is bounded below by a positive constant. In the stated intermediate range it tends to infinity. This proves both assertions. In particular no change to the behavior of an infinite orbit was necessary for these deviations.

[rare_clock.py](rare_clock.py) uses exact trit addresses, integer height inequalities and dyadic weights to compare the ideal and ordinary inverse words on small cases. It also checks the selected long history at much larger lengths. The existence proof for infinitely many dyadic growth steps uses monotonicity and the linear lower bound, independently of the experiment.
