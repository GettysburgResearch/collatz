# A product and its two factors cannot all have sparse odd departures

**Status.** Proposed uniform theorem with an elementary proof. For every odd pair, all three terms are the actual starts of their own forward shortcut orbits. The pair can change arbitrarily with the horizon. The assertion requires no smooth-law hypothesis, primality, shared minimum, or agreement of clocks.

Use the shortcut map \(T(x)=x/2\) for even \(x\), \(T(x)=(3x+1)/2\) for odd \(x\). At the raw horizon \(t\ge1\) let \(a,b,c\) count the odd departures at dates \(0,\ldots,t-1\) respectively from \(x,y,xy\). The parameters \(x,y\) may be arbitrary odd positive ordinary integers, or arbitrary odd 2-adic integers. Then
\[
 t\le (c+ab)\left(\max(c,a+b)\log_2 3+\log_2(c+ab)\right). \tag{1}
\]
In particular \(\max(a,b,c)\gg t^{1/3}\) uniformly. For every odd \(p\) this gives \(\max(Q_p(t),Q_{p^2}(t))\gg t^{1/3}\). The unequal-count version can be stronger. If both factors have at most \(K\) odd departures by \(t\), their product has at least \(c_K\sqrt t\) for all sufficiently large \(t\).

## Proof

For odd departure dates \(d_1<\cdots<d_k<t\) from a start \(v\), the finite correction
\[
 S_v(t)=\sum_{j=1}^k 2^{d_j}/3^j
\]
obeys \(v+S_v(t)=2^t T^t(v)/3^k\) and thus \(S_v(t)\equiv-v\pmod {2^t}\). Termwise induction in the affine shortcut maps proves the identity, including on the 2-adic domain.

Write \(A=S_x(t)\), \(B=S_y(t)\), \(C=S_{xy}(t)\). Multiplication of the congruences gives
\[
 C+AB\equiv 0\pmod {2^t}. \tag{2}
\]
Put \(D=\max(c,a+b)\) and \(J=c+ab\). The strictly positive integer
\[
 N=3^D(C+AB)
\]
is divisible by \(2^t\). Its displayed expansion has exactly \(J\) terms with multiplicity. Each is of the shape \(c_i2^{e_i}\), where \(1\le c_i\le3^D\) and \(e_i\ge0\). Since the starts are odd, some exponent equals zero.

List the distinct exponent positions less than \(t\) as \(0=e'_1<\cdots<e'_r\) and put \(e'_{r+1}=t\). For each \(i\), the sum of the terms with exponent at most \(e'_i\) is a positive integer divisible by \(2^{e'_{i+1}}\). Subtracting the higher terms from \(N\) proves the divisibility even when the expansion contains repeated exponents or terms at dates greater than \(t\). Its upper bound is \(J3^D2^{e'_i}\). Hence
\[
 e'_{i+1}-e'_i\le D\log_2 3+\log_2 J.
\]
Sum over the \(r\le J\) gaps to prove (1). Since \(a,b,c\ge1\), its right-hand side is \(O(\max(a,b,c)^3)\). If \(a,b\le K\), it is \(O_K(c^2)\).

The positive expansion matters. In the two-shifted-square eliminant the product of the two corrections has a negative coefficient, permitting exact disappearance of a whole group of lower terms. The [shifted-grid argument](SPARSE_ODD_DEPARTURES_IN_A_SHIFTED_PRODUCT_GRID.md) handles that problem separately and gives logarithmic growth even when the factors themselves are unobserved.

## A linear lower bound when the two factor counts are bounded

There is a sharper unequal-count consequence. Uniformly for all odd inputs,
\[
 c\ge \frac{t}{2ab}-O\big((a+b)^2+\log(2ab)\big). \tag{3}
\]
In particular, both factors having at most \(K\) odd steps forces their product to have at least \(t/(2K^2)-O_K(1)\) at the same horizon.

To see this, keep the \(ab\) positive terms of \(AB\) alone. List their distinct exponents below \(t\) as \(0=e_1<\cdots<e_r\), and put \(e_{r+1}=t\). The partial sum \(V_i\) over terms at exponents at most \(e_i\) is a positive rational with denominator dividing \(3^d\), \(d=a+b\), and \(V_i\le ab\,2^{e_i}\). It obeys \(V_i\equiv xy\pmod{2^{e_{i+1}}}\), so through \(s=e_{i+1}\) it has exactly the product's first \(s\) parity bits. This follows either by the shortcut recurrence or its binary parity bijection.

For any positive rational \(V\) of denominator dividing \(3^d\), its orbit stays at least \(3^{-d}\). Each odd step reduces the power in its reduced denominator by one when this power is positive. After at most \(d\) odd departures it is an ordinary positive integer. In \(2^sT^s(V)/V\) each odd step contributes \(3+1/T^j(V)\), bounded by \(3+3^d\) while the denominator is nontrivial and by 4 thereafter. Thus
\[
 s\le\log_2 V+d\log_2 3+d\log_2(3+3^d)+2Q_V(s).
\]
Substitute \(V_i\), use \(Q_{V_i}(s)\le c\), sum \(s-e_i\) over the \(r\le ab\) gaps, and rearrange. This proves (3). Its linear dependence on \(t\) for bounded factor counts is uniform even if the two factor parameters change with every horizon.

## Consequences and scope

* If an odd parameter \(x\) and an odd parameter \(y\) have only finitely many odd departures on their complete 2-adic orbits, then their product has at least a positive fraction of odd departures through raw date \(t\). Each finite-odd start is a strictly negative rational in the binary field, so its product with another such start is a positive rational. Inequality (1) supplies a uniform finite-horizon strengthening even for varying parameters.
* For a family of odd factors, at any date \(t\) the factors with exceptionally small counts force large counts simultaneously on *every* one of their pair products, including their squares. For instance, for large \(t\), two factors with counts \(o(t^{1/3})\) have product count \(\omega(t^{1/3})\). This little-o assertion concerns a sequence of horizons and factors and follows directly on substituting the counts into (1).
* True counted-fusion constructions for the factors and their pair products remain compatible with (1). They supply their own native grades. A contradiction would require an independent upper bound that puts the three counts below the right scale at a common raw observation date. No such bound for an arbitrary escaping component is known here.

The proof is finite and uses no external Diophantine theorem. [Exact arithmetic replay](check_product_grade_obstructions.py).
