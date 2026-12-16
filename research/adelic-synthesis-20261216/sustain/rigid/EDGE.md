# The positive edge of a ternary frequency table

**PROPOSED.** The finite identities and the escape criterion below are elementary.
Section 5 adds a version with one limiting Fourier transform, using the strong
law of large numbers for independent bits. No equidistribution of the parity
sequence of an ordinary integer is assumed. The required upper estimate
in §4 remains open. This test detects escape, so a separate argument would
still be needed against nontrivial positive cycles.

Use shortcut time
$$
 T(x)=(3^u x+u)/2,\qquad u=x\bmod 2,
 \qquad e(v)=\exp(2\pi i v),\qquad \alpha=\log_3 2.
$$
For a word $u=(u_0,\ldots,u_{n-1})$ of zeroes and ones put
$$
 q_j=\sum_{i<j}u_i,\quad q=q_n,\quad g_j=3^{q_j}2^{-j},\qquad
 R_j=\sum_{i<j} u_i2^i3^{-q_{i+1}}.
$$
Write $\{z\}_p$ for the unique rational in $[0,1)$ with denominator
a power of $p$ and $z-\{z\}_p\in\mathbb Z_p$. All logarithms without a
base are natural.

## 1. Exact positive representative

There is a unique $X=X(u)$ in $[0,2^n)\cap\mathbb Z$ whose first n
parities are u. It is the representative of $-R_n$ modulo $2^n$.
Set
$$
 \tau_n=\left\{\frac{R_n}{2^n}\right\}_3,\qquad
 D_n=2^n\tau_n.
$$
Then
$$
 \boxed{\quad D_n=X+R_n,\qquad
         \tau_n=\frac{T^n X}{3^q}\in [0,1).\quad}                 \tag{1}
$$
In particular $D_n$ never wraps at the upper end. For $q>0$ the
conductor of $\tau_n$ is exactly $3^q$.

Indeed, at each step the two lifts of a fixed parity prefix give both
next parities, because their images after j steps differ by $3^{q_j}$.
The affine recursion gives $T^j X=g_j(X+R_j)$ and forces the stated
congruence. Applied to $X-2^n$ the same word gives the endpoint
$T^n X-3^q$. Negative integers remain strictly negative. This proves
the upper bound as well as the equality of the fractional parts in (1),
since $X/2^n$ is integral at three. After an odd departure the integer
is a unit at three, and halving preserves that property.

The phase in (1) has local readings at both small primes, with the
ordinary integer retained. For any $0\le b\le n$ one has
$$
 e(2^{n-b}\tau_n)
   =e(R_n/2^b-\{R_n/2^b\}_2)
   =e(R_n/2^b)\,e(X/2^b).
$$
Each auxiliary prime $p>3$ occurs in the numerator of the reduced
$\tau_n$ to order $v_p(T^n X)$ for $X>0$. Its logarithmic height is
$q\log 3=n\log 2+\log g_n$. The geometric content of the edge is
that $D_n$ stays bounded exactly when the word can be read from a bounded
positive start with bounded real correction, except for the all-zero word.

## 2. The real correction converges on every positive escape

On an infinite ordinary orbit restart $q_j,g_j,R_j$ at the chosen
launch x. Write $x_j=T^j x$. Then
$$
 H_n(x)=x+R_n=2^n3^{-q_n}x_n
      =x\prod_{i<n}\left(1+\frac{u_i}{3x_i}\right).
$$
If the orbit is eventually periodic, $H_n(x)\to\infty$ since every
positive period has an odd departure. On an escape all the states are
distinct and
$$
 \sum_{i:x_i\ge Y} x_i^{-1}\ll Y^{-.02}\qquad(Y\ge 2).             \tag{2}
$$

For completeness, take $L\ge2$, $k=\lfloor\log_2 L\rfloor$.
At most $L^{.98}$ visits to $[L,2L)$ have $x_{i+k}<L^{.98}$, by
distinctness. If the next k departures have $q\le .6k$ odd ones,
then
$$
 x_{i+k}\le 2L3^{.6k}2^{-k}+(3/2)^k=o(L^{.98}).
$$
The second term bounds all additive corrections by a geometric sum.
For large L the other visits use words of weight $>.6k$. There are
at most $2^{k h_2(.6)}$ such words by the binomial bound, with binary
entropy $h_2(.6)<.98$. Each word occurs for at most three integers in
the interval by the dyadic congruence. Summing $O(L^{-.02})$ over
dyadic intervals proves (2).

Consequently on every escape $H(x)=\lim H_n(x)$ is positive and finite,
$g_n=x_n/H_n(x)\to\infty$, and
$$
 H(T^n x)=g_nH(x),\qquad
 \log_3 x_n=\log_3 H(x)-n\alpha+q_n+o(1).                         \tag{3}
$$
At the dates $n=T_i$ of the i-th odd departure, numbering from zero,
$q_n=i$ and $\log_2 x_n=\log_2 H(x)+i\log_2 3-T_i+o(1)$.
The rotation is exact for the corrected height, with the error tending
to zero on the given orbit even if its growth rate has no limit.

## 3. A finite Fourier recursion independent of ordinary starts

Give each word mass $p^q(1-p)^{n-q}$, where $0<p<1$ is a chosen
test parameter. Let $F_0(\xi)=1$ on $\mathbb Z[1/6]$ and compute
$$
 F_{j+1}(\xi)=(1-p)F_j(2\xi)+p\,e(\{\xi/3\}_3) F_j(2\xi/3).       \tag{4}
$$
Prepending a digit to a word replaces $R_j$ by $2R_j$ or
$(1+2R_j)/3$. Therefore $F_n(\xi)=\mathbb E e(\{\xi R_n\}_3)$.
In particular $F_n(k2^{-n})=\mathbb E e(k\tau_n)$ at every integer k.

Take $w\in C_c^\infty((0,\infty))$, $w\ge0$, and
$\widehat w(v)=\int_{\mathbb R}w(s)e(-vs)\,ds$. For $2^n>\sup\operatorname{supp}w$
the following equality holds, including its normalization:
$$
 \begin{aligned}
 B_n(w;p)&=\sum_{k\in\mathbb Z}\widehat w(k2^{-n}) F_n(k2^{-n})\\
  &=2^n\mathbb E w(D_n)\\
  &=\sum_{1\le x\le\sup\operatorname{supp}w}
       (2p)^{q_n(x)}(2(1-p))^{n-q_n(x)}w(H_n(x)).                  \tag{5}
 \end{aligned}
$$
Use the Fourier series of the periodization of $w$ with period $2^n$
and (1). The integer zero contributes nothing. Positivity is preserved
because (1) is an identity with no hidden integer translations.
Each n uses an absolutely convergent Fourier series. Cutting it at
$|k|\le 2^{(1+\epsilon)n}$ changes (5) by $O_{A,\epsilon,w}(2^{-An})$
for any fixed $A,\epsilon>0$, by rapid decay.

At $p=1/2$ this proves the following vague limit on the open positive line:
$$
         2^n\,\mathcal L(D_n)\ \longrightarrow                   \sum_{x\ge1:\ x\ {\rm escapes}}\delta_{H(x)}.
                                                                    \tag{6}
$$
Indeed only finitely many x enter any compactly supported test, and
§2 applies to each. The limit is locally finite since $H(x)\ge x$.
No injectivity of H or existence of frequencies along escaping
orbits is used.

## 4. A strict exponential threshold

Put
$$
 d(p)=\alpha\log(2p)+(1-\alpha)\log(2(1-p)),\qquad
 \theta(p)=\frac{\log(p/(1-p))}{\log3}.
$$
For $p=2/3$, $d(p)=(\alpha-\log_2(3/2))\log 2>0$ and
$\theta(p)=\alpha$. The largest $d(p)$ occurs at $p=\alpha$.
For all $p>1/2$ the ordinary weight in (5) is exactly
$e^{nd(p)}g_n^{\theta(p)}$.

**Criterion.** For any fixed $p>1/2$, the absence of positive escapes
is equivalent to
$$
    \forall w\in C_c^\infty((0,\infty)),\quad w\ge0,\qquad
            \liminf_{n\to\infty}e^{-nd(p)} B_n(w;p)<\infty .       \tag{7}
$$
With no escape, (5) is eventually zero for each w. Given an escape x,
choose $w(H(x))>0$. Its single term after normalization tends to
infinity by (3). In particular at $p=2/3$, an upper bound as weak as
$O_w(e^{nd(p)})$ on a subsequence for each w would exclude *all*
positive escapes, including arbitrarily slow ones. The number
$d(2/3)$ is about $0.03186$ in natural log units. This is a test for
the signed Fourier sum itself. Summing the absolute values before
cancellation is a different problem.

## 5. A single limiting transform with the real coordinate retained

Take $p>\alpha$, for example $2/3$. In an auxiliary independent
Bernoulli sequence with this parameter, the series $R_n$ converges
almost surely both in the reals and at two, by the strong law and
the factor $2^j$ respectively. Denote the two limits by $(R,Z)$.
Use
$$
 \mathcal F(v,\xi)=
       \mathbb E e\big((v+\xi)R-\{\xi Z\}_2\big),
       \qquad v\in\mathbb R,\quad \xi\in\mathbb Z[1/6].
$$
The single recursion for this transform is
$$
 \mathcal F(v,\xi)=(1-p)\mathcal F(2v,2\xi)
   +p\,e(v/3+\{\xi/3\}_3)\mathcal F(2v/3,2\xi/3).                \tag{8}
$$
Here $\xi/3-\{\xi/3\}_2-\{\xi/3\}_3\in\mathbb Z$.
The ordinary launch is tested at all depths against the same transform.

Choose nonnegative $\phi,w\in C_c^\infty((0,\infty))$ with
$\sup\operatorname{supp}\phi<\inf\operatorname{supp}w$.
Replace $B_n$ in (7) by
$$
 B_n^*(\phi,w;p)=\sum_k\widehat w(k2^{-n})
          \int_{\mathbb R}\widehat\phi(v)\,
                       \mathcal F(v,k2^{-n})\,dv .                 \tag{9}
$$
Then the same equivalence holds for all such pairs. In fact if
$Z_n\in[0,2^n)$ represents Z modulo $2^n$, (9) is exactly
$$
 2^n\mathbb E\left[\phi(R)
            \sum_{j\in\mathbb Z}w(R-Z_n+j2^n)\right].
$$
The support separation forces $x=-Z_n+j2^n$ to be a bounded
**positive** integer. It eliminates contributions of negative starts,
including real overshoots from the independent tail. For n large,
each such x prescribes the first n bits uniquely by (1).
Writing $R'$ for an independent copy of R, its summand is
$$
 e^{nd(p)}g_n(x)^{\theta(p)}
 \mathbb E\left[\phi(R_n(x)+R'/g_n(x))\,
       w(H_n(x)+R'/g_n(x))\right].                               \tag{10}
$$
On eventual cycles the expectation vanishes for all large n since
$R_n(x)\to\infty$ and $R'\ge0$. For an escape it tends by bounded
convergence to $\phi(H(x)-x)w(H(x))$. Both factors can be made
strictly positive with the required support separation since $x\ge1$
and $H(x)>x$. This proves the assertion. Taking the two supports in
sufficiently small intervals centered at $H(x)-x$ and $H(x)$ isolates
that *one* launch, even if other launches have the same H.

The independent bits in §§3 and 5 define a frequency test. All ordinary
dyadic cylinders are included, with an explicit weight. In particular
one cannot replace (7) by an almost-sure conclusion for the auxiliary
sequence. Equations (4) and (8) supply recursions, but neither alone
bounds (5) or (9) at the needed exponent.

See [check_edge.py](check_edge.py) for finite checks of the trit, dyadic,
weight, and conditioning identities.
