# Physical rectangles in the positive carry monoid

Write \(C(n)\) for the finite dual carry word in [the finite code](DUAL_FINITE_CARRY_CODE.md), in low-to-high order, and let \(H_w\) be the product of the horizontal letters of a word \(w\). Use the positive monoid of [the tile presentation](CARRIER_TILE_SYNCHRONIZATION.md), with affine action \(H_u(x)=2x+u\) and \(V_d(x)=(2x-d)/3\). Stérin and Woods previously embedded binary-ternary base conversion in a different Collatz quasi-cellular automaton. The result here concerns the positive presentation for the redundant carry code. [Stérin and Woods](https://arxiv.org/abs/2007.06979)

The concurrent PR222 charged-bridge argument also uses persistence of nonintegrality under the affine letters and gives a finite acceptance test for arbitrary rational-base words. The rectangle below uses a complete dual carry word and requires every residual vertical digit to vanish. [PR222 charged bridges](https://github.com/GettysburgResearch/collatz/blob/00e8330700e200e0b77ca9bd456d70944dba802d/research/astra-global-pursuit-20261128/dynamics/FINITE_CHARGED_BRIDGES.md)

Let \(P\) be a word in \(V_1,H_0\), read chronologically as proposed odd and even shortcut departures. Let \(r,h\) count its two types. For every positive integer \(n\), the following statements are equivalent.

1. The proposed departures occur from \(n\).
2. For some \(W\ge\max(h,|C(n)|)\) and some horizontal word \(u\) of length \(W-h\), the positive monoid satisfies
   \[
      P H_u = H_{C(n)} H_0^{W-|C(n)|} V_0^r .                 \tag{1}
   \]
3. For some word and width as in the second assertion, the two sides of (1) have the same affine realization.

For an actual trajectory with endpoint \(y\), take \(u=C(y)\) and \(W=h+|C(y)|\). Any larger width works after padding \(u\) with high zeros.

To prove (1) in the monoid, start with the terminal word and prepend the inverse letters backwards. An even departure uses the literal identity \(C(x)=0\,C(x/2)\). At an odd departure the one-column identity carries the complete successor word to the present word padded with high zeros, with one residual \(V_0\). The local equation \(V_0H_0=H_0V_0\) permits any further padding. There is enough space at each step because \(h_j+|C(T^j n)|\) never decreases. An even departure subtracts one from its length and adds an even letter, and an odd departure increases the length by zero or one. Thus the procedure yields (1). The affine implication is immediate.

Conversely evaluate both affine maps at zero. This gives \(P(y)=n\), where \(y\) is the nonnegative integer represented by \(u\). Inverting \(P\) computes \(y\) by the proposed sequence of maps \(x/2\) and \((3x+1)/2\). If an intermediate value first fails to be an integer, its reduced denominator is a positive power of two. Each later proposed step increases that denominator by a factor two, since multiplying the odd numerator by one or three and adding either zero or the old denominator keeps the result odd. This contradicts integrality of \(y\). Each step therefore has the prescribed parity, and positivity follows from \(n>0\).

The physical width records a global condition. Put \(W_j=h_j+|C(T^j n)|\) and let \(r_j\) count odd departures by time \(j\). Then \(r_j-W_j\) is nondecreasing, with a unit increment precisely at an odd departure whose dual length stays fixed. Along the cycle through one every odd step increases dual length, so this expression stays bounded throughout its basin. Along an escaping orbit the homogeneous corrected height gives
\[
       r_j-W_j=(1-\log_2(3/2))r_j+O_n(1).
\]
Indeed \(|C(x)|=\log_2 x+O(1)\) and \(\log_2 T^j n=\log_2 H(n)+r_j\log_2(3/2)-h_j+o(1)\). Any other positive cycle also has \(r>h\) per lap, because every odd-step ratio is strictly below two and the product of all step ratios is one. Thus boundedness of the excess on every positive source is equivalent to convergence to one. This is the dual width counterpart of the earlier [rational-base front criterion](RATIONAL_BASE_CARRY_FRONT.md). The finite rectangle equivalence alone supplies no infinite width bound.

The [exact finite replay](check_physical_tile_rectangles.py) normalizes both boundaries on physical prefixes and compares affine integrality with all proposed parity words in its stated finite range.
