# Counting by the displacement from a synchronized height

**PROPOSED written extension of [MINIMA](MINIMA.md), with the
same entropy inputs.** We work with any one fixed synchronized
row of a hypothetical nonrepeating trajectory. By shifting the
time origin call it row zero. The height of a member y at grade k
is \(H_0 3^k\), and we study its **positive displacement**
\[
               D(y)=\xi(y)-y=H_0 3^k-y.
\]
In particular the scale used here is an ordinary distance in
the original integer coordinates. By [TRANSFER §1](TRANSFER.md)
it exceeds one. Suppose
\[
           \alpha=\log_3 2 < p=\liminf_{s\to\infty} a_s/s\le1
\]
where \(H_s=H_0 3^{a_s}/2^s\) are the minimum row heights.
Use \(P,v(b),u_b,L_b,h,f,g\) of MINIMA, with natural logs.
Put
\[
        d(u)=\log2-u\log3,\qquad
        w(u)=\frac{d(u)}{p-u},\qquad
        J(u)=\frac{f(u)}{p-u}\qquad(0\le u\le1/2).
\]
The function w is strictly decreasing from \(\log2/p\)
to \(\nu/(p-1/2)\), where \(\nu=\log2-\tfrac12\log3\).

## 1. Spectrum and concentration

Let \(N_k(\rho,\epsilon)\) count grade k starts at
\(|k^{-1}\log D(y)-\rho|\le\epsilon\). Then
\[
 \boxed{\displaystyle
     \lim_{\epsilon\downarrow0}\limsup_{k\to\infty}
        \frac1k\log N_k(w(u),\epsilon)=J(u)
                          \qquad(0\le u\le1/2).}                 \tag{1}
\]
Use \(\log0=-\infty\). If the minimum clock has a limit
\(p=P\), one can also use liminf in k. The largest possible
displacement has upper exponent exactly \(\log2/p\), in
the sense of limsup of its log divided by k.

If \(k\to\infty\) along any sequence with
\(N_0(k)=\exp(k L_p+o(k))\) in the notation of MINIMA, and y is
uniform on this grade, then
\[
      \frac{\log D(y)}k \longrightarrow w(u_p),\qquad
      \frac{s}k\longrightarrow\frac1{p-u_p},\qquad
      \frac{Q_s(y)}s\longrightarrow u_p .                         \tag{2}
\]
Here s is the first date of the minimum of \(\xi(T^i y)\)
over \(i\ge0\), and a quotient at zero may be assigned zero.
The odd frequency limit holds also for all fixed parity
patterns on the first s steps, using their probabilities
for iid bits of odd probability \(u_p\). Every fixed
deviation in each assertion has exponentially small
probability. Such grade sequences always exist by MINIMA,
and when \(P=p\) these statements hold along all k.

For instance at \(p=1\) the typical displacement exponent is
\(\tfrac12\log(8/3)\), with \(s/k\to3/2\) and limiting parity
bias \(1/3\). These numbers agree with the moving-window
analysis of [EVEN_SHELLS](../section/EVEN_SHELLS.md), but
here the initial row is fixed and no uninterrupted odd run
at time zero is required.

## 2. Deterministic bounds at the minimum

Write \(j=Q_s(y)\), \(z=T^s y\) and \(A=2^s3^{-j}\).
From MINIMA §4 we have \(s=O(k+1)\) and
\(1<D(z)\ll k+1\). The minimum condition gives \(A\ge1\)
and \(2^i3^{-Q_i(y)}\le A\) for every i. The telescope of
MINIMA (9), split at s, gives
\[
        D(y)= A D(z)+\tfrac13
                   \sum_{\substack{i<s\\T^i y\ \mathrm{odd}}}
                                    2^i3^{-Q_i(y)} .
\]
Consequently, uniformly on this whole grade,
\[
               A\le D(y)\ll(k+1)A,\qquad
               k\ge a_s-j\ge ps-j-o(k).                        \tag{3}
\]
The second bound uses (5) of MINIMA.
Thus any limit of \(\log D(y)/k\) is zero when \(s/k\to0\).
Otherwise, after taking a subsequence, write \(s/k\to b>0\),
\(j/s\to a\le\alpha\). By (3)
\[
             \rho=\lim \frac{\log D(y)}k=b d(a),\qquad
                      b(p-a)\le1.                               \tag{4}
\]
In particular \(\rho\le d(a)/(p-a)\le\log2/p\).

For fixed s,j only \(O(k+1)\) targets z are possible, by
the value of \(\xi(z)\) and its displacement bound.
By MINIMA (8) the log count in such a group is at most
\(s g(j/s)+o(k)\), and there are only polynomially many
groups.

## 3. Upper exponents

The function \(g(a)/d(a)\) is strictly increasing on
\([0,1/2]\) and equals one on \([1/2,\alpha)\).
For the increase, the numerator of its derivative is
\(g'(a)d(a)+g(a)\log3\), decreasing to zero on the
first interval since its derivative is \(g''(a)d(a)<0\).

In (1) take a sequence of nonempty bands with widths tending
to zero and k tending to infinity, retaining a largest
\(s,j,z\) group in each. For \(\rho=w(u)>0\), (4) forces
\(a\le u\), and hence the upper rate is at most
\[
            b g(a)=\rho\,g(a)/d(a)
                 \le \rho\, f(u)/d(u)=J(u).                      \tag{5}
\]
This gives the upper bound, including at both endpoints.

For (2) a group of exponent \(L_p\) must instead give equality
throughout
\[
                  b g(a)\le b(p-a)L_p\le L_p.
\]
By MINIMA (6) we must have \(a=u_p\) and \(b=(p-u_p)^{-1}\).
Thus (4) identifies \(\rho\) as well. This also forces
\(a_s/s\to p\) and the remaining grade \(k+j-a_s=o(k)\).
Any fixed deviation would otherwise have strictly smaller
exponent, by taking a subsequence and a largest group as
before.

For the pattern assertion use the equality argument of
[PR 231, EXCURSIONS §4](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/kepler/EXCURSIONS.md)
at gap mean \(1/u_p\ge2\). The proof for the moving positive
target is the one in MINIMA §3, with the initial subtraction
zero because the inverse multipliers are at least one.
Any subset of a common-target group with limiting exponent
\(L_p\) still attains equality there. Hence the gap
frequencies for a uniform member converge to those of
independent geometric gaps, using the assertions also
for a cost budget, with total gap cost divided by j
converging to \(1/u_p\). Thus the remaining zeros after the
last inverse one are negligible. Also the fraction of time
in gaps exceeding a fixed cutoff is small as that cutoff
grows, by subtracting the truncated mean. Count any fixed
binary pattern by its starting position in a gap. In gaps
below the cutoff that needs only a fixed number of successive
gaps and their truncations. This gives the stationary binary
pattern probabilities of the concatenation of geometric
gaps, namely the iid Bernoulli law. Reversing the time order
does not change those probabilities. A fixed deviation
carrying rate \(L_p\) would contradict the conclusion
applied to the subset with that deviation. This proves the
exponential assertion.

## 4. Reaching the claimed displacement

Take dates s with \(a_s-a_{s-1}=1\) and \(a_s/s\to p\).
Use a unit minimum \(z_s\) at s and let \(j=\lfloor us\rfloor\).
As in MINIMA §5 the arriving starts have grade
\(k=a_s-j\). We claim
\[
                      1<D(z_s)\le \exp(o(s)).
\]
Indeed \(\xi(T^i z_s)\ge H_{s+i}\), and for some
\(c>0\), uniformly in \(i\ge0\),
\[
     H_s/H_{s+i}\le e^{o(s)-ci}.
\]
To see this take
\(\delta_s=\sup_{r\ge s}(p-a_r/r)_+\to0\) and use
\(a_{s+i}\ge(p-\delta_s)(s+i)\), \(a_s=ps+o(s)\).
For the claim sum these bounds in the telescope for \(D(z_s)\).

For \(u>0\), take the exact length s and j-gap lower family
from [PR 231, MULTIPLICITY §2](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/MULTIPLICITY.md)
with arbitrarily small **fixed** loss \(\eta>0\) in its rate
per step. In that construction each full block after the
preliminary one has a fixed r ones and length at least
\(b'r\) for a fixed \(b'>\log_2 3\), since the desired mean
\(1/u\) is at least two. The modifications move the last
one within its own block. The final bounded number of gaps
may have large lengths but add at most \(r+1\) ones. Thus
on **every inverse prefix** of l steps the odd count i
satisfies \(i\le l/b'+O_{u,\eta}(1)\). This follows also at
the last modified bit with its possible shortening of at
most four places. For the final adjustment to length s the
available slack is linear in s, as described in MINIMA §5.
Consequently
\[
                     3^i2^{-l}\ll_{u,\eta} e^{-c'l}
\]
for some \(c'>0\) on these prefixes.

In the telescope in §2, now use the chosen date s without
requiring it to be a minimum for the individual path.
After division by A every term of the prefix sum is a
constant times one of these decaying quantities. Therefore
\[
                  1\le D(y)/A\le D(z_s)+O_{u,\eta}(1)
                                             \le e^{o(s)} .
\]
The resulting log displacement divided by k tends to \(w(u)\).
The number of starts is at least
\(\exp(s(f(u)-\eta))\), giving (1) by letting the loss
tend to zero. At \(u=0\) use the single even lift \(2^s z_s\)
with \(D(y)=2^sD(z_s)\). This also proves sharpness of the
upper bound on the largest displacement. When \(p=P\),
choose the first visit to each sufficiently large k by
\(a_s-\lfloor us\rfloor\), as in MINIMA. It is a rise, and
\(a_s/s\to p\) automatically.

The smaller displacements \(0<\rho<w(1/2)\) have the trivial
upper exponent \(\rho\) by integer spacing. We do not have
a matching lower bound there. No statement of (1) forces
positive mass at bounded displacement.
