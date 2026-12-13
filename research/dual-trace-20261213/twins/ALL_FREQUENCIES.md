# All additive frequencies of polynomial twins

**Proposed written theorem, for review.** Fix $q=p^a$, p odd,
with
$$
                     \log_2 q\ge1440,\qquad \sqrt q>1200 e p.
$$
For example $q=3^{1024}$ suffices. These are convenient bounds,
not proposed optimal thresholds. Use [TWIST](TWIST.md) with
$\rho=1/8$, in particular its long-divisor estimate at **every**
frequency, and [JETS](JETS.md) for the additional short divisors.
Both use [Lichtman's paper](https://github.com/primitiveprime/TwinGoldFqt/blob/67d6ad6bf08ec995e388916cc9f79ba55e717019/TwinGoldFqt.pdf).
The principal application is [joint transfer on systems of
linear forms](SYSTEMS.md).

Write $V_n=\mathbb F_q[T]_{<n}$, $M_n=T^n+V_n$, and
$w(F)=n\mathbf1_{\{F\ \mathrm{irreducible}\}}$ on $M_n$.
Use unnormalized characters, probability averages, and for a
function g on $M_n$ write
$$
            \widehat g(\alpha)=\mathbb E_{F\in M_n}
                               g(F)\overline{\alpha(F-T^n)} .
$$
All characters here are additive. Define the index $r_n(\alpha)$
as in TWIST (1), i.e. the least r such that $\alpha$ is trivial
on $L V_{n-r}$ for some monic L of degree at most r. This is
equivalent to the functional definition there by linearity and
nontriviality of the base character. The index is subadditive
under multiplication of characters by multiplying annihilators,
with the bound n always available.

For $r_n(\alpha)<n/8$ write
$$
 \alpha(B)=\chi(B\bmod L)\chi_\infty(B),\qquad
              r_n(\alpha)=\deg L+l.                                \tag{1}
$$
Here $\chi_\infty$ uses the top l free coefficients of B and
$\chi$ is primitive on the additive residue group. Indeed the
kernel of the two readings is $L V_{n-\deg L-l}$ and the readings
are jointly surjective. Remove redundant factors and unused
leading positions. The representation is unique in this range
by taking the least common multiple and the longer leading
reading, since their total length is at most the sum of the
two indices. Write $\chi_P$ for the CRT components of $\chi$.
If $l=0$, also use the character $\chi$ on arbitrary polynomials,
including monics of degree n.

## 1. The coefficients

For $0\ne h\in V_n$ set $w_h(F)=w(F+h)$. There is a constant
$c_q>0$ such that uniformly in $\alpha,h$,
$$
 \boxed{\quad
   \widehat w(\alpha)=A(\alpha)+O_q(q^{-c_q n}),\qquad
   \widehat{w w_h}(\alpha)=B_h(\alpha)+O_q(q^{-c_q n}).
       \quad}                                                       \tag{2}
$$
Both main terms are zero unless $r_n(\alpha)<n/8$, $l=0$ and
L squarefree. In this remaining case, put $\chi_P=1$ off L.
Then
$$
 \begin{split}
 A(\alpha)&=\chi(T^n)\,\mu(L)/\varphi(L),\\
 B_h(\alpha)&=\chi(T^n)\prod_P
      \frac{|P|}{(|P|-1)^2}
                    \sum_{\substack{x\bmod P\\ x\ne0,-h}}
                                         \overline{\chi_P(x)} .
 \end{split}                                                       \tag{3}
$$
At the trivial character the second product is the usual
singular series. The product is absolutely convergent since
outside the factors of $Lh$ its terms are $1-1/(|P|-1)^2$.

### The single weight

For low index use JETS (2) with defining modulus 1, extra
modulus L and l leading coefficients. Sum against the character
over units, dropping prime powers on L of total weight at most
$\deg L$. The error is exponentially small after division by
$q^n$, by the field-size bound. The leading average vanishes
for $l>0$. On a prime power $P^e$ with $e>1$ the unit average
of the primitive character is zero by translation in the last
digit. For $e=1$ it is $-1/(|P|-1)$. The factor $\chi(T^n)$
accounts for using $F-T^n$ in the Fourier transform.

For high index apply TWIST §2 directly with $\beta=\alpha$,
$D=n$, $C=1$, using that its index exceeds $\lfloor n/24\rfloor$.
This supplies a squarefree auxiliary modulus of degree
$n-\lfloor n/96\rfloor$, on which the phase factors, with
primitive conductor degree exceeding $\lfloor n/24\rfloor$.
The unit average is exponentially small. The explicit estimate
in Lichtman §2 used in TWIST §3 gives an error after summing the
classes and normalizing of at most
$$
                    q^{-n/192+6n/\log_2 q+o(n)}.
$$
The same prime-power removal applies. In both (2) estimates,
changing between w and $\Lambda$ costs $O_q(n^3 q^{-n/2})$,
by counting proper powers in either position.

### The twin weight

High index is TWIST (2). At low index expand $\Lambda(F)$ as
in TWIST §3. Long divisors $j>J=\lfloor101n/200\rfloor$ have
exponential cancellation by TWIST §4. For $j\le J$ we must
evaluate, with $\mu(C)\ne0$, $(C,h)=1$, $\deg C=j$,
$$
  q^{-n}\sum_{\substack{F\in M_n\\ C\mid F}}
                  \Lambda(F+h)\overline{\alpha(F-T^n)}.            \tag{4}
$$
The additional original restriction $(F/C,h)=1$ can be
dropped at cost at most $n/q^n$ per C. Put $C_0=C/(C,L)$ and
$j_0=\deg C_0$. Apply JETS (2) to $N=F+h$ with squarefree
defining modulus $C_0$, class $h\bmod C_0$, extra modulus L
and leading length l. Restrict the extra classes by
$N\equiv h\bmod(C,L)$ and sum the phase. This accounts for
**all** shared factors, including primes dividing L to high
multiplicity. Dropping nonunit N on L costs at most $\deg L/q^n$.
The total progression error, after summing C and including the
degree weights, is at most
$$
 q^{\,\max_{j\le J,\ j_0\ge j-n/8}
       \{j-n+(n-j_0)/2+n/8\}+6n/\log_2q+o(n)}
       \ll_q q^{-c n}                                               \tag{5}
$$
for some $c>0$, using $j_0\ge j-n/8$ in each summand.

Uniformity of the leading coefficients kills the main term if
$l>0$. For a repeated factor $P^e\mid L$ at its full exponent
$e>1$, the unit condition on N and the squarefree condition
$C\mid F$ only constrain the first digit at P. Averaging the
primitive character on the last digit gives zero. Thus take
$l=0$ and L squarefree.

Up to the common factor $\chi(T^n)$, the main terms of (4)
multiplied by $\mu(C)$ and collected by degree j are the
coefficients of the following power series, writing $d_P=\deg P$,
$$
 \mathcal A(z)=
 \prod_P\left(
  \frac{\sum_{x\ne -h\bmod P}\overline{\chi_P(x)}}{|P|-1}
        -\frac{\mathbf1_{P\nmid h} z^{d_P}}{|P|-1}\right).
$$
Indeed selecting P into C fixes $x=F\bmod P$ at zero, allowed
only if $P\nmid h$, and its character value there is one.
Otherwise N is uniform on the units and $F=N-h$ modulo P.
This is just the CRT calculation of (4).

As in Lichtman §1 write $\mathcal A=(1-z)\mathcal H$ by
dividing the local factors by $1-z^{d_P}/|P|$. On
$|z|\le\sqrt q$ the factors of $\mathcal H$ off $Lh$ are
$1+O_q(|P|^{-3/2})$ and each remaining one is $O_q(1)$.
There are $o(n)$ of the latter uniformly. The resulting analytic
function has bound $q^{o(n)}$. Therefore the negative degree
weight in the expansion can be summed through infinity at
cost $q^{-J/2+o(n)}$ by Cauchy's bound. Its value is
$-\mathcal A'(1)=\mathcal H(1)$, giving precisely (3).

## 2. A uniform bilinear error after subtracting a short divisor sum

The following refinement avoids a dense-model argument. For a
positive integer $R\le n/128$ put
$$
 \nu_R(F)=\sum_{\deg D\le R}\frac{\mu(D)}{\varphi(D)}
                       \sum_{\chi\bmod D}^{*}\chi(F),
                    \qquad g=w-\nu_R.                               \tag{6}
$$
Sum over monics D and primitive **additive** characters. For
D equal to 1 this is the constant term one. Distinct characters
here are distinct on $V_n$. In particular the Fourier coefficients
of $\nu_R$ are exactly the A coefficients in (3) with
$\deg L\le R$, the rest zero. The function is real.

For every $0\ne h\in V_n$, uniformly in the range (8) below, we claim
$$
 \boxed{\qquad
   \|\widehat{g\,g_h}\|_\infty
          \ll_q q^{-R/2+C_q\omega(h)}+q^{-c'_q n}
                 \quad(g_h(F)=g(F+h)).
       \qquad}                                                       \tag{7}
$$
Here $\omega$ counts distinct irreducible factors, including
$\omega(h)=0$ for nonzero constants. It is $o(m)$ uniformly
on nonzero elements of $V_m$ as $m\to\infty$, by counting
factors of bounded degree first. Thus even $R$ a small fixed
fraction of m gives exponential decay in m on these shifts.

The Fourier $\ell^1$ norm of (6) is at most $\sum_{d\le R}q^d$.
We take
$$
                1\le R\le\min(1/128,c_q/4)n,                       \tag{8}
$$
so the single-weight error in (2) remains exponentially small
after convolution with this transform.

For $r_n(\alpha)\ge n/16$ all four contributions to the
transform in (7) are exponentially small. For $w w_h$ this
uses (2) and (3), since on a nontrivial finite local character
the sum in (3) has modulus at most two. On the remaining primes
the total product is $q^{o(n)}$. In a mixed term any nonzero
single main term has conductor degree at least $n/16-R$
by subadditivity. Summing it costs at most $O_q(q^R)$, as
does summing the error. Two short terms give zero by the
same index comparison.

For $r_n(\alpha)<n/16$ all additions or subtractions of one
short frequency stay below $n/8$. A nonzero leading part or
a repeated primitive factor persists after such subtraction.
Every main term then vanishes. Thus we only need a squarefree
finite character $\chi$ of conductor L. All representations
appearing in the short sums are compatible as characters on
arbitrary polynomials by CRT, since the combined degree is
below n.

At each P define $\lambda_P(1)=1$ and
$\lambda_P(\beta)=-1/(|P|-1)$ for nontrivial additive
characters of the residue field. Form the two-variable product
$$
 \mathcal D(z,t)=\prod_P
   \sum_{\beta\gamma=\chi_P}
        \lambda_P(\beta)\lambda_P(\gamma)\gamma(h)
        z^{d_P\mathbf1_{\beta\ne1}} t^{d_P\mathbf1_{\gamma\ne1}}.     \tag{9}
$$
It records the two conductor degrees separately. At $(1,1)$
the local factor equals the factor of (3), by expanding both
normalized unit indicators into additive Fourier series.
The phase $\chi(T^n)$ is common to all terms. Thus
$w w_h$ gives $\mathcal D(1,1)$, $\nu_R w_h$ gives its sum
over z-degrees at most R, $w(\nu_R)_h$ its sum over t-degrees
at most R and $\nu_R(\nu_R)_h$ the rectangle. These comparisons
use (2) with the exponentially small accumulated errors allowed
by (8). In a singly truncated sum the other conductor divides
the lcm of L and the short conductor, so that no extra indices
are being included. The resulting error in (7) is the tail
with **both** degrees above R.

For $|z|,|t|\le q^{1/4}$ a prime off L contributes
$$
           1+(zt)^{d_P}
                 \frac{|P|\mathbf1_{P\mid h}-1}{(|P|-1)^2}.
$$
The factors off $Lh$ therefore give an absolutely convergent
bounded product. Those dividing h and not L are bounded by
a constant each. At $P\mid L$ the two terms with one trivial
character total $O(|P|^{-3/4})$, and the remaining terms
are $O(|P|^{-1/2})$ even by counting them. Only boundedly many
primes of bounded size can give a factor of modulus above one.
The product is bounded by $O_q(q^{C_q\omega(h)})$ on this
bidisk. The two-variable Cauchy bound and two geometric series
prove (7) under (8).

## 3. An exponential $U^3$ approximation

For each fixed $k\ge1$, uniformly for $1\le R\le n$,
$$
          \mathbb E_{F\in M_n} |\nu_R(F)|^k\ll_{k,q} n^{C_k}        \tag{10}
$$
with some fixed $C_k$. Indeed a local primitive character sum at
P is $|P|\mathbf1_{P\mid F}-1$. Taking absolute values and
extending the sum in (6) over all subsets of primes of degree
at most R costs at most
$$
   2^{\omega(F)}\prod_{\deg P\le R}(1-1/|P|)^{-1}
                                     \ll_q (R+1)2^{\omega(F)}.
$$
Use the elementary product estimate in [SIEVE](SIEVE.md).
Expanding $2^{k\omega(F)}$ and counting multiples gives a
mean at most
$\prod_{\deg P\le n}(1+(2^k-1)/|P|)\ll_{k,q}(n+1)^{2^k-1}$.

Take $R=\lfloor\delta n\rfloor$ for any fixed positive $\delta$
allowed by (8). In the probability normalization on $V_n$,
$$
                         \|w-\nu_R\|_{U^3}\ll_{q,\delta} q^{-c n}
                    \qquad(c=c(q,\delta)>0).                       \tag{11}
$$
Indeed its eighth power is
$$
              \mathbb E_{h\in V_n}\sum_\alpha
                                    |\widehat{g\,g_h}(\alpha)|^4 .
$$
For nonzero h bound two factors by (7). The remaining sum of
squares is polynomial in n, uniformly in h, by Parseval,
Cauchy–Schwarz and (10). The zero shift costs a polynomial
times $q^{-n}$ by the same argument. This proves (11).
The estimate uses a signed short divisor sum, not the assertion
that the unmodified prime weight is Gowers-uniform. Congruences
at small primes would obstruct that assertion.
