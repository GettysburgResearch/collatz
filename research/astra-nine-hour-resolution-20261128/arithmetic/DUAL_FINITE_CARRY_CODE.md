# The dual carry word and its moving leading digit

**Written results.** The carry stream at an earlier cut gives a continuous choice of a redundant binary representation on the full 2-adic integers. Ordinary nonnegative integers have finite support in this code. On an odd shortcut step, one vertical column of the rational-base transducer maps the next state's carry word back to the present state's word. Reading the finite end of that column constrains which leading digits can follow each other. The resulting constraint applies at every positive state. Its long-time event budget remains open.

## A finite-precision code

Use least-significant-first order for every digit stream. The three-state table and identity (1) in [the preceding paper](RATIONAL_BASE_CARRY_FRONT.md) define the carry word \(C(a)=(c_j)_{j\ge0}\) for \(a\ge1\), by reading the outgoing carry at the initial cut on the \(j\)-th subsequent explicitly even step. Put \(C(0)=0^\infty\). For \(a>0\),
\[
 a=\sum_j2^jc_j,\qquad
 \ell(a):=1+\max\{j:c_j\ne0\}\in
 \{\lfloor\log_2a\rfloor,\lfloor\log_2a\rfloor+1\}.
 \tag{1}
\]
In particular, \(\ell(1)=1\).

**Finite-prefix lemma.** The first \(m\) digits of \(C(a)\) are determined by \(a\bmod2^{m(m+1)/2}\).

Consider the current low suffix \(w\) generated since the cut, with \(h\ge1\) digits still requested. Read the next shortcut parities until either the first even step or \(h\) consecutive odd steps. In the former case append the \(k<h\) low 1s, transduce the suffix starting from carry 0, record its outgoing carry, and recurse with \(h-1\). In the latter case a new block of \(h\) consecutive 1s lies below \(w\). A row of the table leaves every 1 of this block except possibly its lowest unaltered, because digit 1 resets the outgoing carry to 1 and input 1 with carry 1 writes 1. Later appends occur below the block. Induction shows that the incoming carry to \(w\) is 1 on each of the next \(h\) even rows. Thus these \(h\) outputs can be computed at once by transducing \(w\) successively with incoming carry 1. This branch needs no future parity beyond the observed \(h\) odd steps. The total number of parities read is at most \(\sum_{i=1}^m i\). A shortcut parity prefix of length \(K\) is determined by the initial residue modulo \(2^K\), by induction using the two affine branches. This proves the lemma.

By density and compatibility the lemma defines a continuous map \(C:\mathbb Z_2\to\{0,1,2\}^{\mathbb N}\). The continuous 2-adic digit sum \(\sum_j2^jc_j\) is a left inverse by (1) and density, so \(C\) is a homeomorphism onto its compact image. Moreover
\[
\begin{array}{ll}
 C(z)\text{ eventually }0 &\Longleftrightarrow z\text{ is an ordinary nonnegative integer},\\
 C(z)\text{ eventually }1\text{ or eventually }2
     &\Longleftrightarrow z\text{ is an ordinary negative integer}.
\end{array}
\tag{2}
\]
For the second line, normalize any redundant digits to standard binary \(b_j\) by \(\epsilon_0=0\), \(c_j+\epsilon_j=b_j+2\epsilon_{j+1}\), with \(\epsilon_j\in\{0,1\}\). When \(b_j=1\) forever, carry 0 forces \(c_j=1\) and remains 0. Carry 1 stays 1 with \(c_j=2\) until possibly dropping to 0 with \(c_j=0\). Conversely an eventually constant stream represents an ordinary integer by geometric summation, and nonnegative integers have finite codes by (1). The first line follows directly from finiteness of the integer sum and (1).

## A single column transports the entire word

For even \(a\), \(C(a)=0\,C(a/2)\). For odd \(a\), write \(a'=(3a+1)/2\), \(u=C(a')\), \(c=C(a)\). Start a trit column at \(d_0=1\). At row \(j\) run the preceding table with incoming carry \(u_j\) and trit \(d_j\). The table writes the next trit \(d_{j+1}\) and outgoing carry \(c_j\), so in particular
\[
 d_j+3c_j=2u_j+2d_{j+1}.
 \tag{3}
\]
The initial odd step appends exactly this column below the old prefix. All later odd steps append below that column. The other generated low columns at an even row give exactly the carry at the cut \(a'\), by definition. This proves the assertion for all positive odd \(a\). The rule extends to odd \(a\in\mathbb Z_2\) one finite output prefix at a time by continuity.

One consequence for odd inputs is that neither \(001\) nor \(221\) occurs as a consecutive factor of \(C(a)\) in the stated low-to-high order. Indeed \(c_j=1\) precisely when \(d_j=1\). At any row with \(c_j\) even and \(d_{j+1}\) even, the table gives \(d_{j+1}=c_j\). If two consecutive even carries agree, a check of the row with input \(d_{j+1}=c_j=c_{j+1}\) then gives an even \(d_{j+2}\). Leading low zeroes added by even departures need separate consideration for \(001\).

## What changes at the high end

For positive odd \(a\), let \(L=\ell(a)\), \(L'=\ell(a')\), and let the top digit mean the digit at \(L-1\) or \(L'-1\). At row \(L'\) the evolving trit must be zero. Indeed all later incoming carries vanish. If the trit there were 1 or 2, it would alternate between 1 and 2 forever under incoming 0, producing infinitely many outgoing 1s, contrary to (1). Thus \(L\le L'\). Rows \(L,L+1,\ldots\) have outgoing carry 0, so \(d_L\) is 0 or 2. If it is 0, then outgoing 0 requires incoming 0 and keeps the trit zero. If it is 2, then to give successive outgoing 0s the incoming carry at \(L\) must be 1 and the trit becomes zero. Hence \(L'\in\{L,L+1\}\).

If \(L'=L\), row \(L-1\) has \(d_L=0\) and both carries nonzero. Its only table entry is \(u_{L-1}=2,c_{L-1}=1,d_{L-1}=1\). If \(L'=L+1\), the new top digit is \(u_L=1\). When the old top digit is 1 as well, \(d_{L-1}=1\) and \(d_L=2\), which force \(u_{L-1}=0\). The precise high-end outcomes are therefore

| Old top | New top | Length increment | Forced extra digit in the new word |
|---|---|---:|---|
| 1 | 2 | 0 | |
| 1 | 1 | 1 | the digit immediately below the new top is 0 |
| 2 | 1 | 1 | |

Even steps remove the low 0 and preserve the top. In particular the length-preserving odd steps are isolated among the sequence of odd dates. With \(r,h\) odd and explicitly even steps, let \(g\) count the length-increasing odd steps, and \(s\) count those of them having old and new top both 1. Then
\[
 g=\ell(n_t)-\ell(n_0)+h,\qquad
 s=2g-r+O(1).
 \tag{4}
\]
The second identity counts transitions between top values. The absolute error is at most one, from the two ends. On an escaping positive orbit, \(\log_2n_t=\log_2H(n_0)+r\log_2(3/2)-h+o(1)\) by corrected-height packing. Equations (1) and (4) give
\[
 s=\bigl(2\log_2(3/2)-1\bigr)r+O_{n_0}(1).
 \tag{5}
\]
These events inject the specified two-digit block at the top. Neither the forbidden factors nor the one-column calculation gives an upper bound on their total number along one infinite ordinary trajectory. In particular, arbitrarily long odd runs from moving positive Mersenne starts defeat arguments that seek a uniform contradiction on fixed time windows. No exclusion of an escaping trajectory or of additional cycles has been proved here.

The [exact checker](check_dual_carry_code.py) compares the capped-prefix algorithm with physical trajectories for 8,193 starts through eight digits. It checks the full column and its two ends. Enumerating capped parity branches gives 2, 4, 10, 24, 57, 131, 300, and 673 distinct low prefixes of lengths one through eight, respectively.
