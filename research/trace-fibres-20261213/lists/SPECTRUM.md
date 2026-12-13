# The entire large spectrum under the growth barrier

**PROPOSED written theorem.** We adapt the reverse-pair
argument of [PR 237, TERMINAL §3][T]. Three changes matter.
There are now two persistent end effects. The growth barrier
can forbid swaps. Finally the varying grade at an interior
cut destroys every other resonance by [INTERIOR](INTERIOR.md).
The classification itself uses no Diophantine theorem.

## 1. Classification

Use [BALLOT](BALLOT.md) and take $P_{n,k}$ uniform on
the passing words with $Q_n=k,\ 0\le y=k-pn\le A$
for any fixed A. Put
$$
      F_{n,k}(a)=\mathbb E_{n,k} e(-aX/2^n),\qquad
      e(t)=\exp(2\pi i t).
$$
For **every** $\epsilon>0$ there is a finite set of pairs
$$
          r\in\mathbb Z[1/3],\qquad b\in\mathbb Z[1/2]/\mathbb Z
$$
depending only on $\epsilon,A$ such that for all large n,
$$
 \boxed{\displaystyle |F_{n,k}(a)|\ge\epsilon
     \quad\Longrightarrow\quad
       a\equiv r3^k+b2^n\pmod {2^n}
                      \quad\text{for a pair on the list}.}         \tag{1}
$$
The frequency a can be even. The same holds for the uniform
law $P_n$ over **all** passing words with $3^{\lceil pn\rceil}$
in place of $3^k$, by truncating $k-\lceil pn\rceil$ using
BALLOT (2) and (6) and absorbing finitely many powers into r.
For fixed different pairs the residues in (1) become distinct
by taking binary valuations.

We give the coefficients on this list, including their endpoint
dependence. Put $\rho_y=2^{\gamma y}=3^k/2^n$.
Use $X_\infty,R$ for the input and inverse real correction
of [DENSITY](DENSITY.md) under $P_\infty$. Independently, start
the reversed walk with heights $Y_i=y+pi-A_i$ at y, where
$A_i=\sum_{j<i}f_j$ for reverse bits $f_j$. Use the Doob law
$\check P_y$ giving the iid Bernoulli-p probability of each
length-i word multiplied by
$$
        1_{\min_{0\le j\le i}Y_j\ge0} V^+(Y_i)/V^+(y).
$$
This is the sign-reversed form of [LEVELS](LEVELS.md) §1,
in units of S. Form two versions of the same series,
$$
          W,\ Z=\sum_{i\ge0} f_i 3^{A_i}/2^{i+1}
                      \quad\text{in }\mathbb R,\ \mathbb Z_3
                      \text{ respectively}.
$$
Write $\{z\}_3$ for the negative powers of three in a ternary
expansion, interpreted modulo one. For fixed r,b,
$$
 \boxed{\displaystyle
 F_{n,k}(r3^k+b2^n)=
     \mathbb E_\infty e(r\rho_y R-b X_\infty)
       \,\check{\mathbb E}_y e(r W-\{r Z\}_3)+o_A(1).}           \tag{2}
$$
Use the representative modulo the denominator when evaluating
$b X_\infty$. In particular it would in general be wrong to
drop a bounded number of high bits of the **frequency**.

## 2. Reading both ends

Write $2^n T^n x=3^k x+C$. For the parity word in question
$$
      C/2^n=\rho_y R_n=\sum_{i<n}f_i3^{A_i}/2^{i+1}
$$
where $f_i=e_{n-1-i}$ on the right. For $r\in\mathbb Z[1/3]$
the phase associated to $r3^k$ is
$e(r C/2^n-\{r C/2^n\}_3)$. Indeed $T^n X$ is integral
and differs from $C/2^n$ by a multiple of $3^k$ in the trits.

At any fixed two end lengths, the joint law is within $o_A(1)$
in TV of the indicated product in (2). This follows by dividing
the middle killed kernel by $K_n(0,y)$ using BALLOT (3).
It retains the actual y even near jumps of the renewal function.
The expected absolute real contribution from dates at distance
at least L from both ends is $O_A(L^{-1/2})$ by inserting
$2^{-\gamma S_i}$ in the two-kernel estimate of INTERIOR §2.
The analogous tail estimates for R and W follow by a single
killed kernel and $V^\pm(u)\ll1+u$. In the reversed law the
probability $A_L$ is below a fixed threshold tends uniformly
to zero, by the iid binomial tail times $O_A(1+L)$. This also
proves ternary convergence and justifies ignoring the ternary
part beyond L, first for fixed large L then in the limit.
These observations prove (2).

## 3. A large coefficient determines the lower digits

Suppose a sequence of coefficients stays above $\epsilon$ in
modulus, with $n\to\infty$. Pass to a subsequence where
$$
                 a3^{-k}\longrightarrow r\quad\text{in }\mathbb Z_2
$$
and where the reversed tapes converge on cylinders. Such a
limit may retain a one-sided convention at a jump of $V^+$.
We need only two properties, both uniform by §2. The limiting
tape is eventually at height above 2 almost surely, by summing
the $O_A((1+i)^{-3/2})$ bounds for visits to any bounded
height, with y taken along a further convergent subsequence.
At any sufficiently high pair start (say limiting height
above 2) the conditional probability of a mixed pair is bounded
below. Indeed either mixed order is legal and the combined
probability under $\check P_y$ is at least $2p(1-p)$ by
$2p-1>0$ and monotonicity of $V^+$. The bounds pass to limits
on each fixed positive-mass prefix.

Group reverse bits in successive pairs indexed by $t\ge0$.
Their start counts $A_{2t}$ are determined by the earlier
counts. Call the pair marked if
$$
    \left\|\frac{[a3^{-k}3^{A_{2t}}]_{2^{2t+2}}}{2^{2t+2}}\right\|
                                    > 1/32
$$
where the norm is distance to zero modulo one. Exchanging the
two bits of a mixed pair changes the intercept phase by the
displayed argument up to sign. Given the counts of any fixed
initial collection of pairs and the remaining bits, legal
orders across pairs are independent and uniform. Legality
within a pair depends only on the height at its start and
its own order. Both mixed orders are legal for height above 2.

Consequently the coefficient modulus is bounded by the
expectation of $\cos(\pi/32)^U$ where U counts marked mixed
pairs among this collection with both orders legal. For
passing to a limit one may restrict the count further to
$t$ with $2pt-A_{2t}>2$, which is decided without y and
holds eventually. At fixed horizon the marks stabilize as
functions of the count with r in place of $a3^{-k}$. Let the
horizon tend to infinity. With positive probability there
are only finitely many marked mixed pairs. On this event
almost surely only finitely many starts are marked, since
the marking is predictable and each sufficiently high marked
start has a uniformly positive conditional chance of mixing.
Equivalently, apply the conditional failure bound successively
at the marked starts above the threshold.

Choose one such path and write $u_t$ for the signed centered
representative of $r3^{A_{2t}}$ modulo $2^{2t+2}$. Eventually
$$
               u_{t+1}=3^{A_{2t+2}-A_{2t}}u_t
$$
as integers. The difference is divisible by $2^{2t+2}$ and
its size is at most $(4+9)2^{2t+2}/32$. Thus $u_t/3^{A_{2t}}$
is eventually constant, and its binary limit is r. In
particular $r\in\mathbb Z[1/3]$, allowing zero.

## 4. A moving discrepancy is impossible

If the residue differs from $r3^k$, put
$l=v_2(a-r3^k)<n$, so $l\to\infty$. If $m=n-l$ tends
to infinity as well, the extra factor in the coefficient is
$$
             e(-uX/2^m),\qquad u=(a-r3^k)/2^l\quad\text{odd}.
$$
By §2, the factor for $r3^k$ can be approximated in mean
by a bounded function of a fixed number of bits at each
end, to any fixed accuracy. Both ends are measurable for
the conditioning in INTERIOR (2) once $m,l$ are large.
That estimate makes the resulting mixed mean tend to zero.
Hence m stays bounded, giving $b=u/2^m$ modulo one from a
finite set. Passing to a subsequence makes it fixed. This
proves (1) by contradiction against any increasing exhaustion
of the countable pairs by finite lists.

## 5. Ordinary scale

For each fixed $0<\delta<1$,
$$
       \sup_{1\le |a|\le 2^{(1-\delta)n}}|F_{n,k}(a)|=o_A(1).
                                                                    \tag{3}
$$
The same holds with $P_n$. Indeed any exception would yield a
fixed r,b and, after passing to a subsequence,
$a=r3^k+b'2^n$ for fixed rational $b'$ lifting b. The bounded
ratio $3^k/2^n$ allows only finitely many lifts. Neither term can
vanish. Apply the rational Subspace Theorem at $\infty,2,3$
as in [RATIOS](../angle/RATIOS.md) to $(3^k,2^n)$, with
$(rX+b'Y,Y)$ at infinity and the coordinates at the other
places. The product is $O_A(2^{-\delta n})$ and the primitive
height is comparable to $2^n$. The resulting finite list of
lines is impossible since the ratios are all distinct.

Thus for any such integer multipliers a the fractional part
of $aX/2^n$ tends to uniform, by the fixed-harmonic criterion
and reducing $\delta$ slightly. This statement includes the
actual leading binary digits. It supplies no bound for a
window of bounded **unscaled** length.

[T]: https://github.com/GettysburgResearch/collatz/blob/efcae98dabea40e84f4e789d51dfd77a0c828f80/research/delayed-parity-20261212/trace/TERMINAL.md
