# Positive rational counterexamples at nonclosing moduli

**PROPOSED.** See [Closing.md](Closing.md) for notation and the
closing-divisor estimate. We modify the resonance construction of
[El Jaouhari, rStation 445 v2][445], especially Lemma D and Remark 5.
The unrestricted counterexamples there have the opposite sign.
Here the tail has **fewer** than $t$ ones. We clear the resulting
power-of-three denominator and budget the prefix entropy against it.

## Statement

Write $\gamma=\log_2 3$. There are sequences on **both** sides
$2^n<M$ and $M<2^n$, with $M\asymp2^n$, $\gcd(M,6)=1$, a single
weight $k$ with $3^k<2^n$ and $n-\gamma k=O(1)$, and a nonzero residue
$a$ for which
$$
 F_{n,k}(a;M)\ \ge\ 2^{c n-O(\log n)},\qquad
 c=\frac{2(\gamma-1)}{3\gamma}\log_2(4/3)>0.10.
$$
We count only primitive binary words, thus distinct positive rational
points of least shortcut period $n$. On the $M<2^n$ side one can take
$n=\lceil \gamma k\rceil$ for every sufficiently large $k$.

The modulus concerns the unreduced **numerator**, as in Lagarias's
question. It does not divide $D=2^n-3^k$ for these parameters. This
does not produce any ordinary integer cycle.

## Proof

Let $b$ grow through integers and put
$$
 M=3^b-2^b,\quad
 j=\left\lfloor\frac{(\gamma-1)b-1}{6}\right\rfloor,\quad
 t=4j,\quad q=3j,\quad d=2q,\quad n_0=b+d.
$$
Thus $\gamma b-7<n_0\le\gamma b-1$. Take the words
$$
 x\,1^{b-t}\,y\,0^{n-n_0},\qquad
 |x|=t,\quad |y|=d,\quad \mathrm{wt}(y)=q .
$$
Use either of these parameter choices.

| $n$ | $\mathrm{wt}(x)$ | $k$ | modulus |
|---|---|---|---|
| $n_0$ | $j-5$ | $b-5$ | $2^n<M<128\cdot2^n$ |
| $\lceil\gamma b\rceil$ | $j$ | $b$ | $2^n/3<M<2^n$ |

The inequalities hold for large $b$. In the first row positivity uses
$5\gamma>7$. In the second row, $D/M<2$ eventually and $D=M$ would
give $2^n+2^b=2\cdot3^b$, impossible modulo four. Each word contains a
ones run longer than $k/2$ since $t/b\to 2(\gamma-1)/3<1/2$. A
nonconstant proper power would repeat that run cyclically, so all
these words are primitive. A word fixes the point $N(w)/D$, which
follows its bits because $D$ is odd and each rotated numerator has
the required parity. A shorter period of the point would therefore
shorten the word. Numerator injectivity at fixed length and weight
is recalled in [Closing.md](Closing.md).

Take all prefixes of the specified weight. Restrict $y$ to the form
$y'1$ where $2N(y')\le(q-1)2^{d-1}$. At least
$\binom{d-1}{q-1}/(d-1)$ choices remain. Indeed $3^{q-1}\le 2^{d-1}$,
and a suitable rotation of every $y'$ works by the small-numerator
cut in [Closing.md](Closing.md). Thus
$$
 3^q<2^{d-1}\le N(y)\le (2q+1)2^d
$$
for large $b$. Also $N(x)+2^t\le3^t$, since replacing a zero with a
one increases the numerator and $N(1^t)=3^t-2^t$.

Concatenation and $q+j=t$ give the exact identity
$$
 \begin{aligned}
 3^j N(w)&=3^b(N(x)+2^t)+2^b3^j(N(y)-3^q)\\
         &=M(N(x)+2^t)+2^b W,\\
 W&=N(x)+2^t+3^j(N(y)-3^q).
 \end{aligned}
$$
Here $0<W\le (2q+2)3^j2^d<M$ eventually, since $3^t=3^j3^q$ and
$\gamma j +d<\gamma b-\Omega(b)$. So each $W$ gives one **nonzero**
residue. Averaging over its range gives the desired occupancy since
$$
 \binom{d-1}{q-1}=\frac12\binom{2q}{q}
                   \ge \frac{2^{d-1}}{d+1},\quad
 \binom{4j}{j}\ge\frac{(4^4/3^3)^j}{4j+1}.
$$
The second inequality is the mode bound for the binomial law with
success probability $1/4$, and shifting the weight down by five
costs a bounded factor. After dividing by $3^j$ the remaining
exponential is $(4/3)^{4j}$, as claimed.

## A barrier to targeting residue zero in this construction

For arbitrary words $y$ of weight $q\ge1$, if $3^q-N(y)>0$, then
$y$ is $1^q$ with trailing zeros or $1^{q-1}01$ with trailing zeros.
Indeed the running ratio $(3^{\mathrm{wt}(v)}-N(v))/2^{|v|}$ on
prefixes $v$ starts at one, updates by $r\mapsto r/2$ on zero and
$r\mapsto(3r-1)/2$ on one. After the first zero it equals $1/2$.
After one more step it equals $1/4$. From then on any one makes it
negative, irreversibly.

In the same decomposition, if $|W|<M$ then residue zero forces
$W=0$, hence one of these two tails. Either tail determines $N(x)$
and so at most one prefix of fixed weight. This argument does not
cover larger $|W|$ or other word shapes.

[445]: https://rstation.ai/problems/collatz/papers/445/v2
