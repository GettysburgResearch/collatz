# Power norms and point spectrum of the ternary Markov operator

**Status.** Proposed written results. Use the definitions and proofs in
[HARMONIC](HARMONIC.md). In particular the endpoint \(L^2\) assertions
inherit the linear-energy input specified there. The operators act on
complex Haar spaces. We distinguish the spectrum from the eigenvalues.

Put \(P h(x)=\sum_{g\ge1}2^{-g}h((3x+1)/2^g)\) on \(\mathbb Z_3\),
and let K be its Haar adjoint. Write
\[
 R_p=3^{p-1}/(2^p-1),\qquad
 \Lambda_r=\begin{cases}
  3/2& r=1,\\
  R_{r'}^{1/r'}&1<r<2,\quad r'=r/(r-1),\\
  1&2\le r\le\infty .
 \end{cases}
\]
Then the spectrum of P on \(L^r\) is the closed disk of radius
\(\Lambda_r\), for every \(1\le r\le\infty\).

* If \(1\le r<2\), every point of the **open** disk is an eigenvalue
  of infinite geometric multiplicity. There are no other eigenvalues.
* At \(r=2\) this remains true in the open disk. The only additional
  eigenvalue is 1, with constants as its eigenspace.
* For \(2<r\le\infty\), the only eigenvectors on the unit circle are
  constants. All points of modulus less than \(R_r^{-1/r}\), read as
  \(2/3\) when \(r=\infty\), are eigenvalues of infinite multiplicity.
  We leave the intervening possible eigenvalues open.

The statements here concern the ternary operator alone. Its abundant
signed eigenfunctions do not imply the existence of escaping integer
orbits.

## 1. Uniform control at the top of the range

Let \(W_n=K^n1\). First we show
\[
                (3/2)^n\le\|W_n\|_\infty\ll(3/2)^n .          \tag{1}
\]
The lower bound uses the all-one word at \(-1\). A useful refinement
of the upper bound is that the total contribution of all length-n
words of clock \(n+k\) is
\[
                       \ll (3/2)^n e^{-c k}                     \tag{2}
\]
at every point.

Use the spacing of the real quantities \(V_w\) from HARMONIC §2
at fixed residue and clock. Write \(k_i=d_i-i\), so
\[
      2^{-k} V_w=\frac13\sum_{i=1}^n (2/3)^{n-i}2^{-k_i}.
\]
The right side is less than one. In particular for each prefix length
and excess e there are at most \(2^e\) legal prefixes, by the same
spacing. Fix \(l=\min(n,\lfloor k/10\rfloor)\). If
\(k_{n-l}\ge k/4\) and \(k>0\), then \(l<n\), and
\[
                   2^{-k} V_w\le (2/3)^l+2^{-k/4}.
\]
By spacing the count in this class is at most
\(1+2^k((2/3)^l+2^{-k/4})\).
Otherwise, choose the prefix through \(n-l\) in
\(O(2^{k/4})\) ways, then allow every final block of l letters of
excess at most k. There are \({k+l\choose l}\) such blocks. For
instance the binomial theorem gives
\[
                    {k+l\choose l}\le 10^l(1.1)^{k+l}
                                     \le 2^{0.49 k}.
\]
The second inequality follows by raising the bases to the hundredth
power. Multiplication by the common weight \((3/2)^n 2^{-k}\)
proves (2), including bounded k after increasing the constant.
Summing gives (1).

For \(1<r<\infty\), duality and (1a) of HARMONIC give
\[
                       \|P^n\|_{r\to r}=\|W_n\|_{r'}.
\]
The same formula holds at the endpoints by positivity, taking
\(r'=\infty\) at 1 and \(r'=1\) at infinity. Consequently the
power norms have the following orders:
\[
 \|P^n\|_{r\to r}\asymp_r
  \begin{cases}
      \Lambda_r^n&1\le r<2,\\
      \sqrt{n+1}&r=2,\\
      1&2<r\le\infty.
  \end{cases}                                                  \tag{3}
\]
Here we use the known uniform moments below two and linear energy
at two, as in HARMONIC. The spectral radius formula gives
\(\Lambda_r\).

## 2. Independent families of eigenvectors

Let \(E_j\) be conditional expectation on the depth-j partition and
\(D_j=E_j-E_{j-1}\) for \(j\ge1\). Haar change of variables gives
\(P E_{j+1}=E_j P\). Equivalently each word inverse maps a matching
cylinder uniformly to the full cylinder one trit lower. In particular
\(P D_{j+1}=D_j P\) for \(j\ge1\).

For each \(p>2\) take the particular \(H_p\) of HARMONIC (8)–(9),
so \(P H_p=H_p+1\). With \(t=p-1\), \(B=R_p/R_t\) and the cylinder
densities \(T_j\) of that construction, we have
\[
         D_j H_p=c(p)B^{-j}(T_j-T_{j-1})\qquad(j\ge1)            \tag{4}
\]
for a positive constant \(c(p)\). Indeed every term at level at least
j in the potential has the same projection difference after removing
its scalar weight. By HARMONIC (5)–(6),
\[
         \|D_j H_p\|_r\ll_p R_p^{-j}\|W_j\|_{tr}^t .            \tag{5}
\]
Here we also used \(\|T_{j-1}\|_r\le\|T_j\|_r\).

The \(H_p\)'s for distinct p are independent even modulo constants.
To see this, evaluate the cylinder expectations \(E_j H_p\) at
\(-1\), which is a statement about the whole depth-j cylinder,
not a choice of representative for an integrable function. The term
at level j in the potential and the all-one word give a lower bound,
and (1), (5) and a geometric sum give the upper bound:
\[
           E_j H_p(-1)\asymp_p
                \left(\frac{(3/2)^t}{R_p}\right)^j
                =\big(2-2^{1-p}\big)^j .                     \tag{6}
\]
The rates strictly increase with p. In a finite nontrivial linear
combination take the largest p with nonzero coefficient.

For \(z\ne0,1\), define
\[
      h_{z,p}=\frac1{z-1}+\sum_{j\ge1} z^{j-1}D_j H_p .           \tag{7}
\]
Whenever the sum converges in \(L^r\) this is an eigenvector of P of
eigenvalue z, since \(P D_1 H_p=1\) and
\(P D_{j+1} H_p=D_j H_p\). For nonzero z the rescaling of the
differences preserves the linear independence just proved. At \(z=1\)
one uses differences of the \(H_p\)'s, as in HARMONIC.

For finite r the sufficient strict inequality from (5) is
\[
            |z|\max(1,R_{tr})^{1/r}<R_p.                      \tag{8}
\]
At \(tr=2\), the polynomial factor in (5) is harmless. At infinity
the condition is \(|z|(3/2)^t<R_p\). When \(1<r<2\), take
\(p=r'\), so \(tr=p\), and (8) holds for every \(|z|<\Lambda_r\).
Strictness permits infinitely many nearby p. When \(r=1\), take p
arbitrarily large and use \(R_p/R_{p-1}\to3/2\). When
\(2\le r\le\infty\), take p sufficiently close to two from above,
which gives the stated inner disk. The eigenvalue zero has infinite
multiplicity because P maps each finite space of depth-j functions
into the lower space of one third the dimension. This covers the
claimed interior eigenvectors.

For \(1\le r<2\), no boundary eigenvector exists. If \(P h=z h\)
and \(|z|=\Lambda_r>1\), take a bounded martingale difference v of
depth j. Then
\[
   |\langle h,v\rangle|\le |z|^{-n}\|D_{j+n}h\|_r
                                      \|K^n v\|_{r'} .
\]
The last norm is \(O_v(\Lambda_r^n)\) by (3) and positivity, while the
difference norm tends to zero, also in \(L^1\) for an integrable
terminal h. Thus h is constant, which excludes this eigenvalue.
At \(r\ge2\) the statement on unit-modulus eigenvectors follows from
HARMONIC §3.

## 3. Why the full unit disk is in the spectrum even above two

We give a resolvent test. For every large n there is a unit-modulus
ternary character v of depth j greater than n such that
\[
                    \|P^n v\|_r\gg 1/n                        \tag{9}
\]
for **every** \(r\ge1\), including infinity. Take \(M=8n\),
\(j=20n\), \(v(x)=e(2^M x/3^j)\), where \(e(z)=\exp(2\pi i z)\)
on rational residues. In the expansion of \(P^n v\) into words
the total clock d exceeds M with exponentially small probability.
For the rest, \(2^M Z_w\) is an ordinary nonnegative integer at most
\(2^M(3/2)^n\). Thus its phase divided by \(3^j\) is uniformly tiny,
and the frequency is \(2^{M-d}/3^{j-n}\). Different d up to M give
distinct frequencies. At least one of these d has probability
\(\gg 1/n\). Its Fourier coefficient, even after the discarded
tail, proves (9) by Hölder.

If \(0<|z|<1\) were in the resolvent, apply \((z-P)^{-1}\) to v.
Since \(P^jv\) is constant, the result is
\(\sum_{k=0}^{j-1}z^{-k-1}P^k v\) plus a constant. Applying
\(D_{j-n}\) leaves exactly \(z^{-n-1}P^n v\). The difference projection
has operator norm at most two, so (9) contradicts boundedness of
the resolvent. Closure and (3) now give the claimed spectra.
