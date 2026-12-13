# Two short-word cutoffs for an inverse moment on the trit grid

**Proposed elementary theorem.** Both cutoffs use only the common
real and ternary offset of a finite gap word. No stationary real
density, natural density or quantitative arrival theorem is
assumed. The longer cutoff measures *all* failures of positive
Collatz and has exponentially summable upward variation. At the
shorter cutoff only escape remains in the limit. For the second
inverse moment the total shortfall below this latter limit is
summable over all depths, with an absolute bound. We do not prove
that either limit vanishes.

The input and output residue correspondence is the one used in
[PR 237, TRIT §1](https://github.com/GettysburgResearch/collatz/blob/9f319648d10ae47dd28d0f8ab412c23b3dcf254a/research/delayed-parity-20261212/harmonic/TRIT.md)
for binary words and
[PR 229, Diagonal §2](https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DIAGONAL.md)
for odd starts. The emphasis here is on the tilted positive moment
and one-sided regularity of its actual finite cutoff sums.
Compare [Signed mesh](SIGNED_MESH.md) for a signed divisibility
filter and [Harmonic](HARMONIC.md) for a calculation on the other
side of the offset.

## 1. A finite observable

For $j\ge1$ form all gap words $g_1,\ldots,g_j\ge1$, with
$t_i=\sum_{h=1}^i g_h$, $t=t_j$. Write
$$
 B=\sum_{i=1}^j3^{i-1}2^{t-t_i},\quad R=B/2^t,\quad
 0<y<2\cdot3^j,\quad y\ {\rm odd},\qquad
                   2^t y\equiv B\pmod {3^j}.
$$
Use the unique such y, before making any comparison with the real R.
For $s>1$ let the letters be independent with
$\Pr_s(g)=(2^s-1)2^{-sg}$. Define
$$
\begin{aligned}
 P_j(s)&=\left(\frac{3^s}{2^s-1}\right)^j
             \mathbb E_s[(y-R)^{-s}\mathbf1_{4t\le7j}],\\
 Q_j(s)&=\left(\frac{3^s}{2^s-1}\right)^j
             \mathbb E_s[(y-R)^{-s}\mathbf1_{2^t\le3^j}].
\end{aligned}
$$
The two word sums are finite. Their summands in the expanded
expectation after normalization are $(3^j/(2^t y-B))^s$.
We prove $y>R$ below. In particular $P_j(2)$ uses rational
arithmetic with positive weights. The prefactor there is $3^j$.

Let $F$ be the positive odd integers never reaching one under
$Sx=(3x+1)/2^{v_2(3x+1)}$, and $D$ those tending to infinity.
Let $Z_A(s)=\sum_{x\in A}x^{-s}$, with empty sum zero. Then
$$
                 P_j(s)\to Z_F(s),\qquad Q_j(s)\to Z_D(s).        \tag{1}
$$
Consequently $P_j-Q_j$ detects exactly the starts reaching
nonstandard cycles in the limit. For **any** $s_j\to\infty$,
$$
 P_j(s_j)^{1/s_j}\to 1/\min F,\qquad
 Q_j(s_j)^{1/s_j}\to 1/\min D,                                   \tag{2}
$$
using zero on the right for empty sets.

Here are one-sided estimates without any stopping-time bound.
Set $\theta=2^{7/4}/(10/3)>1$ and
$L_j(s)=\sum_{n>\theta^j}n^{-s}$ over positive integers n.
$$
 \boxed{\begin{aligned}
     Z_F(s)&\le P_j(s)+L_j(s),\\
     P_{j+1}(s)&\le P_j(s)+L_j(s),\\
     \sum_{j\ge1}(Z_D(2)-Q_j(2))_+&\ll1 .
 \end{aligned}}                                                   \tag{3}
$$
In fact $P_j(s)+\sum_{i\ge j}L_i(s)$ is decreasing, with
an exponentially small added tail $O_s(\theta^{-(s-1)j})$.
The last bound in (3) holds for every s sufficiently close to
two, with a constant depending on s. The directions matter.
These estimates do not bound delays on trajectories that
eventually converge.

## 2. Decoding and the longer cutoff

Reverse the gaps on y by $p_0=y$, $p_i=(2^{g_i}p_{i-1}-1)/3$.
The congruence ensures each numerator is divisible by three,
by reducing modulo three and removing the first term successively.
Each output stays positive odd, since $2^{g_i}p_{i-1}-1$
is positive odd. Thus $x=p_j=(2^t y-B)/3^j$ is a positive
odd integer and $y>R$. Its first j odd gaps in forward order
are exactly $g_j,\ldots,g_1$, and $S^j x=y$.

For each word the possible positive odd endpoints are the progression
$y+2\cdot3^j\mathbb Z_{\ge0}$, hence its possible starts are
$x+2^{t+1}\mathbb Z_{\ge0}$. Also $x<2^{t+1}$ by minimality
of y in its class and $B>0$. Conversely any odd start whose
j gaps have sum $t=t_j(x)$ and with $x<2^{t+1}$ occurs in
the construction, since the other representatives all start
above this bound. In particular **every positive odd $x<2^{j+1}$**
is represented, and distinct words give distinct starts.
These observations identify each sum with a subseries of
$\sum_{x>0\ {\rm odd}}x^{-s}$ cut by the indicated clock.

Until reaching one all odd departures are from values at least
three. Thus, including the step into one,
$$
        2^{t_j(x)}S^j x\le(10/3)^j x.
$$
For $x\le\theta^j$ this gives the longer cutoff and the required
representative bound whenever the first j departures avoid one.
After arriving at one the excess $4t_j(x)-7j$ increases by one
per step. Hence for $x\le\theta^j$ membership cannot change
from absent at j to present at $j+1$. This proves the first two
lines in (3) and the first limit in (1) by dominated convergence.

As a finite implication, if $M^4 10000^j\le10368^j$ and
$P_j(s)<M^{-s}$, every positive integer at most M reaches one.
Indeed a failing odd part through M would itself supply a
term of at least $M^{-s}$, and $\theta^4=10368/10000$.
This certificate does not claim to be faster than forward testing.

## 3. The shorter cutoff

For any positive odd x put
$$
    U_j(x)=\prod_{i<j}\frac{3S^i x}{3S^i x+1},
    \qquad 2^{t_j(x)} S^j x =3^j x/U_j(x).
$$
On a bounded orbit $U_j(x)\to0$, so the shorter cutoff
$S^j x\ge x/U_j(x)$ eventually fails. On an escaping orbit
all states are distinct and $U_j(x)\ge c>0$ for an absolute c
by the elementary estimate below. Thus eventually the shorter
cutoff holds. Together with the representative bound this proves
the second limit in (1).

For clarity, use the shortcut $T(2v)=v,\ T(2v+1)=3v+2$.
On a simple escaping path all states are distinct and all
same-length forward images are distinct. In an octave
$2^k\le z<2^{k+1}$ count its states by the number q of odd
departures in the next k shortcut steps. Every k-bit parity
word occurs once on this full octave by induction, since
adding $2^r$ keeps r parities and flips the next one. Hence
$q>3k/5$ holds for at most $3^k/2^{3k/5}$ starts by summing
$2^q$. For $q\le3k/5$, every image is bounded above by
$2\cdot3^{3k/5}+(3/2)^k$, by summing the geometric majorant for
the successive additive corrections. Distinctness gives at most
that many such starts on the path. With
$$
          \delta=1-\log_2\max(3/2^{3/5},\,3^{3/5},\,3/2)>0,
$$
the number through Y is $O(Y^{1-\delta})$, uniformly in the path.
Thus the sum of reciprocals on the path is bounded by an
absolute constant by summing octaves. Since
$-\log U_j(x)\le\sum_{i<j}(3S^i x)^{-1}$, the stated lower
bound follows. This is the same octave mechanism as in the
[cutoff determinant](https://github.com/GettysburgResearch/collatz/blob/ed57295628b82c0c13f7120d83f627d3d4ee3bf2/research/dual-trace-20261213/README.md).

For $x\in D$ every missed shorter test has either $x\ge2^{j+1}$
or $S^jx<x/c$. The number of such j is
$O(1+\log x+x^{1-\delta})$, uniformly. Sum against $x^{-s}$
for $s>2-\delta$ and discard any surplus from nonescaping
starts. This proves the last assertion of (3).

Finally each fixed positive odd x has eventually constant
membership in the two word sums. For any fixed positive M
the contribution of $x>M$ to the power $1/s_j$ has upper limit
at most $1/M$ by comparison with the integer power sum.
For a nonempty limiting set include its minimum and take M
through all smaller candidates. For the empty set take $M\to\infty$.
This proves (2) without a restriction relating $s_j$ to j.
