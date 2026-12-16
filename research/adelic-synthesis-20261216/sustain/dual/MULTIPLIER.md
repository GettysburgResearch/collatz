# A prescribed power of two and a growing odd multiplier

**PROPOSED.** Section 2 uses the rational Subspace Theorem,
for example [Evertse–Ferretti, Corollary 3.2][EF]. Its application
to counted merger assumes the two binary estimates in
[Two groups §1](TWOGROUP.md). The ordinary conclusions assume
[Deterministic](../renewal/DETERMINISTIC.md) and
[Dyadic shift](../renewal/DYADICSHIFT.md), including their inputs.
The power of two is prescribed. Only the last factor is varied.

## 1. The profiles

Use $\alpha=\log_2 3,\ \kappa=1-\alpha/2$. Fix any finite
set of odd primes, and any fixed integer polynomial P of degree
$j\ge1$ with positive leading coefficient. Consider
$$
    D_k=2^m U P(k)+e_k,\qquad J\le k<2J,\qquad
    L=m+\log_2 U+j\log_2 J\longrightarrow\infty .                \tag{1}
$$
Here m is a nonnegative integer, U a positive integer supported
on the fixed primes (one is allowed), and
$$
       m/L\to q,\qquad \liminf(\log_2 J)/L>0,\qquad
                \max_k\log_2(2+|e_k|)=o(L).
$$
The perturbations are arbitrary integers. We may take J integral.
Statements for most k mean convergence in probability for uniform
k in this interval. In particular a conclusion remains true on
any subset of k of positive lower relative size.

**Binary Haar starts.** Use the count displacement $K(D)$ and
the time $\sigma_D$ of first agreement in both count and endpoint
from [Haar offset](../renewal/HAAROFFSET.md). For $N=L/\kappa$
and $A(s)=0$ for $s\le1$, $A(s)=(2/\pi)\arcsin\sqrt{1-1/s}$
for $s>1$, we obtain for most k
$$
 \boxed{\begin{aligned}
    K(D_k)/\sqrt{N/\pi}&\longrightarrow \sqrt{1-\kappa q},\\
    \sup_{s\ge0}\left|\Pr(\sigma_{D_k}\le sN)-
           A\left(\frac{s-\kappa q}{1-\kappa q}\right)\right|
                                 &\longrightarrow 0 .
 \end{aligned}}                                                 \tag{2}
$$
Thus the inequalities in [Sharp (7)](../renewal/SHARP.md)
can both be attained asymptotically on large families in one
octave, including polynomially sparse ones. No joint trit
estimate is needed for (2).

**Ordinary starts.** Let $X=B2^R$, $R\to\infty$, $L/R\to b$
with $0<b<1$, and choose a uniform integer x between fixed
positive multiples of X. Put
$$
                a_*=\frac{1-b}{1-\kappa qb},\qquad
                F(a)=\frac2\pi\arcsin\sqrt a.
$$
For $B\to\infty$ the probability that the trajectories of
$x,x+D_k$ have a common state before either first enters
$[1,B]$ tends for most k to
$$
                        \boxed{F(a_*)}.                        \tag{3}
$$
The same holds for equality of the two first arrivals, requiring
both to exist. For $B=1$ and two fixed bounded real invariant
labels with means $p_1,p_2$ and product mean $p_{12}$ we get
$$
   \mathbb E_x f_1(x)f_2(x+D_k)\longrightarrow
                     p_1p_2+(p_{12}-p_1p_2)F(a_*) .            \tag{4}
$$
For $q>0$ the meeting limit strictly exceeds $F(1-b)$.
For instance choose $U=1$, $P(k)=k$, restrict k to odd numbers
and use $e_k=0$. This gives an exact limiting profile for typical
displacements of **specified** binary valuation m with any fixed
limiting $0<q<1$. One can also add one and make them all odd.
The result leaves out pure powers of two and three, since a
varying factor of positive log size is required.

## 2. Nonresonance after the common steps

Let V be a positive integer supported on the fixed odd primes enlarged by three,
and put $W=\log_2 V+j\log_2 J$. Assume $W\asymp L$. Fix positive
$\epsilon,C,\eta$. For integers
$$
     0\le t\le (W-\epsilon L)/\kappa,\quad
     p\ge0,\quad |p-t/2|\le C\sqrt L
$$
consider the marks
$$
          \|V P(k) 3^p/2^t\|\le2^{-\eta\sqrt L}.                \tag{5}
$$
We claim that the mean number of marks over k is $o(L^{3/2})$,
uniformly in V with the fixed comparisons. This covers even
the dates where a complete binary period is much longer than
the k interval and the real spacing in that interval is tiny.

Discard $t<\delta L$ for fixed small $\delta>0$ at a cost
$O_C(\delta L^{3/2}+\sqrt L)$. On all remaining cells
$V3^p P(k)/2^t$ is asymptotically uniformly distributed modulo
one as k varies, uniformly in the cell and V. Indeed a failure
at any fixed nonzero Fourier mode on a subsequence would give
by [Offsets (6)](OFFSETS.md) positive integers h bounded
independently of L and integers z with
$$
            |h V3^p/2^t-z|\ll J^{-j}.
$$
The phase estimate applies on $[J,2J)$ by subtracting two
initial sums, adjusting the end terms. Absorb the absolute
frequency in h. Take $x=h V3^p,\ y=z2^t$. Then
$$
       \log_2(x J^j/2^t)\ge\epsilon L-O_C(\sqrt L),
                  \qquad y/x=1+O(2^{-\epsilon L/2}).
$$
In particular both entries are nonzero for large L. They
are unequal since $v_2(x)=v_2(h)<t$. At infinity use the
forms $x,y-x$ and at two and the selected odd primes use the
coordinate forms. With ordinary prime normalizations their
product is at most
$$
        |x|\, |y-x| \cdot 2^{-t}(V3^p)^{-1}
                               \ll h J^{-j}\le 2^{-cL}.
$$
The positive constant c exists by the size of J. This is
smaller than a fixed negative power of the maximum norm,
whose logarithm is $O(L)$. Passing to primitive coordinates
only decreases the product, by the product formula on the
common divisor outside the selected places. The Subspace
Theorem gives finitely many rational lines, with bounded
primitive points also covered by finitely many lines. No such
finite list allows unequal coordinates with quotient tending
to one. This proves the Fourier claim. A continuous periodic
majorant of an arbitrarily small fixed interval about zero
now bounds the fraction marked by $o(1)$ uniformly, without
any rate of equidistribution. First let L increase, then
send $\delta$ to zero.

Thus for most k the displacement $V P(k)$ satisfies the strip
condition [Deterministic (A)](../renewal/DETERMINISTIC.md)
at log scale W. Formally, for varying V and L one may pass
from any subsequence to a further subsequence on which (5)
has $o(L^{3/2})$ marks almost surely for each fixed rational
triple of parameters. Use Markov's inequality and diagonal
extraction. Monotonicity suffices for all fixed triples.
The same reasoning works if V is sampled independently of k
in the stated range. Replacing W by $\log_2(V P(k))=W+O_P(1)$
does not affect the conclusion. Here $O_P(1)$ is a deterministic
bound depending on the polynomial.

## 3. The binary consequence of a sparse strip

We record explicitly why the test suffices on binary integers.
Take positive E with $W=\log_2 E\to\infty$ and the test of §2
for E in place of $V P(k)$ with $L=W$. Let $n=W/\kappa$.
For any $0<\delta<1$ the mixed-step count through
$t_0=\lfloor(1-\delta)n\rfloor$ is $t_0/2+o_{\Pr}(n)$.
This is the two-arm special case of
[Deterministic §3](../renewal/DETERMINISTIC.md), as follows.

The two intrinsic real intercepts through this date are at most
$n^5$ except with probability $o(1)$ by their first moments.
Choose $\log n\ll l=o(\sqrt n)$ with $l/\log n\to\infty$
slowly enough in the sense of the diagonal argument there,
so (5) still has $o(n^{3/2})$ marks with tolerance $2^{-l/2}$
and fixed margin $\delta W/2$. If the counts agree at date t
and the following l parities are shared, then
$$
                   \|E3^{p_t}2^{-t-l}\|\le2 n^5 2^{-l}.
$$
This tests the cell $(t+l,p_t)$, in the allowed strip up to
enlarging C outside an arbitrarily small probability by the
binomial maximal bound. Ignore the first $\gamma n$ dates.
Each later p has probability $O_\gamma(n^{-1/2})$ at its
date, so summing over marked cells costs $o_\gamma(n)$ dates
in expectation. Now let $\gamma\downarrow0$. The embedded
fair walk visits gaps $0,\pm1$ only $O_{\Pr}(\sqrt n)$ times.
Each shared run at zero leaves at most l dates uncharged,
and runs at nonzero gaps have maximum length $O(\log n)$
with probability tending to one. Hence time at these three
levels is $o_{\Pr}(n)$. On blocks of length $\lfloor n^{1/4}\rfloor$
avoiding these levels use [Sharp (4)](../renewal/SHARP.md)
as in Deterministic §3. The extra blocks intersecting the
three levels cost at most two partial blocks per visit plus
the occupation time. This proves the claim.

Sending $\delta$ to zero gives mixed count $n/2+o_{\Pr}(n)$
through $\lceil n+n^{4/5}\rceil$. The embedded walk and the
maximal inequality on a deterministic interval about $n/2$
give a standard normal limit for the gap divided by $\sqrt{n/2}$.
The second moments are bounded after scaling. Now
[Haar offset §§3–4](../renewal/HAAROFFSET.md) give
$K(E)/\sqrt{n/\pi}\to1$ and uniform convergence of the law
of $\sigma_E/n$ to A. Only the comparison **after** the initial
normal limit from that note is used. One can use [Sharp (6)](../renewal/SHARP.md)
for $s>1$, then monotonicity and continuity for all s.

## 4. Putting the shared steps back

Remove $e_k$ by the perturbation bounds of Sharp §4 and
Dyadic shift §2. For the distribution in (2) the perturbation
error is $o(1)$ uniformly on $s\ge s_0>0$ by the pair estimate.
The remainder near zero follows by monotonicity with any fixed
$s_0<1$. In the label test the same pair mergers give equal
labels above the cutoff, so the cost is also $o(1)$.

In binary Haar law the two paths share m steps. Their common
odd count $A_m$ is binomial with parameters $m,1/2$. The new
shift is $V P(k)$ with $V=3^{A_m}U$, and the source is
conditionally Haar. Thus
$$
     K(2^m U P(k))=\mathbb E K(V P(k)),\qquad
     \sigma_{2^m U P(k)}\overset{\rm law}=m+\sigma_{V P(k)} .
$$
With probability tending to one $|A_m-m/2|\le L^{2/3}$,
so $W=L-\kappa m+o(L)$ uniformly there. Apply §§2–3 to
the joint choice of k and $A_m$. The normalized K is uniformly
bounded by the pair estimate, as are all distribution errors.
Hence their means over k and $A_m$ tend to zero after subtracting
the target and taking absolute values. Averaging first over
$A_m$ and using continuity of A under converging positive
rescalings gives (2).

For ordinary starts use [Dyadic shift (1)](../renewal/DYADICSHIFT.md)
on the pair $0,2^m U P(k)$. Its proof works for any bounded
product of labels invariant above B, as the progression removal
uses only pair merger and boundedness. If $m\to\infty$ with
$m=o(R)$ the same estimates apply since $R-m\gg R$. For
bounded m, use the same proof with no smoothing of the trits.
There are boundedly many residue classes and the translation
comparison works directly. At the new shell
$G X=3^{A_m}2^{-m}X$ the available rank is
$r=R-\kappa m+o(R)$ on the retained binomial range.
Consequently
$$
               1-\log_2(V P(k))/r\longrightarrow a_* .
$$
The strip result in §2 holds equally with this comparable r
as scale, by adjusting the three fixed parameters. Apply
Deterministic at slope one to the new starts and average the
bounded errors as above. This gives (3) and (4).

[EF]: https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf#page=12
