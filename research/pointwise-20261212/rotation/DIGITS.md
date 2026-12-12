# The first almost log₂ S bits have the fair-bit fluctuations

**Proposed written results.** Use [the high-frequency bound](ROTATION.md) and its finite-type assumption. Let $x_i$ be N consecutive odd Collatz states, all $\ge S$, where $N\ge S^\eta$ for fixed $\eta>0$. Choose i uniformly from this segment. Put $n=\lfloor\log_2 S\rfloor$. Read the first n bits of $x_i$ **after** the leading one as $b_1,\ldots,b_n$, in descending order of significance. No padding is necessary. All limits below are as $S\to\infty$.

* For every fixed r and A, any r distinct positions in $[m,n-m]$, with $m=\lceil C_{r,A,\eta}(\log n)^2\rceil$, have the uniform joint law up to $O(n^{-A})$ in total variation. Gaps between these positions can vary arbitrarily.
* Define the linearly interpolated process
$$
 B_S(j/n)=n^{-1/2}\sum_{l=1}^j(2b_l-1),\qquad 0\le j\le n .
$$
Then $B_S$ converges in distribution in $C[0,1]$ to standard Brownian motion. In particular the number of ones in this prefix has mean $n/2+o(\sqrt n)$, variance $n/4+o(n)$ and a Gaussian limit after centering and scaling.
* For each fixed nonempty binary word w and $\epsilon,\delta,A>0$, outside $O(n^{-A})$ of the dates, **every** interval of length $l\ge n^\delta$ within these n bits contains $l(2^{-|w|}\pm\epsilon)$ occurrences of w, with overlaps allowed. The count is of occurrences entirely inside the interval.

The hypotheses hold for a full turn of any sequence of distinct primitive positive cycles with S their actual minima. Thus even a family with most odd sites at most a constant times S would have the Gaussian statement on whole rows in distribution, despite the restriction on its allowed valuations. The conclusions are about the bits of ordinary states, not the parity bits of consecutive departures.

## 1. Distant bits on the same row

Use $y_i=x_i/2^{\lfloor\log_2 x_i\rfloor}$. Digit j equals the indicator of $[1/2,1)$ evaluated at $\{2^{j-1} y_i\}$. We give the approximation details because these variables are discrete and may lie on a boundary.

Let $M=\lceil n^{4(A+r+5)}\rceil$, $u=M^{-1/2}$. On the circle convolve each half-interval, enlarged or shrunk by u on each side, with the Fejér kernel of order M and integral one. Its mass at distance at least u from zero is $O(1/(Mu))$, by the sine-square formula. Add this error to the upper convolution and subtract it from the lower convolution. These polynomials bound the chosen indicator everywhere, including endpoints. Each has Fourier degree at most M, coefficient sum in absolute value $O(1+\log M)$ by the interval Fourier coefficients, supremum norm $\le1+O(u)$, and integral $1/2+O(u)$.

For any r chosen bits, take the product U of the upper polynomials at the corresponding arguments. It majorizes the desired joint indicator. Its excess is bounded by $O_r(1)$ times the sum of the individual upper-minus-lower polynomials at those arguments, by telescoping. Frequencies of U in y are integers of the form $v=\sum h_j 2^{j-1}$ with $|h_j|\le M$. Any **nonzero** one lies in
$$
 2^{m-1}\le |v|\le r M 2^{n-m}.
$$
It follows from (1) of [the rotation estimate](ROTATION.md) that each such mode averages to $O(n^{-A-r-3})$ upon increasing the constant defining m. Indeed $\log(S/|v|)\gg C_{r,A,\eta}(\log n)^2$ and the denominator in that estimate is $O(\log n)$. The coefficient sums cost at most $O_r((1+\log M)^r)$. The zero mode is **the integral in y over $[1,2)$**, retaining all cancellations among frequencies. The same argument applies to each error polynomial. Under this uniform reference measure the r specified bits are exactly independent and fair, and the individual errors have integral $O(u)$. This proves the first assertion without assuming that the frequencies lack relations.

## 2. Functional limit and local patterns

For the process proof put $m=\lceil(\log n)^3\rceil$ and replace the signed bits outside $[m,n-m]$ by zero. The change in supremum norm is $O(m/\sqrt n)$. For each fixed moment degree r and any A, uniformly over the indices, every product of at most r retained signs has expectation within $O_{r,A}(n^{-A})$ of its value for independent fair signs. Repetitions cancel in pairs. Consequently all fixed mixed moments at finitely many times agree with the corresponding independent model up to $o(1)$, by choosing $A>r$. The independent sums have the usual Gaussian mixed moment limits, for example by the pairings in their expansions. Gaussian laws are moment determinate.

For tightness the fourth moment of the normalized retained sum on any j consecutive positions is $O((j/n)^2)$, since the independent fourth moment before normalization is at most $3j^2$ and the error is $O(j^4 n^{-5})$. Linear interpolation gives $\mathbb E|B(t)-B(s)|^4\ll |t-s|^2$ for this truncated process. For $|t-s|<1/n$ use its $\sqrt n$ Lipschitz bound, otherwise separate the two partial cells and the whole cells. The fourth-moment tightness criterion now applies. The same moment comparison at time 1 proves the stated mean and variance after restoring the uniformly negligible ends.

For the local count discard the end margins and at most $O(|w|)$ boundary positions, costing $O(m+|w|)=o(n^\delta)$ in any test interval. The independent centered count in an interval of length l has $2q$-th moment $O_{q,w}(l^q)$ for each fixed q. Indeed split the starting positions into $|w|$ congruence classes, use independence on each and count tuples with no singleton. For the observed bits the moment changes by $O(l^{2q}n^{-3q})$ by the first assertion. Markov's inequality and a union bound over at most $n^2$ intervals prove the claim on choosing $q\delta>A+2$.

## 3. Application and limits

Let p be the odd period of a primitive positive cycle and a the total of its p valuations. Its minimum S gives
$$
 0<a-p\log_2 3=\sum_{i<p}\log_2(1+1/(3x_i))\le p/S.
$$
The same finite-type bound used in ROTATION gives $p\gg S^{1/(B+1)}$. Distinct cycles have distinct minima. Thus some fixed $\eta>0$ works. If $\log_2(x_i/S)=o(\sqrt n)$ in probability, the total count of ones differs from the prefix count by $o(\sqrt n)$ in probability, including the leading bit. This yields the claimed whole-row limit **in distribution**. No moment bound on rare tall rows is needed for this last assertion.

[PR 231 on individual words](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/noether/INDIVIDUAL.md) obtains lower bounds on whole rows on the scale of the logarithm of elapsed time. Here the scale is the logarithm of the common floor, the digit tests are localized, and the segment must have polynomial length in that floor. On an escape with exponential growth this last hypothesis can fail. Even on a narrow cycle, bounded-order independence among bulk bits allows very strong dependencies of high order or in the last digits. The proof does not estimate the low-residue event specifying a whole parity trajectory.
