# Multiplicative parity after conditioning on a terminal pair

**PROPOSED written corollary.** Use the interval I, terminal
sample $\nu$, and uniform comparison U of [ERASE](ERASE.md),
with its dependencies. A sample here may condition on
any set of terminal pairs $(Q_n(x),T^n x)$ of probability
at least $L^{-D}$, where $n\ge J_*$ and $N=2^L$. Fix an
integer h with $1\le A+h\le C N$, possibly depending on N,
and write $Y=x+h$. With Möbius function $\mu_{\rm M}$
and Liouville function $\lambda$ we have
$$
 \boxed{\displaystyle
    |\mathbb E_\nu\mu_{\rm M}(Y)|+|\mathbb E_\nu\lambda(Y)|
     +\left|\Pr_\nu(Y\text{ squarefree})-\frac6{\pi^2}\right|
                        \ll_{C,D,\epsilon}L^{-1/8+\epsilon}.}     \tag{1}
$$
In particular both signs of the Möbius function occur with
probability $3/\pi^2+O_{C,D,\epsilon}(L^{-1/8+\epsilon})$.

More generally choose $q\le L^K$, $K>0$ fixed and write
$\mathcal E(Y)$ for the multiset of nonzero prime exponents
in Y, **without the prime labels**. The joint law of
$$
        (\mathcal E(Y),\ Y\bmod q)
$$
is within $O_{C,D,K,\epsilon}(L^{-1/8+\epsilon})$ in total
variation of that for $U+h$. This controls any test
of the two factor counts $\omega,\Omega$, divisor count,
squarefreeness and related statistics together. It holds
as well in the first-arrival samples of [HITS](HITS.md)
as explained in [DIVISION](DIVISION.md). For instance
one may test the Liouville sign among starts first
reaching 1 in exactly t steps of which exactly j are
odd, for $|j-t/2|\le C\sqrt{t\log t}$.

The 13 December inspiration for the search was the
odd-valuation step in
[Lichtman's proof over polynomial rings](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf).
Here the cancellation uses the spare prime variable of
ERASE and ordinary prime estimates. There is no deduction
of a two-shift sign law or of an upper bound on the
delayed Collatz bit in this argument.

## Proof

Take $a=1/4$ and $k=1$ in ERASE including the shift version.
Except with probability $O(L^{-1/8+\epsilon})$ under either
sample, Y is at least two and its largest prime p occurs
exactly once. Indeed the proof of ERASE (1) allows us to
omit $Y/p$ outside $\mathcal M$ at this cost, after which
$p<N^{r/2}$ forces $Y\le N^{1-r/2}$, and any repeated
larger prime costs negligibly by the sum of multiples
of its square. Thus $\mathcal E(Y)$ is obtained by adding
one entry 1 to $\mathcal E(Y/p)$, and $Y\bmod q$ is read
from the cofactor and $p\bmod q$. The joint conclusion
follows by data processing. Each quantity in (1) depends
only on $\mathcal E(Y)$.

For clarity the ordinary estimates in (1) require only
the prime input already used. We have
$\sum_{n\le X}\Lambda(n)=X+O(X/\log^2(2X))$ by
[Guth–Maynard, Corollary 1.3](https://arxiv.org/pdf/2405.20552v2)
on short pieces as in [SHORTBV §3](SHORTBV.md), summing
dyadic intervals and using the trivial bound for small
arguments. Since
$\sum_{d\le X}\mu_{\rm M}(d)\lfloor X/d\rfloor=1$,
we have $\sum_{d\le X}\mu_{\rm M}(d)/d=O(1)$.
Use $\mu_{\rm M}(n)\log n=-(\mu_{\rm M}*\Lambda)(n)$
by Möbius inversion to obtain
$$
 \left|\sum_{n\le X}\mu_{\rm M}(n)\log n\right|
         \ll X+ X\sum_{d\le X}\frac1{d\log^2(2X/d)}
         \ll X.
$$
Replacing $\log n$ by $\log X$ costs $O(X)$ by summing
$\log(X/n)$. Thus the ordinary Möbius sum is
$O(X/\log(2X))$. The same holds for Liouville by
$\lambda(n)=\sum_{d^2\mid n}\mu_{\rm M}(n/d^2)$ and
splitting at $d=X^{1/4}$. Finally squarefree counts have
main term $6X/\pi^2$ and error $O(\sqrt X)$ by summing
$\sum_{d^2\mid n}\mu_{\rm M}(d)$ and using
$\zeta(2)=\pi^2/6$. Subtracting endpoints on $I+h$
gives (1).
