# Interacting across a digit cut on uniform inputs

**PROPOSED.** The [small-list theorem](PATHS.md) gives an average-case lower bound for communicating even one bit of the trajectory. It also gives a separate query proof with a weaker exponent than [Terminal](TERMINAL.md) but with a polynomial error estimate, independent of its count-separation input.

Use the shortcut $T$ and $f_n(X)=(-1)^{T^n X}$ on the uniform positive $n$-bit integers with leading bit one. Throughout, $0<\delta<1/2$ is fixed.

* Split $X=x+2^p z$ into low $p$ bits and high $h=n-p$ bits. For $h=\lfloor n/3\rfloor$, any interactive protocol predicting $f_n$ at fixed positive advantage requires $\Omega_\delta(n^{1/2-\delta})$ communicated bits, even with public coins. The same order holds for a fixed schedule of qubits with arbitrary finite prior entanglement. More generally, $h$ can be any fixed fraction of $n$ with $h/p<(\log_2 3)/2$ bounded away from equality. The bound concerns **uniform independent** $x,z$ with $2^{h-1}\le z<2^h$. There is no chosen hard submatrix or promised start.
* The same order of bit queries is necessary even if only probes to the top $h-1$ free bits are charged, at any fixed positive proportion $h/n$. More generally the bound is $\Omega_\delta(h^{1/2-\delta})$ as $h$ grows. This also holds on **each** fixed low word $x$, including the all-zero word. The [linear query bound](TERMINAL.md) is stronger on the full input distribution, using a different proof.

## 1. Split the spectrum

Put $q=Q_p(x)$ for the number of odd departures in the first $p$ steps, $b=T^p x$, $M=2^{h+1}$. The exact residual on the high word is
$$
                f_n(X)= f_h(b+3^q z).
$$
Here $f_h$ is periodic modulo $M$. At frequencies where $|F_h(k)|>\exp(-h^{1/2-\delta})$ there are at most $\exp(2h^{1/2-\delta})$ choices by Parseval. Split the Fourier inversion into the contribution $g$ of that list and the remainder $r$. By [PATHS (1)](PATHS.md) with $\eta=\delta/4$,
$$
      \mathbb E_{y\bmod M}|g(y)|^2\ll_\delta h^{-\delta/4},
      \qquad \|\widehat r\|_\infty\le\exp(-h^{1/2-\delta}).
$$
For each fixed $x$ the affine map in $z$ permutes the full residue system. On our quarter interval,
$$
               \mathbb E_z |g(b+3^q z)|^2\ll_\delta h^{-\delta/4}.     \tag{1}
$$
Thus the list contributes at most $O_\delta(h^{-\delta/8})$ in correlation with any unit-norm predictor, independently of the distribution of $b$.

## 2. Communication

First discard low words for which $3^q<M$ or
$$
             B=b-3^q x/2^p>n^{10}.
$$
The first exception has exponentially small probability by the assumed fixed margin, since the first $p$ parities are independent fair bits on uniform $x$. The second has probability $O(n^{-5})$ by Markov, since $B$ starts at zero and evolves by $B\mapsto (3^e B+e)/2$ at each fresh parity $e$. The mean square root is uniformly bounded by $\mathbb E\sqrt{B'}\le(1+\sqrt3)\mathbb E\sqrt B/(2\sqrt2)+1$. These words are discarded before splitting the target, so their cost in correlation with a bounded predictor is the exception probability.

Fix $q$ with $3^q\ge M$. For each residue $b_0\bmod M$, at most
$$
                O(n^{10}2^p/M)                                     \tag{2}
$$
retained words have that $q$ and $b\equiv b_0\pmod M$. Indeed the possible values of $b$ lie in $[0,3^q+n^{10}]$, giving $O(3^q/M)$ translates for large $n$ since $M$ is exponential. Each translate allows at most $1+n^{10}2^p/3^q$ words by the real approximation. For $3^q>2^p$ this final count by itself would not yield (2). We therefore **also discard** $3^q>2^p$ at the start, at exponentially small probability by the same binomial bound. The resulting (2) uses no equidistribution claim for odd counts conditioned on the real value.

For this $q$, the square matrix $(r(b_0+3^q z))_{b_0,z\bmod M}$ has operator norm $M\|\widehat r\|_\infty$ by cyclic Fourier diagonalization and permutation. Restricting the columns to the true inputs can only decrease it. Repeating rows according to (2), and putting zero rows at all other $x$, multiplies the norm by at most $O(n^5\sqrt{2^p/M})$. Sum the $p+1$ matrices. With $U=2^p,V=M/4$, the remainder matrix $R$ on the true inputs therefore satisfies
$$
           \|R\|_{\rm op}\ll n^6\sqrt{UV}\exp(-h^{1/2-\delta}).         \tag{3}
$$

A deterministic $c$-bit protocol with fixed output at each leaf has sign matrix of rank at most $2^c$ by its leaf rectangles, hence trace norm at most $2^{c/2}\sqrt{UV}$ by Cauchy–Schwarz. A final bit transfer suffices if the output was only computed locally. Averaging the trace norm bound covers shared coins. For $c$ qubits with a fixed schedule and prior entanglement, the expected sign matrix has trace norm at most $4^c\sqrt{UV}$ by [the transcript expansion](../space/STREAM.md#3a-quantum-variant). In the rectangular setting each summand factors as inner products of lists of $U,V$ vectors with norms at most one, giving the indicated factor by the Frobenius product bound.

Apply trace norm duality to (3) and divide by $UV$. For $c\le h^{1/2-\delta}/4$ the remainder contributes exponentially little in $h^{1/2-\delta}$. The list and exception terms give correlation $O_\delta(n^{-\delta/8})$. This proves the claimed cost at fixed advantage. Classical expected cost under this distribution also obeys the bound, by truncation at a constant multiple depending on the desired advantage. No claim on expected quantum communication with input-dependent schedules is made.

A classical reader with $s$ bits of state making $a$ full sequential passes in either direction consequently needs $a(s+1)=\Omega_\delta(n^{1/2-\delta})$ for fixed average advantage, under the transfer conventions of [STREAM](../space/STREAM.md). The parties simply send the state when a cut or rewind requires it.

## 3. Queries and circuits at fixed low word

For a fixed $x$, let $P(z)$ have degree $d$ in the $h-1$ free high bits and squared norm at most one on those bits. Extend by zero to the full $M$-residue system, costing two additional degrees for the leading digits. Each Walsh coefficient of this extension has absolute value at most one by Cauchy–Schwarz. The argument in [LATEGAP §2](../space/LATEGAP.md#2-a-degree-bound-for-addition-of-locally-supplied-residues) hence gives
$$
    \|\widehat P\|_1\le \exp(O((d+2)\log(h+2))).
$$
The multiplier $3^q$ permutes the cyclic spectrum and the translation only changes phases. By Parseval the remainder contributes at most $4\|\widehat P\|_1\|\widehat r\|_\infty$ on the quarter interval. For $d\le c h^{1/2-\delta}/\log(h+2)$ with sufficiently small $c$, this is exponentially small. The list part contributes $O_\delta(h^{-\delta/8})$ by (1). In particular this bounds uniformly the norm of the Walsh projection onto those degrees. The query polynomial argument of [TERMINAL §5](TERMINAL.md) gives the claimed exponent by taking a smaller $\delta$ to absorb the logarithm.

For completeness, each fixed-depth polynomial-size AND/OR circuit family on these $h-1$ bits, even chosen arbitrarily by $x$, has absolute correlation $O_\delta(h^{-\delta/8})+O(h^{-1/4+\delta/2}\operatorname{polylog} h)$. Indeed the total influence bound cited in [CARRIES](../programs/CARRIES.md) is polylogarithmic uniformly at a common size and depth bound. The squared norm above degree $d$ is at most that influence divided by $d$. Lower degrees were just treated. This is a fixed-prefix statement about the higher digits, with no randomness assumed in the prefix.
