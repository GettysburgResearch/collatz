# A square-root band for ordinary parity prediction

**PROPOSED.** This strengthens the direct result in [Parity](PARITY.md) using [Rows (1)](ROWS.md), without the two-toggle input. The proof depends on the proposed slicing argument there and ultimately on the p-adic Subspace Theorem. In particular this is a written research claim pending independent review.

For a uniform positive n-bit integer x, use shortcut $T(2a)=a,\ T(2a+1)=3a+2$. Reveal everything except the highest $m=\lfloor\sqrt n\rfloor$ **free** bits. For any fixed $\eta>0$ and integer $d\ge1$,
$$
            d\le m^{1/4-\eta},\qquad
            q\le m^{1-\eta}/d^2                                    \tag{1}
$$
imply that adaptive degree-d polynomial questions modulo two with expected budget q predict $T^n x\bmod 2$ with success at most $1/2+o(1)$. Even a predictor given the lower bits for free cannot beat this. In particular fixed-depth polynomial-size AND/OR/NOT/XOR circuits have vanishing advantage on ordinary n-bit inputs. Depth h and $\log S\le n^{1/(8h)-\epsilon}$ for size S also work for every fixed $\epsilon>0$, by [Parity §5](PARITY.md). A polynomial-size bound here uses n itself.

## More general prefix laws

Choose any $m\to\infty$, $p=n-m-1>0$. Write $x=a+2^p y$, taking y uniform among $(m+1)$-bit integers independently of $0\le a<2^p$. Put $Q=Q_p(a)$, the number of odd departures through p steps. We need just the following law.

* For every fixed $\epsilon>0$, apart from probability at most $\epsilon$, Q lies in a bounded number (depending on $\epsilon$) of intervals of m consecutive nonnegative integers, with maximum point mass there $O_\epsilon(1/m)$.

For $m=\lfloor\sqrt n\rfloor$ and uniform x this follows from the peak and tail bounds on the binomial $(p,1/2)$ law. For $m=\lfloor n/3\rfloor$ an explicit hard distribution is to draw Q uniformly in $[0,m)$ and choose the p-bit residue with the first Q parities one and the next $p-Q$ zero. Equivalently take
$$
          a\equiv (2^Q 3^{-Q}-1)\pmod {2^p}.
$$
Indeed after Q odd steps $T^Q a=3^Q(a+1)/2^Q-1$ is divisible by $2^{p-Q}$. This case yields worst-case bounds with exponent $1/(4h)-\epsilon$ for the logarithm of circuit size even without [Terminal (5)](PARITY.md). The prefixes can be fixed nonuniformly at each size by averaging.

## Proof

As in [Parity §4](PARITY.md), use a period $M=2^{m+2}$ for y, then fix the two highest bits by an indicator at cost four. For fixed a the sign is
$$
                 f_{m+1,1}(T^pa+3^Q y)
$$
where $f_{j,1}(z)=(-1)^{T^j z}$. The original cyclic spectrum at length $m+1$ is supported on odd k. Under substitution its frequency becomes $3^Q k$, with the same coefficient modulus.

Let $Y=\{0,\dots,m-1\}$ in y. For an odd residue r modulo M use $L_Y(r)$ from Parity §2, now with modulus M. Each change between adjacent binary digits in the lowest m bits, except possibly a bounded number at the bottom, contributes at least $1/2$ to a distinct summand. Indeed the leading two fractional digits of $2^j r/M$ for $0\le j<m$ start at bit $m+1-j$ of r. Hence by Rows, uniformly in k and for any fixed $\xi>0$,
$$
                  \Pr_a\{L_Y(3^Q k)<m^{1-\xi}\}=o(1).
$$
Apply Rows with exponent loss $\xi/2$ on each interval after absorbing its lower endpoint into k. First fix the probability tolerance in the prefix law and then decrease it. Weight by the **original squared** Fourier coefficients, summing to one. Thus deleting all low-cost modes after substitution costs $o(1)$ in mean square, with no dependence on the predictor.

Keep the [List](LIST.md) of size $\exp(O_\epsilon(\sqrt m))$ for the residual sign at squared cost $\epsilon$. On its remaining modes (2) of Parity gives, for a tree of depth $q'$,
$$
           2^{q'}\exp(-c m^{1-\xi}/d^2)
$$
per mode since shifting by $\log_2 D$ indices loses $O(\log m)$ in cost. Take $\xi=\eta/3$ and truncate at $q'=\lceil m^{1-2\eta/3}/d^2\rceil$. Markov gives an $o(1)$ truncation error. The negative exponent dominates both $q'$ and $\sqrt m$ by (1). Sum over the list, and finally send $\epsilon$ down to zero. This proves (1).

## XOR cubes as a second consequence

Under either law above the sign, averaged over a and tested on the m free y bits, has vanishing $U^s(\mathbb F_2^m)$ moment of order $2^s$ for each fixed $s\ge2$. Test against its dual function on each slice as in [Cubes §3](CUBES.md). The one-bit calculation there bounds its correlation with a character on the m bits by
$$
        \exp(-c_s L_Y(2^{s-1}r)) .
$$
Use the same deletion and list argument with $\xi=1/4$. Copying an $o(1)$-error approximation into every corner of a large cube is unnecessary since only one slot in the test is expanded. This conclusion concerns the parity at the input-length deadline. It uses no assumption about the truth of Collatz.
