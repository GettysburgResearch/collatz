# Prime averages on the real and ternary quotient

**PROPOSED written theorem.** Use the shortcut map, the functions
\(K,F,f\), the group \(\mathcal S\), the subgroups \(\Gamma_q\)
and the sole analytic input (S) in
[DENOMINATORS](DENOMINATORS.md). In particular all uncertainty in
that input is retained. The actual integer test occurs at the
**identity** of the group. We prove a translated result and give
an exact pointwise obstruction.

For \(N\ge5\) sum over primes \(3<p\le N\) and put
\[
 \begin{split}
 B_N&=\sum_p\frac{\log p}{p},\\
 A_N(x)&=\sum_p\frac{\log p}{p}
                   \left(p\nu-\sum_{\gamma\in\Gamma_p}f(x+\gamma)\right).
 \end{split}
\]
Then
\[
 \boxed{\quad A_N\ \text{converges in }L^2(\mathcal S),
       \qquad \|A_N/B_N\|_2=O(B_N^{-1}).\quad}                    \tag{1}
\]
In fact \(A_N\) converges almost everywhere. As \(B_N\to\infty\),
this proves the desired absolute-scale discrepancy estimate at
Haar-almost every translation. A single integer escape would give
\(A_N(0)\ge c B_N\) at all N for some fixed \(c>0\), by
[DENOMINATORS (2)](DENOMINATORS.md). There is no right to discard
this one point.

## 1. Moment estimates from the real cutoff

Use the grade d pieces \(K_d^*(v,z)\) of the **infinite** sum
defining K. The empty piece is uniformly bounded. For \(d\ge1\)
we have
\[
 \sup_z K_d^*(v,z)\ll d v,\qquad
              \int K_d^*(v,z)\,dz\ll e^{-c d}\qquad(v>0).          \tag{2}
\]
The integral follows from the binomial bound in §1 of the first
note. To see the supremum bound, group by the length t, so the
slope \(A=3^d/2^t\) is fixed. Each mark with \(\beta_w<v\)
has \(A\le3\beta_w<3v\) by the contribution of the last one.
At a fixed z the distinct legal words have their marks spaced by
at least A. Indeed \(2^t\beta_w\) is an integer specified modulo
\(3^d\) by legality. The integer also determines the word at
fixed t,d by reading the least binary exponent of the sum
\(\sum_{i=1}^d 3^{i-1}2^{t-s_i}\), then subtracting that term,
and so on. Hence each length contributes at most
\(C_0 A(1+v/A)\). There are at most \(35d/22\) lengths. This
proves (2).

Consequently
\[
       \|K_d^*(v,\cdot)\|_2\ll\sqrt v\,e^{-c' d}\quad(d\ge1),
       \qquad
       \|K(v,\cdot)\|_2\ll\sqrt v\quad(v\ge1/2).                  \tag{3}
\]
For \(0<v<1/2\), use the joint fair series. Its first bit must
be zero for the real coordinate to be less than v. Therefore
\(K(v,z)=K(2v,2z)/2\) as an equality almost everywhere in z,
by the disintegration and Haar invariance under multiplication
by two. Iteration to \([1/2,1)\) gives
\(\|K(v,\cdot)\|_2\ll v\). Thus
\[
             \|F(v,\cdot)\|_2\ll(1+v)^{-3/2}\qquad(v>0).          \tag{4}
\]
In particular f belongs to \(L^2\) by summing the norms of its
translates on the fundamental domain. Restricting the real input
of F to \([L^{-1},L]\), \(L\ge2\), costs \(O(L^{-1/2})\)
in the folded \(L^2\) norm. At the small end this uses the
length of the omitted interval. At the large end sum the
unit-interval norms from (4).

## 2. Moduli in the two directions

Write \(\tau_{a,b} f(x)=f(x+[a,b])\). We claim that for some
\(\eta>0\), and every \(J>0\),
\[
 \begin{split}
  \|\tau_{h,0} f-f\|_2 &\ll |h|^\eta
                                       &&(0<|h|\le1),\\
  \sup_{b\in3^n\mathbb Z_3}\|\tau_{0,b} f-f\|_2
                    &\ll_J (1+n)^{-J}. &&
 \end{split}                                                       \tag{5}
\]
For this purpose truncate v to \([L^{-1},L]\) and d to
\(D=\lceil C\log L\rceil\) in the definition of f. Denote the
result by \(f_L\). By (3) and the preceding paragraph,
\(\|f-f_L\|_2\ll L^{-1/2}\) for a fixed sufficiently large C.
Indeed on the truncated v interval the tail after D is
\(O(e^{-c'D}\sqrt v)\) in the norm in (3), the scalar factor
is at most L, and the fold has \(O(L)\) terms.

The truncated function has supremum bounded by a fixed power of L.
On each segment \(-1\le u\le3\) at fixed z its variation in u
is also so bounded. This follows by summing the \(O(L)\) possible
real translates on that segment. Each is a bounded monotone
threshold function times \(1/(v(3v+1))\) on the truncated interval
and is zero outside. The bound on the monotone function follows
from (2). For a function of bounded variation V, its integral
translation error on \([0,2]\) is at most \(V|h|\) for
\(|h|\le1\) on this larger segment. Combining this with the
supremum bound gives
\(\|\tau_{h,0}f_L-f_L\|_2\ll L^{C_1}|h|^{1/2}\).
Take \(L=2|h|^{-\delta}\) for sufficiently small \(\delta>0\)
to get the first estimate.

For the second, assume \(D<n/2\). A trit translation by an
element of \(3^n\mathbb Z_3\) does not change legality at any
retained d. The trit arguments of \(\mu\) at a word w of
grade d remain congruent modulo \(3^{n-d}\). Their difference
\(\sigma\) as a signed measure has bounded Lipschitz norm
\(O_M(n^{-M})\) for every M by (S). One has
\[
 \int_{1/L}^L\left|\int 1_{\beta_w+A_w r<v}\,d\sigma(r)\right|dv
                         \le (L+A_w)\|\sigma\|_* .
\]
In fact integrate a test of v of modulus at most one against
the threshold to obtain a function of r bounded by L with
Lipschitz constant at most \(A_w\). There are only polynomially
many retained words in L since \(t\le35D/22\), and all slopes
are polynomially bounded in L. After multiplying by the remaining
factors and summing, the \(L^1\) error is
\(O_M(L^{C_2} n^{-M})\) with exponent \(C_2\) independent of M.
Use the polynomial supremum bound to get the \(L^2\) error.
Take \(L=2(1+n)^{2J+2}\) and then take M sufficiently large.
The assumption \(D<n/2\) holds for all sufficiently large n.
This proves (5).

## 3. Arithmetic of the frequencies

The characters can be indexed by \(t=k/(2\cdot3^d)\), with
\(k\in\mathbb Z,\ d\ge0\) and \(3\nmid k\) if \(d>0\).
Use
\[
          \chi_t([u,z])=\exp(2\pi i(tu-\{tz\}_3)),
\]
where \(\{\cdot\}_3\) denotes the finite negative-power trit
part, regarded modulo one. Indeed a character upstairs is a real
frequency times a trit character of some finite depth. Requiring
triviality on the diagonal copy of \(2\mathbb Z\) fixes the trit
character from the real frequency in exactly this manner. One
may also see completeness on \([0,2)\times\mathbb Z_3\) by
first fixing a trit character and then taking the shifted
half-integer Fourier basis in the real coordinate.

Let \(\widehat f(t)\) denote the coefficients in this basis.
The two bounds (5) imply
\[
           \sum_{t\ne0}|\widehat f(t)|^2
                         (1+\log(1+|k|))^A<\infty
                         \qquad(A>0).                              \tag{6}
\]
Indeed, average the trit translations over \(3^n\mathbb Z_3\).
This projects onto characters of depth at most n. The squared
tail is smaller than every inverse power of n by (5). Likewise
the squared tail at \(|t|\ge R\) is \(O(R^{-2\eta})\) by
averaging squared real translation errors over \(0\le h\le1/R\).
The average of \(|e^{2\pi i th}-1|^2\) is bounded below by an
absolute positive constant in that range. Now use
\(1+\log(1+|k|)\ll1+d+\log(1+|t|)\).

For primes \(p>3\), summing a character over \(\Gamma_p\)
gives p if \(p\mid k\), zero otherwise. Indeed if
\(a\equiv k/p\bmod3^d\), then the value on \([2/p,2/p]\)
is \(\exp(2\pi i(k-pa)/(p3^d))\). This proves that the
nonzero Fourier coefficients of \(A_N\) are
\[
             -\widehat f(t)\sum_{\substack{3<p\le N\\p\mid k}}\log p .
\]
The zero coefficient vanishes. The inner sum is at most
\(\log |k|\), and stabilizes for each nonzero k. By (6) this
proves (1). Divergence of \(B_N\) uses only divergence of the
sum of prime reciprocals.

## 4. Almost-everywhere convergence and the missing estimate

For completeness let \(A_\infty\) be the \(L^2\) limit and set
\(H=\lceil e^{j}\rceil\) at positive integers j. For \(N\ge H\),
the difference \(A_\infty-A_N\) has zero coefficients whenever
\(|k|\le H\). Thus (6) gives
\(\|A_\infty-A_H\|_2=O_J((1+j)^{-J})\) for each J. This gives
almost-everywhere convergence at these endpoints by summability.

Within a band \(e^j<p\le e^{j+1}\), use successive increments
in increasing prime order, padding the list by zeros to the next
power of two. A prefix is the disjoint union of at most one
dyadic interval per length. For each fixed length, the sum of
the squared \(L^2\) norms over the partition intervals is at
most the squared norm of the whole band. This follows from the
coefficient formula, since at each k the interval multipliers
are sums of nonnegative numbers with the same common factor
\(-\widehat f(t)\). The \(L^2\) norm of the largest absolute
prefix sum is therefore at most \(O(1+j)\) times the norm of the
band, by the triangle inequality over lengths and the square-sum
bound at each length. The band norm is again \(O_J((1+j)^{-J})\)
for every J. Summation proves almost-everywhere convergence.

This leaves a specific pointwise discrepancy. The bound
\[
                     \liminf_{N\to\infty} A_N(0)/B_N=0
\]
would exclude all integer escapes. The identity point cannot be
replaced by a generic point or by a translation depending on N.
The character estimates above use squared coefficients. Their
weighted sum without squares at zero need not be absolutely
convergent by (6).
