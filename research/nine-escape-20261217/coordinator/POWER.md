# Breaking the binary entropy exponent for repeated visits

**P7, PROPOSED written theorem.** Use [Frequencies](FREQUENCIES.md) with its p-adic Subspace Theorem input. Use the shortcut $T(x)=(3^e x+e)/2$ on positive integers, $e=x\bmod2$. Define
$$
 \rho=\log_3 2,\qquad H=h_2(\rho),\qquad
 \kappa=10^{-9},\qquad \omega=H-\kappa .
$$
Here $h_2$ is binary entropy and $H<0.95$ by the integer comparisons in [Drop](DROP.md). The following constants are ineffective.

1. On **any segment of distinct states**, finite or infinite, the number of terms at most Y is $O(Y^\omega)$, uniformly for $Y\ge1$. This includes multiple visits to $[1,Y]$ separated by arbitrary excursions. In particular it covers a single escape or one period. For every $s>\omega$ the sum of $x^{-s}$ on the segment is uniformly bounded.
2. Assuming also the fixed-cone estimate of [Floor](FLOOR.md), for all $X,M\ge1$,
   $$
   \#\{1\le x\le X:T^j x\ge M\text{ for every }j\ge0\}
                               \ll X M^{\omega-1}.                 \tag{1}
   $$
3. If all starts below M visit one, with the additional critical distribution input of [Floor](FLOOR.md), for uniform $x\in[N,4N)$ and $n=\lfloor\log N/(\log2-\frac12\log3)\rfloor$,
   $$
                 \limsup_N\Pr(T^n x\equiv8\bmod9)
                           \le 11/63+O(M^{\omega-1}).             \tag{2}
   $$

The exponent change is small. It is a fixed power of the scale, beyond any fixed power of its logarithm. The estimate at a **fixed** M still does not yield $11/63$. There is no claim to settle escape or cycles.

## 1. Count a single grade tail

Write $Q_m(x)$ for the number of odd departures in the first m steps. Let $\epsilon=10^{-7}$, $m=\lceil\log_2 Y/(1-\epsilon)\rceil$. For any fixed $A>0$, uniformly over intervals J of at most Y consecutive integers,
$$
  \#\{x\in J:Q_m(x)\ge\rho m-A\log_2 m\}
                         \ll_A Y^{H-2\kappa}                      \tag{3}
$$
for large Y. Use the source law of Frequencies with $p=\rho$. Each qualifying word has probability
$$
      2^{-Hm}\left(\frac{\rho}{1-\rho}\right)^{Q_m-\rho m}
                            \ge 2^{-Hm}m^{-O_A(1)}.
$$
The integers in J are distinct modulo $2^m$, and their total probability is $O(2^{-0.98\epsilon m})$ by Frequencies (2). Divide. The resulting power of Y before absorbing the logarithms is
$$
       \frac{H-0.98\epsilon}{1-\epsilon}
           =H-\frac{(0.98-H)\epsilon}{1-\epsilon}<H-3\kappa .
$$
This proves (3). The count makes no assumption on the past or intermediate partial sums.

## 2. Charge low visits to a smaller scale

Let $M_0(Y)$ count visits at most Y on a fixed finite segment of distinct states. Ignore its last m states. At each remaining visit $x\le Y$, either a state within the next m steps (including the present) is below $Y/m^4$, or
$$
 \frac{Y}{m^4}\le T^m x
       \le Y3^{Q_m(x)-\rho m}\exp(m^5/(3Y)).
$$
The upper bound multiplies the exact one-step corrections on odd departures. In the second case $Q_m(x)\ge\rho m-O(\log m)$, so (3) applies. For each shift the low-state case costs at most $M_0(Y/m^4)$ by injectivity of shifting dates. Thus
$$
        M_0(Y)\le m+O(Y^{H-2\kappa})+(m+1)M_0(Y/m^4).
$$
Since $(m+1)m^{-4\omega}\to0$, induction over dyadic scales gives $M_0(Y)\ll Y^\omega$, enlarging the constant in the bounded range. All bounds are uniform in the segment. Pass to increasing segments and sum over octaves for the negative moments.

## 3. The survivor floor

Take $\beta=\rho-1/(\log M)^2$ at large M. Then $22/35<\beta<\log2/\log(3+1/M)$. By Floor §2 each survivor has a first maximizing date of $\beta j-Q_j$ giving a state $y\ge M$. Every prefix from y has at least a fraction $\beta$ of ones. The arriving path has all nonempty suffixes of odd proportion strictly below $\beta$. By Floor (3) each y costs $O((\log M)^4 X/y)$ starts.

For $M\le Y\le M^2$ use (3) on the octave $[Y,2Y)$ with $m=\lceil\log_2 Y/(1-\epsilon)\rceil$, since $(\rho-\beta)m=O(1)$. Rounding the interval length up to an integer in this use of (3) is harmless, or one can split into two intervals. This gives $O(Y^{H-2\kappa})$ possible y. For $Y>M^2$ the parity bijection alone through $\lfloor\log_2 Y\rfloor$ steps gives $O(Y^{h_2(\beta)})=O(Y^{0.96})$ candidates for sufficiently large M. Summing the two ranges over octaves beginning at M bounds the total by
$$
       O\left(X(\log M)^4\left(M^{H-1-2\kappa}+M^{-0.08}\right)\right).
$$
This is (1), since $H>0.94$. The critical-distribution argument of Floor now gives (2).

The only arithmetic power saving used above is (3). The fixed-floor obstruction is unchanged. A single component missing one and having minimum y could already supply an excess of order $1/y$, which is smaller than the error permitted here.
