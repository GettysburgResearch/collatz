# Three primes with prescribed parity histories and prescribed components

**PROPOSED written theorem.** Use \(T(2x)=x,\ T(2x+1)=3x+2\)
on positive integers. A history means the parity word of the initial
departures for this map. The main component input here is the
additive-character estimate [PRIME_PREFIXES (2)](PRIME_PREFIXES.md).
Its proof does not depend on a Goldbach theorem. The other inputs
are specified in §§2–3. In particular the progression modulus can
grow faster than every power of a logarithm.

## 1. Statement

Let n tend to infinity through odd integers. Let \(h\ge1\) be
any integer with \(h=o(\log n)\) and put \(q=2^h\).
Prescribe three histories of length h beginning with one, and
let \(r_i\in[1,q)\) be the corresponding odd residue classes,
using the parity bijection. Assume the necessary compatibility
\[
                         \sum_i r_i\equiv n\bmod q .
\]
For any three fixed components \(C_1,C_2,C_3\) of densities \(d_i\),
count ordered representations
\[
        n=p_1+p_2+p_3,\qquad p_i\ \text{prime},\qquad
          p_i\equiv r_i\bmod q,\qquad p_i\in C_i .
\]
Then this count equals
\[
   \boxed{\displaystyle
        \left(\prod_{i=1}^3 d_i+o(1)\right)
        \frac{4n^2}{q^2\log^3 n}
        \prod_{\ell>2,\ \ell\ {\rm prime}}
          \left(1-\frac{c_\ell(n)}{(\ell-1)^3}\right) ,}             \tag{1}
\]
where \(c_\ell(n)=\ell-1\) if \(\ell\mid n\), and \(-1\)
otherwise. The error is uniform over the compatible histories.
The product is bounded above and away from zero uniformly.
One may use any fixed unions of components. Equivalently, sampling
a uniform representation with just the histories prescribed,
the three component identities converge jointly in total variation
to independent samples from the ordinary density law.

If a failing component exists, all three primes can lie in that
same component for **every large odd n and every compatible triple
of histories**. For example prescribe the histories of the odd
residues of \(1,1,n-2\) modulo \(2^h\). All three summands would
then be prime members of the failing component, two following
the \(1,2\) cycle in parity for the prescribed duration. For
another example, take \(n=2^k-3\) and \(h=\lfloor k^{9/10}\rfloor\).
All three words can consist entirely of ones since \(-1\) is
fixed by the signed shortcut. Equivalently put \(p_i=2^h u_i-1\).
Then
\[
       u_1+u_2+u_3=2^{k-h},\qquad T^h(p_i)=3^h u_i-1 .
\]
A failure therefore forces these three ordinary values
\(3^h u_i-1\) to lie in its component for some such partition,
with all three \(2^h u_i-1\) prime, at every sufficiently large k.
The long initial rises give no upper bound excluding those triples.

## 2. Lifting the small transform error

Use \(M=\lfloor n/q\rfloor,\ X=qM\) and
\(m_0=(n-\sum_i r_i)/q=M+O(1)\). Thus
\(q=M^{o(1)},\ \log X\sim\log n\). For any odd residue r in
\([1,q)\) and a subset B of primes define
\[
  S_{r,B}(\theta)=\frac{\phi(q)}q\log X
       \sum_{\substack{1\le v\le M\\qv+r\ {\rm prime},\ qv+r\in B}}
                                          e(v\theta),
          \qquad e(t)=\exp(2\pi i t).
\]
Use \(S_r\) for the full prime subset. By PRIME_PREFIXES (2)
with input \(qv+r\),
\[
                      \|S_{r_i,C_i}-d_i S_{r_i}\|_\infty=o(M).      \tag{2}
\]
Indeed \(e(v\theta)=e(-r\theta/q)e(p\theta/q)\). First restrict
to \(\delta X\le p\le X\) with \(\delta>0\) fixed. At the upper
endpoint adjusting the range to \(v\le M\) costs at most one
summand. The lower omitted range costs \(O(\delta M)\) in the
transform by the sieve in [PRIME_INPUTS §1](PRIME_INPUTS.md),
and then we send \(\delta\downarrow0\).

For all \(u>2\) uniformly,
\[
                          \|S_{r,B}\|_u\ll_u M^{1-1/u}.
\]
To check the modulus dependence, use
[Green and Tao, *Restriction theory of the Selberg sieve*,
Propositions 3.1 and 4.2 (4.8)](https://www.numdam.org/item/JTNB_2006__18_1_147_0.pdf)
with the linear form \(F(v)=qv+r\), length M and
\(R=\lfloor M^{1/20}\rfloor\). Both coefficients are at most M
eventually. The singular series is \(q/\phi(q)=2\), the local
non-degeneracy hypothesis holds, and the form has no discriminant
condition to check against a second form. For primes above R
the majorant \(\beta_R(v)\) is at least \(c\log M\). In (4.8)
use coefficients \(1/\beta_R(v)\) on the selected positions
above R and zero elsewhere. Their squared norm averaged with
weight \(\beta_R\) is \(O(1/\log^2 M)\) by the sieve upper
bound \(O(M/\log M)\) on the number of such primes. The extension
estimate gives the claim after normalization. The omitted primes
cost \(O(R\log X)\) trivially.

In the telescoping difference of the two triple products, each
term \(E A B\) with \(E=S_{r_i,C_i}-d_i S_{r_i}\) has integral
of its absolute value at most
\[
       \|E\|_\infty^{1/2}\|E\|_{5/2}^{1/2}
                     \|A\|_{5/2}\|B\|_{5/2}=o(M^2)
\]
by Hölder and (2). Thus
\[
    \left\| \prod_i S_{r_i,C_i}-
                          \left(\prod_i d_i\right)\prod_i S_{r_i}
          \right\|_1=o(M^2).                                       \tag{3}
\]
It remains to compute the unlabelled coefficient uniformly for
these growing progressions.

## 3. The unlabelled transform

Two claims suffice. Write
\(V(t)=\int_0^1e(tu)\,du\). For each fixed \(B\ge2\) take the
arcs
\[
       \theta=a/b+t/M,\qquad 1\le b\le B,\quad
               (a,b)=1,\quad |t|\le B
\]
on the circle, disjoint for large M. On the arcs we claim
\[
   \frac{S_r(\theta)}M=
   \begin{cases}
   \displaystyle
     \frac{\mu_M(b)}{\phi(b)}e(-a\bar q r/b)V(t)+o_B(1),& b\ {\rm odd},\\
      o_B(1),& b\ {\rm even},
   \end{cases}                                                      \tag{4}
\]
where \(\bar q q=1\bmod b\), \(\mu_M\) denotes Möbius and
the phase at \(b=1\) is one. On the complement \(\mathcal D_B\)
we claim
\[
              \lim_{B\to\infty}\limsup_{n\to\infty}
                 \sup_{\theta\in\mathcal D_B}|S_r(\theta)|/M=0.     \tag{5}
\]
All assertions apply along arbitrary admissible sequences of r.

For (4) split v into classes \(s\bmod b\), and put \(Q=qb\).
For reduced \(qs+r\bmod Q\) use [PRIME_PREFIXES (3)](PRIME_PREFIXES.md)
on proportional intervals. These moduli are supported on the fixed
primes up to B. The factor \(e(tv/M)\) is included by approximation
on fixed subintervals with error uniform in \(|t|\le B\).
The very small inputs can be omitted as in §2. For the non-reduced
classes there are no large primes. The multiplier on \(V(t)\) is
\[
        \frac{\phi(q)}{\phi(Q)}
            \sum_{\substack{s\bmod b\\ (qs+r,Q)=1}} e(as/b).           \tag{6}
\]
If b is even the summands cancel in pairs \(s,s+b/2\). For odd b
change variables to the reduced classes \(qs+r\bmod b\), obtaining
the Ramanujan sum in (4).

### Locating any large character

Suppose (5) fails. Along a sequence with \(n,B\to\infty\),
choose frequencies outside those arcs with
\(|S_r(\theta)|\gg M\). There must be a subsequence on which
\[
           \theta=a/b+t/M\bmod1,\quad (a,b)=1,\quad
                    b+|t|=X^{o(1)}.                               \tag{7}
\]
Indeed on any fixed interval \(\delta X\le p\le X\) the class
indicator expands in q additive characters and the resulting
frequencies in p are \((\theta+j)/q,\ 0\le j<q\). If for some
fixed \(c>0\) they all admit reduced approximations within
the inverse denominator squared and denominators in
\([X^c,X^{1-c}]\), then [PRIME_GRIDS (1)](PRIME_GRIDS.md)
at \(\kappa=0\) gives a power saving. The progression expansion
costs only \(q=X^{o(1)}\) at the scale of the normalized transform.
Taking \(\delta\) small contradicts largeness. Thus for successively
smaller c find a violating j. Dirichlet approximation through
\(\lfloor X^{1-c}\rfloor\) gives denominator below \(X^c\)
and error at most \(2X^{-1+c}\). Multiply by q, subtract j
and reduce the fraction. This proves (7).
Necessarily \(\max(b,|t|)\to\infty\) on this subsequence.

### A possible exceptional real character

We give details in (7) since the moduli \(Q=qb=X^{o(1)}\)
can have many prime factors and need not have a uniform relative
prime number theorem. Use the classical zero-free region, log-free
density estimate and explicit formula of
[J. Maynard, *On the Brun–Titchmarsh theorem*, Propositions 6 and 8
and (4.4)–(4.5)](https://arxiv.org/pdf/1201.1777), as in
PRIME_PREFIXES §4. Fix \(0<\delta<1\).
For each reduced class \(d\bmod Q\) the formula we need is
\[
 \frac{\phi(Q)\log X}{X}
   \sum_{\substack{\delta X\le p\le X\\p\equiv d\bmod Q}}e(tp/X)
   =
      V_\delta(t)-
        \chi_1(d)X^{\beta_1-1} V_{\delta,\beta_1}(t)
        +o_\delta(1),                                              \tag{8}
\]
where \(V_{\delta,z}(t)=\int_\delta^1 e(tu)u^{z-1}\,du\),
\(V_\delta=V_{\delta,1}\). The second term is omitted unless
there is an exceptional real zero \(\beta_1\) for the character
\(\chi_1\) in Proposition 6. In particular there is at most
one such term for the entire modulus. Errors are uniform over d.

To verify (8) take \(T=Q(1+|t|)\log^4 X=X^{o(1)}\), using
\(\Lambda\) weights first. Apply partial summation to the
truncated explicit formula with the same T throughout
\([\delta X,X]\). The errors contribute
\(O_\delta(\phi(Q)(1+|t|)\log^2 X/T)=o(1)\).
For a nontrivial zero \(\rho\) the term after partial summation
is, up to a unit character and sign,
\(X^{\rho-1}V_{\delta,\rho}(t)\), of magnitude at most
\(\log(1/\delta) X^{\Re\rho-1}\). This bound uses the integral
of the derivative of \(x^\rho/\rho\), so there is no factor
\(1+|t|\) in the zero contribution. The dyadic sum from
PRIME_PREFIXES §4 applied to the nonexceptional zeros tends to
zero since \(\log(Q(2+T))=o(\log X)\). The remaining terms give
(8). If Q is bounded, the usual zero-free region of the fixed
finite set of characters gives the same argument without exception.
Alternatively split into classes modulo one sufficiently large
fixed multiple of Q, supported on fixed primes, to use Propositions
6 and 8 directly with no exceptional zero as in PRIME_PREFIXES §4.
The prime powers cost \(X^{-1/2+o(1)}\) after normalization.
Replacing each \(\log p\) by \(\log X\) costs \(O_\delta(1/\log X)\)
by the upper sieve on Q. This proves (8).

Apply (8) with \(d=qs+r\) for each reduced class. No non-reduced
class contributes above \(\delta X\), since \(Q<\delta X\)
eventually. Up to the common unit phase \(e(-tr/X)\), the
normalized transform on this range is therefore (6) times
\(V_\delta(t)\) minus a possible term
\[
      X^{\beta_1-1}V_{\delta,\beta_1}(t)
      \frac{\phi(q)}{\phi(Q)}
          \sum_{s\bmod b}\chi_1(qs+r)e(as/b),
\]
plus \(o_\delta(1)\). The errors sum at this scale since
there are exactly \(\phi(Q)/\phi(q)\) reduced lifts. Both
coefficient sums with their prefactors \(\phi(q)/\phi(Q)\)
have modulus at most one. If \(|t|\to\infty\), the integrals are
\(O_\delta(1/|t|)\) by integration by parts, uniformly in
\(0<\beta_1<1\).

If \(b\to\infty\), both coefficient sums tend to zero even for
bounded t. Here is the verification for the possible exceptional
one, which also covers the principal character. Factor by the
Chinese remainder theorem over prime powers \(\ell^k\) exactly
dividing b. The additive characters on these factors are primitive.
At odd \(\ell\), \(q\) is a unit. A real character on the local
units factors through modulus \(\ell\) because the kernel has
odd order. For \(k>1\) the local additive sum vanishes. For
\(k=1\) its modulus is 1 for the principal character and
\(\sqrt\ell\) otherwise, by the elementary Gauss sum identity
after changing variables to \(qs+r\). The latter identity follows
by squaring the modulus and grouping the nonzero pair by its
ratio, with the inner additive sum equal to \(\ell-1\) at ratio
one and \(-1\) elsewhere. Each such factor is normalized by
\(\ell-1\). At the factor \(2^k\mid b\) the local real character
of \(qs+r\) depends only on \(s\bmod8\), since every unit
congruent to 1 modulo 8 is a square. Hence \(k>3\) forces
vanishing and otherwise the normalized factor has modulus at
most one. When b is odd the character on the power-of-two part
of Q is constant on s. Thus for a nonvanishing coefficient the
odd part m of b is squarefree, \(m\ge b/8\), and the absolute
value is at most \(\sqrt m/\phi(m)=o(1)\) as \(b\to\infty\).

Passing to a subsequence with either \(|t|\to\infty\) or
\(b\to\infty\), we get a vanishing contribution for fixed
\(\delta\). The remaining range costs \(O(\delta)\) in the
normalized transform. This contradicts largeness and proves (5).

## 4. Extracting the coefficient

On the complement of the arcs the integral of the absolute product
of the three unrestricted transforms is \(o_{B\to\infty}(M^2)\)
in the iterated upper-limit sense, by (5) and the same interpolation
between \(L^\infty\) and \(L^{5/2}\) as for (3).
On the arcs use (4) and integrate against \(e(-m_0\theta)\).
For odd b, the product of rational phases is
\[
       e(-a(m_0+\bar q\sum_i r_i)/b)=e(-a\bar q n/b).
\]
Summing over reduced a gives the Ramanujan sum \(c_b(n)\),
since q is invertible there. With the coefficient divided by
\(M^2\) the result on the arcs is
\[
      \sum_{\substack{b\le B\\ b\ {\rm odd}}}
        \frac{\mu_M(b)^3 c_b(n)}{\phi(b)^3}
         \int_{-B}^B V(t)^3 e(-tm_0/M)\,dt +o_B(1).
\]
For fixed B use \(m_0/M\to1\). Then send B to infinity.
Fourier inversion of the threefold convolution of the unit interval
indicator gives \(1/2\) for the limiting integral. The series
converges absolutely uniformly in n since \(|c_b(n)|\le\phi(b)\),
and multiplicativity gives the odd prime product in (1).
Every factor is at least \(1-1/(\ell-1)^2\), giving the uniform
positive lower bound.

Finally use (3), and divide the coefficient by
\(((\phi(q)/q)\log X)^3=(\log X)^3/8\).
Cases with a cofactor zero cost at most \(3(M+1)\) representations,
negligible at scale \(M^2/\log^3 X\). Since \(M\sim n/q\),
this proves (1). The component law has total mass one, so
convergence on each fixed triple implies convergence in total
variation by finite truncation. No bound here reaches a positive
fraction of \(\log n\) prescribed bits. In particular (1) gives no
individual-orbit termination result.

## 5. Typical prime midpoints

There is also a two-summand consequence on a sparse set of targets.
Keep \(q=2^h=M^{o(1)}\), \(X=qM\to\infty\), with \(h\ge1\).
Now choose three odd residues satisfying
\(r_1+r_2\equiv2r_3\bmod q\). For a prime
\(p=qz+r_3\) with \(M/3\le z\le2M/3\), count ordered prime
partners \(p_1,p_2\le X\) with
\[
          p_1+p_2=2p,\quad p_i\equiv r_i\bmod q,\quad p_i\in C_i
                      \qquad (i=1,2).
\]
For a proportion tending to one of the allowed middle primes, the
count equals
\[
  (d_1d_2+o(1))\frac{4M}{\log^2 X}
      \min(2z/M,2-2z/M)
      \prod_{\ell>2,\ \ell\ {\rm prime}}
            \left(1-\frac{1}{(\ell-1)^2}\right).                   \tag{9}
\]
This also holds within any fixed prescribed component of the middle
prime by PRIME_PREFIXES, since that component has positive relative
density in the population. The three components can be different if present.
An exception bound just among integers would not imply this.

Here is the transfer to prime targets. Put
\(k_z=2z+(2r_3-r_1-r_2)/q\) and write Z for the allowed indices z.
For arbitrary unit complex numbers \(\sigma_z\) use
\[
      T_3(\theta)=\frac{\log X}{2}
                   \sum_{z\in Z}\sigma_z e(-k_z\theta).
\]
Its \(L^u\) bound is the one in §2, since the supported
coefficients there can carry arbitrary unit phases and doubling
preserves circle measure. If D is the difference between the two
labelled and density-scaled products of two transforms, choose
the phases to see that
\[
     \frac{\log X}{2}\sum_{z\in Z}|\widehat D(k_z)|
          \le\int |D T_3|=o(M^2)
\]
by the same calculation as in (3). Similarly the sum for the
discarded arcs in the unlabelled product is bounded in this
normalization by \(o_{B\to\infty}(M^2)\) in the iterated sense,
by (5) and the three restriction bounds. The phases may be
chosen separately for these two applications. By PRIME_PREFIXES
(3), \(|Z|\sim 2M/(3\log X)\). We thus control mean absolute
error on the scale M for the normalized two-prime coefficients
at these targets.

On the retained arcs use (4) as before. Now the rational sum
is \(c_b(2p)=\mu_M(b)\) for odd \(b\le B\), since \(p>B\)
eventually. The series is therefore
\(\sum_{b\ {\rm odd}}\mu_M(b)^3/\phi(b)^2\), absolutely convergent
with the product in (9). The limiting integral for two interval
indicators is \(\min(u,2-u)\) at \(u=k_z/M\), uniformly for
the indicated range. Thus the normalized coefficients have the
claimed mean absolute approximation. Divide by \((\log X)^2/4\)
and observe that including or excluding cofactors 0 and M costs
at most four pairs per target. Markov's inequality gives (9).
The conclusion is uniform along sequences of **prescribed**
residue triples. It does not assert joint uniformity over all
possible choices of the two partner histories made after seeing
the middle prime.


## 6. Almost all even targets

For completeness, take \(q=2,\ r_1=r_2=1\) and use two factors
in the calculation. With E as in §2 and A any of the two transforms
or its density multiple, we have
\[
                   \int |EA|^2
                      \le\|E\|_\infty\|E\|_3\|A\|_3^2=o(M^3).
\]
Likewise \(\int_{\mathcal D_B}|S_1|^4=o_{B\to\infty}(M^3)\)
in the iterated sense by (5) and the restriction estimate with
exponent 3. Parseval thus controls the two errors at cofactor
index \(m_0=(n-2)/2\) for even \(X/2\le n\le X=2M\), in mean
square on the scale M. The unlabelled normalized main term on
the arcs is
\[
 \sum_{\substack{b\le B\\ b\ {\rm odd}}}
      \frac{\mu_M(b)^2 c_b(n)}{\phi(b)^2}
     \int_{-B}^B V(t)^2e(-tm_0/M)\,dt+o_B(1)
\]
after division by M. The integral is bounded below by a positive
constant for B large by the same inversion as in §5. Compare
the arithmetic sum to
\(\prod_{2<\ell\le B,\ \ell\ {\rm prime}}
    (1+c_\ell(n)/(\ell-1)^2)\), bounded below by the positive
product in (9). The difference consists of the terms with
\(b>B\) dividing the product of the odd primes through B.
For fixed B their squared mean over the indicated even n tends
to at most \(\sum_{b>B}\phi(b)^{-3}=o_{B\to\infty}(1)\),
by orthogonality of distinct reduced rational frequencies with
odd denominators, which remain distinct after doubling.

Taking M large and then B large, Chebyshev's inequality now gives
a positive lower bound on the scale M for the unlabelled coefficient
outside a set of density zero, and the label error is negligible
on that scale in density. Removing the two factors \(\log X/2\)
and the at most two pairs with cofactor zero does not affect
the ratio. An even target larger than four cannot have 2 as a
prime summand in a two-prime representation. Dyadic summation
gives the second assertion of PRIMES (7).
