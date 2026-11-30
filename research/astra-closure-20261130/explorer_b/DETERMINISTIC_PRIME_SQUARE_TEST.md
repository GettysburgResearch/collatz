# A deterministic prime-square test using two observed integer heights

**Written theorem, conditional only on the explicitly listed prior mathematical inputs. Full convergence remains open.** Use the shortcut map $T(n)=n/2$ on evens and $T(n)=(3n+1)/2$ on odds. Let $M_h(n)=\min_{0\le t\le h}T^t(n)$, and let $b(p)=\lfloor\log_2p\rfloor+1$. For a prime $p$ compute exactly
\[
 i_p=M_{5b(p)}(p),\qquad j_p=M_{10b(p)}(p^2).
\]
Write $F(P)$ for the proportion of primes $P<p\le2P$ with $1<i_p$ and $j_p\le i_p$. Then
\[
 \text{every positive ordinary integer reaches one}
 \quad\Longleftrightarrow\quad \liminf_{P\to\infty}F(P)=0. \tag{1}
\]
Both cutoffs are fixed by the input. A prime can pass with both trajectories still above one. For example $p=167$ gives $i_p=5,j_p=91$. The test also passes whenever $i_p=1$, irrespective of the square. The comparison $i_p<j_p$ is sufficient on the rest of the sample; the stronger $i_p^2\le j_p$ would work too. The proof of (1) uses the actual integer minima and requires no four-thirds residue bound or external finite height record.

The same equivalence holds for the PR226 earliest-record clock test $D\le3/2$ with **exactly these two horizons**. That version retains its prior external four-thirds input. PR226 originally allowed an arbitrarily extended root simulation. Both deterministic versions use at most $15b(p)$ shortcut updates, each on an integer with $O(b(p))$ bits by the elementary one-step upper bound $T(n)\le2n$.

## The two independent mathematical inputs

1. Under uniform prime sampling in an octave, the ordinary global minimum $m(p)$ is tight and its first arrival date satisfies
   \[
   \tau(p)=\mu\log P+O_{\Pr}(\sqrt{\log P}),\qquad
   \mu=[\log 2-\tfrac12\log 3]^{-1}.
   \tag{2}
   \]
   This is already in [PR225, ordinary and prime postminimum grades, marginal estimates](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_b/ORDINARY_POSTMINIMUM_GRADE.md). It uses the imported ordinary clock theorem as qualified there.
2. On every sequence of prime octaves, after passing to an entrywise convergent subsequence, the pairs of **true** ordinary minima $(i,j)=(m(p),m(p^2))$ for which both first minimum dates are at most the floor horizons $5b(p),10b(p)$ support a probability flow with identical marginal $\pi$, the ordinary global-minimum law. Here support means that each positive flow edge has a positive *physical limiting prime frequency* with these two dates and these two minima. If an ordinary nonconverger exists, $\pi$ assigns positive mass to some $i>1$. See [PR226, finite-clock masked support](https://github.com/GettysburgResearch/collatz/blob/659b2cd58306ef98ba78571a73402f7da55d4107/research/astra-unbounded-20261130/explorer_b/FINITE_CLOCK_CERTIFICATES_ON_PRIMES_AND_SQUARES.md) and [PR226, stationarity and the ordinary nonstandard mass input](https://github.com/GettysburgResearch/collatz/blob/659b2cd58306ef98ba78571a73402f7da55d4107/research/astra-unbounded-20261130/explorer_b/EXACT_PRIME_SQUARE_MINIMUM_CYCLES.md). The four-thirds estimate in the subsequent clock-ratio step of the former manuscript is unnecessary to use its support statement.

For clarity, there is no deduction of (2) by restricting an ordinary limit directly to the primes. Let $h=\lfloor c\log P\rfloor$ with fixed $c>0$ and $c\log2<1/4$. For an independent displacement $1\le v\le P^\delta$ chosen uniformly, the shifted integer $p+v$ has density bounded by $C_\delta$ relative to uniform counting on a fixed enlarged octave. Indeed each possible shifted value accounts for at most $O(P^\delta/\log(P^\delta))$ primes by Brun–Titchmarsh; divide by the number of displacements and of sampled primes. For each fixed displacement, the failure of counted fusion by date $h$ occupies $O(\sqrt{(1+\log(2+v))/h})$ of the binary residues. Applying Brun–Titchmarsh modulo $2^h$ costs a fixed bounded factor on these residues. Thus the prime-side fusion failure is $O(\sqrt{\delta/c})+o(1)$, before conditioning on the later minimum. All states of both prefixes are $>P^{1/2}$ by the halving bound. When the shifted minimum is below a fixed $K$, successful common-date fusion therefore preserves its exact value and first date. Given a probability tolerance, first choose $\delta$ to price the fusion failure, then use ordinary tightness with the fixed domination $C_\delta$ to choose $K$ and the centered time width. This yields (2). It does not assert a prime limiting Gaussian law.

## Proof of (1)

If all positive integers reach one, $m(p)=1$ for every prime. Since $5/\log2>\mu$, (2) gives $\Pr(i_p=1)=1-o(1)$. Hence $F(P)\to0$ without any assumption on square times.

Conversely, suppose a nonconverger exists and take octaves along which $F(P)\to0$. The flow in input 2 has a positive vertex above one. Every positive vertex lies on a finite positive directed cycle: otherwise the vertices reachable from its successors form a forward-closed set excluding the original vertex, with strictly positive incoming and zero outgoing flow across its cut. Choose a largest vertex $i$ on such a cycle and let $j$ be its next vertex. Then $1<i$ and $j\le i$, even if the cycle also visits one. On a positive limiting physical proportion, both true first minima have been reached by the test dates. At these primes the two observed values equal $i,j$, certifying failure. This contradicts the selected octaves. In particular a counterexample gives a fixed positive lower bound on $F(P)$ for all sufficiently large octaves.

For the deterministic $D$ version, reaching one on the root by its floor gives $H_1=p3^{k_1}2^{-t_1}\le1$ at its earliest observed minimum. At the square's earliest observed minimum the prior finite simple-path residue estimate gives $H_2>3/4$, including whenever that minimum is one. Thus $D=H_1^2/H_2<4/3$ on all but $o(1)$ primes under full convergence. The prior bad-edge proof gives $D>27/16$ on the positive physical edge above, at the specified floor dates. These establish the fixed-pair equivalence at threshold $3/2$.

## Calendar flexibility

For the integer-height test replace the root floor by any integer $h_1(p)$ with
\[
 \frac{h_1(p)-\mu\log p}{\sqrt{\log p}}\longrightarrow+\infty.
\]
The prime marginal law makes missing the true root minimum an $o(1)$ loss in the *whole physical octave*, so discarding this loss after obtaining a fixed positive edge is legitimate. The same argument applies to the $D$ test. The square floor can be increased arbitrarily. It can also be lowered to $\lceil 2\mu\log p-A\sqrt{\log p}\rceil$ for any **fixed** $A>0$ by importing the timed support statement in the closing addendum of input 2. In that case the positive edge constant may depend on $A$. The deterministic-horizon refinement supplies no uniform lower bound when $A$ grows.

## Verification and first open inequality

[FixedClock.lean](FixedClock.lean) defines the shortcut map and inclusive running minimum, checks positivity and one-step monotonicity, verifies the numerical obstruction and the stronger square-height comparison, and kernel-evaluates the example $167$. This local arithmetic module does not formalize either analytic input or (1). The unresolved step is an estimate giving $F(P)\to0$ on at least one unbounded sequence of octaves. The omitted four-thirds bound has only been removed from the integer-height test.
