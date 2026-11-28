# Exact irrationality exponents of characteristic Collatz addresses

For a \(p\)-adic irrational \(\zeta\), define \(\mu_p(\zeta)\) to be the limsup of \(v_p(\zeta-r)/\log_p H(r)\) over rationals \(r\) of reduced height \(H(r)\to\infty\). For the explicitly shifted backward critical address \(Y_*\) in [MECHANICAL_TERNARY_HEIGHT.md](MECHANICAL_TERNARY_HEIGHT.md), with \(q_n\) the convergent denominators of \(\log_2 3\),
\[
                   \mu_3(Y_*)=1+\limsup_n q_{n+1}/q_n.                \tag{1}
\]
There is a forward counterpart. For any irrational \(0<\alpha\le\log_3 2\), put \(c_\alpha(i)=\lfloor(i+2)\alpha\rfloor-\lfloor(i+1)\alpha\rfloor\), \(i\ge0\), and let \(\Phi\) map a binary parity sequence to the 2-adic shortcut input realizing it. Now taking \(q_n\) for \(\alpha\),
\[
                 \mu_2(\Phi(c_\alpha))=1+\limsup_n q_{n+1}/q_n.       \tag{2}
\]
The exponent is unchanged on finitely prepending symbols or shifting the sequence. Both formulas allow \(+\infty\); no assumption about the partial quotients of \(\log_2 3\) or its reciprocal is used.

For (2), De Jesús's [*Transcendence of the \(3x+1\) conjugacy map on Sturmian words*, v2, Theorems 1.2, 6.1, 7.3](https://hexagonmath.org/2611.00108v2) already implies the entire forward equality (2). The initial-critical-exponent lower bound covers every slope here, and Theorem 6.1 handles unbounded partial quotients. In the bounded case Theorem 7.3 gives every upper exponent strictly greater than \(\max(1+\Lambda,1+\Lambda/\lambda)=1+\Lambda\), where \(\Lambda=\limsup q_{n+1}/q_n\) and \(\lambda>1\). His \(\omega_1^{(2)}\) convention subtracts one from the exponent used here. Our determinant proof describes every non-periodic-shadow rational at the exponent-two threshold and gives the backward ternary counterpart (1). Forward transcendence is also prior. The positive integer approximant bounds for arbitrary critical intercepts in Weaver 84 concern a different class of approximants.

## A determinant test between consecutive scales

Suppose a \(p\)-adic unit or integer \(\zeta\) has rational approximants \(R_n\) with
\[
 \log_p H(R_n)=q_n+O(\log(2+q_n)),\qquad
 v_p(\zeta-R_n)=q_n+q_{n+1}+O(1),                                   \tag{3}
\]
for an increasing unbounded integer sequence \(q_n\). If \(r\) is any rational of large height \(H\) distinct from every \(R_n\), then
\[
                  v_p(\zeta-r)\le2\log_p H+O(\log(2+\log H)).          \tag{4}
\]
Indeed put \(h=\log_p H\) and take the last \(q_n\le h+C\log(2+h)\) for a sufficiently large fixed \(C\). The next \(q_{n+1}\) exceeds that threshold. Thus \(v_p(\zeta-R_n)>\log_p(2H H(R_n))\). For a distinct rational \(r\), the numerator of the reduced cross difference with \(R_n\) before cancellation is a nonzero integer of absolute size at most \(2HH(R_n)\). Its valuation bounds \(v_p(r-R_n)\) from above, including when a denominator is divisible by \(p\). The ultrametric inequality now gives \(v_p(\zeta-r)=v_p(R_n-r)\le h+q_n+O(\log(2+q_n))\), proving (4).

Both sequences below have \(1+\limsup q_{n+1}/q_n\ge1+\varphi>2\) by the convergent recurrence. The approximants have unbounded height and hence include infinitely many distinct rationals. A rational \(\zeta\) has \(v_p(\zeta-r)\le\log_p H(r)+O_\zeta(1)\) for all \(r\ne\zeta\), so (3) also excludes rationality. For those \(R_n\) themselves the limsup in the exponent is precisely \(1+\limsup q_{n+1}/q_n\); (4) covers every remaining rational.

## Backward ternary address

Keep the signed floor/ceiling approximants \(R_n=a/b\) in (3) of the [first mechanical note](MECHANICAL_TERNARY_HEIGHT.md). The first difference of their cumulative clocks with the actual mechanical clocks occurs at \(i=q_n+q_{n+1}\). In fact the Farey mediant of these consecutive convergents lies strictly between \(p_n/q_n\) and the limiting irrational: the latter is the ratio \((p_n+t p_{n+1})/(q_n+tq_{n+1})\) with complete quotient \(t>1\). At that first difference the two rounded exponents differ by exactly one; \((q_n+q_{n+1})|\gamma-p_n/q_n|<1/q_n+1/q_{n+1}<1\) eventually. Thus the differing summands in \(Y_*-R_n\) have nonzero leading difference modulo three after cancelling \(3^{i-1}\); subsequent summands vanish modulo \(3^i\). This proves the exact valuation \(q_n+q_{n+1}-1\).

The fraction \(a/b\) there is reduced. Its numerator is the period numerator of the odd-gap word given by the successive differences of the chosen floors or ceilings of \(i p_n/q_n\), in reversed order for its forward coding. The raw parity period has length \(p_n\) and \(q_n\) ones, and is a primitive balanced rotation: its odd positions are \(p_n-F_i\), \(1\le i\le q_n\), and counting these positions on any interval gives a mechanical word of slope \(q_n/p_n\). Its reduced denominator is exactly \(|2^{p_n}-3^{q_n}|\) by the balanced-cycle gcd in [Weaver 84, Section 8](https://rstation.ai/problems/collatz/papers/84), valid for both signs by the rotation argument in [the signed note](FIXED_DENOMINATOR_MECHANICAL_BLOCKS.md). The extra denominator factor \(2^d\) is also coprime to \(a\), whose last summand alone is odd. Thus \(H(R_n)\asymp q_n3^{q_n}\) by the real size estimates of that first note. This proves (3) and (1).

## Forward binary address

For a convergent \(p/q\) of \(\alpha\), define \(G_i=\lfloor ip/q\rfloor\) if \(p/q<\alpha\), and \(G_i=\lceil ip/q\rceil-1\) if \(p/q>\alpha\), using \(i\ge1\). The rational comparison sequence \(G_{i+2}-G_{i+1}\), \(i\ge0\), is periodic of period \(q\), with \(p\) ones and primitive balanced period \(w\). The same Farey interval and mediant show \(G_i=\lfloor i\alpha\rfloor\) for \(1\le i<q+q'\), and a difference of exactly one at \(i=q+q'\). The longest common binary prefix with \(c_\alpha\) has length \(q+q'-2\). At all indices including multiples of \(q\) the side-dependent rounding is material. This is the characteristic-word depth already used in the cited forward work, here recovered directly for both sides.

The unique rational point \(R_n=\Phi(w^\infty)\) has numerator \(B_w\) and signed denominator \(2^q-3^p\), where \(T_w(x)=(3^p x+B_w)/2^q\). Its fraction is reduced by the same primitive balanced-cycle gcd. The binary parity code is an isometry: equality of \(k\) initial parity bits is equivalent to congruence modulo \(2^k\), by induction on the affine odd-slope lift. Hence \(v_2(\Phi(c_\alpha)-R_n)=q+q'-2\).

If \(\alpha<\log_3 2\), the absolute denominator is \(\asymp_\alpha 2^q\) for large \(q\). The real intercept \(B_w/2^q\) is bounded in terms of \(\alpha\): a suffix of length \(l\) has at most \(l\alpha+2\) ones by balance and the convergent error, so all its gains are bounded by \(9(3^\alpha/2)^l\). Sum the individual odd affine increments multiplied by their subsequent gains. This gives \(\log_2 H(R_n)=q+O_\alpha(1)\). If \(\alpha=\log_3 2\), every suffix's gain is bounded above and below by absolute positive constants by the same discrepancy. Each odd step contributes half its suffix gain to the real terminal intercept, so \(B_w\asymp p2^q\asymp q2^q\); the denominator is \(O(2^q)\). Thus (3) holds also at resonance. Formula (2) follows. Finite shifts and prepends apply a fixed invertible affine map with rational coefficients to the 2-adic starting point. Such a map changes the logarithmic heights and valuations by \(O(1)\) in both directions, preserving the exponent.

The signed backward estimate and the forward estimate restrict characteristic slopes and intercepts as stated. An arbitrary ordinary escaping orbit need not have a mechanical word.
