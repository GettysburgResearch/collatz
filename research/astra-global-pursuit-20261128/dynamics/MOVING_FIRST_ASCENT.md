# A Lévy passage law from the first imbalance records of an ordinary escape

Assume a positive integer has an escaping orbit. Choose a positive odd ternary unit \(a_0\) on it, let \(a_j=U^ja_0\) be its successive odd states, and put \(E_j=\sum_{\ell\le j}e_\ell\) for their actual division clock. Count the forward raw imbalance as \(+1\) at each odd departure and \(-1\) at each even departure, with origin zero at \(a_0\). At the odd dates this is \(I_j=2j-E_j\). Write \(D=\log(4/3)\). For the corrected height \(\xi\), which lies between \(x\) and \(C_*x\) throughout the component, the exact identity is
\[
         \log\xi(a_j)=\log\xi(a_0)-Dj+I_j\log2 .
\]
Thus \(I_j\to+\infty\). As \(I_{j+1}-I_j\le1\), every integer \(i\ge1\) has a first odd attainment \(j_i\). Set \(r_i=a_{j_i}\). Then
\[
   i\le j_i\le (i\log2+\log\xi(a_0))/D,\qquad
   r_i\le\xi(r_i)\le\xi(a_0)(3/2)^i.                                    \tag{1}
\]
The two forward odd dates are separated by a single odd departure and a run of even departures. Before the first odd attainment of \(i\), every intermediate raw level is at most \(i\).

Start the canonical backwards path at \(r_i\). Its raw imbalance relative to that root goes up at each inverse even departure and down at each inverse odd departure. For an integer \(m\ge1\), let \(H_i(m)\) be the **number of inverse odd departures already performed** at its first raw attainment of \(+m\), and \(Z_i(m)\) the physical positive state at that instant. These times are finite almost surely by the fixed-root clock oscillation. Inverse odd departures here mean reversing a forward odd step.

Let \(0\le u_1\le\cdots\le u_p\) be fixed, and \(m_{i,k}\ge1\) ordered with \(m_{i,k}/i\to u_k\). For one standard Brownian motion \(B\) set \(T_v=\inf\{t:\sqrt2 B_t\ge v\}\). Under either the canonical or natural precursor path law at \(r_i\),
\[
 \left(\frac{H_i(m_{i,k})}{i^2},\
       \frac{\log Z_i(m_{i,k})}{D i^2}\right)_{k=1}^p
             \quad\Longrightarrow\quad
                       \bigl(T_{1+u_k},T_{1+u_k}\bigr)_{k=1}^p.          \tag{2}
\]
In particular the first reverse up-step above its starting level can end at a superpolynomial ordinary height even in a component with positive predecessor density. More precisely, for every fixed \(K\), its probability of ending at height at most \(r_i^K\) tends to zero. The same conclusion holds for any threshold with logarithm \(o(i^2)\). The limiting first-up distribution function is \(2[1-\Phi(1/\sqrt{2t})]\) at \(t>0\), with Laplace transform \(e^{-\sqrt s}\).

## Proof

Fix an odd date \(b\). The probability of copying the actual reversed segment from \(r_i\) down to \(a_b\) is the ratio
\[
 \frac{h(a_b)/\xi(a_b)}{h(r_i)/\xi(r_i)}
 \quad\hbox{or}\quad \frac{d(a_b)}{d(r_i)}
\]
under the canonical or natural law respectively. Both tend to one in the successive limits \(i\to\infty,\ b\to\infty\). Once the segment is copied, the conditional continuation is the corresponding fixed-root inverse law at \(a_b\). The first part contains no level above the absolute level \(i\), so none of the thresholds in (2) have yet been reached. Its odd length is \(j_i-b=O(i)\) by (1).

On the remaining fixed-root inverse path, let \(S_n\) be the sum of the first \(n\) gaps. Absolute imbalance at the new odd dates is \(I_b+S_n-2n\). Within an inverse gap of length \(e\), the \(e-1\) upward moves precede its final downward move. Consequently the largest raw level among the first \(n\) whole gaps is within one of the largest odd-endpoint level including the initial state. Testing a threshold by the end of its containing gap instead of the number of odd departures already performed changes the odd clock by one. Apply the [ordinary inverse-clock invariance principle](INVERSE_CLOCK_INVARIANCE_PRINCIPLE.md) at \(a_b\), with \(N=i^2\), on any fixed bounded time interval. The normalized path tends to \(\sqrt2 B\), after division by \(i\). Finite vectors of running maxima at prescribed times are continuous path functionals. Their marginal Brownian maxima have continuous laws at every positive level. Hence the joint distribution functions of the hitting times converge to those of \(T_{1+u_k}\); these are finite almost surely. The fixed offset \(I_b\), the one-level raw correction, and the first \(O(i)\) odd departures vanish under the respective scalings. Removing the trunk conditioning costs at most its failure probability. Let \(b\to\infty\).

At the first attainment of \(+m\), if \(q=H_i(m)\), the total raw length is \(2q+m\). Exact transport under raw inverses gives
\[
   \xi(Z_i(m))=\xi(r_i)\,2^m(4/3)^q .
\]
The first factor has logarithm \(O(i)\) by (1), and \(m=O(i)\) in (2). Uniformity of \(1\le\xi(x)/x\le C_*\) proves the joint physical height statement. For \(m=1\), Brownian reflection and the first-hit Laplace formula give the stated scalar law. Its lack of an atom at zero gives the threshold conclusion.

The copying probabilities and corrected-height bound are proved in [GRADE_ENTRANCE_PROFILE.md](GRADE_ENTRANCE_PROFILE.md) and [ESCAPE_GAIN_SPECTRUM.md](ESCAPE_GAIN_SPECTRUM.md). The source of the scalar local clock input to the functional principle is [PR 195, ROOT_CLOCKS](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/collision/ROOT_CLOCKS.md). The passage in (2) goes upward in the reverse raw imbalance. The forward last-exit construction in [CATALAN_LAST_EXITS.md](../wild/CATALAN_LAST_EXITS.md) uses the reverse descending passage. The present law imposes a quantitative escape requirement, while the required opposite positive-integer bound on the first ascent remains open.
