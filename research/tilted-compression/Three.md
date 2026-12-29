# A ternary channel retaining two hidden gaps

**Explore · PROPOSED, written proof.** This is the channel
estimate for [Tilt](Tilt.md), using the notation of
[Runs §1](../compression/Runs.md). All norms on finite groups
use uniform probability. Write $b=31/20$. The objective is
$$
                  \|P g\|_{b/(1-\lambda)}\le\|g\|_b             \tag{1}
$$
for nonnegative $g$. The operator $P$ averages translates
by a noise digit, either binary or ternary. The gain here
comes from how much of the input is revealed in the trit
chain rule.

## 1. Binary channel

For a Bernoulli digit of bias $p$, (1) holds whenever
$q=b/(1-\lambda)\ge2$ and
$$
                        (q-1)(1-2p)^2\le b-1 .
$$
This is the usual two-point hypercontractive estimate.
For completeness write $g=c\pm z$, $Pg=c\pm(1-2p)z$.
For a fair sign $\varepsilon$ the function
$\|c+s z\varepsilon\|_r^2$ has zero derivative at zero
and second derivative at most $2(r-1)z^2$ for $r\ge2$,
at least $2(r-1)z^2$ for $1<r\le2$. Indeed differentiating,
the term from the outer second derivative has sign $2-r$
when nonzero, and the other term equals
$$
   2(r-1)z^2(\mathbb E|f|^r)^{(2-r)/r}\mathbb E|f|^{r-2},
                 \qquad f=c+s z\varepsilon .
$$
Apply Jensen to $|f|^r$ with exponent $(r-2)/r$.
If $c=0$ check directly. Otherwise the first derivative
is continuous across any zero coordinate and one can
integrate separately on the intervening intervals.
Integrating twice at $q$ and at $b$ proves the claim.

## 2. Ternary reference

In a length-$\ell$ block of fixed odd count $m$, read in
reverse, and write $G_1,\ldots,G_m$ for the gaps up to
and including the ones. Its numerator is
$$
           Z=2^\ell\sum_{j=1}^m 3^{j-1}2^{-G_1-\cdots-G_j}.
$$
Use the auxiliary law of independent geometric gaps
$\Pr(G=s)=p(1-p)^{s-1}$ on $s\ge1$ with $p=.635$.
The expression for $Z$ then defines a residue modulo $3^m$
using modular inverses, even for gap lists longer than
$\ell$ in total. Write $Q_Z$ for its law. The KL cost
of any actual residue law relative to $Q_Z$ is at most
the word's cost relative to Bernoulli letters of bias $p$.
Indeed on an actual gap list the auxiliary probability
is at least the Bernoulli word probability since it has
not charged the leading zeros. First compare the two
costs on the list, which determines the actual word, then
use data processing. This holds also for every conditional
law of actual words with the stated totals.

At trit $j\ge3$ use the conditional law under $Q_Z$ given
the **lower trits of $Z$**, leaving the gaps hidden.
This law is a mixture of translates and unit multiples of
the following six laws. For three fresh gaps put
$$
         V=2^{-G_1}+3\,2^{-G_1-G_2}+9\,2^{-G_1-G_2-G_3}
                                                      \pmod{27}.
$$
Take the high trit given each possible lower residue modulo
nine, i.e. one of $1,2,4,5,7,8$. To see the mixture, further
condition on the first $j-3$ gaps. Subtract their known
contribution and remove $3^{j-3}$. The remaining expression
modulo $27$ is a known unit times $V$. The known lower
trits fix $V\bmod 9$ and impose no other condition on the
last three of the first $j$ gaps. Translation and multiplication
by a unit act on the new trit by an affine permutation because
its lower residue is fixed. Finally average over the extra
conditioning. The important point is that the last two
**previous** gaps have not been revealed individually.

## 3. Cubic output norm on three points

For each of the six laws, (1) holds at $q=3$, i.e.
$\lambda=29/60$. It therefore holds for the above conditional
laws by relabeling and the triangle inequality.

Here is the proof and the finite criterion. Let $P$ average
translation by a trit with probabilities $p_0,p_1,p_2$.
Put $\omega=\exp(2\pi i/3)$ and
$c=p_0+p_1\omega+p_2\omega^2$. By homogeneity assume
$\mathbb E g=1$ for $g\ge0$, the zero case being trivial.
Write $g=1+w$ with $w(j)=z\omega^j+\bar z\omega^{-j}$,
$s=|z|\le1$. Then
$$
     \mathbb E w^2=2s^2,\qquad \mathbb E w^3=2\Re z^3,
     \qquad
     \mathbb E(Pg)^3=1+6|c|^2s^2+2\Re(c^3 z^3) .
$$
Reversing translation replaces $c$ by its conjugate.
Write $D=b(b-1)$, $F=D(2-b)/3$, $r=3/b$. The cubic
Taylor polynomial of $t^b$ at one is a lower bound for
$t\ge0$ by positivity of the fourth derivative on
$(0,\infty)$ and continuity at zero. Thus
$$
                    \mathbb E g^b\ge1+D s^2-F\Re z^3 .
$$
The increment above one is at least $(D-F)s^2$. Also
$\mathbb E g^b\le 3^{b-1}<2$. On $[1,2]$ the second
derivative of $t^r$ is at least $.95r(r-1)$ because
$2^{-2/31}>.95$. Therefore
$$
  (\mathbb E g^b)^r\ \ge\
    1+rD s^2-rF\Re z^3+K s^4,\qquad
                      K=.95\,r(r-1)(D-F)^2/2 .
$$
Comparison gives (1) if
$$
     A=rD-6|c|^2>0,\qquad
                       4KA\ge |rF+2c^3|^2 .                    \tag{2}
$$
Indeed after subtracting the output moment and dividing
by $s^2$ for $s>0$, the lower bound is
$A-|rF+2c^3|s+Ks^2$.

The [exact check](check.py) sums the geometric probabilities
modulo $18,6,2$ respectively, sufficient periods for the
three gaps. It forms the conditional laws and checks (2)
by rational arithmetic using
$$
 |c|^2=(3\sum_j p_j^2-1)/2,\qquad
                  \Re c^3=\prod_j(3p_j-1)/2 .
$$
Here the final division by two is after the entire product.
The smallest difference in the second inequality exceeds
$.006$.

## 4. Correlated replacement

As in [Channel §§2–3](../cycle-pressure/Channel.md),
the single-digit consequence of (1) by the variational
formula is
$$
 D(U-B\Vert u)\le(1-\lambda)D(U\Vert u)
                        +b\,\mathbb E D(B\mid U\Vert Q),
$$
where $u$ is uniform on the digit alphabet, $Q$ the noise
reference, and subtraction is modular. Indeed test by $g$,
use conditional divergence to replace the noise at cost
$b$ by $b\log P(2^{g/b})(U)$, and apply the variational
formula to $U$ with coefficient $1-\lambda$. The remaining
log term is bounded by $\log\mathbb E_u 2^g$ by (1).

For a ternary block apply the inequality to $U-Z\bmod 3^m$
trit by trit, conditioning on lower input trits of $U$
and lower noise trits of $Z$. These give the lower output
and the current carry. Take the conditional reference from
§2. Charge the first two trits at full cost $O(1)$, since
the estimate was proved only from trit three. The chain
rule interleaving the two inputs gives
$$
 D(U-Z\Vert u)\le
        (1-\lambda)D(U\Vert u)+b\,\mathbb E D(Z\mid U\Vert Q_Z)
                                                            +O(1),
$$
where $u$ now denotes the uniform law on the entire digit
list. In detail the sum of the input and noise costs with
weights one is their joint divergence from $u\times Q_Z$.
The input costs alone sum to at least $D(U\Vert u)$,
so weighting them by $1-\lambda<b$ gives the claim.
Use §2 to charge the last conditional cost to the actual
word. In particular earlier gaps need never be given
as side information to the conditional divergence.

For binary blocks use the reading rule in
[Replacement §2](../compression/Replacement.md), replacing
its two weights $1/5,2$ by $1-\lambda,b$. Beyond the word
the known translation costs an extra $\lambda$ per bit.
The resulting analogue of [Runs (2)](../compression/Runs.md)
is
$$
  I(B';G)\ \le\
    (1-\lambda)I(U;G)+bD_i+\lambda P_i\mathbf1_{\rm binary}
                                                       +O(\log k).
$$
Here $P_i$ is the maximum suffix excess, $U$ is a fresh
uniform replacement and $G$ the resulting observation.
Indeed apply the preceding divergence estimates conditionally
on $G$, then use the same data processing as in Runs,
since $G$ is determined by $U$ and the remaining data.
The lift and wrap costs of Runs are unchanged.
