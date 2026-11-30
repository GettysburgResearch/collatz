# Joint parity windows of a root and its square through their physical descent clocks

Let \(T\) denote the one-halving map, \(Q_t(x)\) its odd count, \(L=\log N\) and \(\nu=\log2-\frac12\log3\). Draw \(n\) uniformly from the odd integers or the primes in \((N,2N]\). Fix positive integers \(a,b\). At observation \(j\) take the next \(a\) parity bits of the root starting at \(aj\), and the next \(b\) parity bits of the square starting at \(bj\). This produces one symbol in \(\{0,1\}^{a+b}\). Let \(g\) be a fixed \([0,1]\)-valued test of \(\ell\) consecutive such symbols, \(G_j(n)\) its actual value, and \(\mu\) its mean on iid uniform symbols. Set
\[
                 H_N=\left\lfloor\min\left\{\frac{L}{a\nu},\frac{2L}{b\nu}\right\}\right\rfloor.
\]
**Written result.** For every fixed \(A>0\), outside an \(O_A(L^{-A})\) fraction of these ordinary parameters,
\[
         \max_{0\le h\le H_N}\left|\sum_{j<h}(G_j(n)-\mu)\right|
                          \ll_{A,a,b,\ell}\sqrt{L\log L}.                        \tag{1}
\]
For \(a=1,b=2\) this follows both trajectories to their respective negative-drift terminal clocks in the same sum. In particular the crossed observations of the root parity and the two consecutive square parities have limiting joint frequency \(1/8\) for each of the eight symbols. The two terminal first-passage dates below a suitable fixed power of \(L\), in their respective clock units, differ from this cutoff by \(O_A(\sqrt{L\log L})\), so replacing it by the first of these two random passage dates has the same error. For general \(a,b\) only the earlier of the two deterministic terminal clocks is used.

A second result below permits independent choices of the two starting dates. In particular, with the same stated probability, the segments of the two ordinary paths strictly before their respective first passages below \(L^G\) have **no common state**, for some fixed \(G=G(A)\). Equality of eventual fates remains possible.

**Relation to prior work.** The native joint law for fixed polynomials and their common-date Brownian grade limit are in [Polynomial diagonal](../explorer_b/POLYNOMIAL_DIAGONAL.md). The single quadratic grid, additive-intercept control and polylogarithmic first-passage window used here are in [Prime square descent](../explorer_b/PRIME_SQUARE_DESCENT.md). The [single-date tangent estimate](POWER_ARM_LARGE_DEVIATIONS_AND_TANGENCY.md) works before applying ordinary size restrictions and has a different range. Here a simultaneous real linear and quadratic phase estimate acts on the physically located positive input after each clock has consumed its original binary digits.

## A product grid on the ordinary parameter

For positive reals \(\alpha,\beta\), let
\[
 S=\min\{-\log\alpha,\log(\alpha N),-\log\beta,\log(\beta N^2)\}.
\]
If \(S\) is large and \(1\le R_1,R_2\le e^{S/100}\), then on uniform odd parameters the law
\[
          (\lfloor\alpha n\rfloor\bmod R_1,\ \lfloor\beta n^2\rfloor\bmod R_2)
\]
has total variation distance \(O(e^{-S/12})\) from the product of the two uniform laws.

Indeed, take Fourier heights at most \(K=\lfloor e^{S/8}\rfloor\). At nonzero frequencies \((h_1,h_2)\) the phase on \(n=2v+1\) is
\[
         h_1\alpha (2v+1)/R_1+h_2\beta(2v+1)^2/R_2 .
\]
If \(h_2\ne0\), the usual second-derivative bound on the normalized exponential sum is
\[
       O\left(\sqrt{|h_2|\beta/R_2}
                   +\frac{1}{N\sqrt{|h_2|\beta/R_2}}\right)
                    =O(e^{-7S/16}).
\]
The linear term does not enter its second derivative. If \(h_2=0\), the linear increment has absolute value \(2|h_1|\alpha/R_1=o(1)\). The geometric-series bound is \(O(R_1/(N\alpha))=O(e^{-99S/100})\). The two-dimensional Erdős–Turán–Koksma bound gives rectangle discrepancy \(O(K^{-1}+(1+\log K)^2e^{-7S/16})\). Each grid cell is an axis-parallel rectangle in the two fractional coordinates, and summing over \(R_1R_2\le e^{S/50}\) proves the claimed total variation bound. [Kuipers and Niederreiter, *Uniform Distribution of Sequences*, Chapter 2, multidimensional Erdős–Turán–Koksma inequality](https://web.maths.unsw.edu.au/~josefdick/preprints/KuipersNied_book.pdf) · [Elkies, second-derivative estimate and proof](https://people.math.harvard.edu/~elkies/M259.02/vdc.pdf).

## One-arm controls used at selected dates

For both ordinary arms write \(T^s(x)=3^{Q_s(x)}2^{-s}x+E_s(x)\). For any prescribed log-power exception rate we may use a fixed \(C,D,G_0\) so, until the first passage below \(L^{G_0}\), simultaneously
\[
       |Q_s(x)-s/2|\le C\sqrt{L\log L},\qquad 0\le E_s(x)\le L^D,                 \tag{2}
\]
and the first passage is within \(C\sqrt{L\log L}\) of \(dL/\nu\), for \(x=n^d\), \(d=1,2\). One may increase the barrier to any sufficiently large fixed \(G\); the same clock window follows by the lower height bound and the already proved crossing of the smaller barrier. The input-size relation and the logarithmic errors hold for both octave endpoints.

For the square this is exactly the cited descent proof, including the intermediate intercept bound in its §§2–3. For the root the same proof has initial logarithmic height \(L\). Its only spatial input after the initial native period is easier: if \(S_1=\min(-\log\alpha,\log(\alpha N))\) and \(R\le e^{S_1/32}\), the law of \(\lfloor\alpha n\rfloor\bmod R\) has total variation error \(O(\alpha+R/(\alpha N))\). On the continuous interval of length \(\alpha N\) omit its two partial end periods; for counting odd integers each full unit target interval has preimage count \(1/(2\alpha)+O(1)\). The resulting absolute error, normalized by the parameter count, is as stated, uniformly over any union of residues. The initial native parity estimate for an odd root has domination factor two. The cited translated-offset reset has exactly the same form for both arms. Taking the union for the two arms gives (2), without independence. In addition we may require
\[
               -\log(3^{Q_s(n^d)}2^{-s})\ge c s
                         \quad(s\ge C_A\log L\text{ before the passage})           \tag{3}
\]
for \(c=\nu/2\), outside the same type of exception. Until \(L/4\) ticks use the native Hoeffding tail \(Ce^{-c' s}\) and sum it from \(C_A\log L\), using the at-most-four-root domination for odd squares. After that date the global error in (2) is \(o(s)\).

## Uniform windows on the physically located paths

Choose a desired exception exponent and use (2) with a stronger exponent. Fix any two dates \(s,u\le C_0L\) before their respective passages. At prospective grades \(k,l\), put \(\alpha=3^k/2^s\), \(\beta=3^l/2^u\). On (2) the actual states lie at
\[
       \lfloor\alpha n\rfloor+d_1,\quad \lfloor\beta n^2\rfloor+d_2,
                              \qquad 0\le d_1,d_2\le L^D+1 .                      \tag{4}
\]
For a block of \(r\) macro-observations with these two starting dates, use moduli \(2^{a(r+\ell)},2^{b(r+\ell)}\). When their logarithms are \(\le S/100\), the product grid applies. Under its uniform model each fixed translated pair in (4) has independent fair incoming words. The \(r\) consecutive tests can overlap only within \(\ell-1\) macro-observations. Splitting their starts modulo \(\ell\), Hoeffding and a union bound show that the probability of a discrepancy exceeding \(B\sqrt{r\log L}\) is \(O_{\ell}(L^{-c_\ell B^2})\) for every fixed prefix of at most \(r\) observations (if the threshold exceeds its length the event is empty).

Take a union **on the original parameter space** over all possible clock pairs, grades, integer offsets in (4), block lengths and prefix lengths \(\le C_0L\). There are at most \(L^{O_D(1)}\) choices. Choose \(S\ge C'\log L\) to absorb the product-grid errors and then choose \(B\) large enough. We have proved, outside \(O_A(L^{-A})\), the stated block discrepancy for every admissible choice simultaneously. The true dates or offsets may now be selected after the full parameter and paths are seen. No exceptional estimate has been conditioned on a previous grade or on an eventual fate. The transfer to primes at arbitrary specified log-power savings costs a factor \(O(L)\) by the ordinary prime number theorem, absorbed by increasing the exponent in the integer argument.

For (1) discard at most \(W=C_1\sqrt{L\log L}\) observations at each end, choosing \(C_1\) so that the two trajectories remain before their passages throughout the retained interval by (2). There \(S\ge c_{a,b}\min(j,H_N-j)\) at \((s,u)=(aj,bj)\): each of the two burned logarithms and two remaining logarithmic heights has its linear main term, with error \(O(\sqrt{L\log L})\). Partition this interval into consecutive blocks of length \(\lfloor\delta\min(j,H_N-j)\rfloor\) from their left endpoints, shortening the last one if needed. Fix \(\delta>0\) small enough for the displayed modulus budgets. In the first half the block sizes grow geometrically, in the second they decrease geometrically, up to the possible cut at the midpoint and the final truncation. Their square roots sum to \(O(\sqrt L)\). Summing the uniform prefix discrepancies gives (1), including the partial final block at any prefix. The discarded parts cost \(O(W)\).

## Disjointness before low passage

The coordinator observed the following shorter geometric proof. Suppose \(T^s(n)=T^u(n^2)>L^G\) at dates before both first passages. By (2) this gives
\[
 |\beta n^2-\alpha n|\le L^D,\qquad \beta N^2\gg L^G
\]
for \(G>D+2\), since \(N<n\le2N\). For each pair of dates and grades the allowed parameters thus satisfy \(|\beta n-\alpha|\le L^D/N\), an interval of length \(O(N L^{D-G})\). Each such interval contains at most \(1+O(N L^{D-G})\) integers. There are \(O(L^4)\) possible date and grade quadruples by (2). Choose \(G>D+A+7\) after fixing the one-arm budgets, and multiply the odd-parameter bound by \(O(L)\) in the prime case. This proves disjointness at all early and late pre-passage dates. It uses only the two one-arm controls. The product-grid theorem is needed for the distribution of asynchronous patterns short of exact equality.

The result controls ordinary physical blocks, asynchronous dates and early exact intersections. It does not give a martingale relative to the full past after the parameter bits have been exhausted, a Brownian joint terminal law, or a law of the final pair of small states. In particular, disjoint early paths may enter the same ordinary component at later times.
