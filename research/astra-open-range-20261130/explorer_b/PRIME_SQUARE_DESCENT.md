# Prime squares reach polylogarithmic height at their negative-drift clock

**PROPOSED written theorem.** Let \(T(x)=x/2\) at even inputs and \(T(x)=(3x+1)/2\) at odd inputs. Write \(Q_t(x)\) for its odd count in the first \(t\) steps and
\[
              \nu=\log 2-\tfrac12\log3,\qquad L=\log N.
\]
For every \(A>0\) there are constants \(G,C\) such that all but an \(O_A(L^{-A})\) fraction of the primes \(N<p\le2N\) satisfy the following. The first shortcut date \(s_*\) at which \(T^{s_*}(p^2)\le L^G\) is finite and
\[
   |s_*-2L/\nu|\le C\sqrt{L\log L},\qquad
   \max_{0\le t\le s_*}
   \big|\log T^t(p^2)-(2\log p-\nu t)\big|
                      \le C\sqrt{L\log L}.                             \tag{1}
\]
The same conclusions hold when sampling all integers \(N<n\le2N\). In particular the true first crossing below the parameter \(p\) is at \(L/\nu+O_A(\sqrt{L\log L})\) with the same exception rate. These are genuine repeated prime factors and actual positive trajectories. The height \(L^G\) grows. Neither a fixed-target visit nor a square-sufficiency assertion follows.

The proof uses elementary Collatz coding, the classical real second-derivative estimate, the Erdős–Turán discrepancy inequality and elementary prime counting. It needs no hypothesis on zeros of \(L\)-functions and no all-integer minimum theorem. Previous work here gives native-time square-word laws in [Polynomial diagonal](POLYNOMIAL_DIAGONAL.md). [PR224, near-equal prime predecessors](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/NEAR_EQUAL_PRIME_PREDECESSORS.md) treats two distinct primes and reaches fixed first landings for that different population. The terminal bound here exploits that the square's slope times the large real parameter remains a quadratic polynomial after the scalar grade has been fixed.

## 1. A quadratic residue estimate with a moving real coefficient

Let \(n\) be uniform on the odd integers in \((N,2N]\). For a real \(\alpha>0\) put
\[
                 S=\min\{-\log\alpha,\log(\alpha N^2)\}.
\]
For an integer \(R\ge1\) with \(\log R\le S/32\) and sufficiently large \(S\), the distribution of \(\lfloor\alpha n^2\rfloor\bmod R\) has total variation distance at most \(C e^{-S/8}\) from uniform. All constants here are absolute.

Indeed write \(n=2v+1\). At harmonic \(1\le j\le J=\lfloor e^{S/4}\rfloor\), the phase \(j\alpha(2v+1)^2/R\) has constant second derivative \(8j\alpha/R\). On the parameter interval of length comparable to \(N\), the normalized van der Corput estimate is
\[
 \ll\sqrt{j\alpha/R}+\frac1{N\sqrt{j\alpha/R}}.
\]
The two terms are \(O(e^{-3S/8})\) and \(O(e^{-31S/64})\), respectively. Erdős–Turán therefore gives interval discrepancy \(O((1+S)e^{-S/4})\) for the fractional parts of \(\alpha n^2/R\). Each residue occupies one interval of length \(1/R\). Summing over all \(R\) proves the claim. The source need not run through a whole period of any binary modulus. [Elkies, *Exponential sums III*, van der Corput II](https://people.math.harvard.edu/~elkies/M259.02/vdc.pdf)

## 2. Compressing every possible integer intercept before reading fresh bits

For a raw parity prefix of length \(j\), write its action on the starting integer \(z\) as
\[
                 T^jz=A_jz+E_j,\qquad A_j=3^{Q_j(z)}/2^j,\quad E_0=0.
\]
For a new bit \(b\) the update is \(E_{j+1}=(3^bE_j+b)/2\), so \(0\le E_j\le(3/2)^j-1\). On a uniformly random \(h\)-bit source its first \(h\) parities are independent fair bits, by the parity bijection. Consequently \(\mathbb E E_j=j/4\) for \(j\le h\), since \(\mathbb E(3^b/2)=1\).

Fix \(\theta=.99\). For every large integer \(K\), put \(m=\lceil\log_2(K+1)\rceil\). On **every** integer interval \([r,r+K]\) with \(r\ge0\), there are at most \(K^\theta\) different pairs
\[
                      (Q_m(r+d),T^m(r+d)),\qquad 0\le d\le K.        \tag{2}
\]
For this auxiliary finite count set \(T(0)=0\). Each binary residue modulo \(2^m\) occurs at most once in the interval. The number having grade \(g>3m/5\) is \(O(2^{H_2(3/5)m})\), with \(H_2\) binary entropy. For every other grade the output lies in an interval of length at most \(3^{3m/5}K/2^m+(3/2)^m\), by the displayed affine identity. Add over \(m+1\) grades. Both \(H_2(3/5)\) and \((3/5)\log_2 3\) are less than \(.98\). This proves (2). This elementary compression is related to the sharper translated-interval estimates of Garcia–Tal, Leen and Weaver. The short burn of \(\lceil\log_2(K+1)\rceil\) is retained here. [Weaver 28/v3, Theorems 1 and A and earlier-work discussion](https://rstation.ai/problems/collatz/papers/28/v3)

We use (2) to handle an adaptively selected physical offset. Take \(K=\lceil L^D\rceil\), where \(D\) is a sufficiently large fixed constant to be chosen below. Suppose a current cut at date \(s\), of grade \(k\), has
\[
          \alpha=3^k/2^s,\quad z=\lfloor\alpha n^2\rfloor,\qquad
          T^s(n^2)=z+d,\quad 0\le E_s\le K/2,\quad 0\le d\le K .
                                                                         \tag{3}
\]
The last bound follows from integrality. Consider a block of \(h=m+h'\) steps, \(h\ll L\). Under a uniform model for \(z\bmod2^h\), first reveal \(r=z\bmod2^m\). For \(z=r+2^m w\), all the candidate states after \(m\) ticks have the form
\[
              T^m(z+d)=3^g w+b,\qquad (g,b)=(Q_m(r+d),T^m(r+d)).
\]
There are at most \(K^\theta\) such pairs for the revealed \(r\). For each one, the suffix starts from a uniform residue modulo \(2^{h'}\), conditional on \(r\), because its coefficient \(3^g\) is odd. The same upper bits serve every candidate. A union bound suffices.

For each suffix let \(q_j,e_j\) be its own prefix grades and additive intercepts, \(0\le j\le h'\). Hoeffding's inequality and the preceding first moment bound give, uniformly in \(r\),
\[
 \Pr\!\left\{\text{some candidate and } j\le h'\text{ has }
       |q_j-j/2|>B\sqrt{j\log L}\ \text{or }e_j>K/4\right\}
   \ll K^\theta\{h L^{-2B^2}+h^2/K\}.                                 \tag{4}
\]
The \(j=0\) condition is empty. Take \(D\) so that \(D(1-\theta)>A+12\), increasing \(A\) at the start whenever a later extra logarithmic saving is wanted. Then choose \(B\) large relative to \(D,A\). Equation (4) is \(O_A(L^{-A-6})\) even after allowing \(h\le C_0 L\) for any fixed \(C_0\). Section 1 transfers this entire exceptional event as one subset of \(z\bmod2^h\), at an extra cost \(O(e^{-S/8})\). In particular this step does not condition a discrepancy estimate on the actual previous grade, offset, or membership in an orbit component.

On the retained event the *old* intercept grows to at most \(K^2\) by the end of the burn, since \((3/2)^m(K/2+1)\le K^2\) for large \(K\). Its multiplier over a suffix prefix \(j\) is at most
\[
                  \exp[-\nu j+B(\log3)\sqrt{j\log L}].
\]
This is at most \(L^{C_B}\) for every \(j\) by completing the square. For \(h'\ge C_{B,D}\log L\) its terminal value times \(K^2\) is at most one. Thus \(E_{s+h}\le1+K/4\le K/2\), resetting exactly the same budget. At every intermediate date \(E_{s+j}\le L^{C_1}\) for a fixed \(C_1=C_1(B,D)\). The new grade departs from half elapsed block length by at most \(m+B\sqrt{h\log L}\), uniformly over all prefixes, including the burn. Compression in (2) matters at this point. A union over \(K\) independent candidate names against the \(1/K\) intercept tail in (4) would not reset a fixed budget on successively smaller scales.

## 3. Cut schedule and the actual first crossing

Begin with \(h_0=\lfloor L/4\rfloor\) ticks. The law of \(n^2\bmod2^{h_0}\) for odd \(n\) is bounded by an absolute constant times uniform. Each attainable odd square has at most four odd roots modulo \(2^{h_0}\), and \(2^{h_0}=o(N)\). The same word estimates, with one candidate and no burn, show failure probability \(O_A(L^{-A-5})\) for the maximum grade error \(B\sqrt{j\log L}\) and the intercept budget \(K/2\) at all \(j\le h_0\), increasing \(B,D\) if needed. At this first cut,
\[
       \log(\alpha N^2)=2L-\nu h_0+O(\sqrt{L\log L}).
\]

Write \(V=2L+\log\alpha\), so \(S=\min(2L-V,V)\). Set \(\eta=1/64\). Stop at a cut with \(V\le J_0\log L\). Otherwise take \(h=\lfloor\eta S\rfloor\), where \(J_0\) is a sufficiently large fixed constant after \(D,B,C_1\). Along the retained evolution, \(S\gg L\) at the first cut. At subsequent cuts with \(V\ge L\), \(S\) is at least a fixed multiple of \(L\) because \(V\) decreases. For \(V<L\) one has \(S=V\). In particular \(h\log2\le S/32\), \(h'\ge C_{B,D}\log L\), and \(e^{-S/8}\le L^{-A-6}\) throughout, upon increasing \(J_0\).

The cut error in grade, \(m+B\sqrt{h\log L}\), is at most \(\nu h/(2\log3)\) after the same choice of \(J_0\). Hence each \(V\) drop is between \(\nu h/2\) and \(3\nu h/2\). This verifies the claimed cut properties inductively, places all cuts before \(C_0 L\) for an absolute sufficiently large \(C_0\), and forces a stopping cut. There are \(O(1)\) cuts while \(V\ge L\). In the remaining regime \(V\) falls geometrically, so there are \(O(\log L)\) cuts and the sum of all \(\sqrt h\) is \(O(\sqrt L)\). The terminal \(V\) is still positive. During any one block \(V\) can fall at most \(h\log2\), even before any probabilistic bound is used.

For formal treatment of the adaptive choices, form the exceptional sets from §2 for all integer pairs \(0\le k\le s\le C_0L\) with valid \(S,h,h'\) and \(S\ge J_0\log L\), using the deterministic \(h=h(s,k)\). Take their union before following any actual history. During the initial macroscopic regime \(S\gg L\) also satisfies this threshold. This contributes only \(O_A(L^{-A-3})\) in total. Outside that set every stage applies with its true grade and offset. Summation of the prefix estimates gives, through the stopping cut \(s_f\),
\[
     \max_{t\le s_f}|Q_t(n^2)-t/2|
         \ll_A\sqrt{L\log L}+O_A((\log L)^2)\ll_A\sqrt{L\log L}.       \tag{5}
\]
Throughout, \(\alpha_t n^2=n^23^{Q_t}/2^t\) is at least one, and \(0\le E_t\le L^{C_1}\) (also for the initial block after enlarging \(C_1\)). The ratio of \(T^t(n^2)\) to its linear term therefore has logarithm \(O_A(\log L)\). This proves the height assertion through \(s_f\). At \(s_f\), \(T^{s_f}(n^2)\le4e^V+K/2\le L^G\) for any sufficiently large fixed \(G>\max(J_0,D)+1\). The last cut has \(0\le V\le J_0\log L\), and (5) puts it within the clock error of \(2L/\nu\). The height lower estimate before it shows the same error for the **first** passage below \(L^G\). Applying the upper and lower height estimates around \(L/\nu\) gives the asserted first crossing below the parameter. All estimates concern actual integer iterates at every integer date.

The prime version follows from the odd-parameter exceptional count, starting with exponent \(A+2\), and the lower bound \(\gg N/\log N\) for the number of primes in the octave. For even parameters write \(n=2^v u\) with \(u\) odd. Discard \(v>(A+3)\log_2 L\) at cost \(O(L^{-A-2})\). The remaining \(u\)-octaves have \(\log(N/2^v)=L+O_A(\log L)\), and their bad counts sum geometrically with their lengths. The initial \(2v\) halvings of \(n^2\) add \(O_A(\log L)\) to the clock and height errors and keep these states large. For a common larger exponent \(G\) the uniform height estimate also supplies the same lower bound on the first crossing time. This gives (1) on the full integer sample.

## 4. A fixed-target boundary

Already at any fixed later cut with typical remaining height \(N^\beta,\ 0<\beta<1\), the map \(n\mapsto\lfloor\alpha n^2\rfloor\) for a *specified* candidate grade has point masses \(O(1/Y)\) on \([Y,4Y+1]\), \(Y=\alpha N^2\asymp N^{\beta+o(1)}\). This follows from monotonicity and its derivative of order \(Y/N\). A power tail in the ordinary minimum can therefore absorb the polynomial-in-\(L\) list of candidate grades and intercepts at this one cut, giving a second proof of a polylogarithmic minimum without a passage clock. The source-qualified [Nashida minimum tail and exact external verification scope](../coordinator/EXTERNAL_MINIMUM_VALUE_MOMENT.md) has the requisite exponent. The preceding adaptive proof supplies the clock directly.

For a fixed target with a positive, nonunit hitting density, the same unrestricted union of candidates does not identify its frequency. The actual grade and offset select one candidate using the square's previous trajectory. No independence between that selector and a target label has been used or proved. In particular (1) does not show that the basin of a given ordinary state contains a prime square.
