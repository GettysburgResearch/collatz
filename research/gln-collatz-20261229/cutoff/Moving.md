# A single growing grid and one real sine for all failures

**Explore · PROPOSED.** This extends [Shape (14)](Shape.md) to
escape and removes the second limit. We use the **whole** grid,
including the integer sites. The experiment uses the elementary
Pareto law from [Quarters](Quarters.md), with no inverse-density
or equidistribution assumptions. The stationary variant in §5
uses the real density input there.

## 1. Statement

For $n\ge1$ draw $m=3n$ independent fair gaps $G_i$ with probability
$2^{-g}$ at g. Write $s_j=\sum_{i\le j} G_i$ and
$$
 Z_m=\sum_{i=1}^m 3^{i-1}2^{-s_i},\qquad
 X_m=Z_m+3^m2^{-s_m}V,
$$
where V independently has density $f(v)=v^{-2}$ on $[1,\infty)$.
Use $Y_m$ for any integer representative of $Z_m\bmod 3^m$.
Write $e(t)=\exp(2\pi i t)$. For a continuous function F on the
real circle, set
$$
 U_n=\left\{(16/27)^n(X_m-Y_m)\right\},\qquad
 \epsilon_n=(8/27)^n/8,\qquad
 H_n(F)=\epsilon_n^{-1}\mathbb E[F(X_m)\mathbf1_{0<U_n<\epsilon_n}].
$$
Here braces take the fractional part. This is a single real
observation. Equivalently, the window tests the union of right
intervals of width $d_n=2^{-n}/8$ over the sites
$y\in 2^{-4n}\mathbb Z$ with $Z_m\equiv y\bmod3^m$.
Indeed those sites are $Y_m+(27/16)^n\mathbb Z$.
For $F=1$ it is the uniform average of all $2^{4n}$ translates
of the integer test.

Put $A_n=H_n(1)$. Let $\mathcal D$ be the odd positive integers
not reaching 1, and let $W=\sum_{v\in\mathcal D}f(v)$.
Let Y denote the infinite fair **real** series of [Shape §2](Shape.md).
Then
$$
 \begin{split}
 H_n(F)&=A_n\,\mathbb E F(Y)+o(1+A_n),\\
 \liminf_n A_n&\ge W,\qquad
      \sup_N N^{-1}\sum_{n\le N} A_n<\infty,\\
 W=0&\ \Longrightarrow\ N^{-1}\sum_{n\le N} A_n\to0.
 \end{split}                                                      \tag{17}
$$
In particular the following is **equivalent to ordinary Collatz**:
$$
          \boxed{\quad\liminf_n H_n(\sin(2\pi\,\cdot))\le0.\quad}   \tag{18}
$$
By [Shape (16)](Shape.md) a failure forces the lower limit to
exceed $.034W$. The proof does not require a stopping-time rate
on any family of successful starts. The error term in (17)
is relative to $1+A_n$, allowing spikes in the last gap.

## 2. Conditioning on the outside bits

Realize the gaps by a fair bit sequence read from the outside of
the composition of the two maps $L_b(x)=(3^b x+b)/2$. Take
$l=4n$. If the first m ones finish by time l, the conditional
density modulo one of $U_n$ given the entire m gaps is bounded
by an absolute constant. In fact the coefficient of V in that
coordinate is $2^{l-s_m}\ge1$, and periodizing such a dilate of f
has bounded density by summing its inverse-square majorant.
This part costs exponentially little, by the binomial tail.

Otherwise condition on the exterior l bits. If they have j ones
let $k=m-j\ge1$, and write the exterior affine map as
$L(z)=I+A z$, $A=3^j/2^l$. There remain k fresh gaps. At the
level of congruences the inverse images of the grid sites are
exactly the integer sites w congruent to the inner residue modulo
$3^k$. Indeed $2^l I$ is integral, and the trit condition implies
$2^l(y-I)$ is divisible by $3^j$. In the other direction each
such w gives $y=L(w)$ on the required grid. The inner test has
width
$$
              d'=d_n/A,\qquad d'/3^k=\epsilon_n .
$$
In particular the conditional mass $H_n(1)$ given the exterior
word depends only on j.

Here is a bound of $O((1+n)^2)$ for this conditional mass **at
every** $j<m$. It will justify discarding binomial tails. If
the sum of the inner gaps exceeds $32n$, the contribution is at
most $\epsilon_n^{-1} 2^k(3/4)^{32n}$ by the geometric exponential
moment at $4/3$, exponentially small. Otherwise undo the k
inner gaps at w. A trit unit is required so $w\ne0$. For positive
w the enumeration in [Quarters §2](Quarters.md) gives precisely
$$
 v>0\text{ odd},\quad 0\le r<g_{k-1}(v),\qquad
 w=2^r S^k v,\quad a=2^r\lambda_k(v)
$$
with inner multiplier a. Keep only pairs passing the gap cap if
imposed. The normalized contribution is
$$
       \int_0^1 f(v+t d'/a)\,dt .                                \tag{19}
$$
Its sum is $O(1+n)$ since $g_{k-1}(v)\le2k+\log_2 v$ and each
integral is at most $1/v^2$.

If $w<0$, undoing each gap gives a negative odd integer. The
same enumeration holds on negative odd v, with valuations of
absolute values, since $3v+1$ never vanishes on integers.
No assumption on negative dynamics is needed. Formula (19)
is zero unless $|v|<d'/a$, and otherwise at most
$a/d'\le1/|v|$ by the unit integral of f. With the cap,
$d'/a\le \epsilon_n 2^{32n}\le2^{32n}$, and for fixed v at most
$32n$ choices of the last gap are allowed. This proves the bound.
In the main range below, $d'<1$ excludes all negative w.

## 3. The interior window

Take the central range $|j-2n|\le n^{2/3}$. By §2 and the binomial
bound the complement has contribution $o(1)$ for every bounded F.
Uniformly in this range,
$$
 k=n+o(n),\qquad A=(9/16)^{n+o(n)},\qquad
 d'=(8/9)^{n+o(n)}.
$$
Use (19) without a cap. For $v\in\mathcal D$ all its odd states
are at least nine. Multiplying its ordinary recurrences gives
$$
       \lambda_k(v)\ge v^{-1}(27/28)^k .
$$
For a fixed successful v one has $\lambda_k(v)\asymp_v(3/4)^k$
and eventually $g_{k-1}(v)=2$. Since $3/4<8/9<27/28$, the
contribution per term in (19) tends to
$f(v)\mathbf1_{v\in\mathcal D}$ uniformly over the central range
and all its r for each fixed v. Keeping just $r=0$ on a finite
list of failures and exhausting gives $\liminf A_n\ge W$.

For the Cesàro assertions, couple the successive counts
$j_n$ using the same fair bits up through $4n$. Then
$k_n=3n-j_n$ is an integer random walk with independent increments
of mean one. Its expected number of visits to any fixed integer
is bounded by an absolute constant. Indeed the total expected
visits to zero starting at zero is finite by an exponential bound
on $\Pr(k_n=0)$, and one can restart after a first hit. Thus
$$
 \frac1N\sum_{n\le N}
 \mathbb E\left[\mathbf1_{1\le k_n\le3n}\,g_{k_n-1}(v)\right]
 \ll\frac1N\sum_{k=1}^{3N}g_{k-1}(v)\le 6+(\log_2 v)/N
$$
up to an absolute factor. Combined with the bound on (19) this
gives a summable majorant in v for the averages in the central
range. If all succeed each fixed v contributes a vanishing
average, proving the last line of (17).

## 4. The observed real value

On positive sites $w\le (3/2)^k(v+1)$ by using only that each
gap, including the last, is at least one. Hence in the test window
$$
                  |X_m-I|\le d_n + (27/32)^{n+o(n)}(v+1)
$$
in the central range. For $v>\exp(.05n)$, using
$g_{k-1}(v)\le 2k+\log_2 v$ gives total contribution $o(1)$.
For the remaining v, uniform continuity thus allows replacement
of $F(X_m)$ by $F(I)$ with error $o(1+A_n)$.

Given j, the inner probability is independent of the order of
the exterior bits. We claim that uniformly for central j,
$$
                 \mathbb E[F(I)\mid j]\to\mathbb E F(Y).
$$
Every fixed initial segment of exterior bits in outside-first
order tends in law to fair independent bits by sampling without
replacement. To truncate the intercept, put $a_i=3^{b_i}/2$
for the i-th exterior bit. The expected product of the first r
square roots $\sqrt{a_i}$ is at most the r-th power of their
population mean by the elementary symmetric mean inequality.
The latter mean tends to $\rho=(1+\sqrt3)/(2\sqrt2)<1$
uniformly in the central range. Thus the expectation of the
square root of the intercept remainder after R outside bits
is at most $C c^R$ for some $c<1$, uniformly for large n,
by subadditivity and the geometric series. This proves the claim
and the first line of (17). For (18) take the sine and use its
strictly positive limiting mean. If W is zero take a subsequence
where $A_n\to0$.

## 5. The progression that still needs an upper

Use the smooth bump $\psi$ from [Quarters §4](Quarters.md) in
place of the indicator by testing $\psi(U_n/\epsilon_n)$.
The proof still works, with $\psi(t)$ in (19). Take V instead
to be a fresh infinite real fair series, so the observed pair
has the law of one stationary real and ternary series at the given
trit precision. As in Quarters this version uses the bounded
density with inverse-square upper and positivity and continuity
at positive integers from [PR 229, Density][density]. Those
properties suffice in §§2–4 with constant factors in the bounds.
Let $\phi(k/3^r)=\mathbb E e(k(X-Y_r)/3^r)$ on
$\mathbb Z[1/3]$, where X is the stationary real series and
$Y_r$ the integer residue of the same series on trits. Compatibility
of residues gives independence of the chosen denominator. Now
the quantity in (18) is exactly
$$
 \boxed{\quad
 \Im\sum_{a\in\mathbb Z}\widehat\psi(a\epsilon_n)
                    \phi(1+a(16/27)^n).\quad}                    \tag{20}
$$
Indeed expand the smooth test on the circle. At each fixed n
the series converges absolutely. This asks for cancellation
of a **nonzero** term at $a=0$ by the two tails.

The stationarity relation is
$2\phi(2t)=\phi(t)+\phi(3t)$ for $t\in\mathbb Z[1/3]$,
since multiplying the two branch maps by two leaves only a
diagonal integer translation in the odd case. Iterating with
no offset in frequency recovers the exterior binomial mixture
of §2. This relation by itself does not bound (20). The character
at $t=1$ has zero ternary part. Applying an estimate just at
primitive trit frequencies, then summing absolute values over
the aliases in (20), would discard the needed opposite sign.

[density]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DENSITY.md
