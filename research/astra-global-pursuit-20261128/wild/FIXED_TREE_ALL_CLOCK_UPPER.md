# All-clock critical first-upward rows vanish on each fixed predecessor tree

Fix a positive odd integer \(a\). Let \(y\to\infty\) through positive
raw states which eventually reach \(a\), omitting the finite cycle
of \(a\) if it is periodic. For arbitrary \(H>1\) with
\(X=y/H\to\infty\), all true first-upward rows satisfy
\[
              \sup_{t,q}M_H(y;t,q)=o_a(X/\sqrt{\log X}).            \tag{1}
\]
No cutoff on the raw stopping date is imposed. In particular (1)
holds over all standard-basin targets at arbitrary first-arrival
clocks. It also holds upstream of a fixed nonperiodic target in any
component, including an escaping one.

## Mark anti-concentration in a fixed-root clock row

For the full odd inverse row at \(a\) (all visits, including possible
cycle laps) write \(n,s\) for odd depth and raw total and
\(p=a2^s3^{-n}\). An odd member \(u\) has real residual
\(u/p=1-\beta_n/a\), where \(\beta_n\) is the accumulated affine
offset. Uniformly over real intervals \(J\) with \(|J|\to0\) and
cells with \(p\to\infty\),
\[
 \#\{u:U^nu=a,\ E_n(u)=s,\ u/p\in J\}=o_a(p/\sqrt{\log p}).         \tag{2}
\]
There is also the unrestricted upper \(O_a(p/\sqrt{1+\log p})\)
for \(p\ge1\). If \(3\mid a\) the positive-depth odd rows are empty.

For units use [PR 195, ROOT_CLOCKS (1)–(2), pin 3fa7ef4a](https://github.com/GettysburgResearch/collatz/blob/3fa7ef4a0011b35447a70f587b400878d5ea8ebe/research/astra-six-hour-20261127/collision/ROOT_CLOCKS.md).
The full count divided by \(p\) is
\((h(a)/a)g_n(s)+o_a((\log p)^{-1/2})\) uniformly at large \(p\),
where \(g_n\) is the positive-geometric sum kernel. If
\(|s-2n|/\sqrt n\to\infty\) and \(p\to\infty\), then
\(\sqrt{\log p}\,g_n(s)\to0\). This follows by Stirling on bounded
\(s/n\), including exponential tails away from 2, and the geometric
Chernoff bound for \(s/n\) large. The general upper follows from
the same kernel bound. It remains to handle \(|s-2n|\le K\sqrt n\)
for each fixed \(K\).

In each such central sequence, the distribution of every fixed
finite reversed prefix under plain row counting converges to the
canonical inverse law at \(a\). In fact a legal prefix of \(j\) odd
steps, total \(e\), slope \(A=3^j2^{-e}\), and odd parent \(z\)
leaves the full row \((z,n-j,s-e)\) of nominal height \(pAz/a\).
The ratio of the geometric kernels after these fixed shifts tends
to one, uniformly in the central window. The local limit thus gives
the ratio of row counts \(A h(z)/h(a)+o(1)\). This is the exact
canonical prefix probability, zero at nonunits with no continuation.
At each fixed \(j\) the limiting countable cylinder probabilities
sum to one, giving tightness and total variation for these prefixes.

At a fixed nonperiodic root the residual \(u/p\) is uniformly
approximable from a long but fixed inverse prefix. For each \(M\)
there are only finitely many positive vertices at most \(M\)
reaching \(a\), each at one depth. Beyond their maximum depth
all vertices of every inverse extension exceed \(M\).
The relative correction of the rest of the path differs from one
by \(O(M^{-\eta})\), by distinct-state reciprocal packing
[Weaver 28, (P3)](https://rstation.ai/problems/collatz/papers/28).
At a fixed periodic root, first discard prefixes making at least
\(L\) full initial backward laps. Their limiting probability is
\(\lambda_a^L\) with \(0<\lambda_a<1\). On the remainder the
same small-vertex depth bound holds after adding at most \(L\)
cycle lengths to first-hit depths. Then send \(L\to\infty\).
Consequently the physical row residual converges weakly in every
central sequence to its canonical inverse-ray law. This law is
nonatomic at nonperiodic units, by the fixed-root real dimension
result and the bounded comparison of canonical and natural laws.
[Ordinary fixed-root real fibres](../dynamics/ORDINARY_REAL_FIBRE_DIMENSION.md) ·
[Weaver 19 v2, §9.2](https://rstation.ai/problems/collatz/papers/19/v2).
At a periodic root the canonical ray exits its cycle after finitely
many backward laps almost surely, giving a countable mixture of
positive affine images of those nonatomic laws. Weak convergence
to a nonatomic probability on \([0,1]\) puts \(o(1)\) mass in
every moving interval of vanishing length. Multiplication by the
unrestricted central row upper proves (2).

## Application to a moving intermediate target

Among all positive paths ending at the indicated \(y\), their
minimum tends uniformly to infinity: if some pre-target state
\(m\le M\) occurred, then \(m\) would reach \(a\), and \(y\)
would lie on one of the finitely many paths from such \(m\) to
their first \(a\). A visit to \(a\) before \(y\) and another after
would put \(y\) on its omitted cycle. Thus, at one \((y,t,q)\),
[the simple-segment product](SHORT_CLOCK_UPPER_EXIT_ROWS.md)
places all its sources in an interval of length \(o_y(X)\).
Every arrival has \(cX\le v\le X\), uniformly.

Write \(v=2^b u\) with \(u\) odd. Append the fixed first passage
from \(y\) to \(a\), with clock \(t_y\) and grade \(q_y\).
The combined first-hit segment yields an actual odd row at \(a\)
with \(n=q+q_y,\ s=t+t_y-b\). Its nominal height is
\(p_b=2^{-b} a2^{t+t_y}3^{-(q+q_y)}\asymp2^{-b}X\),
by packing on the simple combined segment. The initial \(b\) even
steps are before the first crossing, whose final step must be odd.
The interval for \(u/p_b\) has length \(o_y(1)\), uniformly over
these splits. For each bounded \(b\), (2) gives
\(o_a(X/\sqrt{\log X})\). For \(B<b\le(\log_2 X)/2\), summing
the unrestricted bound gives \(O_a(2^{-B}X/\sqrt{\log X})\).
The remaining inputs are divisible by \(2^{\lfloor(\log_2 X)/2\rfloor}\)
and contribute \(O(\sqrt X)\) in total. First fix \(B\), take the
limits, and then increase \(B\). This proves (1).

The continuing forward records of one escaping seed are not upstream
of any fixed ordinary vertex. The fixed-tree proof rests on the
uniform avoidance of all low states before its moving targets, which
fails on those records.
