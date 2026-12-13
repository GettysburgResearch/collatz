# The square-root scale on a single ordinary orbit

**PROPOSED written theorem.** Unlike [Short](Short.md), the following
estimate has no logarithmic loss in the degree. It averages over
successive odd states. We also prove an estimate independent of
the size of the starting state. Use shortcut time and binary logs.

## 1. Setup and conclusions

For odd $k$ write
$$
       e_k(x)=1_{b_k(x)=b_k(1)},\qquad N_k=2^k-1.
$$
Thus $e_k(x)=1$ precisely at residues that are powers of two modulo
$N_k$, by [Short §1](Short.md). Let $K\ge 8$. Give the odd
$K\le k\le2K$ probabilities proportional to Euler's totient
$\varphi(k)$ and put $e(x)=\mathbb E_k e_k(x)$. The denominator
is of order $K^2$ by the elementary totient argument in
[Anchor §5](Anchor.md).

Consider n consecutive shortcut dates, before the first visit to 1,
with all states below $2^L$. On odd dates, meaning dates **with odd
state**, we have
$$
      \frac1n\sum_{i<n,\ x_i\text{ odd}} e(x_i)
              \ll \frac L{K^2}+\frac1K+\frac1n .                \tag{1}
$$
In particular for a fixed nonterminating start, take
$K/\sqrt n\to\infty$. The average over odd states alone goes
to zero. Indeed $L\ll n$ for that start, and at least a constant
fraction of the states are odd by multiplying the step bounds
$x_{i+1}\le (10/3)^{x_i\bmod 2}x_i/2$. On a terminating path
the same average tends to one, for **any** choice of K.

The scale is sharp for changing starts. Put
$Q=\prod_{K\le k\le2K}(2^k-1)$ and start at $1+4^{K^2}Q$.
The first $K^2$ odd states are $1+3^i4^{K^2-i}Q$, separated by
exactly two shortcut steps. The intervening states are twice the
next odd state. Thus $L=O(K^2)$ suffices, no state tested is one,
and **all** the readings agree at every odd state tested.

There is a second estimate independent of L. Group odd dates into
maximal runs linked by gaps of exactly two shortcut steps. Singletons
are allowed. For any interval of h consecutive shortcut dates, write R
for the greatest number of observed odd dates in one run, or zero
if none. Then
$$
     \frac1h\sum_{i\text{ odd state in interval}} e(x_i)
           \ll \frac1K+\frac1h+\sqrt{R/h+h/K^2}.                \tag{2}
$$
This permits arbitrary initial height and allows visits to one.

## 2. Short returns force exact alignment

Fix k. Let x be an odd state, and let $y=T^t x$ with $t>0$,
$4t+3\le k$. There are odd positive integers A and C satisfying
$$
            2^t y=Ax+C,\qquad A>1,\qquad A+C\le4^t.
$$
Start with $(3,1)$, keep the pair on an even step and replace
it by $(3A,3C+2^t)$ on an odd step from date t.

Suppose $e_k(x)=e_k(y)=1$. Write $x\equiv2^p$ with $0\le p<k$.
If $p>0$ and $2t+p<k$, then $A2^p+C$ is an odd integer bigger
than one and smaller than $N_k$, congruent to a power of two.
This is impossible since every such residue is represented by
$2^i$, $0\le i<k$. If $2t+p\ge k$, multiply the congruence by
$2^{k-p}$. Now $A+C2^{k-p}$ gives the same contradiction since
$2t+k-p\le4t<k$. Thus $p=0$.

[Windows.lean](Windows.lean) proves this alignment statement from
the residue test for the true shortcut iterates. Hence each
**unaligned** odd match, one with $x\not\equiv1\pmod{N_k}$,
is followed by a gap of order k before any next match. Its
contribution on an interval of h dates is $O(1+h/k)$, including
a possible final mark.

## 3. The joint cost of aligned readings

For any positive integer z the odd k in the range with
$N_k\mid z$ satisfy
$$
                       \sum_k\varphi(k)\ll\log(2z).
$$
Indeed the lcm is divisible by the product of the evaluations
$\Phi_k(2)$, by the exact lcm identity in [Anchor §2](Anchor.md).
Also $\log\Phi_k(2)=\varphi(k)+O(1)$ by expanding each
$\log(2^d-1)=d+\log(1-2^{-d})$ in the Möbius formula, whose
absolute errors are summable over all d. The bounded small values
cause at most a constant loss since $\varphi(k)\to\infty$
(for instance $\varphi(k)\ge\sqrt{k/2}$ by prime powers).
Apply this to $z=x_i-1$ on odd dates with $x_i>1$. The unaligned
bound of §2 proves (1).

For (2), take two aligned odd dates in different runs, with t
steps between them. Then $N_k\mid A+C-2^t$ using the same
affine expression, without any restriction on t. This difference
is nonzero. Otherwise the word run from 1 would give 1 after
t steps. Indeed for any prescribed word with integral output on
input 1, each intermediate output is integral, since later linear
numerators have odd leading coefficient. Integrality at one step
forces the correct parity. Thus the true word would be that of 1,
with t even and every successive odd gap equal to two, contradicting
the distinct runs. Hence the total probability of alignment at
both dates is $O(t/K^2)$ by the lcm estimate. The expected square
of the number of aligned odd dates is at most $hR+O(h^3/K^2)$,
by separating same-run pairs. Cauchy–Schwarz proves (2).

## 4. The critical scale

For a fixed nonterminating start for which $n^{-1}\log x_n$
has a limit, (1)'s conclusion holds even with $K\asymp\sqrt n$.
A run of r twos beginning at date i satisfies
$$
           x_{i+2r}-1=(3/4)^r (x_i-1).
$$
The limiting rate is nonnegative and replacing $x_i$ by $x_i-1$
changes its log by at most one. The log errors from the limiting
linear function are uniformly $o(n)$ through date n. Thus the
longest such run is $o(n)$. Apply (2) on equal subintervals of
length about $n/J$ for a fixed J, take a limsup and then let J grow.

This proof cannot assume a limiting escape speed in general.
At the critical scale a positive limiting upper average on a
nonterminating path would force a subsequence with a macroscopic
alternating segment and failure of that limit. No lower bound for
the match average along every positive orbit is known here.
