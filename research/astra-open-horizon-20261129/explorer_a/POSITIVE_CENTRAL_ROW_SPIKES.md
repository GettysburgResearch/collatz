# Complete ternary rows can be large at positive central-window endpoints

**PROPOSED, source-qualified written proof.** Let \(R_{h,q}(y)\) count binary words of length \(h\), weight \(q\), having \(B_w\equiv 2^h y\pmod{3^q}\), where the shortcut affine convention is \(2^h T^h(x)=3^q x+B_w\). For a positive integer \(y\), these are precisely the positive ordinary inputs reaching \(y\) at that date and grade. Indeed the recovered \(x=(2^h y-B_w)/3^q\) is an integer. Inverting from \(y\) gives an integral, branch-correct history: an inverse even step gives \(2y\), while an integral inverse odd step gives \((2y-1)/3\), odd and positive. Integrality at each intermediate odd division follows from the complete congruence by cancelling one factor of three at a time. Distinct words give distinct inputs. Each satisfies \(x\le2^h y/3^q\). Write \(A_{h,q}=3^{-q}\binom{h}{q}\) for the mean row over all ternary residues.

For even \(h\) and even \(k\le C\sqrt h\) tending to infinity, put
\[
 z=2^{k+1}-1,\qquad y=2\cdot3^k-1,\qquad q=h/2+k+1,\qquad
 X_h=\left\lfloor 2^h3^{-h/2}\right\rfloor.
\]
Then for sufficiently large \(h\) (depending on \(C>0\)),
\[
 R_{h,q}(y)\ \ge\ c_C(3/2)^k A_{h,q}, \qquad
 x\le X_h\ \text{for every counted input}.                          \tag{1}
\]
Thus a polynomial multiple of the mean cannot bound all central rows even with the positive source cutoff \(X_h\) at its median scale and with \(y=\exp(O(\sqrt h))\). Taking \(k\) the nearest permitted even integer to \((\log h)^2\) already gives a superpolynomial violation with a much smaller target.

## The actual prefix bank

Wren's version 3, Theorem 2 and Lemma 3.1, taken with its external joint mixing input (J), imply this uniform statement. For every fixed \(K>0\), all sufficiently large \(b\), every positive odd \(u\) coprime to three, and every integer \(d\) with \(|d-2b|\le K\sqrt b\), the number of positive **odd** inputs having \(b\) accelerated odd steps of total valuation \(d\) to \(u\) is at least
\[
 c_K\,3^{-b}\binom{d-1}{b-1}.                                      \tag{2}
\]
Here \(\pi_b(d)=\binom{d-1}{b-1}2^{-d}\), the joint mass at the target unit is at least \(c_K3^{-b}\pi_b(d)\), and each gap composition on that slice has probability \(2^{-d}\). Its physical inverse provides a distinct ordinary source. The constants are independent of the target, so a growing \(u\) is allowed. The paper's restriction to nonperiodic targets for *summing multiple depths* is unnecessary for (2), which fixes \(b,d\). This is an imported analytic floor, with no local Lean replay of Wren or of (J). [Wren, *A uniform linear lower bound for Collatz predecessor counts, from joint Syracuse atoms at fixed valuation*, v3, Theorem 2 and Lemma 3.1](https://rstation.ai/problems/collatz/papers/10/v3).

Every \(z\) above is a ternary unit because \(k+1\) is odd. Its actual next \(k\) shortcut departures are odd and end at \(y\): \(T^i(z)=2^{k+1-i}3^i-1\) for \(0\le i\le k\). Apply (2) to \(u=z,\ b=q-k,\ d=h-k\), where \(d-2b=-k-2\). Append these \(k\) actual steps to the prefix bank. The resulting ratio to \(A_{h,q}\) is bounded from below by
\[
 c_K\,\frac{q-k}{h-k}\,3^k\,\frac{(q)_k}{(h)_k},
\]
where the parentheses denote falling factorials. Since \(q-k=h/2+1\), each \((q-i)/(h-i)\ge1/2\) for \(0\le i<k\). This proves the first inequality in (1). Since \(y<3^{k+1}=3^{q-h/2}\), the original input bound gives the asserted cutoff for every word, without estimating corrections or switching to another source.

The elementary unrestricted-residue obstruction does not need (2). Fixing the last \(k\) departures odd fixes \(B_w\bmod3^k\). Pigeonholing the remaining residues supplies a row of size at least \(3^{k-q}\binom{h-k}{q-k}\). Equation (1) identifies a small positive target and proves the ordinary cutoff simultaneously; the pigeonhole alone locates neither.

## Importing any actual suffix

Let \(z\) now be a fixed positive odd ternary unit. For any actual length-\(j\) suffix from \(z\) to \(y=T^jz\), write \(s\) for its odd count and \(\lambda=3^s/2^j\). Fix constants in the conditions \(j=O(\sqrt h)\) and \(q-h/2=O(\sqrt h)\), for large even \(h\). The same construction, now with \(d=h-j,\ b=q-s\), gives
\[
 \frac{R_{h,q}(y)}{A_{h,q}}
 \ge c\,3^s\,\frac{q-s}{h-j}
       \frac{(q)_s(h-q)_{j-s}}{(h)_j}
 \gg \lambda .                                                       \tag{3}
\]
Here \(|d-2b|=O(\sqrt h)\), so (2) applies. In the ratio of factorials expose the \(j\) letters successively without replacement. Each specified bit has conditional probability \(1/2+O((j+|q-h/2|)/h)\). The total product is at least \(2^{-j}\exp(-O(j(j+|q-h/2|)/h))\), which proves (3). Constants depend only on the fixed window bounds. Choosing \(q=h/2+\lceil\log_3 y\rceil\) imposes the cutoff \(X_h\), and fits the central window for fixed \(z\) because \(y+1\le(z+1)(3/2)^j\).

On an actual escaping ray, the finite multiplicative correction \(\prod_{i<j,\,T^i z\ {\rm odd}} (1+1/(3T^i z))\) stays bounded in \(j\) by simple-orbit reciprocal packing. Thus \(\lambda\asymp_z y\) there. The construction gives rows of relative size \(\gg_z y\) at the ray's actual targets and eligible \(h\gtrsim j^2\). Their sized inputs and trajectories really pass through the fixed \(z\). It does not establish that any such ray exists, or that its heights exceed every power of \(h\). A uniform polynomial bound restricted to truly escaping forward targets would still be informative for superpolynomially growing rays. Moreover this calculation by itself does not determine the mass at a negative critical-grade quantile or the summed row contribution across a moving grade window. Prior first-upward, barrier-constrained rows have different source predicates. [Simple-path product and packing](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/collision/MARKED_FIBRES.md) · [Barrier-constrained critical rows](https://github.com/GettysburgResearch/collatz/blob/83a740cd/research/astra-global-pursuit-20261128/wild/CRITICAL_ROWS_ON_FINITE_RECORD_RAYS.md).
