# What early physical clocks distinguish in products of consecutive primes

**SOURCE-QUALIFIED written theorem, without RH.** Use the positive shortcut map and
write \(C_t(x)=(T^t(x),J_t(x))\) for its state and total number of odd
departures at date \(t\). Fix an integer \(k\ge2\) and a real
\(0<a<1/(2k)\). Set \(L=\log P\), \(K=\lfloor L^a\rfloor\).
For a proportion tending to one of the primes \(p\in(P,2P]\), take
the block of \(K\) consecutive primes beginning at \(p\). Express the
block as \(p+h_i\), \(0=h_1<h_2<\cdots<h_K\). Include every nonempty
product of at most \(k\) block primes, with repetitions allowed.
Write each one as \(F_I(p)\), where

\[
               F_I(U)=\prod_{i\in I}(U+h_i).
\]

There is a constant \(B_k\) such that, simultaneously at every integer
clock in

\[
 t_0=\lfloor\tfrac14\log_2 P\rfloor \ \le t\le
 t_1=\lfloor\log_2 P-B_k\log_2\log P\rfloor,                         \tag{1}
\]

two table entries have the same \(C_t\) **if and only if** their
polynomials have identical nonconstant coefficients. Different
coefficient lists have no meeting at *any* independently chosen
clocks \(0\le u,v\le t_1\), including clocks earlier than \(t_0\).
No claim is made about their ultimate component difference.

In particular for \(k=2\) one may take any \(a<1/4\).
All the block primes then have one counted state by \(t_0\).
Each product \(qr\) physically merges, at the same clock and grade,
with its ordinary midpoint square \(((q+r)/2)^2\) by \(t_0\).
Within (1), two products have identical states and grades precisely
when their factor sums agree. Products with different sums, and
factor/product pairs, have no common state through \(t_1\), even
with asynchronous clocks. These statements cover the diagonal \(q=r\).
They hold on a relative-density-one set of *prime block starts*, with
all the simultaneous quantifiers inside each block.

## A uniform prime-tuple upper bound

Choose fixed \(a<b<1/(2k)\), put \(H=\lceil L^{1+b}\rceil\) and
\(R=2^{t_0}\). For fixed distinct integer shifts
\(0=h'_1<h'_2<\dots<h'_m\le H\), \(m\le k+1\), and any residue
\(p\bmod R\), the number of \(p\in(P,2P]\) for which all
\(p+h'_i\) are prime is

\[
       \ll_k {P\over R}\left({\log(3H)\over L}\right)^m .             \tag{2}
\]

One can discard the entire range of sieving primes \(\ell\le H\).
For \(H<\ell\le z\) each form on \(p=r+Rj\) has one root, and the
\(m\) forbidden roots are distinct since \(R\) is a power of two
and the shifts are distinct. Take \(N=\lceil P/R\rceil+2\) and
\(Q=\lfloor\sqrt N\rfloor\), then \(z=Q^{1/(8m)}\).
The arithmetic large sieve upper bound for sifted sets gives
\((N+Q^2)/G\), up to an absolute constant, with

\[
 G=\sum_{d\le Q}\mu^2(d)\prod_{\ell\mid d}{m\over\ell-m},
 \qquad \ell\text{ restricted to }(H,z].
\]

To bound \(G\) below, take the product over all these primes without
the truncation at \(Q\). Each \(\ell\) is independently included
with probability \(m/\ell\) under the normalized product weights.
The mean of \(\log d\) is at most \(m\sum_{\ell\le z}\log\ell/\ell
\le 2m\log z\le(\log Q)/4\) for large \(P\), by Mertens.
At least three quarters of the full weight has \(d\le Q\).
Its total mass is
\(\prod_{H<\ell\le z}(1-m/\ell)^{-1}\gg_k(\log z/\log(3H))^m\)
by the same elementary prime product estimate. Here
\(\log z\asymp_k L\). This proves (2), uniformly in residues and
shifts. All products being counted have prime entries much larger
than \(z\). This argument uses no prime-tuple lower conjecture.
[Montgomery and Vaughan, *The large sieve*](https://doi.org/10.1112/S0025579300004708)

By PNT there are \(\asymp P/L\) prime starts. Apart from \(o(P/L)\)
of them their entire block is contained in \([p,p+H]\).
Indeed the last index stays below the last prime at \(3P\) for all
large \(P\) by PNT. Summing the span over prime starts counts each
successive prime gap at most \(K\) times, for a total \(O(KP)\).
The relative proportion whose span exceeds \(H\) is
\(O(KL/H)=o(1)\).

## Actual mergers for each constant perturbation

For each product shape take as representative
\[
                  G_I(U)=F_I(U)-F_I(0).                              \tag{3}
\]
For quadratic shapes use instead the polynomial
\((U+(h_i+h_j)/2)^2\) simultaneously for every pair. All offsets
in an actual prime block are even. This modified representative still
depends only on the nonconstant coefficients, is monic, and differs
from the original product by the constant \((h_i-h_j)^2/4\).
All representatives and products are positive at the parameters
under consideration. For every shape the absolute constant difference
is \(O_k((1+H)^k)\).

The [polynomial fusion theorem](POLYNOMIAL_FUSION.md) at \(s=0\)
makes a counted merger for every lift in all but
\(O_k(R\sqrt{\log(3H)/L})\) of the original input classes modulo \(R\).
Fix the multiset of offsets (including multiplicities) before using
this result. Let \(m\) be the number of *distinct* offsets after
adjoining 0, required to be prime. There are \(O_k((1+H)^{m-1})\)
possible configurations of this kind. Combining the number of failing
classes and (2), the proportion of prime starts spoiled by at least
one product is bounded by a constant depending on \(k\) times

\[
  \sqrt{\log(3H)/L}\sum_{m=1}^{k+1}
             (1+H)^{m-1}L^{1-m}(\log(3H))^m
            = L^{-1/2+kb+o(1)}=o(1).                                 \tag{4}
\]

The union is taken over all possible choices of prime
offsets in the short interval, so it also applies to the data-dependent
consecutive-prime block. Equality of states and total grades persists
at every later common clock. Monic shapes with identical nonconstant
coefficients have the same representative for a fixed block.

## No early accidental meeting across different shapes

There are at most \(O_k((1+H)^k)\) shapes, or the same bound after
adjoining their representatives. For two inequivalent shapes the
monic nonconstant coefficient lists differ. The polynomial root bound
(5) in the companion gives at most \(O_k((t_1+1)2^{t_1})\) ordinary
parameters with any meeting at two independently selected clocks
through \(t_1\). Taking the union, and charging every such integer
parameter as a possible prime start, gives relative exception

\[
   O_k\big(L(1+H)^{2k}(t_1+1)2^{t_1}/P\big)=o(1).
\]

For instance \(B_k=3k+5\) suffices throughout the allowed \(b\)
range. Together with (4) this proves (1) and the stated consecutive
prime product table. The quadratic representatives have nonconstant
part \(U^2+(h_i+h_j)U\), so the factor sum determines their early
endpoint class, including comparisons with the midpoint squares
themselves.

## Relation to the ordinary closing problem

In PR224 the written RH-dependent near-equal prime-product sufficiency
theorem tested prime factors whose gap at product height \(X\) can
still be of order \(\sqrt X\exp[-(\log X)^c]\). This is much wider
than the polylogarithmic factor gaps here. Its proof counts products
on all target components, while the present argument certifies actual
forward mergers in the short-gap sample. One cannot transfer the
earlier guarantee of a bad component into this thinner sample. Even
if every midpoint square converges, the bad components might avoid
this short-gap family. Conversely the early separation across
different sums is compatible with all products ultimately reaching
one. The first missing step in a square-based closing attempt is an
ordinary hitting or convergence theorem that bridges this sparsity.
[PR224, near-equal prime predecessors at 897d387afab16df2479220f5c77ec4cd2d6c1cd8](https://github.com/GettysburgResearch/collatz/blob/897d387afab16df2479220f5c77ec4cd2d6c1cd8/research/astra-open-horizon-20261129/explorer_c/NEAR_EQUAL_PRIME_PREDECESSORS.md)

Only the oriented absorption estimate, elementary prime supply and
the classical upper large sieve enter the infinite argument. It has
a written proof. Exact arithmetic controls accompany the report.
