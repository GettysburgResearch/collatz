# Exceptional progressions from a single positive weight

**PROPOSED, SOURCE-QUALIFIED.** Here is a second consequence of [Coarse §1][C] in degree one. No rank comparison is needed. Unlike a mean over two factors, the conclusion counts how many individual prime strides could have a biased progression, even allowing a separately chosen translation for every stride. The tested statistic is an eventual mark. There is no claim of erasing an arbitrary modulus from the joint law of the count and state.

Let $X=MY$ with $M,Y$ positive integers at least $X^\delta$ for some fixed $\delta>0$. Take $U$ uniform on $[M,2M)$ in the integers. Let $f$ be any fixed bounded mark of ordinary mean $p$ with $f(Tv)=f(v)$ above a fixed boundary for $T(2z)=z,\ T(2z+1)=3z+2$. Fix $0<c<C$ and $\tau>0$. A stride $a\in[Y,2Y)$ is bad if for **some** integer $s$ with $aU+s\in[cX,CX]$ on the full support,
$$
                |\mathbb E f(aU+s)-p|\ge\tau.
$$

The number of bad primes is
$$
                  \le (1+Y/M)X^{o(1)} .                            \tag{1}
$$
Here the notation means $O_\eta((1+Y/M)X^\eta)$ for every fixed $\eta>0$. The same bound holds inside any family of odd strides with pairwise gcds $X^{o(1)}$ uniformly. In particular when $Y\le M$ at most subpolynomially many primes can be bad. For $Y\ge M$ this saves nearly a factor $M$ compared with counting all strides.

## Proof

If (1) fails, choose a subsequence with at least $(1+Y/M)X^\eta$ bad strides, for a fixed $\eta>0$. Choose witnessing translations $s_a$. By projecting onto a real or imaginary coordinate and fixing its sign, retain a quarter of the strides with the same signed discrepancy of at least $\tau/2$. Choose $a$ uniformly among those retained, independently of $U$, and put $v=aU+s_a$.

Test [Coarse][C] on $w(v)=X\Pr(aU+s_a=v)$ with $I=[c,C]$. Its interval bound at lengths $\ge X^{1-\delta/2}$ follows since one progression contributes at most $1+|J|/Y$ inputs from an interval $J$. Uniform domination on classes modulo $2^m$ for $m=\lfloor(\delta/2)\log_2 X\rfloor$ follows by oddness of each stride.

Take $A=4$, $0<\kappa<\min(\eta,\delta)/10$, any fixed $\epsilon>0$ and
$$
    H_*=X^{1-\kappa+o(1)},\qquad |J|\le H_*,
    \qquad X^{-1+4\kappa}\le|\beta|\le X^{-\epsilon}.
$$
For all strides with $\|\beta a\|>X^{2\kappa}/M$, the conditional mean of $[v\in J]e(\beta v)$ is $O(X^{-2\kappa})$ by geometric summation on the interval of allowed $U$. For an exceptional stride there is an integer $j$ with
$$
                    |\beta-j/a|\le X^{-1+2\kappa}.
$$
The fraction is nonzero since $|\beta|\ge X^{-1+4\kappa}$. In lowest terms its denominator is at least $X^{\min(\epsilon,1-2\kappa)}/2$. Two distinct strides giving the same reduced fraction would have a common factor at least that large. Hence the fractions are distinct. They are spaced by at least $1/(4Y^2)$, so the number of exceptional strides is at most
$$
                1+8Y^2 X^{-1+2\kappa}=1+8(Y/M) X^{2\kappa}.
$$
Their proportion is $O(X^{2\kappa-\eta})$ and each contributes at most $O(H_*/X)$ by the interval bound. Thus the combined mean is $O((H_*/X)X^{-b})$ for some fixed $b>0$. Translation of the linear phase changes only a constant. All three tests hold, so the mean discrepancy tends to zero, contradicting the retained signed discrepancy. This proves (1).

## Finite version and comparison

For $f=[\tau_1<\infty]$, where $\tau_1$ is the first time at 1, one may replace the tested mark by $[\tau_1\le\lceil8\ln X\rceil]$ in the definition of bad, retaining the same eventual density $p$. Use the same contradiction weight selected by the finite discrepancy and the clock tightness argument of [LATE §2](LATE.md) in addition to [Coarse][C]. Consequently, under the component-density input, a one-sided set of good progressions whose number exceeds $(1+Y/M)X^\eta$ for fixed $\eta>0$ and whose mean missed fraction tends to zero would also imply Collatz. Equivalently one can apply the proof directly to their mixture and use the eventual upper bound on the finite mark. That sufficient direction needs no clock.

For context, [PR 230, Flow][F] gives a different kind of progression result, with individual control when the part outside a fixed prime set is subpower. [PR 248, Typical][T] treats a stronger joint total-variation statistic, in a different size range and with a different exception bound. The elementary count here is tailored to the weaker mark statistic and uses the upstream positive transfer in an essential way.

## An adaptive choice of digits and translation

Here is a different estimate with a stronger choice of the sampled progression, for the structured multiplier laws of [SPARSE](SPARSE.md). All constants $\delta,\lambda,r,d$ there are fixed. Draw only $U_1,\ldots,U_d$ by its sparse rules and form $a=\prod_{i=1}^d U_i$. **After** seeing this tuple, allow any of the following choices.

* Choose any permissible free positions and remaining fixed digits for the factor $U_0$ in [SPARSE §1](SPARSE.md). Its required high and low blocks remain free.
* Choose any translation $s$ keeping $v=aU_0+s$ in $[cX,CX]$ on the resulting support.

Then for every fixed $\tau>0$ there exists $\zeta>0$ such that
$$
  \Pr_{U_1,\ldots,U_d}\left(
      \sup_{\text{permitted choices}}
      |\mathbb E_{U_0} f(aU_0+s)-p|\ge \tau \right)
                         \ll X^{-\zeta}.                           \tag{2}
$$
An empty choice set contributes no exceptional tuple. With [LATE](LATE.md) the same statement holds for the late hit mark against the eventual density, and with [CENTRAL](CENTRAL.md) for the central hit mark against $p\Phi(z)$. No numerical exponent is claimed.

**Proof.** If a power bound fails, pass to an unbounded subsequence on which the exceptional event has probability $X^{-o(1)}$. Select a witnessing choice for each tuple and a common signed discrepancy as in the proof of (1). Condition the multiplier law on that subset, still of probability $X^{-o(1)}$, then sample $U_0$ by the selected rule. Verify [Coarse][C] for the resulting single probability law scaled by $X$.

The interval and binary tests hold **conditionally on every tuple** by the free end blocks and oddness of $a$. There is no loss from normalization here. For a tested interval $J$ and phase $\beta$, take $A=d+4$, $h=H_*/X$ and a dyadic $R\asymp Y_0 h X^{-\kappa}$. The inverse image in $U_0$ has length $O(hY_0)$. Its complete $R$-cells have total mass $O(h)$ and at most two partial cells contribute $O(R/Y_0)=O(hX^{-\kappa})$. The latter bound uses $2\kappa<\lambda$ and the free **upper** bits. Thus for each conditional choice the absolute exponential mean over $J$ is at most
$$
              O\big(h F(\beta a)+hX^{-\kappa}\big),
$$
with the low-digit product $F$ in [SPARSE §3](SPARSE.md). Although the mask and thus $F$ may depend on $a$, the exceptional set there is contained in a **common** set of binary prefixes with few transitions. For every fixed $\sigma>0$ we can choose $\rho>0$ so that $F>X^{-\rho}$ implies membership in this same union of at most $X^\sigma$ intervals of length $1/R$ for all masks.

Use [SPARSE (5)](SPARSE.md) under the original multiplier law, now with $D_i=U_i$ instead of differences and $W_i=Y_i$. Its proof applies verbatim by setting $z=0$ in [SPARSE (4)](SPARSE.md). The hypotheses follow from $|\beta|R\prod_iY_i\gg X^{(A-2)\kappa+o(1)}$ and the scale bounds. For some $b>0$ each exceptional interval is hit with probability $O(X^{-b})$. Take $\sigma<b/2$. Passing to the conditional multiplier law costs only $X^{o(1)}$, so a power saving survives. This proves the oscillatory test, and applying the specified transfer theorem contradicts the signed discrepancy.

**One-sided sufficient condition.** A set of multiplier tuples of probability $X^{-o(1)}$ is now enough. It suffices that one can choose a permitted mask and shift separately for each retained tuple so that the mean missed fraction, averaged over those tuples and their respective final-factor laws, tends to zero by **any finite deadlines**. Indeed the same proof gives eventual hit mean $p+o(1)$ under that conditional law. This forces $p=1$, hence convergence under [ROOTS](ROOTS.md). Finding such choices along unbounded scales remains open. A single retained tuple out of polynomially many does not meet this sufficient condition.

[C]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/primes/COARSE.md
[F]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[T]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/last/TYPICAL.md
