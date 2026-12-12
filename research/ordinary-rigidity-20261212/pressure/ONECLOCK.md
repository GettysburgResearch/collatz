# At one physical date, with the parity window retained

**Proposed written theorem.** For \(T(2i)=i,\ T(2i+1)=3i+2\)
write \(b_j(x)=T^j x\bmod 2\). Identify an ordinary positive
state y with the next k parity bits \(w_k(y)\) starting at y.
As y runs over residues modulo \(2^k\) this is a bijection,
by the two inverse branches over the dyadic integers. Use
\(u_k\) for uniform measure on k bits and natural logarithms.
Set \(\nu=\log 2-\tfrac12\log 3\).

Here is a **one-date** version of the
[PR 225 harmonic test](https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/PARITY_HARMONIC_FOURIER_TEST.md).
It keeps the entire future parity word in total variation,
including when its length tends to infinity. Its proof uses the
signed mass convergence of [HARDY](../ramanujan/HARDY.md).

Let \(d_C\) be the logarithmic density of an ordinary component
and \(r_{C,i}\) any of its reference trajectories as in HARDY.
For \(1\le k=o(n)\),
\[
 \begin{split}
 &\frac1n\sum_{x=1}^{2^{n+k}}\frac{\delta_{w_k(T^n x)}}{x}\\
 &\hspace{8mm}=(\log2-\nu)u_k+
       \nu\sum_C d_C\frac1n\sum_{j=0}^{n-1}\delta_{w_k(r_{C,j})}
       +o_{\ell^1}(1).                                              \tag{1}
 \end{split}
\]
The right side retains the actual finite segment of each reference
orbit. In particular there is no assumption about convergence of
the frequencies on an escape.

One consequence is the scalar criterion
\[
 \begin{gathered}
 L_n=\frac1n\sum_{x=1}^{2^n}\frac{(-1)^{T^n x}}x,\qquad
 \rho=\frac{\log2}{\log(10/3)},\\
 \limsup_n L_n\le -\nu(2\rho-1)\sum_{C\ne C_1}d_C,                  \tag{2}\\
 \boxed{\quad
  \text{every positive orbit reaches 1}\quad\Longleftrightarrow\quad
                      \limsup_n L_n\ge0 .\quad}
 \end{gathered}
\]
Here \(C_1\) is the component of 1. The statistic uses one
finite rational sum at the chosen date, with no averaging over
dates. In the convergent case \(L_n\to0\). The assertion that
its upper limit is nonnegative remains open.

## 1. An increment bound for long windows

Write
\[
 J_{j,k}=\sum_{x=1}^\infty
             \frac{\delta_{w_k(T^j x)}-u_k}{x}
\]
in increasing order. The numerator is periodic of period
\(2^{j+k}\), with zero sum in the period because the first
\(j+k\) parity bits give a bijection. Its norm is at most two.
In particular the tail past a complete period is bounded by an
absolute constant by summation by parts, independently of k,j,
and \(\|J_{j,k}\|_1\ll1+j+k\).

Let \(G_j(y)\) denote the yth coefficient of the unweighted
iterate in HARDY. There is the exact identity
\[
 J_{j+1,k}-J_{j,k}
          =\sum_{y\ge1} G_j(y)(\delta_{w_k(y)}-u_k).                  \tag{3}
\]
Indeed, grouping the first sum on the left by \(Tx\) produces
the seed \(b(y)=3\mathbf1_{y\equiv2\bmod3}/(2y-1)-1/(2y)\)
after subtraction. This regrouping at infinite height is valid
because on each of the even and odd input classes the centered
parity test has zero periodic mean, and the maps of the class
are increasing. To group the iterated seed by its output y, work
on each parity prefix of length j of the input to that seed.
The map on this progression is increasing. The seed on it is
a zero-mean periodic factor modulo three divided by the input,
plus an absolutely summable remainder. The parity window is a
function of the progression index modulo \(2^k\). Coprimality
therefore gives convergence on each progression separately.
The number of progressions here is finite for each j.

For \(j\to\infty\), uniformly over \(k\le j^A\) for any fixed
A, (3) and HARDY imply
\[
 J_{j+1,k}-J_{j,k}=
 \sum_C\sum_l B_C(l)
   [\delta_{w_k(r_{C,j+l})}-u_k]+o_{\ell^1}(1).                      \tag{4}
\]
Use the convention of HARDY for indices on cycles and the
omission of \(l<-j\) on escapes. The bounded part through
\(Y=4^j\) follows by its coefficient-sum estimate. For the tail
write \(N=3^{j+1}\), and use (6)–(7) there. The absolutely summable
remainder has vanishing norm. The leading term involves a periodic
scalar \(g_j(y)\) of period N with mean absolute value
\(\delta_j\ll_B (1+j)^{-B}\) for every B, multiplied by the
centered parity test and divided by y. Through
\(\max(Y,N2^k)\) the absolute bound is \(O((1+k)\delta_j)\)
by dyadic summation and \(Y\ge N\) for large j. Beyond it the
vector numerator has zero sum over the product period by
coprimality, and partial sums bounded by \(2N2^k\delta_j\).
This gives \(O(\delta_j)\) for the remaining tail. This argument
keeps the whole vector without paying \(2^k\) in the error.

## 2. Remove the individual shifts

For any fixed \(A>0\), \(1\le k\le n^A\), sum (4) over
\(\lfloor\sqrt n\rfloor\le j<n\), increasing the allowed power
there. Retain \(J_{\lfloor\sqrt n\rfloor,k}\) for the moment.
After division by n the result is
\[
 \frac{J_{n,k}-J_{\lfloor\sqrt n\rfloor,k}}{n}
   =\nu\sum_C d_C
      \left(\frac1n\sum_{j<n}\delta_{w_k(r_{C,j})}-u_k\right)
           +o_{\ell^1}(1).                                         \tag{5}
\]
In fact for each fixed C,l the time average is unchanged up to
\(O((|l|+1+\sqrt n)/n)\) by removing the shift and including the
initial dates. For cycles use any fixed integer representative.
The normalized error is bounded by four uniformly. Apply summability
of \(\sum |B_C(l)|\), then \(\sum_l B_C(l)=\nu d_C\).
When \(k=o(n)\), the initial J term is \(o(n)\). Restoring the
harmonic mass of the first period gives (1), since
\(\sum_C d_C=1\). Formula (5) itself allows polynomial windows
longer than n.

## 3. The sign and a second consequence

Test (1) on the parity sign at k one. Replacing the cutoff by
\(2^n\) costs \(O(1/n)\). The usual cycle has mean sign zero.
On every other reference path odd inputs are at least 3, so
\[
     1\le r_{C,n}\le r_{C,0} 2^{-n}(10/3)^{q_n(r_{C,0})},
\]
where \(q_n\) counts the ones. Thus the upper limit of the sign
average there is at most \(1-2\rho<0\). Apply the bounded upper
Fatou inequality to obtain (2). Each nonempty component has
strictly positive density by the cited inputs of HARDY.

There is also a separation of the two terms in (1) that requires
no knowledge of the reference points. Choose \(k=o(n)\) with
\(n2^{-k}\to0\). The total variation distance, in the half-norm
convention, between the **probability-normalized** left side of
(1) and \(u_k\) tends to
\[
                             \nu/\log2 .
\]
Indeed the reference part is asymptotically singular to uniform
measure, since finitely many components carry arbitrarily close
to full mass and give at most n words each. This distance is
therefore the same in the presence or absence of extra components.
The sign in (2) sees information that this distance loses.


## 4. A finite route towards the scalar result

[ParityWindow.lean](ParityWindow.lean) proves the exact alternative
telescope. Write \(H_j(m)=\sum_{x\le m}(-1)^{T^j x}/x\).
Shifting by \(2^j\) reverses every sign, and for \(M\ge m>0\)
the change between cutoffs m and M is at most \(2^j/m\).
Writing b for the seed of HARDY, the finite identity is
\[
  2\sum_{x\le 3m} b(x)(-1)^{T^j x}
       =2H_{j+1}(2m)-H_j(m)-H_j(3m).
\]
Taking \(m=4^j\), the sum without the factor two thus differs
from \(H_{j+1}(4^{j+1})-H_j(4^j)\) by at most \(2^{1-j}\).
This step requires neither an infinite-series interchange nor
a comparison theorem.

[Fate.lean](Fate.lean) bounds the parity sign sum on every orbit
missing one, using the fourth power of the step bound to get the
rational inequality \(7\sum_{j<t}(-1)^{T^j x}\le 8x-t\).
It also compares paths which merge at different dates.
[OneAverage.lean](OneAverage.lean) then controls the difference
between the single-date harmonic sum and a sum over a fixed
finite set of trajectories. For a tail tolerance \(\epsilon\)
at cutoff X the cost is \(O_X(1)+4\epsilon n\). This uses the
uniformity of Tail in the terminal set, once for even values
and once for odd ones.

[OneClock.lean](OneClock.lean) proves the scalar equivalence from the
two explicit hypotheses Tail and DensityInput. Its proof only needs
the uniform comparison with sums through a fixed finite cutoff, plus
the fourth-power bound on an orbit avoiding 1. It does not rely on the
moving-window theorem (1).
