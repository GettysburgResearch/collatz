# Leading windows of length below the three-halves power of the log

**PROPOSED written results.** We use the explicit
Vinogradov mean value bound in Kevin Ford's
[*Vinogradov's integral and bounds for the Riemann zeta
function*](https://ford126.web.illinois.edu/wwwpapers/zetabd.pdf),
Theorem 3, and the classical finite type bound from
[Baker and Wüstholz](https://doi.org/10.1515/crll.1993.442.19).
We give the exponential sum argument because the uniformity
in the clock slope, offset and growing frequency is important.
This extends the range of [LEADING](LEADING.md) on high
segments and also applies to ordinary powers. See
[PRIOR](PRIOR.md) for antecedents concerning fixed leading
windows. No exclusion of escape is asserted.

## 1. Results

Use natural logs except where indicated. For a real $x>0$
write $Y_b(x)=b^{\{\log_b x\}}$ for its leading mantissa
in an integer base $b\ge2$. For a sequence $Y_i$ of
mantissas and fixed d, look at
$$
        \nu_i=\frac1W\sum_{r=0}^{W-1}
            \delta_{(b^{A_j+r}Y_i\bmod1)_{1\le j\le d}}
                \quad\text{on }(\mathbb R/\mathbb Z)^d.
$$
The nonnegative integer offsets $A_j$ may depend on N with
pairwise gaps tending to infinity. Assume
$$
 \begin{aligned}
     W&\to\infty,\qquad
     L=W+\max_j A_j=o((\log N)^{3/2}),\\
     M&=\min\{W,(\log N)^3/L^2\}\to\infty .
 \end{aligned}                                                     \tag{1}
$$
The test is any fixed positive tolerance from Haar measure
in a metric inducing weak convergence. In particular the
statements work at fixed tolerance for aligned frequencies
of any fixed digit words. The offset 0 starts at the first
fractional digit. Windows may overlap.

**Powers.** Let $a>0$ be a rational multiplicatively
independent of b. For any $\lambda>0$, take
$Y_i=Y_b(\lambda a^i)$, $0\le i<N$. The fraction failing
the test is
$$
                             O(\exp(-\sigma M))                    \tag{2}
$$
for some $\sigma>0$, uniformly in $\lambda$. More generally,
(2) holds for each of these clocks, with $\phi,\xi$ arbitrary
real, $\alpha$ any real in $[0,1]$, and uniformity in all three.
$$
 \begin{aligned}
  &Y_i=b^{\{\phi+i\zeta\}},\qquad
           \|k\zeta\|\gg k^{-B}\quad(k\ge1),\\
  &Y_i=b^{\{\phi+\lfloor\alpha i+\xi\rfloor\log_b3
                                   -i\log_b2\}},
                 \qquad b\text{ not a power of }2 .
 \end{aligned}                                                      \tag{3}
$$
Here the first line uses fixed $\zeta$ of finite type and
$\|\cdot\|$ denotes distance to the nearest integer.
The powers statement follows by taking $\zeta=\log_b a$.
The same digit test bounds hold after multiplying each
$Y_i$ by a common real in $[1/b,b]$ inside the definition
of $\nu_i$.

**High Collatz segments.** Consider any N consecutive dates
of the positive shortcut $2x_{i+1}=3^{e_i}x_i+e_i$,
$e_i=x_i\bmod2$. Take $Y_i=Y_b(x_i)$. Suppose all the states
sampled satisfy
$$
                          x_i\ge b^L N^\delta                      \tag{4}
$$
for fixed $\delta>0$.

* If $b=2^a3^c$ with $a,c\ge0$ and $c>0$, (2) holds
  unconditionally on such segments. When b is a power of
  two, the number of **odd** dates failing the test is
  $O(N\exp(-\sigma M))$. Both conclusions are uniform in
  the start.
* In any other base, put $q_i=\sum_{j<i}e_j$ starting at
  date 0 of the segment. If for some $\alpha\in[0,1]$
  $$
                \max_{0\le i<N}|q_i-\alpha i|
                                          \le\exp(o(M)),          \tag{5}
  $$
  then (2) holds. The slope may depend on N. One may even
  require this estimate only separately inside consecutive
  intervals of length $\lfloor N^\eta\rfloor$ for any fixed
  $0<\eta<\min(1,\delta)$, restarting the count and choosing
  a separate slope in each, with uniform little-o. An
  incomplete final interval may be arbitrary.

For example any sufficiently large integer x has a first
$N=\lfloor(\log_2 x)/2\rfloor$ steps satisfying (4) for any
fixed $\delta$ and (1), since $x_i\ge x/2^i$. For base six
this gives fair word frequencies on almost all those rows
inside the leading $\lfloor(\log N)^{1.49}\rfloor$ fractional
digits. This example imposes no parity assumption.
For a fixed simple path one can also use the same smooth-base
bounds on all dates among the first N with
$\log_b x_i\ge N^\eta$ for fixed $0<\eta<1$, keeping N in
the denominator of (2). Partition into intervals of length
$\lfloor N^{\eta/2}\rfloor$. Every interval meeting that test
satisfies (4) with room to spare since each step changes
$\log_b x$ by at most one. The parameter M for each full
interval is at least a fixed positive multiple of M for
the entire range. For powers of two this assertion is again
about odd dates.

## 2. A bilinear exponential sum

Write $e(y)=\exp(2\pi i y)$. We will use constants
depending on a fixed $T\ge4$. Let $P\to\infty$ be integer and
take a nonzero real $\beta$ with
$$
        |\beta|=P^{-t},\qquad 4\le t\le T .
$$
Let the real frequency F satisfy
$$
        D=\left\lceil\frac{\log |F|}{(t-2)\log P}\right\rceil+1,
             \qquad D\ge D_0(T),\quad D=o(\sqrt{\log P}).
$$
For any subsets $I,J\subset\{1,\ldots,P\}$ we claim
$$
    \left|\frac1{P^2}\sum_{u\in I,v\in J}
                      e(F\exp(\beta u v))\right|
                                      \ll_T P^{-\sigma_0/D^2}     \tag{6}
$$
for fixed $\sigma_0>0$ depending only on T.

### A band of coefficients

Expand the phase through degree D, with coefficients
$a_j=F\beta^j/j!$. The uniform remainder is
$O(|F|P^{-(t-2)(D+1)})=O(P^{-4})$. Among $1\le j\le D$
there are at least $D/(8T)$ indices $j\ge3D/4$ with
$$
                      P^{-7j/4}\le |a_j|\le P^{-5j/4}.             \tag{7}
$$
Indeed take all integers in
$$
  \frac{(t-2)D}{t-2+2/3}\le j\le
  \frac{(t-2)D}{t-2+1/3}.
$$
The interval has length at least $D/(6T)$.
The quantity $(t-2)D/j-t$ lies in $[-5/3,-4/3]$ there.
The error in replacing it by $\log|a_j|/(j\log P)$ is
at most $2(t-2)/j+\log D/\log P<1/12$ if $D_0(T)$
is large enough and P sufficiently large.

### Moments with explicit dependence on degree

Put $m=D(D+1)/2$ and $\nu=1/(10000T)$. Fix a sufficiently
large integer S depending only on T, and put $s=S D^2$.
Ford's Theorem 3, first bound, gives
$$
      J_{s,D}(P)\le P^{2s-m+\nu D^2}.                              \tag{8}
$$
Here $J_{s,D}(P)$ counts equal power sums of degrees 1
through D for two s-tuples in $\{1,\dots,P\}$. More precisely
the hypotheses are $D\ge1000$ and
$2\le S\le(1/2+\log(3D/8))/2$, obtained by enlarging $D_0(T)$.
The excess exponent is at most
$(3/8)D^2\exp(1/2-2S+1.7/D)$, made smaller than $\nu D^2/2$
by choosing S first. The prefactor in the stated theorem
is bounded by $\exp(O_S(D^3\log D))=P^{o(D^2)}$.
This uses only the explicit Vinogradov bound, with the
[author's corrections](https://ford126.web.illinois.edu/wwwpapers/zetabd_err.html).

Let $p(x)$ be the number of pairs of s-tuples from I
with vector of differences of power sums x, divided by
$P^{2s}$. Define $q(y)$ for J likewise. Their total masses
are at most one. Both are supported in the integer box
$\mathcal B=\prod_{j=1}^D[-sP^j,sP^j]$. By Cauchy–Schwarz
on the counts of each individual power-sum vector, the
largest difference count is attained at the zero vector.
Thus (8) gives
$$
                    \|p\|_\infty,\|q\|_\infty\le P^{-m+\nu D^2}.
$$

Write A for the normalized sum with polynomial phase
$\sum_{j=1}^D a_j(uv)^j$, dropping the constant. Hölder
applied twice as a moment bound gives
$$
    |A|^{4s^2}\le
          \sum_{x,y}p(x)q(y)e\left(\sum_j a_j x_j y_j\right).
$$
Indeed first raise to $2s$ inside the average over v
and expand in the u variables. Then raise to $2s$ inside
the average over x, using $\sum p\le1$, and expand
in the v variables. The displayed right hand side is real
and nonnegative. Cauchy–Schwarz with the p weights followed
by completion in x now gives
$$
 \begin{aligned}
 |A|^{8s^2}
   &\le \|p\|_\infty\sum_{x\in\mathcal B}
        \left|\sum_y q(y)e\left(\sum_j a_j x_j y_j\right)\right|^2\\
   &\le \|p\|_\infty\|q\|_\infty
      \prod_{j=1}^D
       \left((2sP^j+1)
          \sum_{|r|\le2sP^j}
             \min\left(1,\frac1{P^j\|a_j r\|}\right)\right).
 \end{aligned}                                                     \tag{9}
$$
For the last step expand the square, use geometric sums,
sum one copy of q by its mass and the other by its supremum
on the shifted box. At zero distance use the value 1.

For the indices of (7), $|a_j r|<1/2$ throughout this range.
The inner sum divided by $P^j$ is at most
$$
         P^{-j}+O(P^{-2j}|a_j|^{-1}\log(2sP^j))
                         \le P^{-j/5}
$$
for large P. At all other indices use $4s+1$ for that ratio.
Thus the right side of (9) is at most
$$
       P^{2\nu D^2+o(D^2)-3D^2/(160T)}
                    \ \le\ P^{-D^2/(100T)}.
$$
Here factors polynomial in s at each index are absorbed
by $P^{o(D^2)}$. Taking roots proves (6), including the
Taylor error.

The same conclusion, reducing $\sigma_0$ if necessary, holds
with a restriction $uv\in\mathcal I$ for any interval
$\mathcal I$. Partition each axis into $H=\lfloor
P^{\sigma_0/(3D^2)}\rfloor$ intervals of nearly equal numbers
of integers, using $\sigma_0<1$ from (6). The two monotone
boundary curves cross $O(H)$ of these rectangles, costing
$O(1/H)$ after normalization. The other rectangles cost
$O(H^2 P^{-\sigma_0/D^2})$ by (6).

## 3. Uniform Fourier estimate for the clocks

Consider either clock (3) of length N, and let
$R\to\infty$, $R\le N$. Take a real frequency f, with
$\log |f|\ge\epsilon\log R$ for a fixed $\epsilon>0$,
and
$$
               U=1+\frac{\log |f|}{\log R}=o(\sqrt{\log R}).
$$
We claim that for some $\sigma_1>0$
$$
      \left|\frac1N\sum_{i<N} e(fY_i)\right|
                              \ll\exp(-\sigma_1\log R/U^2).        \tag{10}
$$
We give the two-clock argument for the floor in (3) first.

Choose $Q=\lfloor R^\lambda\rfloor$, with fixed small
$\lambda>0$ specified below. By two-dimensional Dirichlet
approximation there is an integer $1\le h\le Q^2$ with
$$
   |h\alpha-p|\le Q^{-1},\qquad
   |h(\alpha\log_b3-\log_b2)-q|\le Q^{-1}
$$
for integers $0\le p\le h$ and q. Hence
$$
          \beta=p\log 3-h\log 2-q\log b
          \quad\text{satisfies}\quad
             Q^{-2B}\ll_b|\beta|\ll_b Q^{-1}
$$
for fixed $B\ge1$ by the cited linear forms theorem.
Indeed $3^p/2^h=b^q$ would require $q<0$ by the prime
2, and is then impossible at an odd prime of b. Both
bounds are uniform in $\alpha$.

Put $P=\lfloor Q^{1/5}\rfloor$. For sufficiently large R
one has $4\le t=-\log|\beta|/\log P\le T$ for fixed
$T=12B+4$. Choose $\lambda<1/10$ sufficiently small in
terms of $\epsilon$ and T such that for every F with
$|F|\asymp_b|f|$ as below, the D in §2 is at least $D_0(T)$
for large R. Indeed $\log P\sim(\lambda/5)\log R$.
We also have $D\ll U=o(\sqrt{\log P})$ for this fixed
$\lambda$.

Average the sum over shifts $i\mapsto i+h u v$ for
$1\le u,v\le P$, using the same formula beyond the endpoint.
The error is $O(hP^2/N)$, which saves a fixed power of R.
For fixed i, the value
$\lfloor\alpha(i+h w)+\xi\rfloor-pw$ is constant on at most
two consecutive pieces of $1\le w\le P^2$, since
$P^2|h\alpha-p|<1$. Within each such piece the exponent
of b in (3) before taking fractional parts changes by
$q+\beta/\log b$ per step in w. Thus after accounting
for at most one further wrap per piece, the actual
frequency argument is
$$
                     fY_{i+h w}=F\exp(\beta w)
$$
with $|F|\asymp_b|f|$ constant on that piece.
Apply (6) with the product restriction to $w=u v$ on
each piece, and average over i. This proves (10).

For the first clock choose $1\le h\le Q$ and q by ordinary
Dirichlet approximation to $\zeta$, using
$\beta=(h\zeta-q)\log b$. The same bounds hold by finite
type. The floor partition for $\alpha$ is no longer needed.
All other steps are unchanged.

## 4. Exceptional rows

Here we adapt [LEADING §6](LEADING.md). For a fixed nonzero
integer vector $(m_j)_{j=1}^d$, put
$$
         P_0=\sum_j m_j b^{A_j},\qquad A=\max_{m_j\ne0} A_j .
$$
Then $|P_0|\asymp b^A$ for large N. Test the Fourier
coefficient at this vector, allowing also a common multiplier
$u\in[1/b,b]$ on $Y_i$. For fixed $0<\tau<1$ trim
$\lfloor\tau W/10\rfloor$ terms at both ends. If the
original coefficient exceeds $\tau$ in magnitude then
on the remaining interval J of size m one has
$$
             \left|\frac1m\sum_{r\in J}
                  e(uP_0 b^rY_i)\right|\ge \tau/2 .
$$
Take the $2k$-th moment over i for $k=\lfloor c_0 M\rfloor$,
choosing $c_0>0$ sufficiently small. By the reverse
martingale estimate in LEADING §6 the zero frequencies
contribute at most $(Ck/m)^k$ with absolute C. Indeed on
a uniform circle variable the terms $e(b^r y)$ conditionally
average to zero given $b^{r+1}y\bmod1$, giving bounded
difference tails. The zero-frequency count is unchanged
by the common nonzero multiplier on all the frequencies.

Every nonzero resulting frequency satisfies
$$
                   \log |f|\asymp_\tau A+W
$$
for large N, by divisibility of nonzero sums of the signed
powers by $b^{\min J}$ and the elementary $2k b^{\max J}$
bound. Use $R=\exp(\min(A+W,\log N))$. The hypotheses of
(10) hold by (1), and
$$
            \frac{\log R}{U^2}
                   \gg_\tau \min(A+W,(\log N)^3/(A+W)^2)
                   \ge M
$$
up to a fixed multiplicative constant. The moment expansion
has total absolute coefficient sum one before collection.
Thus the nonzero frequencies together cost at most
$O(\exp(-\sigma_2 M))$, with fixed $\sigma_2>0$ for all
small $c_0$. Markov's inequality with $c_0$ sufficiently
small gives (2) for this Fourier test. Finitely many such
tests suffice at any fixed tolerance from Haar by compactness
and Fourier uniqueness. This proves the clock claims.

## 5. Applying the estimates to shortcut trajectories

Partition the segment into intervals of length
$H=\lfloor N^\eta\rfloor$ with fixed
$0<\eta<\min(\delta,1)$, discarding a possible shorter last
interval at a cost $O(H/N)$. The M of (1) for length H
is at least a fixed multiple of its value for N, and the
little-o condition on L still holds. Restart dates and
odd counts on each interval. There
$$
     \log_b x_i=\phi+q_i\log_b3-i\log_b2+E_i,\qquad
     0\le E_i\ll_b H b^{-L}N^{-\delta}
$$
by (4), with $\phi$ the initial log. Call the mantissa
with $E_i$ omitted $Y'_i$. Up to a choice between multipliers
1 and $1/b$ for the possible wrap at an exponent boundary,
the circular distance between $b^rY_i$ and the same
multiple of $b^rY'_i$ is $o(1)$ uniformly for $0\le r\le L$.
For each i the wrap choice is common to all r. Thus it
suffices to count exceptions for both multiples using a
slightly smaller fixed tolerance.

For $b=2^a3^c$ we use the integer clock of LEADING §4.
Write $g=\gcd(a,c)$, $a'=a/g$, $c'=c/g$. Choose integers
u and v with $a'u+c'v=1$ and put
$\zeta=u\log_b3-v\log_b2$. It has finite type by the
cited linear forms theorem, since $3^u2^{-v}$ and b are
multiplicatively independent. The difference between
$(a'q_i+c'i)\zeta$ and $q_i\log_b3-i\log_b2$ is
$(u i-v q_i)/g$. Thus every needed $Y'_i$ occurs on one
of g clocks of the first type in (3), with phases shifted
by multiples of $1/g$, at an index between zero and
$(a'+c')H$. The indices are strictly increasing for
$c>0$, and strictly increasing on odd dates for $c=0$.
Sum the bounds on these g complete clocks without requiring
any distribution of the assigned shifts.

For other b, under (5) there are at most $\exp(o(M))$
integer differences $q_i-\lfloor\alpha i\rfloor$ on each
interval, after restarting. A global bound (5) gives this
too by subtraction. Each possible difference produces
one clock of the second type in (3) through a change in
the phase. Sum (2) over these possibilities, again counting
on the full clock. The factor $\exp(o(M))$ is absorbed
by reducing $\sigma$. Summation over the intervals proves
all assertions.
