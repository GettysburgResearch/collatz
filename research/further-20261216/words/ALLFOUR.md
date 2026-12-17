# Finiteness of polynomial models with arbitrary coefficients on four offsets

**Proposed written theorem.** Assume rational-point Vojta as in [Triples](../offsets/TRIPLES.md). Consider the one-parameter case there for four dates on a path with distinct states. In the notation of [Curve4](CURVE4.md) write
\[
        f_i=P_i/X,\quad M_i=1-f_i,
        \quad d_i=\deg f_i,\quad m_i=\operatorname{ord}_0f_i,
        \quad e_i=d_i-m_i.
\]
The parameter generates the function field of the image over \(\mathbb Q\). We take the necessary conditions from Curve4 §1 and [Coefficients §2](COEFFICIENTS.md), including the strict increases of the \(d_i\) and \(m_i\).

Suppose that for some prime p and nonzero \(B_0,B_1,B_2,B_3\in\mathbb F_p\) we have
\[
           \sum_{i=0}^3 B_i\operatorname{ord}_\lambda M_i=0
                       \quad\text{in }\mathbb F_p               \tag{1}
\]
at every geometric root. Then only finitely many **image curves of the normalized list** \((f_0,f_1,f_2,f_3)\) can occur, even allowing X, p and the coefficients to vary. In particular \(b=d_3\) is uniformly bounded, with no numerical bound obtained here.

This extends the specialization argument of [Uniform](../offsets/UNIFORM.md) to arbitrary nonzero coefficients. The specialization uses only the rational polynomials of each model. The specialization points used in its proof need not occur on the orbit.

For the connection with offsets, if a sequence on a fixed orbit violates the four-date analogue of [Coefficients (1)](COEFFICIENTS.md), restrict here to the case where all four dates remain comparable, all coefficients survive reduction modulo p, and the algebraic locus is a curve. Then (1) follows just as in Coefficients §1. In fact the product of factors with nonzero weighted orders would otherwise have a nonempty reduced support of some fixed degree r after taking a subsequence. The one-variable Vojta count there forces \(r\gamma/2\le\gamma-1\), impossible. The theorem here only concerns the resulting polynomial case.

## 1. Fractional matching and a strict gap

At a geometric root put \(a_i=\operatorname{ord}_\lambda M_i\). Let r count its positive entries. We assign nonnegative weights to unordered pairs of labels, including loops.

* When \(r\ge2\), give each distinct pair of active labels weight \(1/(r-1)\), and each active label i a loop of weight \((a_i-1)/2\).
* When \(r=1\), give the only active label i a loop of weight \(a_i/2\). In this case \(a_i\ge2\) by (1).

Sum these weights over all roots to obtain \(q_{ij}=q_{ji}\). We have
\[
  d_i=2q_{ii}+\sum_{j\ne i}q_{ij},\qquad
  q_{ii}\le e_i,\qquad q_{ij}\le d_j-m_i\quad(i<j).             \tag{2}
\]
Indeed a loop costs at most the excess order \(a_i-1\), bounded in total by the derivative degree after removing its zero of order \(m_i-1\) at zero. An edge between distinct labels costs at most one at each common root, and these are zeros of \(f_j-f_i\) away from zero. The latter polynomial has degree \(d_j\) and order \(m_i\) at zero. If \(R_{ij}\) counts the distinct roots of \(M_i M_j\), then
\[
         q_{ii}+q_{ij}+q_{jj}\le d_i+d_j-R_{ij}.                 \tag{3}
\]
This follows root by root by counting the excess orders in the two labels and adding one when both are present.

For every \(i<j\) we have a uniform bound
\[
                        e_j\le\frac{99}{200}(d_j-d_i).          \tag{4}
\]
Indeed \(e_j\le K d_j\), with \(K=117/317\). If \(d_i\le d_j/4\), use \(4K/3<99/200\). Otherwise take the endpoint bound from Coefficients (6), relaxing \(\gamma=\log_2 3\) to \(317/200\). One endpoint gives \(e_j\le K(d_j-d_i)\). The other gives
\[
   e_j\le\tfrac{117}{200}(d_j-d_i-m_i)
       \le\tfrac{117}{200}\left(1-\tfrac{200}{3\cdot317}\right)
                                               (d_j-d_i),
\]
since \(m_i\ge(200/317)d_i\) and \(3d_i>d_j-d_i\).

On any sequence of such models we can pass to limits of all ratios to b. Necessarily \(d_2/b\) has limit strictly below 1. Otherwise \(e_3/b\to0\). The matching and (2) imply
\[
 \frac{b+d_2-d_0-d_1}{2}
          \le q_{22}+q_{23}+q_{33}
          \le e_2+(b-m_2)+e_3
          =2e_2+(b-d_2)+e_3.
\]
Writing \(x,y\) for the limits of \(d_0/b,d_1/b\), (4) gives
\((2-x-y)/2\le (99/100)(1-y)\). Since \(x\le y\), both x and y must be 1. Then the loops of labels 1,2,3 and the three edges between them are all \(o(b)\) by (2) and (4). These labels together require \(3b+o(b)\) weight from label 0, which has at most b. This is impossible.

## 2. Two fixed pair relations

Suppose there are infinitely many distinct image curves. Choose a sequence without repetition and take limits as above. For each of \(i=1,2\) we can obtain a fixed nonzero polynomial relation between \(f_i\) and \(f_3\) on a subsequence.

For clarity, if there is no such subsequence, specialize each model at \(T=2^n\) with n as large as needed for that model. To make the sequence of pairs generic in the plane, enumerate nonzero bivariate polynomials over the rationals. At stage h avoid the zeros of the first h that are not identically zero on that pair map. Each fixed polynomial is eventually not identically zero by assumption. This leaves arbitrarily large n. We can also ensure that any fixed-model errors in the height estimates below are \(o(bn)\) along the selected sequence, by taking n sufficiently large at each stage.

For a fixed nonzero rational polynomial f of degree d and order m at zero,
\[
             h(f(2^n))=dn+O_f(1),\qquad
             v_2(f(2^n))=mn+O_f(1).
\]
At primes other than 2 the total truncated count at zero is at most \((d-m)n+O_f(1)\), and at infinity it is \(O_f(1)\) from the fixed denominators. At the points 1 in the pair the combined count is at most \(R_{i3}n+O_{\rm model}(1)\), by evaluating the reduced polynomial with precisely the roots of \(M_i M_3\). Primes of bad coefficients or resultants for the model cost only a fixed-model error since counts are truncated.

On \((\mathbb P^1)^2\) use the reduced normal crossings boundary at \(0,1,\infty\) on both lines. Vojta gives
\[
         d_i+b\le e_i+e_3+R_{i3}+o(b).
\]
In view of (3) this requires \(q_{ii}+q_{i3}+q_{33}\le e_i+e_3+o(b)\). Yet for \(i=1\) the left side is at least \((d_1-d_0+b-d_2)/2\) by the matching, and the sum of the two errors \(e_1+e_3\) is at most \((99/200)(d_1-d_0+b-d_2)\) by (4). For \(i=2\) the left side is at least \((d_2-d_0+b-d_1)/2\), while \(e_2+e_3\le(99/200)(b-d_1)\). Both give contradictions since \(b-d_2\gg b\).

Thus we can restrict successively to fixed relations on both pairs. The triple of labels 1,2,3 now lies on a fixed irreducible curve after passage to a subsequence. Indeed each of the first two coordinates of that triple is algebraic over the last, which is nonconstant, and there are only finitely many irreducible components of the intersection. We may take the pair equations irreducible, discarding any components on which the last coordinate is constant.

## 3. Adjoining the first label

By Lüroth's theorem the fixed triple curve has a rational parameter. As explained in [Uniform §3](../offsets/UNIFORM.md), its three coordinate functions are fixed polynomials \(A_i\) in a parameter with unique pole at infinity. Here one works over \(\mathbb Q\), since the given maps are rational polynomial maps. Each model on the triple curve has
\[
                 f_i=A_i(H(T)),\qquad i=1,2,3,
\]
with H a nonconstant rational-coefficient polynomial. The possible \(H(0)\) are among finitely many common zeros of the fixed outer polynomials and are rational. Pass to one and translate to \(H(0)=0\), so \(A_i(0)=0\). Put \(l=\deg H\), \(h_0=\operatorname{ord}_0 H\). Then \(b=l\deg A_3\), and \(h_0\ge m_3l/b\ge l/\gamma\).

Let F be the reduced product over the roots of the \(1-A_i\) where the sum of the weighted orders for labels 1,2,3 is nonzero modulo p. This is defined over the rationals up to normalization, and we may take it monic. Only finitely many such products are possible even as p and the coefficients vary. Pass to a fixed F, of degree r. In fact \(r\ge1\). Otherwise the contributions of labels 1,2,3 in (1) would be zero everywhere after pullback. Every root of \(M_0\) would have multiplicity divisible by p, impossible since the number of its distinct roots is at least \(m_0>d_0/2\) by the derivative bound.

Also every root of
\[
                            M_0(T)F(H(T))                        \tag{5}
\]
has multiplicity at least two. A simple root would give either a single occurrence from \(M_0\) with zero residual contribution from the triple, or an unramified preimage of a root of F with no occurrence from \(M_0\). Each contradicts (1).

If there is no fixed relation on \((f_0,H)\) on any subsequence, make these pairs generic by the same specialization as in §2. Use the boundary at \(0,1,\infty\) on the first line, and at \(0,\infty\) and the zeros of F on the second line. The zeros of F avoid 0. The log canonical bidegree is \((1,r)\). The count at the nonzero finite targets is bounded using the reduced polynomial of (5), of degree at most \((d_0+r l)/2\). Vojta gives
\[
          d_0+r l\le (d_0-m_0)+(l-h_0)+(d_0+r l)/2+o(b).
\]
The first two terms on the right sum to at most \(K(d_0+l)\). This contradicts \(K<1/2\), \(r\ge1\), and \(l\gg b\).

We therefore have a fixed relation on \((f_0,H)\) on a subsequence. Composing with the fixed outer triple gives only finitely many possible full image curves, contrary to the sequence without repetition. This proves the theorem. Since the parameter of the original model generates the full function field, pulling back a general hyperplane gives image degree b. Thus the degree bound follows.

In particular the argument for a finite exceptional set of launches in Uniform also applies whenever the only remaining obstruction has this four-factor polynomial form. The theorem leaves open the exclusion of those individual curves, and does not address higher-dimensional loci for arbitrary coefficients.
