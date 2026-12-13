# A singular binary measure at the weak square-summability threshold

**PROPOSED written theorem.** The signed low-bit coefficient in
[DYADIC_CURRENT](DYADIC_CURRENT.md) defines a finite singular
measure. Its Fourier transform has a weak $\ell^2$ bound on
**all conductors together**. A reverse estimate gives the sharp
order of the truncated square sum. The upper bound needs only
finite two-step arithmetic and Hilbert space norms. It also holds
for a vector of exact terminal grades. The lower bound uses
previous estimates of frequency information and of counted merger.

## 1. Statement

On binary Haar space $\mathbb Z_2$ use $T(2x)=x$,
$T(2x+1)=3x+2$ and the odd count $Q_n$ through n steps.
For fixed integers $e\ge0$, b write
$$
     D_n(x)=e+Q_n(3^e x+b)-Q_n(x),\qquad
     \sigma(a+2^n\mathbb Z_2)=2^{-n}D_n(a).                         \tag{1}
$$
In particular $(e,b)=(1,2)$ gives exactly $M_n$ in DYADIC_CURRENT.
For $(e,b)\ne(0,0)$ this prescription defines a nonzero finite
signed measure singular to Haar. Use
$\Gamma=\mathbb Z[1/2]/\mathbb Z$ and
$\widehat\sigma(\theta)=\int E(\theta x)\,d\sigma(x)$
where $E(t)=\exp(2\pi\mathrm i t)$. The multiplication by x
is evaluated using its residue at the order of $\theta$.
Then
$$
 \boxed{\begin{aligned}
  \#\{\theta\in\Gamma:|\widehat\sigma(\theta)|>t\}
       &\ll_{e,b} t^{-2} &&(t>0),\\
  \sum_{|\widehat\sigma(\theta)|>t}|\widehat\sigma(\theta)|^2
       &\asymp_{e,b} \log(1/t) &&(t\downarrow0).
 \end{aligned}}                                                   \tag{2}
$$
Consequently $\widehat\sigma\in\ell^p$ exactly for $p>2$ among
finite positive exponents. Also
$\sum|\widehat\sigma|^{2+\epsilon}\asymp 1/\epsilon$
as $\epsilon\downarrow0$. The signed convolution
$\sigma*\sigma$ has a density in every finite $L^p$ for $p\ge1$
by Fourier inversion from $\ell^q$ for $1<q\le2$. The convolution
of three copies has a continuous density.

The measure itself can also be obtained by subtracting the two
oriented cut capacities in
[INTERFACE §1, (5)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/iris/INTERFACE.md).
The [displacement spectrum](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/capacity/DISPLACEMENT_SPECTRUM.md)
concerns a positive spectral measure on the real circle for
the **function of b** giving total variation at $e=0$. In (2)
we fix the two arms and take Fourier coefficients **in x** on
the binary group.

### Construction and energy

Each $D_n$ depends only on $x\bmod2^n$. The next change is either
zero or a fair sign conditional on these bits. Indeed the next
bit flips both parities, by the odd numerator slopes.
The $D_n$ thus form a martingale. Use the two-arm bound from
INTERFACE (2), including its cited merger input. Except on a
union of cylinders of total mass $O_{e,b}((n+1)^{-1/2})$ the
two states and their grades including initial e have already
merged by n. On such a merger $D_j=0$ for every $j\ge n$.
Hence by orthogonality of martingale differences,
$$
  \mathbb E D_n^2\ll_{e,b}\sqrt{1+n},\qquad
            \sup_n\mathbb E|D_n|<\infty
$$
where the latter uses Cauchy–Schwarz on the surviving event.
Consistency and the variation bound give (1), for example by
extension from locally constant continuous functions.
The measure vanishes on all merged cylinders and is singular.
It has no atoms since $|D_n|\le e+n$. Its variation is
$\lim\mathbb E|D_n|$, positive for $e>0$ by its mass e,
and positive at $e=0$, $b\ne0$ by the first differing parity at
date $v_2(b)$ and the submartingale inequality.

Write $\Gamma_n$ for the points of order exactly $2^n$,
$\Gamma_0=\{0\}$. The same Cauchy–Schwarz estimate using
the positive lower bound on $\mathbb E|D_n|$ for large n
gives the reverse square bound. By Parseval,
$$
    \sum_{j=0}^n\sum_{\theta\in\Gamma_j}
                 |\widehat\sigma(\theta)|^2
          =\mathbb E D_n^2\asymp_{e,b}\sqrt n \qquad(n\to\infty). \tag{3}
$$

## 2. A finite Fourier estimate

Division by three below is the inverse automorphism of $\Gamma$.
Write $\|\theta\|$ for distance to an integer. Take a complex
Hilbert space, a linear isometry U on it and a unit vector v.
On $\Gamma_n$ for $n\ge1$ let $k_n$ be the normalized Fourier
coefficients of
$$
             x\longmapsto (-1)^{T^{n-1}x} U^{Q_{n-1}(x)}v .
$$
Its coefficients vanish off this layer since adding $2^{n-1}$
flips the sign and keeps the count. Taking U to be the shift on
an orthonormal basis and v its initial vector gives the vector
of exact-grade transforms. Scalar unit phases per odd step are
also permitted.

**Claim.** With $|\cdot|$ the Hilbert norm,
$$
   \boxed{\displaystyle
   \#\{(n,\theta): n\ge1,\ \theta\in\Gamma_n,\
                    \|\theta/3\|\,|k_n(\theta)|>t\}\ll t^{-2}.}    \tag{4}
$$
The bound is absolute. It includes the version with
$\|\theta\|$ at the cost of a factor three on amplitudes.

The one-step recurrence is
$$
 k_n(\theta)=\tfrac12\big(k_{n-1}(2\theta)
                     +E(-\theta/3)U k_{n-1}(2\theta/3)\big)
                           \qquad(n\ge2).                           \tag{5}
$$
In fact at an odd input $2x+1$ the next state is $y=3x+2$
and $\theta(2x+1)=(2\theta/3)y-\theta/3$ in the character.
For the sibling $\theta+1/2$ the sign of the second term reverses.
At the first layer $k_1(1/2)=v$.

For threshold t put $P(z)=(|z|^2-t^2)_+$. For one sibling pair
$u=(a+b')/2$, $v'=(a-b')/2$, with $b'$ an isometric image of b,
the drop
$$
        \tfrac12(P(a)+P(b))-P(u)-P(v')
$$
is nonnegative. It is at least $t^2$ when both outputs have
norm at least t. Indeed their total squared norms equal
$(|a|^2+|b|^2)/2$. With only one active output at least one
threshold is subtracted from its square, enough to cover both
half-thresholds on the input side. With both outputs active two
thresholds are subtracted. For the pairs in (5), $2\theta$
runs bijectively through the previous layer and so does
$2\theta/3$ as the pairs vary. Thus the sum of all drops through
any depth is at most $P(v)\le1$. There are at most $t^{-2}$
sibling pairs in total with both outputs of norm at least t.

The two-step constraint converts this count into (4).
Let $n\ge3$, $u=k_n(\theta)$, $v'=k_n(\theta+1/2)$,
$a=k_{n-1}(2\theta)$, $b=k_{n-1}(2\theta/3)$ and use
a', b' for their respective siblings in layer $n-1$. Here b'
denotes the sibling itself. With $\xi=E(-\theta/3)$ we have
$$
 a=u+v',\qquad \xi U b=u-v',\qquad
              a-a'=\xi^2 U(b+b')
$$
since the two parents share $k_{n-2}(4\theta/3)$.
It follows that
$$
           |1-\xi|\,|u|\le 2|v'|+|a'|+|b'|.                        \tag{6}
$$
If $\|\theta/3\|\,|u|>t$, then $|u|>2t$ and the left side
exceeds $4t$. If $|v'|\ge t$ the current sibling pair was
counted. Otherwise both parents have norm greater than t and
at least one of their siblings has norm greater than t by (6).
So one of those pairs was counted. Each counted pair is used
at most twice at its own level and at most eight times from
the next. The first two finite layers cost at most $3/t^2$
for $t\le1$, and no events occur for $t>1$. This proves (4).

## 3. From the finite estimate to the signed measure

Use scalar $U=v=1$. For $\theta\in\Gamma_n$, $n\ge1$, the
frequency is orthogonal to every term of $Q_n$ except the last
parity. That term equals one half minus one half the sign.
Thus
$$
    -2\widehat\sigma(\theta)=
                E(-b\theta/3^e)k_n(\theta/3^e)-k_n(\theta).        \tag{7}
$$
For a translation by c the multiplier in this difference has
absolute value at most $2\pi|c|\,\|\theta\|$. For the affine
generator $x\mapsto3x+2$, choose either $\phi$ with
$2\phi=\theta$ and use (5) in reverse. Its difference is
$$
    (E(-\phi)-1) k_{n+1}(\phi)
          +(E(-\phi-1/2)-1) k_{n+1}(\phi+1/2).                    \tag{8}
$$
Indeed $k_n(\theta)$ is the sum of the two coefficients and
$E(-\phi/3)k_n(\theta/3)$ is their difference. These two
generators suffice since the e-fold iterate of $3x+2$
is $3^e x+3^e-1$. For a composition the difference in (7)
telescopes, with phases of modulus one and permutations by
division by powers of three. Each term is bounded in norm by
a constant times $\|\alpha\||k_j(\alpha)|$ for frequencies
$\alpha$ on layer n or $n+1$, with bounded multiplicities.
Apply (4) to this finite sum and include the mass e at zero.
This proves the first line of (2), as well as the upper bound
in the second by summing in dyadic amplitude ranges.

## 4. A matching logarithmic lower bound

We use [LISTS §3, (3)](https://github.com/GettysburgResearch/collatz/blob/c94fe436ec675082be44a27f914552f376fce88f/research/delayed-parity-20261212/renewal/LISTS.md)
with the moment estimate in (1) there and the stated dependencies.
At the parity law $p(\alpha)=|k_j(\alpha)|^2$ the information
from level zero is $\log_2(1/p(\alpha))$, since only odd numerators
occur. The sign convention of the Fourier transform is immaterial.
Apply the cited estimate with moment two and terminal date $j-1$.
Summing on bands $2^{-l}\le\|\alpha\|<2^{1-l}$ gives
$$
    \sum_{\alpha\in\Gamma_j}
      \|\alpha\|^2 p(\alpha)\log_2^2(1/p(\alpha))\ll \sqrt j .   \tag{9}
$$
In fact the l-th band costs $O(4^{-l}\sqrt l\sqrt j)$.
Zero probabilities contribute zero.

Fix a large N and $R=B\sqrt N$ with large fixed B. On all layers
$j\le N+1$ the sum of $\|\alpha\|^2|k_j(\alpha)|^2$
over $|k_j(\alpha)|<2^{-R}$ is $O(N^{3/2}/R^2)$ by (9).
By (7)–(8) and the bounded multiplicities, outside a list of
$O_{e,b}(N4^R)$ frequencies the square sum of
$\widehat\sigma$ through layer N is therefore
$O_{e,b}(\sqrt N/B^2)$. Indeed the list includes zero and all
uses of any $|k_j(\alpha)|\ge2^{-R}$, of which there are at
most $4^R$ per layer by Parseval. Take B sufficiently large
in terms of the constant in (3). The list then carries
$\gg_{e,b}\sqrt N$ squared mass. Its entries with
$|\widehat\sigma|\le2^{-2R}$ cost only $O_{e,b}(N4^{-R})$.
This gives the second lower bound of (2) along $t=2^{-2B\sqrt N}$
and hence at all small t by monotonicity.

For the stated divergence rate integrate the truncated square
sum against $\epsilon t^{\epsilon-1}dt$ over $t>0$.
Together with the weak bound the logarithmic lower bound also
forces $\limsup_{t\downarrow0} t^2\#\{|\widehat\sigma|>t\}>0$,
since a zero limit there would give $o(\log(1/t))$ by dyadic
summation. We have not proved a positive liminf.

The spectral result controls coefficients across the entire
dyadic group. It gives no cancellation theorem for their phases
at a fixed positive integer, where the density of (1) on
shrinking cylinders can detect a failure of universal convergence.

## 5. Arithmetic replay

[DyadicCurrent.lean](DyadicCurrent.lean) checks the two-input
potential drop for integer squared norms, the implication assigning
a large output to one of three sibling pairs for integer magnitudes,
and the summation of drops. [The checker](check_dyadic_current.py)
verifies the recurrence and the two scalar formulas (7)–(8)
at all primitive characters through conductor $2^{10}$,
using exact integer coefficients modulo the corresponding
cyclotomic polynomial. See [the replay commands](DYADIC_CURRENT.md#6-arithmetic-replay).
The Hilbert space and measure arguments are written proofs.
