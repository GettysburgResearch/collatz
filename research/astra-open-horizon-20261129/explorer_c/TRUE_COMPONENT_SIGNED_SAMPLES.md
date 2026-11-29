# Signed Gibbs samples inside a prescribed ordinary precursor cone

Fix a positive odd ternary unit \(b\), and let its precursor cone consist of the ordinary positive shortcut sources that reach \(b\). Give \(b\) a terminal corrected height \(H(b)>0\), and transport it homogeneously back along each **first-hit** path. Put \(F(n)=n/H(n)\). The choices include \(H(b)=b\) for the stopped correction, and the actual infinite \(H(b)\) when \(b\) belongs to a hypothetical escaping component. In the latter case this construction gives exactly the component's original height at every precursor.

**Source-qualified written theorem.** In each such fixed ordinary cone, all signed log-periodic probabilities for any fixed negative cycle can be realized by finite sets of its actual precursors, at one temperature per stage, using their weights \(n^{-p}F(n)^q\) normalized on the sets. If an ordinary escaping component exists, its genuine infinite product therefore realizes all those probabilities on selected samples inside every one of its odd unit precursor cones. For a single discrete phase, sources of size singly exponential in the number of shadowed signed laps suffice, in all conductors simultaneously as specified below.

The single-orbit calculation uses bounded-clock ordinary progression routing. The many-phase statement uses the synchronization proved earlier for the target one. Section 3 evaluates the full fixed-cone normalization. [Logarithmic routing estimate at PR215, pin 4f33ecc2de6f0ccf605a68c28da5abea0348e47b](https://github.com/GettysburgResearch/collatz/blob/4f33ecc2de6f0ccf605a68c28da5abea0348e47b/research/astra-nine-hour-20261128/machinery/ARITHMETIC_PROGRESSION_FLOOR.md) · [Full-conductor realization](ALL_CONDUCTOR_SIGNED_STRESS.md) · [Synchronization and quadrature](SYNCHRONIZED_SIGNED_GIBBS.md)

## 1. Exact terminal-factor cancellation and logarithmic lap depth

Fix a negative odd root \(a\) on a signed cycle of raw period \(s\), odd count \(j\), and multiplier \(D=3^j/2^s>1\). Given \(k\) and a conductor \(M\) coprime to six with \(\log(2M)=O(k)\), apply the PR215 positive routing theorem directly to target \(b\) and the class \(a\bmod N\), where \(N=3^{(j+1)k}M\). This gives a positive odd \(t\equiv a\bmod N\) reaching \(b\) in \(O(k)\) raw clocks, and \(t\le b\exp(O(k))\) since each inverse shortcut grows by at most two. As \(a<0\), its least positive representative is \(N+a\) for large \(k\). In particular \(t-a\ge N\).

Set \(P=D^{-k}(t-a)\). It is a positive integer divisible by \(2^{sk+1}3^k M\). Fix finitely many pairs \((x,u)\) with \(x\) a signed ancestor of \(a\), path multiplier \(\lambda_x\), and \(u\in\mathbb Z\). Put \(R=D^u/\lambda_x\). For large \(k\) the respective positive integers
\[
           n=x+RP,\qquad H(n)=R D^{-k}H(t)                             \tag{1}
\]
follow the indicated finite path to \(a+D^uP\), then \(k-u\) laps ending at \(t\), then its path to \(b\). The first two portions avoid the fixed \(b\). The signed states are bounded on the finite configuration and the cycle, while partial-lap displacements are bounded below by a fixed positive multiple of \(P\). Parity, integrality and the indicated multiples follow from the binary and ternary factors of \(P\), as in the [two-place construction, §4](GIBBS_REAL_STRESS_AND_SIGN.md). Stop the chosen route from \(t\) on its first hit of \(b\).

For \(p>1\) and every \(q>0\) the identity is
\[
 n^{-p} F(n)^q
  =\left(\frac{H(t)}{t-a}\right)^{-q}
      n^{-p}\left(1+\frac{x}{RP}\right)^q.                            \tag{2}
\]
The front factor is identical at every site in this phase copy. At \(q=cP\), the remaining quantity times \(q^p\) converges to \(v^p e^{xv}\), where \(v=c/R\), and \(q/n\to v\). The normalized finite weights therefore converge to the discrete signed orbit probabilities, with no bound required on \(H(t)-t\). Finite truncation and exhaustion give the whole discrete phase. The size and valuation bounds give \(\log n=\Theta(k)\) on each fixed finite set, with constants allowed to depend on \(b\) and the sites. Binary and ternary matching depths are both \(\gg\log n\), even after the fixed ratios \(R\). Every prescribed prime-to-six \(M\le\exp(O(k))\) divides \(n-x\). For simultaneous agreement at every modulus up to \(c_0 k\), take the prime-to-six part of the lcm up to \(c_0 k\). These are actual shadow lengths proportional to the logarithm of the positive starts. The front factor in (2) matters when comparing to a normalization outside the sample.

## 2. Synchronizing phases with the genuine correction

Choose \(e_0\) so that \(y_0=(2^{e_0}b-1)/3>0\) is odd and a ternary unit. The correct parity of \(e_0\) makes the numerator divisible by three, and two of the three same-parity classes modulo six avoid nine. Route \(x_0\equiv a\bmod M3^c\) to \(y_0\) with one fixed valuation word \(V\), \(c=1+v_3(\operatorname{ord}_M2)\); use order one at \(M=1\). Write the word as \(F_V(t)=At+\beta\), \(A=3^h/2^{s_V}\). At prescribed precision \(K\), take a sufficiently large exponent satisfying
\[
 e\equiv e_0\bmod\operatorname{ord}_M2,\qquad
 2^e b\equiv 3 F_V(a)+1\bmod 3^{h+K+1}.
\]
The second congruence is soluble since \(b\) is a ternary unit, and compatible with the first since \(F_V(a)\equiv y_0\bmod3^{h+c}\). No inversion of \(b\) modulo \(M\) occurs. The allowed exponents form nested progressions with the same periods as in the earlier synchronization proof.

Taking \(y_e=(2^e b-1)/3\) and \(t=A^{-1}(y_e-\beta)\) gives the required \(t\equiv a\bmod M3^K\). It follows \(V\) to \(y_e\), then takes one odd step and halvings to \(b\). The lifted proper prefix and \(y_e\) exceed \(b\) for large \(e\). The successive halving values preceding the final \(b\) do too. Write
\[
 C=\frac{b}{3A},\quad B=-A^{-1}(\beta+1/3)-a,\quad
 t-a=C2^e+B,\qquad H(t)=C2^e\,H(b)/b.                                \tag{3}
\]
Choose \(K_i=(j+1)k_i\) and synchronize the \(e_i,k_i\) for the fundamental seeds \(s_i\in[1,D)\) as in the earlier paper. Formula (3) has the required displacement form \(P_i=D^{-k_i}(C2^{e_i}+B)\). In (2) each front factor, divided by the same \(F(b)^q\), is
\[
        \left(1+\frac{B}{C2^{e_i}}\right)^q.
\]
Here \(q/P_i\simeq s_i\) is bounded above and below. Thus the log of this displayed factor is \(O_D(|B|D^{-k_i})\) after making the exponents sufficiently large. At each stage choose the common minimum lap count large after fixing \(M,V,B\). The factor converges to one uniformly on the chosen finite set. The individual true weights multiplied by the common \(q^p F(b)^{-q}\) therefore converge to the desired \(v^pe^{xv}\), and their relative normalization removes that common factor. Finite-seed quadrature and uniform summability over \(x,u\) now give every finite nonzero log-periodic signed law, including the continuous gamma law, just as in the earlier synchronization theorem. The sites all lie in the prescribed \(b\)-cone. The single-exponential source-size estimate in §1 applies to the single-phase construction.

## 3. The full fixed cone has an explicit large-temperature law

The full cone partition function has the uniform estimate
\[
 \sum_{n\to b} n^{-p} F(n)^q
    =F(b)^q\left[\frac{b^{-p}}{1-2^{-p}}+O_p(q^{1-p})\right],
       \qquad q\ge1.                                                    \tag{4}
\]
Each \(2^r b\), \(r\ge0\), first hits \(b\) along pure halvings, with \(F(2^rb)=F(b)\). Every other first-hit path has an odd departure at some \(m\le n\), since before that departure there are only halvings. The ratio \(F(n)/F(b)\) then contains the factor \((1+1/(3m))^{-1}\le e^{-1/(4n)}\), with every other factor at most one. Summing over all positive \(n\) gives the absolute error \(O_p(q^{1-p})\) by dyadic shells or integral comparison. Thus at fixed \(b\) the full cone, conditioned on its support, converges in total variation to the dyadic ladder weighted proportionally to \(2^{-pr}\). This holds uniformly in relative error whenever \(b^p q^{1-p}\to0\). If \(b\) is in an escaping component, \(F(b)<1\). That entire fixed cone has exponentially vanishing share of its full-component Gibbs law. Indeed the full denominator is at least the contribution of one fixed further source with \(F>F(b)\), since \(F\to1\) on the forward tail. A moving cone or an unrestricted lower-mass estimate would be needed to turn a selected signed sample into a conclusion about the original ensemble. These formulas are written deductions from the cited routing result.
