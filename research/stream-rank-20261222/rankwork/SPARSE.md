# Testing via products with almost all digits prescribed

**PROPOSED, SOURCE-QUALIFIED.** The exponential sum estimate below is elementary and independent of the Collatz inputs. The transfer to trajectories is conditional on those inputs. This gives a smaller target for [the analytic-rank test](../Collatz-Analytic-Rank.md). It does not construct a successful predictor.

The conclusion applies even when the number of tuples examined at scale $X$ is at most $X^\alpha$ for an arbitrarily small **fixed** $\alpha>0$. The prescribed digits may depend on the scale. Concentrating all the choices in one short interval would raise an obstruction at the lowest frequencies. We spread the few choices over the digit positions instead.

## 1. Sampling rule and conclusion

Fix $d\ge1$, put $Y_i=2^{n_i}$ for $0\le i\le d$, $X=\prod_i Y_i$ and assume $Y_i\ge X^\delta$ for fixed $\delta>0$. Independently choose odd integers $U_i\in[Y_i,2Y_i)$. Prescribe some interior binary digits and choose the other interior digits by independent fair bits. The leading digit and units digit are both 1. Use the following two rules.

* In positions $1,\ldots,n_i-1$, every block of $r$ consecutive positions contains a free bit, for some fixed $r$.
* In $U_0$, the highest and the lowest $\lfloor\lambda\log_2 X\rfloor$ interior bits are free, for some fixed $0<\lambda<\delta/3$.

Set $V=\prod U_i$. Define $H(v)$ to indicate eventually reaching 1 under $T(2z)=z,\ T(2z+1)=3z+2$, and let $p$ denote its ordinary natural mean.

Assume [Coarse §1][C] in degree one for the single arm $v$ and assume the density input of [Applications][A] or [ROOTS](ROOTS.md). For every binary selector $B$ on this product of supports whose one-hot tensor over $\mathbb F_2$ has analytic rank $o(\log X)$,

$$
            \mathbb E[B(U)(H(V)-p)]=o(1).                         \tag{1}
$$

The algebra is supplied directly by [BIAS](BIAS.md). A decomposition into $o(\log X)$ partition terms also suffices by the elementary expansion in the [original note](../Collatz-Analytic-Rank.md). For the original four factors set $d=3$. Arbitrary varying cuts are allowed. The rank condition is measured **only on the supports**. Padding a multilinear form by unused coordinates has no effect on its bias.

Take the finite mark $M(v)=[\tau(v)\le\lceil8\ln X\rceil]$. With the extra clock inputs of [LATE](LATE.md), $H(V)$ may be replaced throughout (1) by $M(V)$. The sufficient condition
$$
     \liminf\mathbb E B>0,\qquad \Pr(B=1,M(V)=0)=o(1)               \tag{2}
$$
on even one sequence of such supports needs no clock theorem. It implies $p=1$ by $M\le H$ and hence Collatz under the density input. In particular one can take $B=1$. With the clock inputs, if Collatz holds then (2) works for $B=1$.

For any fixed $\alpha>0$ we may choose every $r$-th interior digit free in addition to the required end blocks. This gives at most $O(X^{1/r+2\lambda})$ tuples. Taking $1/r+2\lambda<\alpha$ suffices. All constants, including the savings below, are allowed to depend on $\delta,\lambda,r,d$. This is neither a statement about subpower-size supports nor a finite verification criterion.

## 2. Two elementary estimates

Write $e(t)=\exp(2\pi i t)$ and $\|t\|$ for distance to an integer. Within a positive-mass dyadic cell of length $W=2^m$ in one coordinate, we may fix the high bits. The low bits still obey the same rules. For any dyadic subcell of length $F\le W$, $F\ge1$, with positive mass, the fraction of its mass on any interval of length $t$ is
$$
              \ll_r ((t+1)/F)^{1/r}.                             \tag{3}
$$
Indeed, cover by at most two dyadic intervals of length between $t+1$ and $2(t+1)$ when this is smaller than $F$. Each additional prefix of $s$ bits fixed costs at least $\lfloor(s-1)/r\rfloor$ free bits. The bound is trivial when $t+1\ge F/2$.

**An inverse bound with arbitrary offset.** Let $Z$ have the conditional distribution in a $W$-cell. For $0<\eta$ fixed, $W\ge X^\eta$ and $0<E\le X^{-3\eta}$, if
$$
 \Pr(\|\theta(Z-z)-t\|\le E)\ \text{is larger than}\ C_r X^{-\eta/r},
$$
then there exists $1\le q\le X^\eta$ such that
$$
            \|q\theta\|\le E X^{2\eta}/W .                       \tag{4}
$$
Here $z,t$ are arbitrary real numbers. By the pigeonhole principle choose $q$ in the stated range with $a=\|q\theta\|\le X^{-\eta}$. If $a>E X^{2\eta}/W$, split into equal dyadic cells of length
$F\asymp\min(W,1/a)$, $F\le1/a$. On any such cell the displayed event requires $aZ$ modulo one to lie within $qE$ of a fixed point. It cuts out at most three intervals of length at most $2qE/a$. If $1/a\le W$, then $1/F\ll X^{-\eta}$ and $qE/(aF)\ll X^{-2\eta}$. If $W<1/a$ the latter bound becomes $O(X^{-\eta})$. Also $1/F\ll X^{-\eta}$ by the lower bound on $W$. Thus (3) proves the assertion. Conditioning on an independent copy $Z'$ allows the same implication for $Z-Z'$ in place of $Z-z$ since the conclusion is independent of $z$.

**Iterated version.** Let $Z_i,Z'_i$ be independent copies from fixed $W_i$-cells in the respective coordinates $1,\ldots,d$, $D_i=Z_i-Z'_i$. Suppose for some fixed $\xi>0$ that
$$
 W_i\ge X^\xi,\quad 0<E\le X^{-\xi},\quad
 |\theta|\le X^{-\xi},\qquad |\theta|\prod_{i=1}^d W_i\ge E X^\xi.
$$
Then, uniformly in $t$,
$$
          \Pr(\|\theta\prod_{i=1}^d D_i-t\|\le E)\ll X^{-b}        \tag{5}
$$
for some $b=b(\xi,r,d)>0$.

To check the losses, choose fixed $0<\eta_1<\cdots<\eta_d$ so that $4\sum_i\eta_i<\xi$ and $\sum_{j<i}\eta_j<\eta_i/(2r)$ for each $i$. Conditional on all remaining differences, peel off $D_1$ by (4). The error is $O_r(X^{-\eta_1/r})$. Otherwise take a union over $q_1\le X^{\eta_1}$, replace $\theta$ by $q_1\theta$, $E$ by $E X^{2\eta_1}/W_1$ and $t$ by zero. Iterate. At stage $i$ the accumulated error is at most $O_r(X^{\sum_{j<i}\eta_j-\eta_i/r})$. Every new tolerance is smaller than the preceding one. At the last stage a surviving branch would give
$$
   \|q_1\cdots q_d\theta\|\le E X^{2\sum_i\eta_i}/\prod_i W_i.
$$
The quantity inside the norm has magnitude below $1/2$, so this is impossible.

## 3. Uniform cancellation on every required short interval

For arbitrary $|g_i|\le1$ missing coordinate $i$, put $G=\prod_{i=0}^d g_i$. We claim that for $A=d+4$, every sufficiently small fixed $\kappa>0$ and each $\epsilon>0$, if
$$
 H_*=X^{1-\kappa+o(1)},\qquad |J|\le H_*,\qquad
 X^{-1+A\kappa}\le|\beta|\le X^{-\epsilon},
$$
then for some $b'>0$
$$
   |\mathbb E[G\, [V\in J]e(\beta V)]|
                  \ll (H_*/X) X^{-b'}.                          \tag{6}
$$
Here $J$ is an interval and all constants are uniform in the functions, prescribed bits, $J$ and $\beta$.

Write $h=H_*/X$. Partition each factor into dyadic cells of length $W_i\asymp hY_i$. All product boxes meeting the test interval lie in its $O(H_*)$ enlargement because each coordinate changes by a relative $O(h)$. The total probability of these boxes is $O(h)$. Indeed, after fixing factors $1,\ldots,d$, the allowed interval for $U_0$ has length $O(hY_0)$ and the top free bits give this bound when $\kappa<\lambda/2$. Thus it suffices to save a power under each conditional box law. The coordinates remain independent.

Apply Cauchy–Schwarz once for each coordinate $1,\ldots,d$. At step $i$ square the average in that coordinate after dropping the bounded factor independent of it. The other variables serve as outer variables in Cauchy–Schwarz. Each step introduces a second independent copy and takes the alternating difference in the phase. After all $d$ steps the conditional absolute value to power $2^d$ is bounded by
$$
 \mathbb E_{Z_i,Z'_i,\ i\ge1}
 \sup_{K\ \mathrm{interval}}
       \left|\mathbb E_{Z_0}\left([Z_0\in K]\,
                    e\big(\beta Z_0\prod_{i=1}^d D_i\big)\right)\right| . \tag{7}
$$
Here $Z_i$ has the corresponding conditional box law. The remaining copies of $g_0$ have modulus at most one and are independent of $Z_0$. The $2^d$ tests $V\in J$ intersect in an interval in $Z_0$.

It remains to treat a sparse final variable. Let $R=2^m\asymp W_0 X^{-\kappa}$. In any interval $K$, the incomplete dyadic $R$-cells contribute $O_r(X^{-\kappa/r})$ by (3). On the complete cells the normalized Fourier magnitude of the low bits at frequency $s$ is the same, namely
$$
                 F(s)=\prod_{\substack{0\le j<m\\ j\ \mathrm{free}}}
                                  |\cos(\pi 2^j s)|.
$$
Consequently the inner absolute value in (7) is at most $F(\beta\prod_iD_i)+O_r(X^{-\kappa/r})$.

For any fixed $\sigma>0$, there exists a fixed $\rho>0$ such that $\{s\bmod1:F(s)>X^{-\rho}\}$ is covered by at most $X^\sigma$ intervals of length $1/R$ for all large $X$. To see this, use a binary expansion with terminating zeros at dyadic points. For a transition between fractional bits $\ell,\ell+1$ with $r+1\le\ell<m$, there is a free $j\in[\ell-r,\ell-1]$. These two differing bits show $\|2^js\|\ge2^{-r-1}$. Each $j$ can account for at most $r$ transitions. Thus $F(s)>X^{-\rho}$ allows only $O_r(1+\rho\log X)$ transitions among the first $m$ bits. There are at most $2\sum_{u\le O_r(1+\rho\log X)}\binom{m-1}u$ such prefixes, at most $X^\sigma$ by choosing $\rho$ sufficiently small and using $m\le\log_2 X$.

Apply (5) with $E=1/R$ and $\theta=\beta$. All its hypotheses hold for some fixed $\xi>0$ since
$$
   |\beta|R\prod_{i=1}^d W_i
        \gg X^{(A-d-2)\kappa+o(1)},\qquad
      R,\ W_i\ \ge X^{\delta-2\kappa+o(1)}.
$$
First obtain $b$ from (5), then choose $\sigma<b/2$ and the corresponding $\rho$. Summing (5) over the exceptional intervals bounds the mean of $F$ by $O(X^{-b/2}+X^{-\rho})$. This proves (6) after taking the $2^d$-th root and restoring the box probabilities.

## 4. Transfer and an extension

Use the single nonnegative weight $w_B(v)=X\mathbb E[B(U)[V=v]]$. The highest free bits of $U_0$ give the required interval upper bound at every length at least $X^{1-\lambda/2}$. The lowest free bits give the exact uniform law of $V$ on odd residues up to $\lfloor\lambda\log_2 X\rfloor$ binary places, since all other factors are odd. Both estimates pass by domination. The translation identity in [BIAS (2)](BIAS.md) gives an average of products $G$ of the kind in (6), with total coefficient cost $X^{o(1)}$. This cost is absorbed in the **power saving** before applying [Coarse][C] once to $w_B$. Thus (1) follows. The clock argument of [LATE §2](LATE.md) uses exactly these three hypotheses for the unselected law, with $A=d+4$.

The same proof works if $V$ is replaced by an integer multiaffine polynomial in all coordinates, with fixed nonzero coefficient $a$ of $\prod_i U_i$, subject to the following bounds on the full box. Require positive values comparable to $X$, $|\partial_i V|\ll X/Y_i$ for each $i$, and $|\partial_0 V|\gg X/Y_0$ with $\partial_0 V$ odd on the support. The derivative bounds give the box and interval estimates, and the odd coefficient gives uniformity on a single parity class conditional on the other variables. In (7), all lower terms involving $Z_0$ disappear under differencing. Any remaining term independent of $Z_0$ contributes just a constant phase. The new coefficient is $a\beta$ and the same proof applies with a slightly smaller $\xi$.

### Ordinary interval variant

For the original factors, take any integer scales $Y_i\ge X^\delta$ with $X=\prod_iY_i$, and all independent uniform integers in $[Y_i,2Y_i)$, of either parity. The interval bound needs just counting in one variable. For the binary bound take $m=\lfloor(\delta/2)\log_2X\rfloor$. Each factor law modulo $2^m$ is bounded by twice uniform. Outside a set of arbitrarily small mass the product of the factors with $i\ge1$ has valuation at most a fixed large $B_0$, by the geometric valuation bound and a union bound. Conditional on those factors, every residue has at most $2^{B_0}$ preimages for $U_0\bmod 2^m$. Hence $o(2^m)$ product residues have probability $o(1)$.

For (6) pad the interval endpoints to full dyadic cells of lengths $W_i\asymp hY_i$. The normalizing change is bounded, and the indicators of the original intervals can be included in $G$ since each indicator depends on only one coordinate and $d\ge1$. The total probability of padded boxes meeting the test is still $O(h)$ by the same interval argument. Inside these cells all low bits are free, so (3)–(7) and the transition count apply with $r=1$. Thus (6) also holds in this setting, giving a standalone elementary proof for the ordinary four-factor exponential sums, even with $A=7$.

## 5. Why the sparse choice matters

Suppose one fixes a multiplier near $Y$ up to a perturbation $o(YX^{-A\kappa})$ and samples a uniform long factor $U$ of scale $M=Y$, $X=MY$. With a bounded test depending only on $U$, the phase at $\beta=X^{-1+A\kappa}$ can be cancelled by $e(-\beta UY)$ up to $o(1)$. On suitable intervals of length $X^{1-\kappa}$ the remaining mass is of order $X^{-\kappa}$. Thus (6) for general missing-coordinate factors fails there. The choices at intermediate and high digit positions prevent this obstruction. This also explains why the result does not simply allow arbitrarily thinning an input table.

[C]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/primes/COARSE.md
[A]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/slopes/APPLICATIONS.md
