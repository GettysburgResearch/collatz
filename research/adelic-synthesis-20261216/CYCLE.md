# Every pair of prime-power clocks must interact on a positive cycle

**PROPOSED theorem.** A periodic shortcut trajectory has a stronger Fourier restriction than an arbitrary integer periodic word. This gives a quantitative improvement of the periodic alternative in [Rigidity](RIGIDITY.md) and [Budget](BUDGET.md). There is no assertion that the remaining spectra cannot occur.

Let $x_t$ run around a primitive positive shortcut cycle of least period M. All M states are distinct. Let r be the number of nonzero complex Fourier coefficients of the height word, equivalently the dimension of its shift span. If $M=\prod_{i=1}^k q_i$ with $q_i=p_i^{a_i}$ the full prime powers and $v_i=\varphi(q_i)$, then
$$
       \boxed{\qquad r\ge\max_i v_i,\qquad
                     4r\ge\sum_{i<j}v_i v_j .\qquad}              \tag{1}
$$
In particular, for two primes the spectrum includes a primitive frequency of order M. For any k, every pair of the full powers divides the order of some common nonzero mode. Individual modes can serve several pairs.

## 1. A mixed difference cannot vanish identically

Take $h=M/p_i$, $g=M/p_j$, $i\ne j$. The four dates $t,t+h,t+g,t+h+g$ are distinct modulo M because the two shifts have distinct prime orders. If no mode has order divisible by both $q_i$ and $q_j$, then every mode is killed by $S^h-1$ or $S^g-1$ for forward shift S. Thus at every date
$$
                        x_t+x_{t+h+g}=x_{t+h}+x_{t+g}.             \tag{2}
$$
Write $u_t=x_t\bmod2$ and $z_t=2x_t+1$. By the shortcut identity
$2x_{t+1}-x_t=u_t z_t$, the same rectangle identity holds for $u_t z_t$.

All four z values are positive, odd and distinct. There must be an even number of ones among the four bits, by reduction modulo two. Two ones on the same side would give a positive sum equal to zero. Two on opposite sides would give equal z values. Therefore all four bits agree. As t varies, the bits have period h. Two ordinary states sharing the infinite bit itinerary coincide by binary divisibility of their difference at every depth, contradicting the least period M. This proves the pair assertion. Each $q_i$ individually must occur in the order of a nonzero mode since otherwise h would itself be a period of the heights.

## 2. Counting frequencies with their Galois conjugates

For a rational word, occurrence of one mode of order D forces occurrence of all $\varphi(D)$ modes of that order by cyclotomic conjugacy. If J indexes the full powers dividing D, then
$$
                \sum_{\{i,j\}\subset J}v_i v_j \le 4\varphi(D).
$$
Indeed $\varphi(D)\ge\prod_{i\in J}v_i$ and at most one $v_i$ is less than two. For $s=|J|\ge3$, divide by this product and bound by $\binom{s}{2}/2^{s-3}\le4$. For $s\le2$ the estimate is immediate. Sum over the orders in the spectrum to obtain (1).

By the elementary prime-counting bound $\pi(x)\ll x/\log x$, at least half the distinct primes for large k are $\gg k\log k$. As $v_i\ge p_i-1$, (1) gives $r\gg k^4(\log k)^2$ for large k. Also $q_i\le2v_i\le2r$. Consequently
$$
       \log M\ll r^{1/4}\sqrt{\log(2r)},\qquad
       r\gg\frac{(\log M)^4}{(\log\log M)^2}\quad(M\to\infty).     \tag{3}
$$
For the first estimate split at $k=r^{1/8}$ before substituting into $k\log(2r)$. For the second split at $r=(\log M)^4$. The explicit inequalities (1) do not need prime counting.

## 3. Longer distinct segments

The continuation proof used by Rigidity produces a periodic tail annihilated by a rational polynomial Q of degree at most the tested rank r. Thus the shift span of the **actual primitive cycle** has dimension at most r. If the first $3n$ states are distinct and the tail starts by $n/6+r$, its period exceeds n when $n\ge Cr^2$. Applying (3), any characteristic-zero fit with error fraction $0\le\epsilon<1$ then satisfies
$$
     \operatorname{slice\,rank}\gg
             \min\left\{\frac{(\log n)^4}{(\log\log n)^2},
                                      \epsilon^{-1/6}\right\}
$$
under the launch assumption of Rigidity, for large n. Indeed below a small constant times this minimum neither the error alternative nor the required period is possible. As before omit the second term for zero error. This improves the logarithmic alternative for arbitrary distinct segments. For an escape the square-root term in Rigidity is stronger.

The same reasoning with $2r$ in place of r rules out the recurrence-backed tail obtained in the proof of Budget when its weight bound fails, for these distinct segments if $r$ is below a sufficiently small multiple of $(\log n)^4/(\log\log n)^2$. No part excludes a single fixed nontrivial cycle of high spectral rank.
