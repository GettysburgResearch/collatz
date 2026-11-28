# A power upper bound for true first-upward rows before a two-leg clock

Let \(H>1\), \(y\) be a positive integer, \(X=y/H\),
\(\delta=\log(2/\sqrt3)\), and \(\lambda=\log(3/2)\).
Denote by \(M_H(y;t,q)\) the number of positive ordinary starts
whose first homogeneous-gain crossing of \(H\) occurs at \(y\),
at raw shortcut date \(t\) and odd count \(q\). For every fixed
\(\epsilon>0\) there are \(c_\epsilon,C_\epsilon>0\) such that,
as \(X\to\infty\), uniformly in \(y,H,t,q\),
\[
 t\le\lambda^{-1}\log y+(\delta^{-1}-\epsilon)\log X
 \quad\Longrightarrow\quad
 M_H(y;t,q)\le C_\epsilon X^{1-c_\epsilon}.                         \tag{1}
\]
For fixed \(H\) the limiting relative coefficient is
\(\lambda^{-1}+\delta^{-1}=9.418\ldots\) in natural-log units.
The bound concerns the common clock and grade. Summing (1) over all
clocks when \(\log y\) is much larger than \(\log X\) needs attention.

## Positive source localization

An actual first-upward segment is simple, including its endpoint.
If two of its states repeated before or at arrival, their
intervening ordinary cycle would have homogeneous gain strictly
less than one, by positivity of the additive correction on an odd
departure. Deleting one complete lap from a first arrival at or
after that repeat would give an earlier gain at the same physical
site strictly above the terminal gain. A positive even-only cycle
does not exist.

On a simple segment of gain \(A=3^q2^{-t}\), the edge products give
\[
      v=(y/A)\prod_{z\ {\rm odd\ departures}}\frac{3z}{3z+1}.
\]
The [uniform single-orbit reciprocal packing, Paper 28, (P3)](https://rstation.ai/problems/collatz/papers/28)
gives \(\sum_{z\ge m}1/z\ll m^{-\eta}\) over distinct states on any
single orbit for some absolute \(\eta>0\); at \(m=1\) the total
is uniformly bounded. Together with \(H\le A<3H/2\), this gives
\(cX\le v\le X\) for every arrival, with absolute \(c>0\).
For arrivals whose whole segment is at or above \(m\ge2\), all
integer sources at one \((t,q)\) lie in
\[
      \left[(y/A)\exp(-C m^{-\eta}),\ y/A\right].
\]
Regardless of the length of the segment their number is at most
\(1+C X m^{-\eta}\). Thus any common row of order
\(X/\sqrt{\log X}\) requires all but a vanishing fraction of its
sources to pass below \((\log X)^K\), for any \(K>1/(2\eta)\).

## Cost to descend and return

Fix \(\alpha,\epsilon'>0\) to be chosen in terms of \(\epsilon\),
and put \(m=X^\alpha\). The high-minimum population costs
\(O(1+X^{1-\alpha\eta})\) in one row.
By [Inselmann, Theorem 2.18 and Definition 2.6](https://arxiv.org/html/2402.03276v3),
except for \(O_{\epsilon'}(X^{1-\rho})\) original sources \(v\le X\)
with \(\rho(\epsilon')>0\),
\[
 T^jv\ge e^{-\delta j}v^{1-\epsilon'}\qquad
                 (0\le j\le\delta^{-1}\log v).
\]
On \(cX\le v\le X\), an actual visit \(T^jv<m\) therefore satisfies
\[
           j\ge \delta^{-1}(1-\alpha-\epsilon')\log X-O(1).
\]
The same inequality holds when \(j\) exceeds the displayed range.
For every positive integer \(z\), \(Tz+1\le(3/2)(z+1)\). Any further
passage from \(T^jv<m\) to \(y\) takes at least
\(\lambda^{-1}(\log y-\alpha\log X)-O(1)\) steps.
Choose \(\alpha,\epsilon'\) positive and small enough that
\(\delta^{-1}(\alpha+\epsilon')+\lambda^{-1}\alpha<\epsilon\).
The two leg lengths then violate the cutoff in (1) for large \(X\).
Only the Inselmann exceptional population and the high-minimum row
remain; both have a power saving. The argument neither assumes
escape nor applies a typical-source law to the moving target.

For a fixed \(H\), summing (1) through any slightly smaller
coefficient still costs only \(O_H((\log y)^2)\) choices of
\((t,q)\). Thus the corresponding *total* first-upward arrivals
also have a power saving in this clock range. The near-linear
rows forced in [the every-record theorem](EVERY_RECORD_UPPER_FIBRES.md)
can use longer clocks. A fixed low ordinary source on a continuing
escape path would constitute precisely such a remaining second leg.
