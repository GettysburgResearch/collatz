# Prescribed polynomial primes and Goldbach pairs on the same Collatz sample

**Proposed written theorem with a source-qualified input on mergers.**
This variant takes the field large. It permits *every* prescribed
shift and joint tests on many different entire futures. For the fixed
field result relying on Lichtman's twin estimate see [README](README.md).
Here we use a different prime estimate, proved below from the standard
curve bounds. Large field prime tuples are classical, see
[Bary-Soroker](https://doi.org/10.1093/imrn/rns249). The point here
is a coupling uniform in the selected affine forms and digital probes.

Take $n\to\infty$ prime to 3. Write $\log$ for the natural logarithm.
Take $q=3^a$ and an integer r with
$$
  1\le r\le\frac{\log n}{10\log\log n},\qquad
 20rn\log_3 n\le a\le40rn\log_3 n,\qquad
 K=\left\lfloor\frac{na}{10^5r\log n}\right\rfloor.
$$
Choose any ordered basis of $\mathbb F_q$ over $\mathbb F_3$. Let
$b(v)$ be the base-three integer whose a trits are the coordinates
of v in this basis, using 0, 1, 2 in order. Use the integer address
$$
                  X(F)=1+\sum_{i<n}q^i b(f_i),\qquad
                  F=U^n+\sum_{i<n} f_i U^i.
$$
An allowed form is
$$
       L(F)=U^n+\alpha(F-U^n)+h,\qquad
         \alpha\in\mathbb F_q^\times,\quad \deg h<n ,
$$
including $h=0$. Select any r distinct such forms $L_j$. Let F be
uniform monic of degree n and let $F'$ have this law conditioned on
all the $L_j(F)$ being irreducible. For the shortcut map let $Y(x)$
record the number of odd departures in the first K ticks and the
exact state at tick K.

**Theorem.** Take any list of d probes $P_i$ of the same form,
which can include the $L_j$ or be entirely different. Then
$$
 d_{\rm TV}\left(
    \mathcal L((Y(X(P_i(F'))))_{i\le d}),
    \mathcal L((Y(X(P_i(F))))_{i\le d})
 \right)
   \ll d(Cr)^r\sqrt{r\log n/n}+n^{-5} .                            \tag{1}
$$
Here C is an absolute constant. In particular the right side tends
to zero even for $d\le n^{1/3}$. All forms and the basis can vary.
For a single probe the second law uses a uniform integer through
$q^n$. With multiple probes the reference uses the **same** F
throughout, retaining all dependencies. Because Y contains the
actual endpoint, (1) also covers arbitrary joint observations of
the infinite trajectories from tick K on, with the odd counts.

For example, take the three prime tests $F,F+1,2U^n-F$ and use
those same three probes. The first two form a fixed twin pair, the
first and third have prescribed sum. In the reference distribution
the first two have identical Y except with probability
$O(\sqrt{r\log n/n})$, as proved below. No analogous agreement is
assumed for the third. Conditioning changes the joint law by $o(1)$.

## 1. A uniform estimate when only the constant term is free

Write $F=U^n+V+u$, where $V=\sum_{i=1}^{n-1}f_i U^i$. For fixed V let
$$
 g_j(U)=(U^n+h_j)/\alpha_j+V,\qquad
            L_j(F)=\alpha_j(g_j(U)+u).
$$
Over an algebraic closure, except on a proportion
$O(r^2n^2/q)$ of V, all the derivative roots of all $g_j$ are
simple, and the corresponding values of $g_j$ are distinct
across the full list of marked critical points.

Indeed for $n\ge5$ each repeated derivative root at a specified
point imposes two independent linear conditions on V. For two
distinct specified points $x,y$, the conditions
$$
      g_j'(x)=g_k'(y)=0,\qquad g_j(x)=g_k(y)
$$
are independent, by interpolation of values and first derivatives
at the two points by a cubic, then subtracting its constant. Varying
the one or two points leaves dimension at most $n-2$ in the
$(n-1)$-dimensional V-space. At a shared point $x=y$ with $j\ne k$,
the nonzero fixed polynomial $g_j-g_k$ has only finitely many roots
and one derivative condition still costs one dimension. Thus these
incidences have proper closures. Quantitatively each
$\operatorname{disc}_U(g_j+u)$ has degree $n-1$ in u, with fixed
nonzero leading coefficient since $3\nmid n$, and coefficient
degrees at most $2n$ in V by the resultant formula. The discriminant
in u of the product is a nonzero polynomial of degree $O(r^2n^2)$
in V by the incidence argument. The polynomial zero bound proves
the assertion.

For good V, consider the splitting cover in u of the r polynomials,
and take the smooth projective model. Its geometric group is
$S_n^r$. Indeed, each factor is transitive by the degree-n
polynomial map from a line. All ramification is tame, with index
two at a simple finite critical point and n at infinity. Tameness
persists in the common Galois closure. The inertia at each finite
branch point acts by one transposition on a single factor. Its
conjugates, for all finite branch points together, generate the
geometric group. Otherwise the quotient cover is tame with at most
one branch point, impossible in degree greater than one by
Riemann–Hurwitz. In each coordinate the supported transpositions
generate a transitive group, hence the full symmetric group by
connectivity of their graph. This proves the direct product claim.
The arithmetic group is contained in the same product, so is equal
to it and the cover is geometrically connected.

Put $D=(n!)^r$. The genus is $O(rnD)$ by Riemann–Hurwitz.
For clarity take the cover of ordered lists of roots off the branch
locus, and twist the descent by one n-cycle in each list. This
permutation commutes with Frobenius, so Frobenius followed by that
permutation defines the twist over the finite field (ordinary cyclic
descent over $\mathbb F_{q^n}$). It has the same geometric smooth
projective model. Above a rational unbranched u, exactly $n^r$
orderings are fixed if all polynomials are irreducible, zero otherwise.
For each list one can choose the first root freely and the cycle
determines the rest. Branch values give no irreducible tuple. The
Hasse–Weil bound on the twist and deletion of $O(rnD)$ points give
$$
 n^r\Pr_u(\text{all prime}\mid V)=1+O(rnD/\sqrt q).
$$
For bad V use the bound $n^r$. Our choice of a makes both errors,
averaged in V, $O(n^{-6})$. Consequently
$$
 \Pr(\text{all prime})=n^{-r}(1+O(n^{-6})),\qquad
      d_{\rm TV}(\mathcal L(V'),\mathcal L(V))=O(n^{-6}),          \tag{2}
$$
where $V'$ is the nonconstant part below the leading term of $F'$.
This estimate alone does not control observables reading the
constant term.

## 2. A sieve with constants uniform in the field size

Fix any probe P, set $G=P(F)$ and condition on its constant
coefficient. The other coefficients of G are independent uniform
before the prime tests. In this coordinate the tests are distinct
allowed forms in G. For every residue R we claim
$$
 \Pr(X(G)\equiv R\bmod 2^K,\ \text{all prime}\mid G(0))
           \ll (Cr)^r n^{-r}2^{-K}.                               \tag{3}
$$

Use [SIEVE](SIEVE.md), with the following uniform modifications.
For a monic modulus coprime to U of degree $m\le n/8$ reserve two
disjoint blocks of m free field coefficients. Parseval works on
exactly these field blocks as before. On the remaining consecutive
block of at least $n/2$ coefficients, split **each** digit into
a independent trits. The additive character on each trit is a cube
root of unity to the trit's power. For a nonzero binary frequency
$\theta=t/2^K$ use the centered phases $u_j$ of $3\cdot3^j\theta$,
where j is now a trit index. If $3u_j-u_{j+1}\ne0$, then
$|u_j|\ge1/6$. The phases for trits zero and one differ by at least
$1/18$ of a turn modulo one after any character twist. Thus the
absolute average of the three terms is at most
$(1+2\cos(\pi/18))/3<0.99$. A carry belongs to $\{-1,0,1\}$,
since centered phases are in $[-1/2,1/2)$ and the strict endpoint
rules exclude both $\pm2$. As in [Carry.lean](Carry.lean) the carry
word of any K consecutive trits determines t. There are at least
$J=\lfloor na/(2K)\rfloor$ disjoint blocks of this size. The relative
error in the progression estimate is therefore at most
$$
                  (1+2(0.99)^J)^K-1\ll n^{-100r}.
$$
In particular no constant raised to the **field size** enters.

At each monic irreducible $P_0\ne U$ forbid the residues where a
prime test vanishes modulo $P_0$. The number $s(P_0)$ is at most r
and equals r unless $P_0$ divides one of the nonzero differences
of the normalized forms, each of degree at most n. The total
degree of exceptional primes is at most $r^2n$. Use
$g(P_0)=s(P_0)/|P_0|$ and $z=\lfloor n/16\rfloor$.
In the quadratic form of SIEVE the relative progression error,
before dividing by the main sieve factor, is at most
$$
     O(n^{-100r})\exp(3r(1+\log z))\ll n^{-90r}.
$$
For $L=\lfloor z/(2r)\rfloor$, the independent selection argument
there gives $G_{\rm sieve}\ge\frac12\prod_{\deg P_0\le L,\ P_0\ne U}
(1-g(P_0))^{-1}$. The log of this product is at least
$$
       r\sum_{j\le L}1/j-O(r/\sqrt q+r^3 n/q).
$$
Indeed use the exact irreducible count by Möbius inversion with
error $O(q^{j/2}/j)$ in degree j, and charge the missing residues
at exceptional primes and U by $r/|P_0|$ per prime. Thus
$1/G_{\rm sieve}\ll (Cr/n)^r$, proving (3). Without the prime
conditions the same argument with just modulus one supplies an
upper bound $2\cdot2^{-K}$.

## 3. Return to ordinary integers

In each probe replace the constant coefficient of G by zero.
At a fixed original constant, the ordinary address changes by a
fixed integer of magnitude below q. By the
[counted merger input used in README](README.md#proof), the
fraction of residues modulo $2^K$ for which Y can change is
$O(\sqrt{(1+\log q)/K})=O(\sqrt{r\log n/n})$. Apply (3) on
these residues, average over the original constant, then divide
by the probability in (2). For the reference law use the
unconditioned bound. Take a union bound over the probes. After
replacement all observations depend only on V, so (2) and the
triangle inequality give (1).

The error bound permits repeated shifts of zero size in the probe
list. If two probes differ by a constant polynomial their replacements
are identical. No independence between their original constants
is used. The argument concerns finite intervals of ordinary integers
and does not establish the late parity bound needed to settle
Collatz. This whole note is a written proof, with the existing Lean
carry lemmas used only for the indicated finite steps.
