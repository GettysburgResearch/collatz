# An elliptic curve for each odd departure

**Explore · PROPOSED.** Section 1 uses classical theorems. Sections 2–4
are **conditional** on the specific OpenAI preprints listed in
[Sources](Sources.md). The statements are about prime averages on
arbitrary *fixed lists*, with explicit dependence on their changing
length and height. They do not presume that a Collatz path is random.

For the odd return of $T(2v)=v,T(2v+1)=3v+2$, write
$2^a y=3x+1$ with $y$ odd. The correction to multiplication by
$3/2^a$ is $r(x)=2^a y/(3x)$. Put
$$
 j_x=r(x)^2,\quad A=(3x+1)^2,\quad B=9x^2,\quad D=1728B-A,
 \qquad E_x:\ v^2=u^3+3ADu+2AD^2.
$$
Use only $x\ge1$ with $3\nmid x$, which includes every odd state
from the second onwards. The family also makes sense on even units
by setting $r(x)=1+1/(3x)$.

At a prime of good reduction of the displayed model let
$$
 z_p(x)=\frac{p+1-\#E_x(\mathbb F_p)}{2\sqrt p}.
$$
At other primes put $z_p(x)=0$. Write $d\sigma(z)=(2/\pi)
\sqrt{1-z^2}\,dz$ on $[-1,1]$. Fix once and for all a smooth
nonnegative function $w$ supported in $(1/2,3)$ and at least one on
$[1,2]$. The prime law at $P$ gives mass proportional to
$w(p/P)\log p$. All estimates involving this law take $P$ sufficiently
large. For **bad event upper bounds** this dominates the uniform law
on primes in $[P,2P]$ up to a constant by the prime number theorem.

## 1. One prime separates all geometric isogeny classes

**C1.** The $E_x$ have the indicated $j$-invariant, have no complex
multiplication, and are pairwise nonisogenous even over
$\overline{\mathbb Q}$. Their conductors $N_x$ satisfy
$\log N_x\ll\log(2x)$.

Indeed the discriminant is
$-16\cdot108 A^2 D^3(A+D)$ and the usual formula gives
$j=1728 A/(A+D)$. Ogg's formula bounds each conductor exponent
by the valuation of the minimal discriminant and hence that of
this model. Nonintegrality at three precludes complex multiplication.

At three, $v_3(j_x)=-2$ and $9j_x\equiv1\bmod3$.
The Tate parameter $q_x\in\mathbb Q_3$ exists after allowing
a quadratic twist of the curve, and the inverse series
$q=1/j+O(1/j^2)$ has integral coefficients. Thus
$$
                 v_3(q_x)=2,\qquad q_x/9\equiv1\bmod3 .
$$
A geometric isogeny is defined over some finite extension where
both curves have split multiplicative reduction. Tate uniformization
then gives $q_x^m=q_y^n$ for positive integers $m,n$. Valuations
give $m=n$, and $q_x/q_y$ lies in the torsion-free group
$1+3\mathbb Z_3$. Hence $q_x=q_y$, so $j_x=j_y$ and $x=y$.
The square in $j_x$ removes a possible minus sign at this step.

Classical references are [Tate uniformization and the isogeny
criterion, introduction pp. 3–4](https://duepublico2.uni-due.de/servlets/MCRFileNodeServlet/duepublico_derivate_00077756/Habilitation_Gehrmann.pdf),
[Silverman, *The Arithmetic of Elliptic Curves*, Appendix C §14](https://www.math.ens.psl.eu/~obenoist/refs/Silverman.pdf),
and [Ogg's formula](https://mathworld.wolfram.com/LocalConductorExponent.html).

## 2. Simultaneous tensor estimates

Let $U_m$ be the Chebyshev polynomial of the second kind, with
$U_m(\cos t)=\sin((m+1)t)/\sin t$ by continuity.
These are orthonormal for $\sigma$, with $U_0=1$.
For distinct $x_i$ as above, $1\le i\le k$, write
$L=1+\sum_i\log(2x_i)$. For nonnegative integers $m_i$ put
$M=\sum_i m_i$ and $R=\prod_i(m_i+1)$.

**C2 (conditional).** For $M>0$,
$$
 \left|\mathbb E_p\prod_i U_{m_i}(z_p(x_i))\right|
        \ll_w \frac{R(L+\log(2+M)+\log^2(2P))}{\sqrt P}.       \tag{1}
$$
For $M=0$ the expectation is exactly one. The implied constant is
independent of the orbit, the list length, the exponents and the rank.

**Galois input.** Discard zero degrees. Take the tensor product
of the indicated symmetric powers of the first cohomologies,
of weight $M$. This is absolutely irreducible. Indeed
[the open image theorem for products, Lombardo, Theorem 1.1](https://arxiv.org/abs/1501.04600)
gives finite index in the product with common determinant
(the one-factor case is Serre's open image theorem).
The Zariski closure contains the product of the special linear
groups. The restrictions to these factors are the external tensor
of irreducible symmetric powers. The same argument applies to the
dual Tate modules used for cohomology. These representations are
geometric by the usual properties of elliptic curves and tensor
operations. At good primes the centered trace is exactly the
product in (1), using geometric Frobenius.

Apply VIII, Theorem 18.1 and then VII, Theorems 1.1–1.2, in
the notation of [Sources](Sources.md). Use the centered unitary
normalization. The representation is cuspidal of rank $R\ge2$,
so there is no pole. The centered completion is self-dual by
the alternating pairing on each two-dimensional factor.
Its real gamma shifts are nonnegative and at most $M+1$ after
writing complex factors as pairs of real factors. This follows
from labels between $0$ and $M$ and the archimedean description
in VIII. At each finite place the conductor exponent is at most
$R\sum_i a_p(E_{x_i})$. To see this, the tame codimension, including
monodromy, is at most $R$ and vanishes if all inputs are unramified
with zero monodromy. At each positive upper ramification level
the codimension is at most $R$ times the sum of the input
codimensions, since trivial actions remain trivial. Integrate for
the Swan term. One may use an auxiliary coefficient prime different
from the place in this calculation, by local compatibility for
elliptic curves. Therefore $\log Q\ll RL$ for the conductor $Q$
of the centered product.

## 3. Uniformity in the explicit formula

Here is the analytic estimate with its dependence on degree. Use
the standard analytic properties of a cuspidal standard completed
$L$-function (order one, functional equation and Euler expansion).
For its zeros $1/2+i\gamma$, with multiplicities, one has
$$
 \sum_\gamma (1+\gamma^2)^{-1}
       \ll \log Q+R\log(2+M).
$$
Indeed the completed function is even or odd about $1/2$.
Pairing opposite zeros in its order-one Hadamard product leaves
a constant exponential factor by this symmetry, with a possible
power at the origin in centered coordinates. Take the real
logarithmic derivative at 2. The Euler part is $O(R)$ by
temperedness and the gamma terms are $O(R\log(2+M))$.
Each zero contributes $(3/2)/((3/2)^2+\gamma^2)$.

Write $\widehat w(s)=\int_0^\infty w(y)y^{s-1}\,dy$. Integrate
the negative logarithmic derivative of the completion against
$P^s\widehat w(s)$ on the line 2 and shift to $-1$. The zero
terms cost $O_w(\sqrt P(\log Q+R\log(2+M)))$ by rapid decay.
For justification one may take horizontal sides at heights
in $[T,T+1]$ separated by $\gg_{Q,R,M}T^{-3}$ from all ordinates,
using the preceding zero sum. The paired product gives a
polynomial bound there, splitting at $2T+4$. On the left line
apply the functional equation and the absolutely convergent Euler
series on the reflected line. This costs
$O_w(P^{-1}(\log Q+R\log(2+M)))$. To remove the conductor and
gamma terms from the right integral move **those terms alone**
to real part $1/4$, where the nonnegative shifts give no poles
and the cost is $O_w(P^{1/4}(\log Q+R\log(2+M)))$.
What remains is the smoothed prime-power sum with weights $\log p$.

The higher powers cost $O_w(R\sqrt P\log^2(2P))$ by counting
powers and temperedness. At the primes dividing any displayed
discriminant the normalized polynomial values and Euler traces
each cost at most $R$, and the sum of their log primes is $O(L)$.
Divide by the prime normalizer $\asymp_w P$. This proves (1).

## 4. The difference from a fixed-list result

For polynomials $f_i=\sum_m c_{im}U_m$ of degrees $d_i$ define
$\|f_i\|_*=\sum_m(m+1)|c_{im}|$. By Cauchy–Schwarz and
orthonormality this is at most $(d_i+1)^{3/2}\|f_i\|_\infty$.
Expanding (1) gives
$$
 \left|\mathbb E_p\prod_i f_i(z_p(x_i))-
                \prod_i\int f_i\,d\sigma\right|
 \ll_w \frac{L+\log(2+\sum d_i)+\log^2(2P)}{\sqrt P}
                   \prod_i\|f_i\|_*.                            \tag{2}
$$
In particular height enters only through $L$, not through the
largest integer itself. In [Signs](Signs.md) the list, degrees
and heights all grow together. The exact independence used on
the right side of (2) is a comparison measure. Values at a
single prime always come from one finite residue system.
