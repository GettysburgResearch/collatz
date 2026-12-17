# Power products and the jets at the origin

**Proposed written result.** Use the bounded-degree
[EffectiveSubspace statement](https://github.com/AndrewVSutherland/alpoge-anon-claude/blob/91ea0fd91b5fa65ae27c3b5a743ea0b3a856fb14/statements/EffectiveSubspace.lean)
with the normalization in [UnitClosure §2](../words/UNITCLOSURE.md#2-from-approximation-to-equality).
The square case below needs only fields of degree at most two.
The further arithmetic inputs for applying this result to five labels
are in [Path](../words/PATH.md). The arguments here are written proofs.
No uniformity of Vojta in families is used.

Fix any number of comparable dates \(0<n_0<\cdots<n_s=N\) on
positive odd trajectories of distinct states, with launch X fixed
or varying subject to \(\log_2 X=o(N)\). Suppose the product of the
prefix offsets has primes of odd order of total binary log weight
\(o(N)\).

* In relative dimension two over the small field of §1, if the
  number of dates is odd then every earlier date divided by the
  next one has limiting ratio at most .587. For dimension one
  and an odd number of dates the hypothesis is impossible.
* The same conclusions hold for an even number of dates provided
  the product of the normalized functions \(M_i=1-Y_i\) is not
  already a square in the function field over the small field.
* In any dimension r, for a fixed prime p, the pth-power version
  of the argument gives (5) below under the corresponding
  nonsplitting hypothesis. In particular \(p\le\gamma^r\), with
  \(\gamma=\log_2 3\).

Here “relative dimension” can always be replaced by an **upper bound**
on the dimension of the fixed rational locus. The argument applies to
a sequence generic on its locus, after subsequence selection as needed.

## 1. Setup over the small field

Use the coordinates of [Diagonal §§1–2](DIAGONAL.md),
\[
 Y_i=\frac{2^{A_{n_i}}x_{n_i}}{3^{n_i}X},\quad M_i=1-Y_i,
 \qquad H_*=\gamma N.
\]
Use a nonprincipal ultrafilter to identify sequences and take limits.
Divide binary logs and two-orders by \(H_*\) before taking limits.
Write \(L_i,K_i,m_{ij}\) for the limiting date, clock and real gap
weights as in Diagonal. In particular
\[
 \frac{L_i}{\gamma}\le K_i\le L_i,\qquad
 m_{ij}\ge L_j-K_j-d(L_j-L_i),\quad d=1-1/\gamma .             \tag{1}
\]
The \(K_i\) are nondecreasing and strictly positive. The real
coordinates and \(Y_i-1\) have log weight zero, the latter by
\(Y_i-1\ge 1/(3X)\). Outside two and three, all denominators
have log weight zero. The three-adic log absolute value of
\(Y_i\) has weight \(L_i\).

Let k be the field of rational sequences of height \(o(N)\), inside
the field of rational sequences of height \(O(N)\). Set
\[
       A=k[Y_0,\ldots,Y_s],\qquad F=\operatorname{Frac}A,
       \qquad r=\operatorname{trdeg}_k F.
\]
The dimension r is positive since \(h(Y_s)\asymp N\).
The small field k is relatively algebraically closed in the larger
field by the standard height bound for polynomial roots. Thus F
is regular over k in characteristic zero. In particular k-linear
independence in F persists on adjoining all bounded-degree algebraic
sequences of negligible height. These sequences form an algebraic
closure of k, by the same root bound and the estimate for the heights
of coefficients of minimal polynomials. As in UnitClosure §1 we
view all these fields inside the field of bounded-degree algebraic
sequences of height \(O(N)\).

Let R be the local ring of A at the origin O, with maximal ideal
\(\mathfrak m\). This is a k-point because the \(Y_i\) approach
zero to positive order at two whereas every nonzero coefficient
in k has limiting order zero. Evaluation of any element of R has
nonnegative limiting order at two since a denominator nonvanishing
at O has order zero. This remains true after extending scalars by
bounded-degree algebraic coefficients of negligible height.

For generality let p be a fixed prime and take fixed exponents
\(e_i\in\{0,\ldots,p-1\}\). Suppose the primes at which
\(\prod C_{n_i}^{e_i}\) has order nonzero modulo p have total
log weight \(o(N)\). Write
\[
          P=\prod M_i^{e_i},\qquad P=c Z^p,\qquad
          c\in k^*,\quad Z\text{ rational of height }O(N).       \tag{2}
\]
For this equality of sampled sequences keep the sign and the least
nonnegative residues of the prime orders in c. The extra primes
of \(6X\) have negligible total weight, so \(h(c)=o(N)\).
The log denominator of Z away from two and three is \(o(N)\).
We require \(P\notin F^{*p}\). For p equal to two and all exponents
one this is automatic for an odd number of dates, since every
\(M_i\) is negative at the real place and F consists of rational
sequences. Relative dimension one in this case can also be treated
by the polynomial and sign argument of [MovingFive §§1–2](MOVINGFIVE.md).

## 2. Comparing global dimensions and local orders

Here the parameter \(t\to\infty\) **after** the arithmetic limits.
Suppose we have k-vector spaces \(B_t\subset A\) of dimension
\(D t^r/r!+o(t^r)\) with \(D>0\). At three and infinity we may
choose separate k-bases. Suppose the sum of the limiting log
absolute values in those two bases is at most
\[
                \frac{D t^r}{r!}\frac{r t}{r+1}\,b+o(t^{r+1})
\]
for a constant b. The projective evaluation vector is to have height
\(\asymp_t N\) in a k-basis for each sufficiently large fixed t.
This property is basis-independent as the changes of basis have
negligible height for fixed t.

Suppose also that we have decreasing ideals \(I_u\subset R\) for
\(u>0\), each element of which has limiting two-order at least u,
such that \(\mathfrak m^{\lceil C u\rceil+C}\subseteq I_u\) for
a fixed positive integer C and
\[
                  \dim_k R/I_u\le E u^r/r!+o(u^r)
\]
for \(E>0\). We use ideals generated by specified monomials with
the stated order bounds. In particular the bounds persist with
the same normalization \(v_2(2)=1\) after extending scalars to
negligible-height coefficients of bounded degree.

We claim
\[
                             \boxed{pD\le b^r E.}                 \tag{3}
\]
The factor p is essential. Write \(\bar k\) for the algebraic
closure described in §1.

**Case A.** Suppose P is not a pth power in \(\bar k F\).
Take the rational vector consisting of a k-basis of \(B_t\) and
its copies multiplied by \(Z^j\), \(1\le j<p\). Its entries are
linearly independent over \(\bar k\), by regularity and the
irreducibility of the binomial over \(\bar k F\). At three and
infinity the same multiplied copies of the chosen bases cost
at most p times the log sum above plus \(O(t^r)\), since the
multiplier has weight bounded in absolute value.

At two take a Galois coefficient field containing a pth root of c
and the pth roots of unity. At any place above two, choose the root
\(c^{1/p}\) making \(c^{1/p}Z\) approach 1. Indeed P tends to 1
exponentially, and its pth roots tend to the pth roots of unity in
the two-adic algebraic closure. For each fixed u replace Z by
\[
                         S_u(Y)/c^{1/p},
\]
where \(S_u\) is the Taylor polynomial at O of \(P^{1/p}\) with
constant term 1, truncated to a sufficiently large total degree.
The error has limiting order at least u. This follows by raising
to the pth power and observing that the other factor approaches
the fixed nonzero number p. The truncations can be taken consistent
modulo \(I_u\) as u increases, by the maximal-ideal power bound.

For any fixed finite list of u, take the kernels of the maps from
the formal row space to \(R/I_u\) given by this substitution and
scalar extension. They are nested. Their codimensions are at most
\(E u^r/r!+o(u^r)\); each kernel gives linear combinations having
limiting two-order at least u. A basis adapted to the kernels has
log coefficient height \(o(N)\), since the maps are over k apart
from the scalings by powers of \(c^{1/p}\). Use simultaneous
conjugate frames at the other places over two.

**Case B.** Suppose P is a pth power in \(\bar k F\). Then
\[
                         P=c_0(U/V)^p
\]
for nonzero \(U,V\in A\) and \(c_0\in k^*\) not a pth power
in k. Indeed each Galois conjugate of a geometric pth root differs
from it by a pth root of unity. Write that root as a finite
\(\bar k\)-linear combination of k-linearly independent functions
in F. Dividing by one nonzero coefficient makes the expression
Galois invariant. The assumption \(P\notin F^{*p}\) gives the
assertion on \(c_0\). Use only the original k-basis of \(B_t\).

Over a splitting field of \(T^p-c_0\), consider the p quotients of
\(R/I_u\) after scalar extension by the respective elements
\[
                           U-V S_u/\alpha,
                      \qquad \alpha^p=c_0 .
\]
These quotients have equal dimension by conjugacy, since the
binomial is irreducible for prime p and \(c_0\notin k^{*p}\).
The sum of their dimensions is at most
\[
                        \dim_k R/I_u+O(u^{r-1}).
\]
To check this, adjoin the quotient ideals one at a time, comparing
the dimension modulo their intersection to the sum of dimensions
by the two-ideal exact sequence. The overlap at the next step is
killed by \(V^{p-1}\), since the product of the preceding generators
reduces modulo the next one to a unit times a power of V.
Here \(S_u\) is a unit modulo \(I_u\). The dimension loss is
\(O(u^{r-1})\) by the maximal-ideal power bound and Hilbert–Samuel
applied to \(R/(V^{p-1})\), of dimension at most \(r-1\).
Fixed scalar extensions do not affect the estimate.

At each place over two use the quotient whose extra relation has
order at least u, as in Case A. The codimension bound for the
kernels is now \(E u^r/(p r!)+o(u^r)\). The frames have coefficients
of negligible height as before. This argument does not assume that
\(U/V\) is regular at O.

**Applying the Subspace Theorem.** Put \(a=p\) in Case A and
\(a=1\) in Case B. There are
\(n=a D t^r/r!+o(t^r)\) rows. At two the sum of the lower orders
in an adapted frame is at least
\[
 \int_0^{t(pD/E)^{1/r}}\!
    \left(n-\frac{a E u^r}{p r!}\right)du-o(t^{r+1})
  = \frac{a D t^r}{r!}\frac{r t}{r+1}(pD/E)^{1/r}-o(t^{r+1}).
\]
Use integer u and lower Riemann sums. The \(o(u^r)\) errors sum
to \(o(t^{r+1})\), and all rows have nonnegative limiting orders.
Local degrees at the places above two sum to the field degree.

If (3) fails, choose a sufficiently large **fixed** t. The
unnormalized product of all local row values at two, three and
infinity, with the usual local-degree normalization, has binary log
at most \(-\epsilon H_*\) for some fixed \(\epsilon>0\). As in
[UnitClosure §2](../words/UNITCLOSURE.md#2-from-approximation-to-equality),
the vector has height \(\asymp_t N\), its denominators away from
two and three cost \(o_t(N)\), and the frame heights and log field
discriminant are \(o_t(N)\). The Galois field can be taken to be
the field of a pth root and pth roots of unity, of degree bounded
in terms of p. Conjugation of the coefficient frames at places
above two preserves the estimates since the sampled vector is
rational. Thus EffectiveSubspace gives a nonzero linear relation
of negligible height over the coefficient field. This contradicts
the stated independence in Case A or regularity in Case B. Hence (3).

## 3. A quotient at two and a separate basis at infinity

Let \(B_t\) consist of all polynomials in the Y-variables of
weighted degree below t, using weights \(L_l\). Write
\[
                       \dim B_t=D t^r/r!+O(t^{r-1}).
\]
The coefficient D is positive. In the quotient \(A/(Y_j)\), the
image of the same filtered space has dimension
\[
                      D_j t^{r-1}/(r-1)!+O(t^{r-2})
\]
for \(r\ge2\), eventually constant \(D_j\) if \(r=1\).

Here is one elementary justification even for irrational weights.
Use a monomial order refining the positive weights. Standard
monomials for the defining ideal give a basis in every filtered
piece, by division. They partition into finitely many sets of
the form \(Y^a\prod_{l\in S}Y_l^{u_l}\) with free \(u_l\ge0\).
Indeed choose a cutoff larger than every exponent in a finite set
of monomial generators of the leading ideal. In each variable fix
an exponent below the cutoff or allow every exponent at least the
cutoff. Divisibility by the generators is constant on each box.
The largest number of free variables equals the ring dimension by
ordinary Hilbert growth, since positive weights compare to ordinary
degrees. The claimed estimates follow by counting lattice points
in the corresponding simplices. The quotient by the nonzero nonunit
\(Y_j\) has dimension \(r-1\) by the dimension theorem for affine
domains.

Multiplying independent representatives in the quotient by powers of
\(Y_j\) gives
\[
                            D_j\le L_j D.                         \tag{4}
\]
Indeed at power a choose representatives from \(B_{t-a L_j}\).
A relation, after canceling the lowest power in the domain A and
reducing modulo \(Y_j\), is impossible. Summing their dimensions
proves (4).

For \(I_u\) take the ideal in R generated by all Y-monomials of
K-weight at least u. The order and maximal-ideal power requirements
of §2 hold. Filter \(R/I_u\) by powers of \(Y_j\). At power a the
successive quotient is spanned by the images modulo \(Y_j\) of
monomials of K-weight below \(u-a K_j\). Indeed local denominators
can first be expanded to polynomial representatives modulo a high
power of \(\mathfrak m\), then higher-weight terms vanish after
multiplication by \(Y_j^a\). By (1) these spanning monomials have
L-weight below \(\gamma(u-aK_j)\). Summing the resulting dimension
bounds and using (4) gives the admissible bound
\[
                  E=\frac{\gamma^{r-1}D_j}{K_j}
                      \le\frac{\gamma^{r-1}L_j D}{K_j}.
\]

At three take a monomial basis of \(B_t\) realizing the filtration
above. Its log sum equals the sum of the weights, namely
\(D t^r r t/(r!(r+1))+o(t^{r+1})\) by summation of the dimension
estimate. The height requirement follows from the presence of 1
and a nonconstant coordinate in the space, using the three-adic pole.
At infinity all elements have nonpositive limiting log size.
For any \(i<j\) we can do better. Inside \(B_t\) we have the nested
spaces
\[
                  (Y_j-Y_i)^a B_{t-aL_j},\qquad a\ge0.
\]
Multiplication is injective and each element has limiting log
absolute value at most \(-a m_{ij}\). In a basis adapted to these
spaces the saving at infinity is at least
\[
                   m_{ij}\sum_{a\ge1}\dim B_{t-aL_j}
                 = \frac{m_{ij}}{L_j}\frac{D t^{r+1}}{(r+1)!}
                      +o(t^{r+1}).
\]
There is no requirement that this basis also be adapted at three.

Consequently \(b=1-m_{ij}/(r L_j)\) is admissible in §2.
Substitution into (3) yields
\[
 \boxed{\displaystyle
        1-\frac{m_{ij}}{r L_j}\ge
         \left(\frac{p K_j}{\gamma^{r-1}L_j}\right)^{1/r}.}       \tag{5}
\]
The index in the quotient estimate and that in the real-gain
estimate can even be chosen independently. Omitting the real
saving gives \(p\le\gamma^r\), as claimed.

For \(r=p=2\) put \(z=L_j/K_j\in[1,\gamma]\). Then
\[
            \frac{L_j-m_{ij}}{K_j}\ge 2\sqrt{2z/\gamma}-z .        \tag{6}
\]
This concave function has minimum at an endpoint. At the two
endpoints its values are \(2\sqrt{2/\gamma}-1\) and
\(2\sqrt 2-\gamma\), both above 1.243 since \(\gamma<1.585\).
Thus for every \(i<j\),
\[
                   \boxed{L_j-m_{ij}\ge1.243 K_j.}               \tag{7}
\]
By (1) this implies
\[
     .243 K_j\le d(L_j-L_i),\qquad
     L_i/L_j\le 1-.243/(\gamma-1)<.587.
\]
[Path §§1–3](../words/PATH.md) gives the terminal counting
contradiction and the application to five dates. Its §4 gives an
alternative quotient argument.
