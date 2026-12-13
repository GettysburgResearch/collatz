# An upper bound on the squared derivative by frequency band

**PROPOSED written theorem, source-qualified.** The obstruction
in [INVERT (1)](INVERT.md) concerns the **sum** over frequency
bands. In each individual band the squared derivative norm
tends to zero. We use [PACKETS](PACKETS.md) and
[RIGID](RIGID.md) with their inputs and notation. For every
$\epsilon>0$ the limiting nominal trit profile satisfies
$$
  \boxed{\displaystyle
    \sum_{2^m\le|n|<2^{m+1}} n^2 |\widehat P_F(n)|^2
                      \ll_\epsilon m^{-1/2+\epsilon},\qquad m\ge1.} \tag{1}
$$
For example $P_F$ has modulus of continuity
$O_\epsilon(\sqrt u\,(1+|\log u|)^{-1/4+\epsilon})$
at $0<u\le1/2$, by Cauchy–Schwarz in each Fourier band,
multiplying by $\min(2,4\pi u 2^m)$ and summing.
The profile is continuous by NOMINAL, so its absolutely
convergent Fourier series gives its actual values.

Together with INVERT this gives a qualitative dichotomy
for the ordinary success mark. In case of even one failure
the squared derivative norm through frequency $2^M$ tends to
infinity and is $O_\epsilon(M^{1/2+\epsilon})$. Otherwise it
vanishes. We do not have a summable upper bound.

## 1. A dilation difference for the real density

Keep the positive Fourier sign $e(u)=\exp(2\pi i u)$.
The two-periodic function of [PACKETS (5)](PACKETS.md)
satisfies almost everywhere
$$
 h(s)=2\sum_{j\in\mathbb Z} f(2j+1-s)-1
                         = k(s)-k(s/2),                         \tag{2}
$$
for a bounded one-periodic function k of mean zero. One can
take explicitly
$$
 k(s)=\sum_{r\ge0}\left(2^{-r}
          \sum_{j\in\mathbb Z}f(2^{-r}(j-s))-1\right).             \tag{3}
$$
The summands are $O_A((1+r)^{-A})$ uniformly in s. We also have
$$
 \int_0^1 \sup_{0\le v\le2^{-b}}|k(s+v)-k(s)|\,ds
                             \ll_A (1+b)^{-A}\quad(b\ge1).        \tag{4}
$$

Here are details for convergence. For a mesh of spacing $2^{-r}$
with arbitrary origin, compare its sum with the integral of f
on the intervals ending at the mesh points. Use the large-grid
argument in [RESIDUAL §1](RESIDUAL.md) with $m=r$:
the excluded points in a polynomial number of unit intervals
are covered per interval by $2^{o(l)}$ intervals of length
$O(2^{-l})$ with $l=\lfloor\lfloor r^{1/3}\rfloor/3\rfloor$.
Their normalized mesh count per covering interval is
$O(2^{-l}+2^{-r})$, independent of the origin. On the other
points the comparison is smaller than every inverse power
by that proof. Use boundedness on the excluded points and
the inverse-square tail on the unbounded remainder. This
gives the asserted uniform convergence rate. Each term of (3)
has zero mean. For (4) keep $r\le b$, bounding each difference
by [RESIDUAL (4)](RESIDUAL.md) in its integral form after
changing variable to $2^{-r}(j-s)$ and using the displacement
$2^{-r}v\le2^{-b}$. Use the uniform tail for $r>b$.

For integer $a\ne0$ the Fourier coefficient of k at a is
$g(a)=\sum_{r\ge0}\widehat f(-2^r a)$. The integral modulus
in RESIDUAL gives
$\widehat f(\xi)\ll_A(1+\log(1+|\xi|))^{-A}$
by translation by $1/(2|\xi|)$ at large frequency.
Thus $g(a)\to0$ as $|a|\to\infty$. The real fair affine law
in [PR 229, DENSITY][D] gives
$$
 \widehat f(\xi)=\tfrac12\widehat f(\xi/2)
                      +\tfrac12 e(\xi/2)\widehat f(3\xi/2).
$$
Applying this at $-2^r a$ for $r\ge1$ shows
$g(a)=2\widehat f(-a)+g(3a)$. For a odd,
$2\widehat f(-a)=\widehat f(-a/2)-\widehat f(-3a/2)$,
so iteration gives $g(a)=\widehat f(-a/2)$.
Also $g(a)-g(2a)=\widehat f(-a)$ for every nonzero a.
Consequently at every nonzero frequency $a/2$ the coefficient
of $k(s)-k(s/2)$ is $(-1)^a\widehat f(-a/2)$, precisely
that of h. Both means vanish, proving (2).

## 2. The interpolation error at all integer samples

We claim
$$
    \sum_{2^m\le|n|<2^{m+1}}|\widehat E(n)|^2
                             \ll_\epsilon m^{-1/2+\epsilon}.      \tag{5}
$$
In [PACKETS (5)](PACKETS.md) the error of the approximation of
$E(t)$ by $f_0(2^t)h(2^t)$ on $[l,l+1]$ has $L^2$ norm
$O(l^{-1/4})$, for positive l tending to infinity. To see
the rate, set $s=2^t$ and index the odd sites by
$y=\lfloor s\rfloor+c$ with the parity restriction. For
$c\ge0$ the cost of replacing $F(y)$ by $F(\lfloor s\rfloor)$
in norm, before multiplying by the density, is
$O((1+c)^{1/4}l^{-1/4})$ by [PR 231, PAIR (1)][C] at
exponent $1/2$ and the same period comparison as PACKETS §1.
The density factor is $O((1+c)^{-2})$, summable even with
the extra power. Negative c only occur in the compact smooth
interpolant and are bounded. Thus (2) gives, with
$H(s)=f_0(s)k(s)$,
$$
        E(t)=H(2^t)-H(2^{t-1})+O_{L^2([l,l+1])}(l^{-1/4}).       \tag{6}
$$
Here replacing $f_0(s)$ by $f_0(s/2)$ in the second k term
costs $O(l^{-1/4})$ by doubling and the bounded shifts.

Take $K=\lfloor m^{\epsilon/4}\rfloor$, with $\epsilon$
small without loss. As in [PACKETS §3](PACKETS.md),
estimate (7) there and unit-interval Sobolev after centering
allow restriction to $|l-m|\le K$ up to an $\ell^2$ error
smaller than any power of $1/m$. At the integer samples,
(6) then telescopes, up to $O(Km^{-1/4})$ in $\ell^2$ by
Parseval, to the unit-circle Fourier coefficients of
$$
          H(2^{m+K+u})-H(2^{m-K-1+u}),\qquad 0\le u<1.           \tag{7}
$$

For the first term with $l=m+K$, the partial integrals
in u are $O(2^{-l})$. Indeed in s the integral of H
over every complete interval between consecutive integers
is zero. Use partial summation with $ds/(s\ln2)$.
Subtracting its mean, the function therefore has a periodic
primitive of norm $O(2^{-l})$. Its coefficients in the
band in (5) cost $O(2^{-K})$ in norm by Parseval for the
primitive.

For the second term take $l=m-K-1$ and translate u by
$2^{-m-4}$ on the circle. The difference multiplier is
bounded below in the band. The wrap costs $O(2^{-m/2})$
in norm. Else the displacement in s is at most $2^{-K}$.
The floor changes only on a set of u of measure $O(2^{-K})$.
For k use (4) on successive unit intervals of s, with the
Jacobian $O(2^{-l})$, and boundedness to pass to squared
norm. This gives norm $O_A(K^{-A})$ for every A. Together
the two bounds on (7) prove (5).

Finally use the sample formula in [INVERT §2](INVERT.md).
The residual samples in this band also satisfy (5) in
place of E by INVERT (7) and unit-interval Sobolev after
centering. The remaining term $(b-p)/(z_n\ln2)$ costs
$O(2^{-m})$ in squared norm. This proves (1).

[C]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/PAIR.md
[D]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md
