# Every Fourier moment above order two

**PROPOSED written theorem.** Take $P_n(h)$ and its grade
contributions $M_{n,q}(h)$ from [TERMINAL](TERMINAL.md).
Both signs of a primitive integer count. Write
$$
 \mathcal C=\{c\in\mathbb Z:(c,6)=1\},\qquad
 G_c=\sum_{s\in\mathbb Z} B_s(c),\qquad
 b_p=\tfrac12\int_{\mathbb R}(2\varphi(z))^p\,dz
       =\frac{(2/\pi)^{(p-1)/2}}{\sqrt p},
$$
using [PRIMITIVE](PRIMITIVE.md) with conjugation for negative
indices and the standard normal density $\varphi$.
We claim that for **every fixed real $p>2$**
$$
 \boxed{\displaystyle
    n^{(p-1)/2}\sum_{h\bmod2^{n+1}} |P_n(h)|^p
                    \ \longrightarrow\ b_p\sum_{c\in\mathcal C}|G_c|^p
                                \ \in (0,\infty).}               \tag{1}
$$
In particular the Gowers $U^2$ norm of $(-1)^{T^n x}$ on
the cyclic group of order $2^{n+1}$ is asymptotic to
$(b_4\sum_c |G_c|^4)^{1/4}n^{-3/8}$, by the Fourier formula
for its fourth power. At $p=2$ the finite transform has
squared mass one by Parseval and the primitive sum diverges
by [PROFILE_ENERGY](PROFILE_ENERGY.md). This is the exact
threshold of summability of the primitive profiles.

There is also a counting limit. For every fixed $a>0$,
$$
 \boxed{\displaystyle
  \frac1{\sqrt n}\#\{h:\sqrt n |P_n(h)|>a\}
      \ \longrightarrow\
     \sum_{c\in\mathcal C}
       \left( 2\log\frac{\sqrt{2/\pi}|G_c|}a\right)_+^{1/2}.}     \tag{2}
$$
The logarithm is natural and a zero profile contributes zero.
The same limit holds with a non-strict inequality. Both (1)
and (2) hold with $|P_n(h)|$ replaced by
$\|(M_{n,q}(h))_q\|_{\ell^r}$ and $|G_c|$ by
$\|(B_s(c))_s\|_{\ell^r}$, for every $1\le r\le\infty$.

## 1. Uniform control down to zero

Define
$$
     W(h)=\sqrt n \sum_q|M_{n,q}(h)|,\qquad
     D(h)=\sqrt n \max_q|M_{n,q}(h)|.
$$
For each $0<\delta<1$, grade localization
[TERMINAL (6)](TERMINAL.md) shows that
$W\ll_\delta D^{1-\delta}\ll_\delta 1$.
Indeed bound the power $1-\delta$ of each scaled summand
by the corresponding power of D and use the rapid envelope
about a maximizing grade on the remaining power.
By [MASS (1)](MASS.md) the number with $D\ge t$ is
$O_\eta(\sqrt n\,t^{-2-\eta})$ for every $\eta>0$
and $0<t\le1$. Thus for every $\epsilon>0$, choosing
$\delta,\eta$ sufficiently small,
$$
        \#\{h:W(h)\ge a\}\ll_\epsilon\sqrt n\,a^{-2-\epsilon}
                              \qquad(0<a\le1).                   \tag{3}
$$
For $p>2+\epsilon$ dyadic summation gives
$$
        \frac1{\sqrt n}\sum_{W(h)\le a}W(h)^p
                          \ll_{p,\epsilon} a^{p-2-\epsilon}.      \tag{4}
$$
In particular the full scaled moment stays bounded. This
argument uses the classical Subspace Theorem through
[SEPARATION](SEPARATION.md).

## 2. Passing through a finite rectangle

For $C\ge1$ use the following set of residues, called
$\mathcal R_n(C)$:
$$
          h=c3^k,\qquad c\in\mathcal C,\quad |c|\le C,\qquad
               |k-n/2|\le C\sqrt n,\quad k\in\mathbb N_0.
$$
For fixed C and sufficiently large n they are all distinct.
Indeed their absolute values are below $2^n$ and the signed
integers have unique decompositions by the power of three.
By [TERMINAL (10)](TERMINAL.md) and the binomial local limit
we have uniformly here, with $z=(2k-n)/\sqrt n$,
$$
    \sum_d\left|\sqrt n\, M_{n,k+d}(c3^k)
                      -2\varphi(z)B_{-d}(c)\right|=o(1).         \tag{5}
$$
Thus on the rectangle each of the stated moments after
scaling converges to the corresponding sum over $|c|\le C$
and integral with measure $dz/2$ on $[-2C,2C]$. The mesh in
z is $2/\sqrt n$. For counts the same holds by the
continuity-set criterion, since the equality at a fixed
positive threshold is attained at only finitely many points
on any rectangle. The length with measure $dz/2$ of the
full interval where $2\varphi(z)|G_c|>a$ is exactly the
summand in (2).

For any fixed a, [TERMINAL (2)](TERMINAL.md) puts the entire
set $W\ge a$ in the rectangle for all sufficiently large C
and n. This proves (2) by letting C increase. The sums in
(2) are finite also by [PRIMITIVE (1)](PRIMITIVE.md).
For moments, the complement contributes arbitrarily little
by (4) as C increases. This proves (1), including finiteness,
and gives the same conclusion for the grade norms.
Positivity follows from any nonzero profile as in TERMINAL.

In particular, writing $A_n(h)$ for either the magnitude of
the transform or the sum of absolute grade contributions,
we can use the following tail bound without an effective
choice of rectangle:
$$
   \lim_{C\to\infty}\limsup_{n\to\infty} n^{(p-1)/2}
      \sum_{h\notin\mathcal R_n(C)} A_n(h)^p=0\qquad(p>2).         \tag{6}
$$
