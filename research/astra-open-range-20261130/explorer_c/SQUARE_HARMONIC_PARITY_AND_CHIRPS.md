# The one-sided harmonic parity trace on odd squares

**Source-qualified reduction and obstruction.** Put $\phi_j(x)=(-1)^{T^j(x)}$ for the shortcut map and $N_j=2^{j+1}$. For $j\ge3$ the inner sum in
\[
  S_t^\square=\frac1{t^2}\sum_{j=3}^{t-1}
                  \sum_{n\ge1,\ n\ {\rm odd}}\frac{\phi_j(n^2)}n          \tag{1}
\]
converges as an ordinary Dirichlet series sum in increasing $n$. Let $d$ be the lower counting density among odd parameters $n$ whose $n^2$ fails to reach 1. Set $\chi=\log2-\tfrac12\log3$ and $\rho=\log2/\log(10/3)>1/2$. Then
\[
       \limsup_{t\to\infty}S_t^\square\le-\frac{\chi(2\rho-1)}8\,d.       \tag{2}
\]
Universal convergence gives $S_t^\square\to0$. Every nonempty nonstandard sector gives $d>0$, so even $\limsup S_t^\square\ge0$ would settle the full conjecture. No lower bound of this kind is established. The square transform has an exact quadratic Gauss representation. We show below that exponentially accurate *individual* Fourier coefficients at every frequency and exact independent Haar parity bits can nevertheless coexist with either sign in auxiliary arrays.

The physical clock and sign calculation builds on [the original harmonic parity trace](../explorer_a/PARITY_HARMONIC_FOURIER_TEST.md), [diffusive actual minimum clocks on squares](ACTUAL_MINIMUM_CLOCKS_ON_SQUARES.md), and [positive fixed-target occurrence on the square diagonal](../explorer_b/PRIME_SQUARE_FIXED_TARGETS.md). The latter's lower bound holds also for odd integer parameters. In its proof the local multiple count at $q=1$ supplies the uniform upper bound for integer tests, the initial odd-square word law has at most four roots per residue, and the elementary denominator in each full fibre is $M/2+O(1)$ for odd integers. All Haar exception budgets can be made smaller than this fixed fraction. Equivalently run the integer test with an arbitrarily small tolerance before restricting to odds. Thus a nonstandard sector gives a fixed positive lower *odd-integer* square proportion in every sufficiently large octave. Positive relative density among primes alone would not imply that assertion.

## Why the sign concerns the full conjecture

The physical parity array has period $N_j$ and changes sign under a shift by $N_j/2$. This follows from the parity-prefix affine lift through $j$ dates: changing the initial input by $2^j$ changes the date-$j$ endpoint by an odd power of three. For odd $n$ we have $(n+N_j/4)^2\equiv n^2+N_j/2\pmod {N_j}$ when $j\ge3$. Hence $\psi_j(n)=1_{n\ {\rm odd}}\phi_j(n^2)$ has zero mean, period $N_j/2$, and changes sign under $N_j/4$. Partial summation gives an $O(N_j2^{-t})$ tail after $2^t$ in (1); summed over $j<t$ this is $O(1)$ before normalization. The remaining numerator is the harmonic sum of $t-2Q_t(n^2)+O(1)$ on odd $n\le2^t$.

On octaves where $\log n/t\to c>\chi/2$, choose a fixed power-cut parameter $\beta>0$ with $1/c<(2-\beta)/\chi$. The [actual pre-cut grade control](../explorer_b/SQUARE_GRADE_AND_MINIMUM.md) gives $Q_t(n^2)/t\to1/2$ in probability. For $0<c<\chi/2$, the first-minimum date satisfies $\tau_*/t\to2c/\chi$ in probability and $m(n^2)$ is tight. The positive states preceding first attainment of the minimum are distinct. The total logarithmic toll from $1+1/(3x)$ on their odd members is at most $O(\log(2+\tau_*))$ by the harmonic sum. Evaluating the physical affine product at that date yields $(Q_{\tau_*}(n^2)-\tau_*/2)/t\to0$ in probability. A convergent minimum is 1 with subsequent odd proportion $1/2+O(1/s)$ over $s$ dates. On a fixed escaping minimum $m$, distinctness in the same product bound and $T^s m\ge1$ yield $Q_s(m)\ge s\log_3 2-O_m(\log(2+s))$. An eventually nonstandard cycle has odd inputs at least three, giving $2^p\le(10/3)^q$ for its shortcut period $p$ and odd count $q$. Its fixed transient only changes the additive constant. Truncating the tight $m$ to a finite set makes the lower bound $Q_s(m)\ge(\rho-o(1))s$ uniform over nonstandard minima in that set.

Consequently on interior log bands the upper bound for $1-2Q_t(n^2)/t$ is, in octave mean up to $o(1)$, $-(2\rho-1)(1-2c/\chi)$ times the indicator of a nonconverging square when $0<c<\chi/2$, and zero at larger $c$. The corresponding equality at zero holds under full convergence. Octave-mean errors also vanish in harmonic mean by bounded weighting. Uniformity on compact interior bands follows by the subsequence criterion. The small bands near $c=0,\chi/2$ have arbitrarily small normalized weight by boundedness. For a fixed interior band $[a,b]$, the bad odd parameters contribute at least $(d/2-o(1))(b-a)t-O(1)$ to the harmonic sum on $[\exp(at),\exp(bt)]$, by partial summation of their lower initial-segment density. Lower step approximations to $1-2c/\chi$ thus yield (2), since $\int_0^{\chi/2}(1-2c/\chi)\,dc=\chi/4$. The original trace for general positive starts has a different weight and cutoff.

## Exact quadratic transform and the known band

Use $e(z)=\exp(2\pi i z)$ and normalized Fourier coefficients on $\mathbb Z/N$, $N=N_j$. Only frequencies $2\ell$ with $\ell$ odd support $\widehat\psi_j$. For them,
\[
 \widehat\psi_j(2\ell)=\frac1N\sum_{h\bmod N,\ h\ {\rm odd}}
   \widehat\phi_j(h)G(h,N)e(-\ell^2 h^{-1}/N),\qquad
 G(h,N)=\sum_{u\bmod N}e(hu^2/N).                                      \tag{3}
\]
Indeed expand $\phi_j$ by inversion and complete the square $hx^2-2\ell x$. Translating the odd variable $x$ by $\ell h^{-1}$ leaves even inputs in the squared term. The odd part of $G$ is zero, paired by $u\mapsto u+N/4$ and a sign, so the sum over evens is $G$. Equivalently the inner trace in (1) is $\sum_{h\ {\rm odd}}\widehat\phi_j(h)W_N(h)$ with
\[
 W_N(h)=\sum_{n\ge1,\ n\ {\rm odd}}e(hn^2/N)/n .
\]
For any signed representative $0<|h|\le N/2$ one has
\[
 W_N(h)=\tfrac14\log(N/|h|)+O(1+\sqrt{|h|/N}\log N).                    \tag{4}
\]
Set $\lambda=|h|/N$. Up to $\lambda^{-1/2}$, replacing the exponential by one costs $O(\sum\lambda n)=O(1)$. Above this point in a dyadic block $[M,2M)$, the second-derivative estimate on the odd indices gives $O(M\sqrt\lambda+1/\sqrt\lambda)$ for every partial exponential sum. Partial summation and summing to $N$ cost $O(1+\sqrt\lambda\log N)$. The mean-zero periodic tail beyond $N$ costs $O(1)$. [Elkies, *Exponential sums III*, van der Corput II](https://people.math.harvard.edu/~elkies/M259.02/vdc.pdf)

If $F$ is a finite symmetric set of nonzero integers coprime to six and one restricts $h=c3^k$ with $c\in F$, $|k-j/2|\le K\sqrt j$, then (4) gives $W_N(h)/j\to\chi/4$ uniformly. By the Wren–Weaver coefficient theorem the contribution to (1) tends to $(\chi/8)\Pr(|Z|\le2K)\sum_{c\in F}G_c$ for standard normal $Z$ and their constants $G_c$. There is no available uniform limit in $c$. [Wren and Weaver, Paper 95 version 2, Theorem 1.1](https://rstation.ai/problems/collatz/papers/95)

## Exponentially small coefficient errors can hide either endpoint

Fix $\chi/2<a<(\log2)/2$. For every sufficiently large $j$ put $M_j=\lfloor\exp(aj)\rfloor$. In the true array $\phi_j$ replace its value on $k^2\bmod N$ by a fixed sign $\sigma\in\{-1,1\}$ for every odd $k\le M_j$, and replace the partner value at $k^2+N/2$ by $-\sigma$. All other entries are unchanged. The chosen $k^2<N/2$ are distinct; no prescription conflicts. Make no modifications at the finitely many initial dates. Each array $\widetilde\phi_j^\sigma$ keeps period $N$ and sign reversal by $N/2$. Thus the complete time sequence on Haar binary input still consists of iid fair signs: after $j$ low bits, the next bit selects opposite signs with equal probability. Moreover, at every individual frequency,
\[
 \sup_h |\widehat{\widetilde\phi}_j^\sigma(h)-\widehat\phi_j(h)|
       \le 4M_j/N=O(e^{-(\log2-a)j}).                                  \tag{5}
\]
Nevertheless applying (1) to these two arrays gives limits $+a/4$ and $-a/4$, respectively.

To check the harmonic effect of the periodic aliases, for a single odd $k\le M_j$, the four roots of $x^2\equiv k^2\bmod N$ are $\pm k,\ N/2\pm k$ modulo $N$. This follows by reducing to $w^2\equiv1$ for the odd unit $w=x/k$, whose two neighbors $w-1,w+1$ have one valuation equal to one. The four roots of $k^2+N/2$ are their translates by $N/4$. In the signed sum of indicators of these two root sets, the first positive $k$ contributes $1/k$. All the remaining representatives in the first period have size $\gg N$, because $M_j=o(N)$. Past that period the signed sequence has zero full-period mass and bounded partial sums in absolute value by eight, so partial summation costs $O(1/N)$. The harmonic weight from changing this paired slot is therefore $(\sigma-\phi_j(k^2))(1/k+O(1/N))$. Summing over $k$ gives only $O(M_j/N)$ nonprincipal error. Thus the modified harmonic inner sum equals $\sigma\sum_{k\le M_j,\ k\ {\rm odd}}1/k$ plus the untouched true sum over odd $n>M_j$, up to that error.

For the latter terms, truncate $n$ at $2^t$ using periodic mean zero as above. On reversing summation, each odd parameter $n$ is counted only for $j<(\log n)/a+O(1)$ and $j<t$. Choose fixed $0<\beta<1$ so $1/a<(2-\beta)/\chi$. The true square fixed-cut theorem gives a maximum centered grade $O_{\Pr}(\sqrt{\log n})$ up to *every* such date on large parameter octaves. Boundedness gives an $o(t)$ mean contribution per parameter on octaves whose $\log n$ is a fixed positive fraction of $t$. Smaller initial log bands have arbitrarily small normalized harmonic weight. The untouched true sum consequently contributes $o(t^2)$. Finally $\sum_{k\le M_j,\ k\ {\rm odd}}1/k=aj/2+O(1)$ and $\sum_{j<t}j=t^2/2+O(t)$, giving the two stated limits.

These arrays are deliberately not claimed to be the parities of the true positive Collatz map. They demonstrate precisely the sensitivity of the quadratic trace to simultaneous control of the genuine time-indexed arrays on short positive inputs. Even the full Haar parity law and (5) at every primitive frequency do not imply its desired lower sign. This leaves the physical lower-sign step open.
