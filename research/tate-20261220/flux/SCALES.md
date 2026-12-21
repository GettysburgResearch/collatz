# Counting the exceptional scales

**PROPOSED written theorem.** This quantifies the obstruction in
[Patches](PATCHES.md) using Evertse–Ferretti,
[A further improvement of the quantitative Subspace Theorem,
§3, Theorem 3.1][EF]. We give the normalization below. Two details
matter for the rate. The lists of local exponents can be covered
by only $\exp(O(k))$ choices, and each exceptional subspace then
accounts for few scales. Merely knowing that there are finitely
many subspaces gives neither conclusion.

Write $\log=\log_2$, $b_i=T^i x\bmod 2$ for the positive shortcut.
There is an absolute $c>0$ such that on **every** escaping trajectory
and for each fixed $0<\delta<1$, for all sufficiently large $N$,
$$
 \boxed{\displaystyle
 \min_{1\le p\le N^{1-\delta}}
    \#\{0\le i<N-p:b_i\ne b_{i+p}\}
                  \ \ge\ c\delta\,\log N\log\log N .}             \tag{1}
$$
The threshold may depend on $x,\delta$. In particular the number
of even departures is at least a constant times
$\log N\log\log N$. No growth assumption is imposed.

Here is the stronger uniform statement behind (1).
Fix an integer $k\ge2$ and put $L=(100k)^8$. Call a **dyadic length**
$m=2^j$ exceptional if for *some* positive $x\le2^{3m/4}$ the
states through date $m$ are distinct and the parity word can be
partitioned into at most $k$ pieces of periods at most $m/L^{k+2}$.
We claim
$$
        \#\{\text{exceptional dyadic lengths}\}\le \exp(C k)       \tag{2}
$$
with an absolute $C$. All possible launches are covered together.
The estimate counts lengths and does not locate the largest one.

## 1. Producing separated coordinates

Lengths below $L^{k+4}$ cost $O(k\log k)$ choices. At any larger
exceptional length, choose a witness. Among the $k+1$ intervals
$$
          [m/L^{a+1},m/L^a),\qquad 1\le a\le k+1 ,
$$
one contains no piece length. Write $s=m/L^{a+1}$. Each piece is
shorter than $s$ or has length at least $Ls$, and each period is
at most $s$. Here $s\ge L^2$. There is a long piece, since
$ks<m$. Trim the initial and final short pieces and assign each
remaining string of short pieces as a prefix to the following
long piece. The resulting blocks all have length at least $Ls$.
Write $n$ for their total length and $z$ for the actual launch
after trimming. Then
$$
                     n\ge m-ks,\qquad \log z\le3m/4+ks .
$$

Use the rational entry and exit values of Patches §3, denoted
$a_i,b'_i$, with common positive denominator $D$. In the notation
of Patches (3) we have a nonzero integer
$$
 Y=2^n D(T^n z-b'_l)=V_0+\sum_i V_i,\quad
 V_0=3^q D(z-a_1),\quad V_i=2^{t_i}3^{q-q_i}C_i,
 \qquad C_i=D(b'_i-a_{i+1}).
$$
As there, equality of the final values would imply a repeated
state. Keep only nonzero internal terms, in order of the cuts.
All of $D$, $|Da_i|$, $|Db'_i|$ and $|C_i|$ are bounded by $2^B$
where $B=(100k)^4s$. For clarity, an affine word of length $h$
has integer numerator coefficients and denominator of magnitudes
at most $2^{4h+1}$. Forming the fixed point for a period, applying
a partial period or applying the inverse of a prefix of length
at most $ks$ gives log heights at most $30ks$ each. Taking the
product of at most $2k$ denominators and forming a difference
respects the stated bound. In particular $kB\ll Ls$ with
$kB\le Ls/100$.

The internal valuations at 2 are within $B$ of $t_i$, have gaps
at least $Ls-B$ and lie at most at $n-Ls+B$. Hence $V_0\ne0$
by the unique smallest valuation argument. At least one internal
coordinate is present since $D(z-a_1)$ is too small in absolute
value to be a nonzero multiple of $2^n$. Write $d$ for the
dimension of $V$, so $2\le d\le k$.

## 2. The systems to which the quantitative theorem applies

At infinity and 3 use coordinate forms. At 2 replace the first
coordinate by the sum. Divide the vector by the positive gcd of
its entries to obtain the primitive integer vector $u$.
All three determinants are units. Let $H=\max_i|u_i|$ and $h=\log H$.
These are the projective height over $\mathbb Q$ and its logarithm.
We have
$$
                        Ls/2\le h\le4m .
$$
For the lower bound, the valuation of the sum of the primitive
coordinates exceeds that of at least one primitive internal
coordinate by at least $Ls-B$, while its ordinary absolute value
is at most $dH$. The upper bound follows directly from the formulas.

The product of the absolute values of the forms at the three
places is at most
$$
         2^{-n}|D(z-a_1)|\prod_i |C_i|\le 2^{-m/8}
$$
by the cancellations in Patches (4) and the bounds in §1.
Removing the gcd can only decrease this product by the rational
product formula. For the linear forms $F_{iv}$ just specified,
define the actual exponents
$$
       e_{iv}=h^{-1}\log\big(|F_{iv}(u)|_v/\|u\|_v\big),
       \qquad v\in\{\infty,2,3\},
$$
using local maximum norms with $|p|_p=p^{-1}$. Every form value
is nonzero. All exponents are nonpositive and
$$
                          \sum_{iv}e_{iv}\le-d-1/32.              \tag{3}
$$
Indeed the denominators contribute $H^d$, and $h\le4m$.

**The exponents have bounded total variation in coordinate order.**
At each place all entries lie in $[-2,0]$ by primitivity, since
the special sum is bounded in absolute value by $dH$. On the
internal coordinates the 2-adic valuations are increasing.
At 3 they are $q-q_i$ plus errors in $[0,B]$ and a common shift.
Thus in log units their total variation is at most
$h+O(dB+ B)$, since their actual range in those units is at most
$h$ and the main terms are monotone. At infinity the log magnitude
of each internal primitive coordinate is the sum of its valuations
at 2 and 3 in log units and a remainder in $[0,B]$: after those
primes are removed the absolute value divides $|C_i|$. This gives
variation $O(h+dB)$ here as well. Dividing by $h$ and including
the one extra coordinate proves an absolute bound at each place.

Round the exponents upward to multiples of $1/(256d)$. This costs
at most $3/256$ in (3). There are at most $\exp(O(d))$ arrays.
In mesh units the first entry of each list has $O(d)$ possible
values and the absolute successive differences have sum $O(d)$.
Use weak compositions of this sum and at most $2^d$ choices of
signs per list. For each rounded array, increase entries further
in a fixed order, stopping at zero on any entry, until the sum
is exactly $-d-1/64$. This gives a fixed admissible system
dominating the actual exponents.

Apply [Evertse–Ferretti, (3.1)–(3.10)][EF] with $K=\mathbb Q$,
the three places above, dimension $d$, exponent parameter $1/64$,
coefficient degree one, at most $d+1$ forms and inhomogeneous
form height $H^*=1$ since all coefficients are zero or one. The determinant
normalizations are all one and the Galois maximum is trivial.
The large-height condition holds since $h\ge Ls/2$ and $s\ge L^2$
(in particular $H>d^{128d}$). The number of proper rational
subspaces per system is $\exp(O(d))$ by (3.10). Including the
choices of dimension and rounded array costs $\exp(O(k))$ in
total.

## 3. One subspace cannot account for many scales

Apply the *same* invertible change to every vector in this dimension,
listing the original internal coordinates in cut order and then $Y$.
We may use the unscaled integer vectors because membership in a
linear subspace is unaffected. In this new order each row has
strictly increasing 2-adic valuations in $[0,5m]$, with adjacent
gaps at least $Ls/2\ge m/(2L^{k+1})$.

Take any $d$ such lengths in increasing order with consecutive
ratios greater than $100kL^{k+1}$. Their transformed rows are
independent. In the determinant expansion the unique product
of least valuation assigns the smallest column index to the
largest row, the next column to the next largest row, and so on.
Indeed, a change at the largest row where two assignments differ
costs at least the gap in that row. All smaller rows together
can change the value by at most $5k$ times the preceding length,
strictly less than the gap. The unique least term cannot cancel.

Consequently, selecting lengths greedily from smallest to largest,
each proper subspace accounts for at most
$O(d\log(100kL^{k+1}))$ dyadic lengths. Combined with §2 this
proves (2).

There is also a direct argument, with its finite counting step
formalized in [Scales.lean](Scales.lean) as `ScaleCount.hyperplane`.
Choose one nonzero integer equation for the changed subspace,
with nonzero coefficients $a_i$ on its support. In any solution
at least two terms must tie for minimum 2-adic valuation. Hence
for some distinct pair $i,j$ the fixed number
$w=|v_2(a_i)-v_2(a_j)|$ lies in
$
                     [m/(2L^{k+1}),5m] .
$
For one pair this covers at most $b$ dyadic lengths whenever
$2^b>10L^{k+1}$. Indeed their exponents must be distinct modulo
$b$. Thus even $d^2 b$ suffices per subspace, which gives the
same exponential order in (2). Lean verifies the tie and this
count given the nonzero coordinate and coefficient factorizations,
the valuation gaps and the common equation. It does not verify
the construction or the Subspace Theorem.

## 4. Applying the uniform count

For $N$ large take $k=\lfloor c_0\log\log N\rfloor$ with a sufficiently
small absolute $c_0>0$ so that (2) costs $O(\sqrt{\log N})$
lengths. Among disjoint dyadic intervals $[m,2m)$ with
$N^{1-\delta/2}\le m\le N/2$, there remain at least
$\delta\log N/4$ nonexceptional lengths for large $N$. We have
$L^{k+2}=N^{o(1)}$, so every shift in (1) is at most $m/L^{k+2}$.
The launch on the interval satisfies $T^m x\le2^{3m/4}$ eventually
and all states are distinct. Cutting before each later letter of
an unequal pair within the interval must give more than $k$
pieces. Hence there are at least $k$ such unequal pairs on each
remaining interval. This proves (1).

This argument also applies to a finite distinct path up to $N$
when the displayed size condition holds on the intervals used.
It does not establish a positive density of switches or a fixed
exponential improvement in the growth rate.

[EF]: https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf
