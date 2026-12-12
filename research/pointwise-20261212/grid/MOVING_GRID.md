# Sharp compact coverage on many short pieces of a prescribed high orbit

**Proposed written theorem, source-qualified.**
Use the definitions and inputs of [SPECTRAL_GRID](SPECTRAL_GRID.md).
In particular this includes [STRICT_ENTROPY](STRICT_ENTROPY.md)
and the shortcut version of [SUPERLOG](../rotation/SUPERLOG.md).

Fix constants \(0<a<b\), a compact target interval I as in
SPECTRAL_GRID, and \(K\to\infty\). Take **any** M consecutive
positive shortcut states
\[
            T v_i=v_{i+1},\qquad 2^{aK}\le v_i\le2^{bK},
                         \quad 0\le i<M .                          \tag{1}
\]
No simplicity, growth or global ratio bound besides (1) is needed.
At each date put
\[
        k_i=\lfloor(\log_2 v_i)/\mu\rfloor,\qquad
        A_{i,m}=\{v_i,v_{i+1},\ldots,v_{i+m-1}\},
        \qquad \mu=1-\tfrac12\log_2 3 .
\]
The quantity \(N_k(A)\) counts distinct outputs in I, of exact
denominator \(2^k\), from A in k unrestricted steps.

If
\[
                  M\ge\exp(K^{2/3}(\log K)^{1/3}),
\]
then for every choice \(1\le m\le\sqrt K\), at **at least**
\(c M\) initial dates \(0\le i\le M-m\) we have
\[
        \boxed{\displaystyle
       N_{k_i}(A_{i,m})\asymp
              2^{k_i}(m/\sqrt K)^{1/3}.}                           \tag{2}
\]
Constants may depend on a, b and I. The upper bound holds at
every date by [CARDINAL (1)](CARDINAL.md), and the set of dates
in the lower bound can depend on m. Thus at the single-seed
end \(m=1\) one obtains the optimal order \(2^{k_i}K^{-1/6}\)
on actual states in this segment. At \(m=\lfloor\sqrt K\rfloor\)
the short pieces give a positive fraction of their compact grids.
Compare [SEGMENT_GRID (1)](SEGMENT_GRID.md) at typical integer
anchors, and [DYADIC_DENSITY](DYADIC_DENSITY.md) on a necessarily
available portion of any hypothetical escape.

Here is a quantitative version for shorter segments, with
natural logs. Suppose \(M\ge K^2\) and put
\[
      n=\left\lfloor c'\min\left(K,
           \frac{(\log M)^{3/2}}{\sqrt{\log(2+\log M)}}\right)
           \right\rfloor
\]
for a sufficiently small positive constant \(c'\). Then for
every \(1\le m\le\sqrt K\) and at least \(cM\) dates i,
\[
 \boxed{\displaystyle
       \frac{N_{k_i}(A_{i,m})}{2^{k_i}}
          \gg \sqrt{n/K}\,
                \min\big(1,(m/\sqrt n)^{1/3}\big).}               \tag{3}
\]
In particular (2) follows since then \(n\asymp K\).

## 1. Using several grades per position

Write \(r\) for the common fixed final length in SPECTRAL_GRID,
\(t_i=k_i-r\) and \(0\le h<m\). For each h choose \(q_{i,h}\)
making
\[
       1\le a_{i,h}=3^{q_{i,h}}2^{-t_i}v_{i+h}<3 .
\]
These grades differ from \(t_i/2\) by \(O(\sqrt K)\),
because each shortcut step changes the base-two logarithm
by at most one. Use
\[
 D=\max(1,\lceil(\sqrt n/m)^{2/3}\rceil),\qquad
 \nu_i=\frac1{mD}\sum_{0\le h<m,\ 0\le j<D}
                                  \delta_{3^{-j}a_{i,h}} .
\]
Thus the labels \((h,j)\) use actual sources \(v_{i+h}\) at
the grades \(q=q_{i,h}-j\). The translations are in \((0,3)\).
In SPECTRAL_GRID one may choose the common final word on
\([0,3+C_*]\) instead of \([1,3+C_*]\) by the same argument
of CARDINAL §2. We use such a word here.

With \(\sigma=2^{-\mu n}\), write
\[
        J(\xi)=\int_{\mathbb Z_3}|\widehat{\mu_z}(\xi)|^2\,dm_3(z),
     \qquad
        P_i=\int_{|\xi|\le1/\sigma}
                         J(\xi)|\widehat\nu_i(\xi)|^2\,d\xi .     \tag{4}
\]
Hats use frequencies in cycles. The measures \(\mu_z\) are the
strict trit fibres of STRICT_ENTROPY, with \(m_3\) Haar probability.
A consequence of the proof of SPECTRAL_GRID is
\[
      \frac{N_{k_i}(A_{i,m})}{2^{k_i}}
                    \gg \frac{\sqrt{n/K}}{1+P_i}.                \tag{5}
\]
We specify the changes because the smallest translation can
now be exponentially small in D.

In its §1 use the perturbation length
\[
                   H=\left\lfloor\sigma\,2^{t_i}3^{-q}
                         \right\rfloor
\]
separately for each label. This is exponentially large in K
uniformly. At date \(t_i-n\) and grade u as in (6) there,
the ratio to \(R=2^{t_i-n}3^{-u}\) is
\((1+o(1))3^{u-q+n/2}\). This is exactly the range required
in that proof. The selected label grades are still within
\(O(\sqrt K)\) of the central grade, since \(D\ll1+n^{1/3}\).
All the positive counts per label therefore still apply.
At any retained output the \(\gg H\sqrt{n/K}\) successful
perturbations supply weight \(\gg\sigma\sqrt{n/K}\) in a
mark interval of length at most \(\sigma\), since
\(H3^q 2^{-t_i}\le\sigma\). Hence §§2–3 there apply with
\(mD\) labels, using \(\nu_i\) for the empirical measure.
The multiplicity counts **labels**, allowing a seed at
several grades. In §4 bound the squared norm by \(C P_i\)
after integrating over z, using the compact Fourier support
of the majorant. This proves (5).

The only information about J needed below is
\[
    J\ll1,\qquad
    \int_{|\xi|\le R}J(\xi)\,d\xi
               \ll \sqrt{\log(2+R)}\qquad(R\ge1).                \tag{6}
\]
The first uses the total mass. For the second convolve each
\(\mu_z\) with the normalized interval of radius \(1/(4R)\).
Its Fourier multiplier is bounded below by an absolute
positive constant on these frequencies. Use Plancherel and
STRICT_ENTROPY (1) with \(p=2\). In particular, for every
\(0<\delta\le 2\),
\[
      \int_{\mathbb R} J(\xi)
             \min(1,(\delta|\xi|)^{-1})\,d\xi
                     \ll \sqrt{\log(2+1/\delta)} .               \tag{7}
\]
This follows by summing geometric annuli outside
\(1/\delta\), or by the same calculation from 1 for
\(\delta>1\).

## 2. Moving the denominator to a date shift

Let \(\alpha=\log_3 2\) and
\(b_p=3^{\{\log_3 v_p\}}\) for \(0\le p<M\).
Here b with a subscript denotes a mantissa. At each step
the angle changes by \(-\alpha+O(2^{-aK})\) modulo one.

Use indices \(i\le M-C K\), with fixed C so large that
\[
               p_i=i+t_i,\qquad p_i+m\le M.
\]
The integers \(p_i\) have upward jumps bounded by an absolute
constant since \(k_{i+1}-k_i\) does. Their net increase is
at least \(M-O(K)\). Thus one can retain a set of \(\gg M\)
indices i with distinct \(p_i\), for example by taking new
records. This is the moving-window device of DYADIC_DENSITY §3.
For these indices the angles of \(a_{i,h}\) and \(b_{p_i+h}\)
differ on the circle by \(O(K2^{-aK})\).

Write
\[
    \lambda_p=\frac1{mD}\sum_{0\le h<m,\ 0\le j<D}
                                \delta_{3^{-j}b_{p+h}} ,
                \qquad 0\le p\le M-m.
\]
We may replace \(\widehat\nu_i\) by \(\widehat\lambda_{p_i}\)
in (4) with a negligible **average** error. Away from an
angular seam of width \(C K2^{-aK}\) the transform error is
\(O(|\xi|K2^{-aK})\), negligible by choosing \(c'\) small.
On the seam bound the error per affected term by two.
For each h the proportion affected among the retained i is
\(O(K2^{-aK}+\exp(-c\min(K,\log M)))\) by angular discrepancy
in [SUPERLOG §3](../rotation/SUPERLOG.md) and distinctness of
\(p_i\). This is \(O(n^{-2})\) for large K. Average over h.
Since both transforms are bounded by one, the replacement
also holds for squared absolute values, and (6) controls the
integration cost by \(O(\sqrt n)\).

## 3. Off-diagonal terms on the long interval

We will prove
\[
  \frac1M\sum_{p=0}^{M-m}
     \int_{|\xi|\le1/\sigma}
         J(\xi)|\widehat\lambda_p(\xi)|^2\,d\xi
                \ll \frac{\sqrt n}{mD}+\sqrt D.                 \tag{8}
\]
Expand the square. The diagonal in \((h,j)\) costs the
first term by (6). For the other terms order the two positions
as \(h\le h'\), put \(d=h'-h\), and write
\(u=\{\log_3 v_{p+h}\}\), \(\theta_d=\{-d\alpha\}\).
Outside a seam of width \(O(m2^{-aK})\),
\[
   3^{-j}b_{p+h}-3^{-j'}b_{p+h'}
      = (3^{-j}-3^{-j'+\theta_d-e})3^u + O(m2^{-aK}),
\]
where \(e=0,1\) according to which side of the wrap is
used, giving two interval restrictions on u. For d zero
use \(e=0\) only. For each applicable restriction the
absolute value of the coefficient in parentheses is at least
\[
        c3^{-D}w_d,\qquad
        w_0=1,\qquad w_d=\|d\alpha\|\quad (d\ge1).
\]
In fact the exponents differ by at least \(w_d\), and the
smaller exponent is at least \(-D\).
All seam and phase errors on averaging are \(O(n^{-2})\)
as in §2, uniformly through the Fourier cutoff.

Apply the shortcut version of SUPERLOG (1) on the full interval
of \(p+h\) being used. Its length is comparable to M. The
floor \(S=2^{2\mu n}\) is available, and the new frequency
has absolute value at most \(4|\xi|\). As in SPECTRAL_GRID §5,
the exponential error is
\[
       O\left(\exp\left(-c\,
              \frac{\min(n,\log M)^3}{n^2}\right)\right)
                      =O(n^{-2})
\]
by choosing \(c'\) small. At frequencies below one use the
trivial bound. We obtain the following bound on the absolute
value **after** averaging each off-diagonal phase over p:
\[
                C\min\left(1,\frac{3^D}{w_d|\xi|}\right)
                                    +O(n^{-2}).
\]
By (6)–(7) its integrated cost is
\(O(\sqrt{D+\log(1/w_d)})\).
Finally
\[
                \sum_{d=1}^m \log(1/w_d)\ll m
\]
by the finite type and discrepancy argument of SEGMENT_GRID §3.
Averaging over the pairs of positions and grades therefore
costs \(O(\sqrt D)\), proving (8).

The integrands of (8) are nonnegative. Thus the average of
\(P_i\) over the retained i in §2 is bounded by its right
side up to a constant. At least half of the retained i have
this bound after increasing the constant. Since
\(\sqrt n/(mD)\le\sqrt D\) by the choice of D, (5) now
gives (3).

## Scope

If a trajectory has arbitrarily high blocks satisfying (1)
and the longer length condition of (2), the compact-grid
fraction from its first integer is bounded below away from zero
at an unbounded sequence of denominators, allowing arbitrary
word length. This argument also treats families of long cycles
of comparable logarithmic heights. It does not establish that
a hypothetical escaping trajectory has these blocks. A short
or rapidly changing trajectory at a given height can escape
the averaging hypothesis entirely.

[SpectralGrid.lean](SpectralGrid.lean) checks the moving-date
record count and the finite coverage comparison. The Fourier
estimates and moving-angle approximation are written proofs.
