# A Fourier gap through a fixed number of bottom places

**Explore · PROPOSED, written proof.** Use binary logs, write
$e(t)=\exp(2\pi i t)$, and put $n=\log N$. A gap here means
a bound by $1-\delta$ with $\delta>0$ fixed. It is weaker than
decay to zero and complementary to the latter at growing margins
in [Oscillation](../edge-digits/Oscillation.md). It suffices
for a [local Gaussian law](Gaussian.md) of actual shortcut sums.

## 1. Mantissas without an upper height bound

Let $x_i$, $0\le i<N$, be consecutive positive odd Collatz states.
Assume $N^{a}\le M\le N^B$ for fixed $0<a<B$ and at most
$N^{1-\eta}$ of the states are below $M$, for some fixed $\eta>0$.
Allow repeated states. Put
$$
  m_i=2^{\theta_i},\quad\theta_i=\{\log x_i\},\quad
  Z_i(\xi)=\xi m_i+P(i)+G(S_i).
$$
Here $P$ is any bounded-degree real polynomial, $S_i$ any labels
of bounded Shannon entropy at a uniform date, and $G$ arbitrary.
There are $c,\delta>0$ depending only on these fixed parameters
and bounds such that
$$
       \left|N^{-1}\sum_i e(Z_i(\xi))\right|\le1-\delta
                         \qquad(N^a\le|\xi|\le cM).              \tag{1}
$$
This includes arbitrary functions of any fixed number of
parity digits. It also bounds the best possible correlation
with unit complex phases selected from such a label, by
optimizing $G$. The input need not be in a fixed height ratio
or even have polynomially bounded maximum.

Indeed take $u_i=\xi m_i$. By the angular discrepancy estimate
of [Rotation](../bulk-digits/Rotation.md), with a smaller
upper exponent than $a$ there, every atom of
$\lfloor u_i\rfloor$ has probability
$O(|\xi|^{-1}+N^{-c_0})$ for some $c_0>0$. The mantissa
is monotone in angle with derivative bounded below. The
implied entropy is at least $c_1n$ for large $N$.
The integer part has absolute value at most $2N^B+1$,
so [Transport (1)](Transport.md) holds with
$K=\lceil(B+1)n\rceil$. At every date with $x_i\ge M$,
$$
   2^{a_i^*}u_{i+1}=3u_i+\xi\,2^{-\lfloor\log x_i\rfloor},
   \qquad a_i^*=\lfloor\theta_i+\log(3+1/x_i)\rfloor\in\{1,2\}.
$$
Hence the error is at most $2|\xi|/M$. Transport (4)
gives (1) for small enough $c$.

More generally Transport (3) gives for
$L_0\le L\le\min(c_2 n,\log(M/(2|\xi|)))$,
$$
 H\!\left(\lfloor 2^L\{Z_i(\xi)\}\rfloor\mid S_i\right)
                                      \ge c_3 L-H(S_i) .       \tag{2}
$$
The constants in (2) may be taken independent of the labels.
Thus even if $L\to\infty$ arbitrarily slowly, an observed
word of $o(L)$ parity bits leaves a positive linear amount of
entropy at the stated resolution.

## 2. Physical frequencies on the shortcut clock

Let now $X=(x_i)_{i<N}$ be consecutive **distinct** positive
states of $T(2x)=x,\ T(2x+1)=3x+2$, with $\max_i x_i\le N^B$.
Fix $0<b<125/117$. There are $\delta,c>0$ such that
$$
     \left|N^{-1}\sum_i e(\alpha x_i)\right|\le1-\delta
                        \qquad(N^{-b}\le|\alpha|\le1/2).         \tag{3}
$$
On the smaller range $N^{-b}\le|\alpha|\le c$ one can add
the twists $P(i)+G(S_i)$ of (1), with $c,\delta$ then also
depending on their fixed bounds. The analogue of (2) holds
for $Z_i=\alpha x_i+P(i)+G(S_i)$ and
$L_0\le L\le\min(c_2 n,\log(1/|\alpha|))$.

In fact [Hybrid](../compression/Hybrid.md) gives
$O((1+|\alpha|^{-1})^{.936})$ states in each inverse image
of an integer under $x\mapsto\lfloor\alpha x\rfloor$. Thus
the maximum atom is $O(N^{.936 b-1})$ and Transport (1)
holds as in §1. For $b<1$ distinctness suffices without
Hybrid. The real transition error for $u_i=\alpha x_i$
is at most $|\alpha|$ by $2u_{i+1}=3^{x_i\bmod2}u_i+
\alpha(x_i\bmod2)$. This proves the claims for small $|\alpha|$.

To extend (3) to the remaining frequencies observe that the
odd proportion is $1/\log 3+o(1)$, by telescoping $\log x_i$.
The total additive correction is $O(\sum 1/x_i)=O(\log N)$
by distinctness, and the endpoints change the logarithm by
at most $Bn$. If the untwisted modulus tends to one,
$\alpha x_i$ is within $o(1)$ modulo one of a common $t$
outside $o(N)$ dates. Using an even transition with both
dates good gives $2t=t+o(1)$ modulo one. Using an odd one
gives $2t=3t+\alpha+o(1)$ modulo one. Thus
$\|\alpha\|_{\mathbb R/\mathbb Z}\to0$, impossible when
$c\le|\alpha|\le1/2$. This last argument is for untwisted
phases. At $\alpha=1/2$ a parity label can of course cancel
the phase exactly.

## 3. Full range in bounded strips

Suppose in §2 that also $X\subset [M,FM]$ for a fixed $F$.
Then for every fixed $\epsilon>0$,
$$
     \left|N^{-1}\sum_i e(\alpha x_i)\right|\le1-\delta_\epsilon
                          \qquad(\epsilon/M\le|\alpha|\le1/2).   \tag{4}
$$
No use of Hybrid is needed for (4). Use the odd subsequence,
which has $\gg N$ indices. Its angles have power discrepancy
$O(N^{-c_0})$ by Rotation since $M\gg_F N$. Put
$z=M|\alpha|$. For $z\ge N^{c_0/2}$ the fraction of odd
indices in any one atom of $\lfloor\alpha x_i\rfloor$
is $O_F(1/z+N^{-c_0})$ by splitting into the bounded number
of octaves. Hence the same integer part among **all** dates
has entropy $\gg n$, by conditioning on oddness.
Use the preceding proof of (3) with this input.

For $\epsilon\le z<N^{c_0/2}$ and any fixed small $\tau>0$,
a phase $\alpha x_i$ within $\tau$ of a given point modulo one
restricts the odd mantissa to a union of $O_F(1+z)$ intervals
of total length $O_F(\tau(1+1/z))$, again taking the union
over the possible heights. Discrepancy gives an upper
proportion $O_F(\tau(1+1/\epsilon))+o(1)$ among the odds.
For $\tau$ small this is below $1/2$. This prevents moduli
tending to one on the full sample, proving (4).

None of these estimates yields exact unbiasedness of any
fixed parity or physical bit. For an unrestricted upper
height one cannot expect (3), as all the low bits can be
prescribed by taking the start sufficiently close to $-1$
in the binary metric.
