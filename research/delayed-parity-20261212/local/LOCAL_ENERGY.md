# Local limits of stationary Fourier energy

**PROPOSED written theorem.** Let $\mu$ be the law of the
stationary pair on $\mathcal S=(\mathbb R\times\mathbb Z_3)/
\Delta(2\mathbb Z)$ from [APERTURE](APERTURE.md), H Haar
probability and $\phi(u)=\int\chi_u\,d\mu$ with the positive
character of that note. Put
$$
 \begin{split}
 B&=\{u\in\mathbb Z[1/3]: |u|\le e^m,\ d(u)\le k\},\\
 W&=\sum_{u\in B}|\phi(u)|^2,\qquad
 P(x)=\sum_{u\in B}\phi(u)\overline{\chi_u(x)} .
 \end{split}
$$
Either m or k can be infinite. As $T=\min(m,2\nu k)\to\infty$
we have $W\sim4\sqrt{T/(\pi\nu)}$ by [CORNER](CORNER.md),
where $\nu=\log2-\frac12\log3$. Then
$$
 \boxed{\displaystyle
          W^{-1}|P(x)|^2\,dH(x)\ \rightharpoonup\ \mu .}         \tag{1}
$$
Equivalently, for each fixed $r\in\mathbb Z[1/3]$,
$$
          W^{-1}\!\!\sum_{u,u+r\in B}
               \phi(u+r)\overline{\phi(u)}\ \longrightarrow\ \phi(r).
                                                                  \tag{2}
$$
Restricting u to any single class modulo an integer b prime
to six multiplies the limit by $1/b$, also jointly with
the dyadic conditions below. Residue classes of u use the
inverse of three modulo the given modulus.

There is an exact dyadic law. On the **odd** frequencies in
B take probability proportional to $|\phi(u)|^2$. Its limit
modulo $2^l$, $l\ge1$ fixed, is the probability $\nu_{l-1}$
of [MASS §1](../trace/MASS.md). Namely, for odd t,
$$
 \boxed{\displaystyle
   \lim \frac{2}{W}\!\!\sum_{\substack{u\in B\\u\equiv t\ (2^l)}}
             |\phi(u)|^2
       =\sum_j\left|2^{-(l-1)}
            \sum_{\substack{|w|=l-1\\ Q(w)=j}} e(t C_w/2^l)\right|^2 .}
                                                                  \tag{3}
$$
The same formula holds for even t. We write
$F_w(v)=2^{-|w|}(3^{Q(w)}v+C_w)$ for the composition of
$x/2,(3x+1)/2$ in word w. Its grade $Q(w)$ counts ones.
In formulas with individual bits the **first chronological**
bit is applied first, so is the innermost bit.
We give the version of (2) with a dyadic restriction in §4.

Besides the inputs to CORNER, we use
[PR 233, CODING](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/CODING.md).
The proof first identifies the local limit of the squared
density by taking finite covers. A dyadic translation
of these densities then remembers exactly which outer
words have equal grade and a specified intercept difference.

## 1. Large density values

Let $g=g^\delta$ be the real box smoothing of $\mu$ of
width $\delta=e^{-T}$ as in CORNER. We use
$$
 \|g\|_2^2\sim W,\qquad
 \lim_{A\to\infty}\limsup_{T\to\infty}
      W^{-1}\int_{\{g>A\sqrt T\}}g^2\,dH=0.                     \tag{4}
$$
The first estimate follows by APERTURE (16) for both
parity classes as in CORNER §4. Alternatively the multiplier
$\Psi(\delta u)$ is uniformly $1+o(1)$ through
$|u|\le e^{(1-\epsilon)T}$ and has exponentially small
squared contribution beyond $e^{(1+\epsilon)T}$, by
summing CORNER (1) on successive log intervals. Let
$\epsilon\downarrow0$.

For the second claim use the nonnegative decomposition
(4)–(8) of CORNER at m equal to T. For fixed K keep the
lists with $h\le K$, $|j-T/\nu|\le K\sqrt T$, excluding
root-only stops. There are at most $O_K(\sqrt T)$ lists
since there are $O(1+h)$ choices for u at each j,h.
Their sum is at most $C_K\sqrt T$ pointwise.
The discarded terms have total second norm at most
$O(e^{-cK}T^{1/4})$ for large T by the Gaussian estimate
at the end of CORNER §2 and the exponential bound for
the root alone. Wherever $g>2C_K\sqrt T$ the discarded
part alone is at least $g/2$, proving (4).

Two consequences will be useful on any compact metrizable
group. For nonnegative densities $g_i$ with (4)'s tail
bound and weak limit $\lambda$ of $g_i\,dH$, every weak
limit of $g_i^2\,dH/W$ is absolutely continuous with
respect to $\lambda$. Indeed on $g_i\le A\sqrt T$ we have
$g_i^2/W\le C A g_i$. Test against continuous functions
between zero and one and then use regularity on compact
$\lambda$-null sets, followed by $A\to\infty$. Also, if
another sequence has the same bounds and mutually
singular weak limit, the integral of the product is $o(W)$.
To see this, extract weak limits of the two normalized
squares along any subsequence, possible since the masses
are bounded. These limits are mutually singular, as just
proved. Separate compact subsets of arbitrarily large
limiting mass by a continuous function between zero and
one. Split the product integral using that function and
its complement and apply Cauchy–Schwarz on each part.

## 2. Finite covers and outer words

Write $X(\omega)$ for the unprojected stationary pair
from a fair code $\omega$, first bit outermost. For
$D=2^l$ let $\mathcal S_D$ be the quotient by
$\Delta(2D\mathbb Z)$, with Haar probability, and
$p_D:\mathcal S_D\to\mathcal S$ the projection.
The law of $X$ in $\mathcal S_D$ after the same real
smoothing has a density $g_D$. Indeed its projection
has density g, so the finite-sheeted cover gives
$$
       \frac1D\sum_{\xi\in\ker p_D}g_D(x+\xi)=g(p_D x),
                \qquad 0\le g_D\le Dg\circ p_D .                 \tag{5}
$$
For example Haar-null sets have Haar-null images since
the pullback of the image is a finite union of translates.
Thus (4)'s tail bound holds for $g_D$ at fixed D.

The unsmoothed projected laws of $X$ and any of its
nonidentity deck translates are mutually singular.
In fact after projection to the quotient
$G=(\mathbb R\times\mathbb Z_3)/\Delta\mathbb Z$
both points have the same image. By CODING (1)
that point recovers the entire code on a conull Borel
set, and hence the same unprojected X. A nonidentity
deck translate cannot then intervene. These images
are Borel by the measurable inverse in CODING.
Applying §1 to the different translates in (5) and
squaring that formula gives
$$
                         \|g_D\|_2^2\sim DW .                    \tag{6}
$$

For an outer block w of length l, let $\mu_w$ be the
conditional unsmoothed law in $\mathcal S$ and $g_w$
its real smoothing, still of width $\delta$. The map
$F_w:\mathcal S_D\to\mathcal S$ is an affine isomorphism.
Division by D changes the lattice, multiplication by
three is an automorphism, and the intercept gives a
translation. Since the remaining tail has the original
law, $g_w$ is the transport under this map of $g_D$
at the changed width $\delta D3^{-Q(w)}$. This changes
T by a fixed amount. Thus (4)'s tail bound and (6)
hold for $g_w$. The laws $\mu_w$ for words of common
length are mutually singular by CODING (1). Since
$g=D^{-1}\sum_w g_w$, it follows that
$$
       \left\|\frac{g^2}{W}
              -\frac1D\sum_{|w|=l}\frac{g_w^2}{DW}\right\|_1
                                                      \to0 .     \tag{7}
$$
Equivalently, positivity and (6) alone show the sum of
off-diagonal terms is negligible.

Extract limits of all $g_w^2\,dH/(DW)$ simultaneously
along a subsequence, including the empty word. Each
limit is a probability absolutely continuous with
respect to $\mu_w$ by §1. By (7) and the measurable
inverse in CODING, the limit for the empty word recovers
a code whose every length-l outer block has probability
$1/D$. These cylinder probabilities determine the fair
law. Thus $g^2\,dH/W\rightharpoonup\mu$, and (7) on
each individual cylinder also gives
$$
                     g_w^2\,dH/(DW)\rightharpoonup\mu_w .        \tag{8}
$$

## 3. Sharp Fourier projection

By Plancherel
$$
                  \|P-g\|_2=o(\sqrt W).                          \tag{9}
$$
Indeed on $|u|\le e^{(1-\epsilon)T}$, $d(u)\le k$ the
two coefficient systems differ by a factor $1+o(1)$
uniformly. This inner region already carries a limiting
fraction $\sqrt{1-\epsilon}$ of the squared norms of
both systems by CORNER (1) and (4). Let $\epsilon$
decrease to zero. Cauchy–Schwarz transfers the weak limit
to (1). Testing against $\chi_r$ yields (2).

## 4. Torsion translates

Take $l\ge1$, $D=2^l$, $0\le a<D$, and let $\xi$ be
the diagonal point $2a/D$ of $\mathcal S$. The Fourier
multiplier $\chi_u(\xi)$ equals $e(a[u]_D/D)$ by
subtracting the ternary fractional part, where $[u]_D$
is the residue of u. Then
$$
 \begin{split}
 &\lim W^{-1}\sum_{u,u+r\in B}\phi(u+r)\overline{\phi(u)}
                                                  e(a[u]_D/D)\\
 &\qquad=\frac1D\!\!\sum_{\substack{|w|=|w'|=l,\ Q(w)=Q(w')\\
                         C_{w'}-C_w\equiv2a\ (2D)}}\int\chi_r\,d\mu_w .
 \end{split}                                                       \tag{10}
$$
Inserting also the factor $e(c[u]_b/b)$ for b prime
to six and $c\not\equiv0\bmod b$ gives limit zero.
These statements and finite Fourier inversion give all
the asserted mixed residue laws.

To prove this, the sum before normalization is the
integral of $P(x)\overline{P(x+\xi)}\chi_r(x)$, with
the diagonal point $2c/b$ added to $\xi$ when using
the extra factor. We can replace P by g by (9) and
expand both densities by their outer words.
A shared point of $\mu_w$ at x and $\mu_{w'}$ at
$x+\xi$ on the conull coding sets gives, after
multiplication by D and projection to G,
$$
         3^{Q(w)}\theta(\omega)+D\xi
                          =3^{Q(w')}\theta(\omega')
$$
for the respective tail codes, where $\theta$ projects
X to G. Here $D\xi$ is odd torsion, nonzero whenever
the extra factor is used. By CODING (3) after cancelling
the lesser power of three, this forces zero torsion,
equal grades and identical tail codes. Back in
$\mathcal S$ we must then have the intercept congruence
in (10). In every excluded case the laws on x are
mutually singular, so §1 gives contribution $o(W)$.
For the indicated pairs $g_{w'}(x+\xi)=g_w(x)$ exactly,
so (8) proves (10).

At $r=0$ the integral in (10) is one. The intercept of
a word of positive length has parity its first
chronological bit. Thus the two words share that bit i.
Writing p for the remaining word gives
$C_w=2C_p+3^{Q(p)}i$. The two common-bit choices give
the limit
$$
 \frac{2}{D}\#\{p,p':|p|=|p'|=l-1,\ Q(p)=Q(p'),\
                                  C_{p'}-C_p\equiv a\ (D)\}.
$$
This is precisely the Fourier transform on $\mathbb Z/D$
of one half of the right side of (3) over **all** t.
Inversion proves (3). Each parity class carries
asymptotic mass $W/2$ by CORNER. The calculations
are tested in [check_local_energy.py](check_local_energy.py).

## 5. Single central grades

For $|q-n/2|\le C\sqrt n$, $m\to\infty$, $m=o(n)$ and
$k\gg m$, all the above limits also hold upon replacing
$\phi$ by $\phi_{n,q}$ of APERTURE on the odd frequencies,
extended to the even frequencies with the count transform
of CORNER §4. In fact APERTURE (11) at $\delta=e^{-m}$
gives squared sum of the coefficient differences $o(\sqrt m)$
on B, since $|\Psi(\delta u)|$ is bounded below there.
This is $o(W)$ in the stated range. Therefore all the
conclusions follow by Cauchy–Schwarz. Frequencies here
are $u=h/3^q$, before reduction modulo the fixed moduli.
No fixed deterministic initial interval is estimated by
these averaged square laws.
