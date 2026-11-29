# A coprime congruence at prescribed odd and shortcut clocks

**PROPOSED written theorem, elementary.** Write \(T\) for the positive shortcut map and \(U(x)=(3x+1)/2^{v_2(3x+1)}\) for its odd-to-odd acceleration. An inverse letter is \(I_e(z)=(2^e z-1)/3\), with \(e\ge1\). We use it on positive odd inputs only when the result is integral.

Fix \(m\ge5\) coprime to 6, put \(d=\operatorname{ord}_m(2)\), and set \(H=6d\) and \(k=2+v_3(d)\). There are integers \(R,S\) depending only on \(m\), with
\[
  R=O(\log^2(2m)),\qquad S=O(d\log^2(2m)),
\]
such that every positive odd \(z\) prime to three, every \(u\bmod m\), and every \(v\bmod3\) admit a positive odd \(x\) with
\[
 U^R(x)=T^S(x)=z,\qquad x=u\bmod m,\quad x=v\bmod3.
\]
All the words have identical homogeneous inverse gain \(K=2^S/3^R\) and satisfy
\[
              K(z-E)\le x<K z,\qquad E=(2^{2H+1}-3)^{-1}.
\]
In particular the result concerns actual predecessors at one raw clock. It allows the prescribed terminal trit to be zero. The inverse path can always be continued at the source if one chooses a nonzero trit instead.

## Modular words of fixed total

The formal two-letter inverse words \((1,2)\) and \((2,1)\), in order from the target, send \(z\) to \((8z-7)/9\) and \((8z-5)/9\). On the ring modulo \(m\), the maps have common slope \(a=8/9\) and their translations differ by the unit \(c=2/9\).

Set \(J=2+\lceil\log_9 m\rceil\), \(\gamma=\cos(\pi/18)<1\), and choose \(B\) so \(\gamma^B\le 1/(2m)\), for example the smallest such positive integer. Let \(L=JB\). At least \(2^L/(2m)\) different words of \(L\) independently chosen tiles route any given initial residue to any prescribed final residue. Indeed their Fourier coefficient at frequency \(h\ne0\bmod m\) has absolute value
\[
          \prod_{j=0}^{L-1}|\cos(\pi h c a^j/m)|.
\]
In this expression each numerator is read modulo \(m\). In any \(J\) consecutive positions the centered representatives \(r_i\) cannot all satisfy \(|r_i|<m/18\). Otherwise \(9r_{i+1}-8r_i\), a multiple of \(m\) of absolute value less than \(m\), vanishes at each step. Consequently \(9^{J-1}\mid r_0\), impossible since \(0<|r_0|\le m/2\). Thus each block contributes at most \(\gamma\), and finite Fourier inversion gives every point mass at least \((1-(m-1)/(2m))/m>1/(2m)\). The same proof works at composite moduli and nonprimitive frequencies.

For existence alone \(L\) can instead be the first length for which the two-tile reachable set from zero covers the modulus. Starting elsewhere just translates that entire set by \(a^L\) times the starting point. The finite checker uses this smaller, exactly certified length.

## Integral lifting while keeping both clocks fixed

For the fixed input \(z\), choose \(k\) genuine inverse letters \(e_i\le4\) with all successive outputs prime to three. For a unit input exactly one parity of exponents is legal. The first two positive choices in that parity differ by two, and the resulting odd integers \(w,4w+1\) cannot both be divisible by three. Append one formal filler \(e_{k+1}=4k+1-\sum_{i\le k}e_i\ge1\). Its purpose is to make the prefix total independent of the root. Compute this whole prefix in the ring modulo \(m\), and append a successful nominal word from the tile construction. Now
\[
 R=k+1+2L,\quad \sum_{i=1}^R e_i=4k+1+3L,\quad
 S=4k+1+3L+2HR .
\]
The nominal last part need not be legal at \(z\).

Let \(j_0=j_R=0\). We will choose \(j_1,\ldots,j_{R-1}\in\{0,1,2\}\), and use the adjusted exponents
\[
       g_i=e_i+2H+H(j_i-j_{i-1}),\qquad
       G_i=\sum_{b\le i}g_b=\sum_{b\le i} e_b+2Hi+Hj_i.
\]
All are positive, their total is \(S\), and the adjustment is invisible modulo \(m\) in every power of two. The last endpoint of the formal composition is \(N/3^R\), where
\[
       N=2^S z-\sum_{i=1}^R 3^{i-1}2^{S-G_i}.
\]
Changing a single \(j_i\) changes only the \(i\)-th summand. We have \(v_3(2^H-1)=k\), by \(v_3(4^t-1)=1+v_3(t)\), which follows by factoring successive cubes and then a power prime to three. When all \(j_i=0\), the first \(k\) exponents agree with the genuine prefix as powers of two modulo \(3^k\), since \(2^{2H}=1\bmod3^k\). Hence \(N=0\bmod 3^k\). For instance reducing the numerator modulo \(3^k\) leaves the first \(k\)-letter numerator multiplied by the unit \(2^{S-G_k}\).

At position \(i\), taking \(j_i=0,1,2\) multiplies the nominal summand by \(1,2^{-H},2^{-2H}\) in the 3-adic units. At digit \(i-1+k\) these three choices give the three distinct values without changing any earlier digit, since \(2^{-H}=1+3^k t\bmod3^{k+1}\) for a trit unit \(t\). For \(i=1,\ldots,R-k+1\), choose that digit to match \(3^Rv\bmod 3^{R+1}\). All these indices are at most \(R-1\), because \(k\ge2\). Set the unused \(j_i\) to zero. This yields \(N=3^R v\bmod3^{R+1}\) while retaining the nominal endpoint modulo \(m\).

Integrality of the final composition implies integrality at every prefix. Modulo \(3^b\) its numerator is the length-\(b\) prefix numerator times a power of two, for \(1\le b\le R\). On a positive odd input, an integral \(I_g\) is positive and odd, and \(3I_g(y)+1=2^g y\) certifies that the exact forward valuation is \(g\). This proves both clock identities. Distinct successful nominal tile words still have differing adjusted exponents, since residues of the gaps modulo \(H\) recover the choice between 1 and 2 at each tile. From a fixed source its sequence of forward valuations is unique. Hence the Fourier multiplicity lower bound also counts distinct positive ordinary sources for the displayed theoretical \(L\).

Finally \(x=K(z-\sum_i3^{i-1}2^{-G_i})\). Since \(G_i\ge(2H+1)i\), this positive sum is bounded by the indicated \(E\). This gives the claimed narrow position window without replacing it by a residue condition.

## Height and the remaining descent question

PR215, at [5845a208](https://github.com/GettysburgResearch/collatz/blob/5845a208956bce43b80cf6b4adbadb849d35c15d/research/astra-nine-hour-20261128/machinery/POINTWISE_CONGRUENCE.md), already routed every coprime modulus at a prescribed odd depth, with a generally exponential valuation bound. Its polynomial bound assumes \(3\nmid \operatorname{ord}_m(2)\). The two-coordinate digit correction above removes that restriction, gives a polynomial bound for all such moduli, and fixes the valuation total. The general use of an affine random walk and its Fourier multiplier is classical. [Eberhard–Varjú](https://arxiv.org/abs/2003.08117)

There is a stronger source-qualified shortcut for modular coverage alone. [PR202, Section 2](https://github.com/GettysburgResearch/collatz/blob/3b10b24d12d4b349cb20f4cbc83086c8a09f807e/research/synchronized-long-basin-blocks-20261124/README.md) transfers a synchronized block of \(m\) consecutive starts using a ternary router. Every residue occurs in such a block. [PR203](https://github.com/GettysburgResearch/collatz/blob/3f2c89f12b057b8bb8655bd6fc794c772aa8b65d/research/mixed-adic-basin-density-20261124/README.md) uses a linear-depth joint ternary floor and many admissible binary classes. In applications needing only coverage these supplied tools can avoid the order factor in our direct proof. Neither probabilistic input enters the theorem above.

All outputs of this particular construction grow. In fact \(x\ge K(z-E)>z\) for \(z\ge1\). A universal fixed-clock router from the unit \(1\) covering every residue has \(\max x\ge m\), since the zero residue has a positive representative. The inequality \(x<Kz\) for positive inverse corrections therefore forces \(K>m\). Existence of the zero residue cannot by itself make the cofactor \(x/m\) cheaper than \(z\) uniformly. A root-dependent shrinking route, a genuinely linked second original source, or another source of height saving is needed for ordinary descent.

## Evidence

[Finite checker](check_common_clock.py) selected the actual first modular coverage time for every modulus coprime to 6 between 5 and 81, lifted every target residue and every trit from seven roots, and replayed 22,932 routes. Exact accelerated replay checked 454,797 odd steps. A specified subfamily also received 425,583 literal shortcut steps. Normal and optimized Python emitted identical [results](../../../reports/astra-open-horizon-20261129/explorer_b/common_clock_replay.json). The practical coverage clocks are finite computations and do not prove the Fourier estimate.

[Std Lean module](CongruenceClock.lean) locally compiled under Lean 4.36.0 with warnings as errors. Four printed roots cover one inverse letter, concatenated physical replay, the exact endpoint correction to the total clock, and the elementary three-trit permutation. The positive integral lift and the general Fourier argument remain written proofs. [Local compilation receipt](../../../reports/astra-open-horizon-20261129/explorer_b/common_clock_lean.json)
