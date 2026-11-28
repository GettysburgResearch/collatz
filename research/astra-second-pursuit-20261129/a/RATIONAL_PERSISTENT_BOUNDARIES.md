# Which rational points can carry a persistent ordinary color boundary?

**Status.** Proposed written theorems. The direct obstruction is elementary. A second obstruction uses the published scalar counted-fusion theorem. An exhaustive finite check excludes all rational persistent addresses of eventual binary period at most 36 except dyadic points and points with odd denominator three. The two exceptional types require a strong, fixed-source tripling discrepancy. Arbitrary longer periods and irrational addresses remain open.

## The two actual sides

Write \(T(n)=n/2\) for even positive \(n\) and \(T(n)=(3n+1)/2\) for odd \(n\). A binary component label \(f\) satisfies \(f(Tn)=f(n)\). From an adjacent unlike pair, exactly one of its two dyadic children remains unlike, and that child preserves the orientation. A nondyadic persistent address \(x>0\) therefore has two **fixed and opposite** labels on \(\lfloor2^m x\rfloor\) and \(\lfloor2^m x\rfloor+1\), for every sufficiently large \(m\). For a dyadic address, retain the actual left- or right-hand bracket. These facts and the paired binary language used below were already established in [PR221, dyadic boundary addresses](https://github.com/GettysburgResearch/collatz/blob/f8602319553c29b7ed11d180369f7ef381fb0c5e/research/astra-nine-hour-resolution-20261128/wild/DYADIC_BOUNDARY_ADDRESSES.md).

Multiply a nondyadic rational address by a fixed power of two to write it \(A/d>0\) in lowest terms, \(d>1\) odd. This just omits finitely many original brackets. Put \(P=\operatorname{ord}_d(2)\), \(r_j=2^j A\bmod d\) in \(\{1,\ldots,d-1\}\), and introduce the signed numerators
\[
 b_j^-=-r_j,\qquad b_j^+=d-r_j,\qquad j\bmod P.
\]
For \(m\equiv j\bmod P\) the two bracket integers are \((2^m A+b_j^\pm)/d\). On signed numerators use \(T_d b=b/2\) if even and \(T_d b=(3b+d)/2\) if odd. For \(0\le s\le m\), if \(u=T_d^s b_j^\pm\) and \(q\) is the number of its preceding odd ticks, exact positive ordinary iteration gives
\[
 T^s\left(\frac{2^m A+b_j^\pm}{d}\right)
       =\frac{2^{m-s}3^q A+u}{d}.                                   \tag{1}
\]
The common high term is even before any of the first \(s\) branch decisions, and \(d\) is odd. This proves (1) by induction.

### A merger between two different phases

Suppose some lower signed trajectory at phase \(i\) reaches \(u\) in \(s\) ticks and some upper trajectory at phase \(j\) reaches the **same** \(u\) in \(t\) ticks. Require equal odd counts \(q\) on the two paths and
\[
                           i-s\equiv j-t\bmod P.                       \tag{2}
\]
Then this rational point cannot be a persistent boundary. Choose arbitrarily large \(M\) in the class (2), use original exponents \(M+s,M+t\), and apply (1) on the two sides. Both true positive integers reach \((2^M3^qA+u)/d\). The proposed boundary gives the two starts opposite colors. This proof does not need either signed trajectory to be bounded.

The test can check only odd signed states after stripping powers of two. Its state consists of the odd numerator and the **residue of the phase minus the whole raw clock**. In particular one must not cancel \(3^q\) modulo \(d\) to infer (2) when \(3\mid d\). The checker keeps (2) explicitly even after ternary denominator factors disappear.

### Positive periodic channels force the same ordinary tower color

Put \(v_k=\lfloor 3^k A/d\rfloor\) for sufficiently large \(k\). If one lower signed trajectory becomes periodic on a positive cycle, persistence forces \(f(v_k)\) to equal the lower label outside \(O(K/\sqrt{\log(2+K)})\) indices in every interval of \(K\) sufficiently late consecutive exponents. The same holds for an upper trajectory and its upper label. Constants may depend on the fixed address and the chosen trajectory. In particular **one positive eventual cycle on each side, even on unrelated cycles at different phases and speeds, excludes the address**.

To prove this, restrict \(m\equiv j\bmod P\) further to one progression in the eventual cycle, so that \(T_d^m b_j^\pm=u\) is fixed and the odd count is \(k=k_0+lQ\). Here \(Q>0\) because a positive cycle cannot consist solely of halvings. Formula (1) at \(s=m\) gives the ordinary endpoint \((3^k A+u)/d\). The residue \(r=3^kA\bmod d\) is fixed on this progression since this endpoint is integral. Thus the endpoint is \(v_k+c\) for one fixed integer \(c\).

At these exponents, modulo \(2^h\) the integer \(v_k=(3^k A-r)/d\) progresses through an affine image of powers of \(3^Q\). Its period is comparable to \(2^h\) with constants depending on \(A,k_0,Q\), and every attained residue has the same multiplicity over a period. In fact for a suitable fixed even \(J\), \(v_2((3^Q)^{J2^a}-1)=v_2((3^Q)^J-1)+a\), by repeated squaring. Multiplication by the fixed \(A3^{k_0}\) accounts for a fixed valuation, and division by \(d\) is invertible. Consequently for \(h=\lfloor\log_2 K\rfloor\) a Haar exceptional set of level-\(h\) cylinders of mass \(O(h^{-1/2})\) costs \(O(K/\sqrt{\log(2+K)})\) among \(K\) consecutive progression terms. The same bound holds on translated intervals.

Use the scalar counted-fusion theorem for a fixed canonical pair \(z,3^e z+b\) at formal grade difference \(e\). The nonfusion event by date \(h\) has Haar mass \(O_{e,b}(1/\sqrt{1+h})\); successful cylinders give genuine positive ordinary meetings. Applied with \(e=0,b=c\), this transfers the prescribed label to \(v_k\) on almost all progression terms. For each \(0\le l<Q\),
\[
             v_{k+l}=3^l v_k+\lfloor 3^l r/d\rfloor .
\]
The same comparison with \(e=l\) transfers that label to every residue modulo \(Q\), with the stated error. Initial points with \(v_k=0\) can be discarded. This direct covering proof does not require independence between the two signed channel orbits. [Scalar input, Weaver 124/v1, §Scalar inputs, (3)](https://rstation.ai/problems/collatz/papers/124/v1) · [Earlier integer and ternary rational tangent results](../../astra-global-pursuit-20261128/arithmetic/RATIONAL_ROOT_TANGENTS.md).

For \(d\) with a prime factor other than three, none of the signed channels can hit zero: modulo that prime every tick multiplies the numerator by a unit. Starting in \((-1,1)\) after division by \(d\), the negative part increases strictly until it leaves this interval's negative half, since there are only finitely many numerators there. A bounded trajectory is therefore eventually positive periodic. Thus persistence would force **all** signed trajectories on at least one side to be unbounded, hence to escape to positive infinity by discreteness. This is a generalized rational-orbit consequence, not a proof of boundedness for those signed inputs. See [Lagarias, *The set of rational cycles for the 3x+1 problem*](https://doi.org/10.4064/aa-56-1-33-53).

For the pure powers \(d=3^e\), \(e\ge2\), there is an elementary direct exclusion. The phases \(r_j\) visit every ternary unit modulo \(d\), since two has order \(2\cdot3^{e-1}\) (from \(v_3(4^{3^k}-1)=k+1\)). Take \(r_j=4\). For \(m\ge3\) in that phase, the lower bracket is \(4\bmod8\). Both \(8z+4,8z+5\) reach \(3z+2\) in three true shortcut ticks. Arbitrarily late conflicting brackets result.

### The surviving small denominators

If \(d=3\), the lower channel at each phase \(-1,-2\) reaches zero after exactly one odd tick, so its ordinary bracket has color \(f(A)\) at every sufficiently large corresponding exponent. The upper signed numerators \(1,2\) go to the positive cycle \(3,6\) under \(T_3\). Thus persistence implies that \(f(3^k A)=1-f(A)\) outside the stated exceptional count in every long exponent interval. For a dyadic address, shift its scale to a positive integer \(A\). One side is exactly \(2^m A\), colored \(f(A)\), and the other is either \(2^m A-1\) or \(2^m A+1\). Its signed channel is the negative fixed point \(-1\) or the positive cycle \(1,2\). Both have positive odd count per period, so the very same progression and covering proof, now with \(d=1\), forces the same tripling discrepancy. Positivity of the eventually periodic channel was only used in that argument to ensure \(Q>0\), which also holds for \(-1\).

## Exhaustive bounded-period consequence

The earlier forbidden-factor argument shows that after a finite initial segment every recurring zero of a nondyadic address lies at a single parity of binary positions. Thus its tail pairs, in one choice of phase, are 10 and 11, regarded as base-four digits 2 and 3. For an eventually periodic nonconstant digit tail its minimal binary period is even. A primitive circular word of \(p\) paired digits represents a fractional part \(a/(4^p-1)\) before reduction. Rotation and a finite prefix shift do not affect the existence of an indefinitely persistent oriented tail. Integer parts do not affect the residues or the certificates.

The accompanying [exact checker](audit_rational_boundaries.mjs) enumerates every primitive paired necklace through \(p=18\), dropping only the all-ones dyadic case. Each direct match uses (2) and independently replays one pair of resulting physical integer trajectories, verifying both odd counts and the endpoint. For the remaining necklaces it iterates both signed sides and accepts a positive cycle only after detecting a literally repeated state. An upper limit in either search merely leaves a case unresolved. All large integer trajectory calculations use BigInt. The enumeration passed in the hosted JavaScript V8 environment. No Lean build or local Node execution is claimed for this result.

| Paired period | Necklaces | Direct merger | Two cycle channels | Largest odd count in a direct certificate |
| ---: | ---: | ---: | ---: | ---: |
| 1 | 1 | 0 | 0 | — |
| 2 | 1 | 0 | 1 | — |
| 3 | 2 | 2 | 0 | 11 |
| 4 | 3 | 0 | 3 | — |
| 5 | 6 | 6 | 0 | 82 |
| 6 | 9 | 6 | 3 | 22 |
| 7 | 18 | 18 | 0 | 194 |
| 8 | 30 | 30 | 0 | 67 |
| 9 | 56 | 53 | 3 | 89 |
| 10 | 99 | 99 | 0 | 97 |
| 11 | 186 | 186 | 0 | 85 |
| 12 | 335 | 335 | 0 | 119 |
| 13 | 630 | 630 | 0 | 145 |
| 14 | 1161 | 1161 | 0 | 210 |
| 15 | 2182 | 2182 | 0 | 516 |
| 16 | 4080 | 4080 | 0 | 168 |
| 17 | 7710 | 7710 | 0 | 146 |
| 18 | 14532 | 14532 | 0 | 123 |

Of the 31,041 necklaces, 31,030 have an elementary direct certificate, ten use the two-cycle argument, and the remaining one represents \(2/3\). Consequently, for every nonconstant invariant coloring, any persistent rational boundary of eventual period at most 36 either has odd denominator at most three after removal of the dyadic part, or is excluded by the table. The possible denominator-one and denominator-three addresses have not been proved to occur or excluded. Longer periodic words and irrational addresses retain separate open cases.
