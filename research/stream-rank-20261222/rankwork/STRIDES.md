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

[C]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/primes/COARSE.md
[F]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md
[T]: https://github.com/GettysburgResearch/collatz/blob/b352f7e78bb61331ebe6f831968a3d899f47403c/research/complexity-20261220/last/TYPICAL.md
