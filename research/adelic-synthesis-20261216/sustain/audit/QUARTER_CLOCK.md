# Averaging the carry estimate over scales

**PROPOSED extension.** The comparison is PR #244 at
`acbe78c7c8753de832e02fcc4cdd663272e34bc8`. All linked source notes
are in `research/adelic-synthesis-20261216/sustain/audit/` at that commit.
The argument below is a separate proposal. It gives no exclusion of
an escaping positive trajectory or of a nontrivial cycle.

With independent positive gaps of law $p(1-p)^{a-1}$, the Haar
equivalence and logarithmic average of [Carry](CARRY.md) extend to
$1/4\le p\le6/11$. In particular the conclusions of
[Every row](EVERY_ROW.md) extend down to ratio $1/4$, with the lower
bound also valid at $6/11$. Section 4 gives a uniform lower exponent for unit cylinders.
The full inverse counts of [Envelope](ENVELOPE.md) then satisfy, uniformly
at its allowed endpoints, the following two formulas in the added ranges.
Use base-two logs, $L=\log_2 3$, $\kappa=L-1$ and $s_0=\log_2(4/3)$.

$$
\begin{aligned}
 \log_2 a_{n,k}(z)
    &=(n+k)h_2\!\left(\frac n{n+k}\right)-Ln+o(n)
       &&(2n\le k\le 3n),\\
 \log_2 h_n(z;s)
    &=n\log_2\!\left(\frac{3^{s-1}}{2^s-1}\right)+o(n)
       &&(s_0\le s\le\kappa).
\end{aligned}                                                     \tag{Q1}
$$

Here $h_2$ denotes binary entropy. The ordinary odd map
$Sx=(3x+1)/2^{v_2(3x+1)}$ uses a positive odd endpoint $z$ prime
to three. The primitive map $F$ of [Tower](TOWER.md) uses any
$z\in\mathcal A$, including multiples of three. In either case
$a_{n,k}$ counts histories with $n$ departures and total digit
sum $n+k$, and $h_n(z;s)=\sum_{k\ge0}a_{n,k}(z)((3/2)^n2^{-k})^s$.
For $S$ one may further require the counted launches to be in
$\mathcal A$ and prime to three. No bound on the growth of $z$ is used.

## 1. An integral criterion for summable carry bias

Write $m=1/p$ and $H=m\log_2 m-(m-1)\log_2(m-1)$. With $A_j$
the sum of the first $j$ gaps, put
$Y_r=\sum_{j=1}^r3^{j-1}2^{-A_j}$ and $\mu=\mathcal L(Y_\infty)$
in $\mathbb Z_3$. For a trit law $P$ let $J_j(P)$ be the mean square
modulus of the conditional expectation of $\exp(2\pi i Z[j]/3)$
given $Z\bmod 3^{j-1}$, where $Z\sim P$ and $Z[1]$ is the units trit.
Set $J_j=J_j(\mu)$ and
$K_{r,s}=\mathbb E J_{r+s}(\mathcal L(Y_r\mid A_r))$.

We use [Carry §§1–2](CARRY.md), specifically (3) and (4). For
positive integers $r,s$ and fixed $c>m/L>1$ they give

$$
 0\le J_{r+s}\le K_{r,s}J_s\le J_s,\qquad
 \frac1r\sum_{s=1}^{\lfloor(c-1)r\rfloor}K_{r,s}
 \le \frac34\big((c-1)L-(H-L)\big)+o(1).                         \tag{Q2}
$$

Those steps require no lower bound $p\ge1/3$. Conditional on $A_r$,
the independent tail in $Y_\infty=Y_r+3^r2^{-A_r}Y'_\infty$ gives
the first inequality by revealing the carry. For the second, the
word entropy is $rH$ and $H_{\rm Sh}(A_r)=O(\log r)$. The first
$\lfloor cr\rfloor$ trits of $Y_r$ and $A_r$ recover the integer
$2^{A_r}Y_r$ with probability tending to one by the strong law,
since $m>L$ gives real convergence of the sum. Its successive
binary orders recover the gaps. On the exceptional event the entropy
cost is $o(r)$ by $\mathbb E A_r^2=O(r^2)$ and at most $2^{A_r}$
words at a given total. Bound the first $r$ trit entropies by $L$
each and the rest by Carry (2), conditionally on $A_r$. This gives
(Q2).

For any $\gamma>1$ the following strict inequality suffices for
$J_j=O(j^{-\gamma})$.

$$
 H-L>(c-1)L-\frac43\int_0^{c-1}
                  \left(\frac{x}{1+x}\right)^\gamma dx .          \tag{Q3}
$$

To prove this, suppose $j^\gamma J_j$ is unbounded. The first
part of (Q2) implies monotonicity, so every $J_j$ is positive.
Choose integers $N\to\infty$ with $J_N\ge N^{-\gamma}$. Set
$J_0=1$, $J(t)=J_{\lfloor t\rfloor}$ and $K_{r,0}=1$. For real
$u\ge1$ and $0<x<c-1$,

$$
 K_{\lfloor u\rfloor,\lfloor xu\rfloor}
 \ge \frac{J((1+x)u)}{J(xu)}.
$$

Indeed the two integer indices sum to at most $\lfloor(1+x)u\rfloor$.
When $\lfloor xu\rfloor=0$ the assertion follows from $J\le1$.

Let $R=N/c>1$ and let $B_N(x)$ be the average of the left side
on $1\le u\le R$ with probability measure $du/(u\ln R)$.
The natural logarithm of the ratio has integral

$$
\begin{aligned}
 \int_1^R\ln\frac{J((1+x)u)}{J(xu)}\,\frac{du}{u}
  &=\int_{xR}^{(1+x)R}\ln J(v)\,\frac{dv}{v}
      -\int_x^{1+x}\ln J(v)\,\frac{dv}{v}\\
  &\ge \ln J_N\,\ln\frac{1+x}{x}.
\end{aligned}
$$

The upper interval ends at or before $N$ and the subtracted
integral is nonpositive. Jensen's inequality and
$\ln N/\ln R\to1$ give
$\liminf_N B_N(x)\ge(x/(1+x))^\gamma$ for each fixed $x$.

For the upper bound put $r=\lfloor u\rfloor$. Each value of
$\lfloor xu\rfloor$ occurs on a set of $x$ of length at most
$1/u$. The zero index and all indices above $\lfloor(c-1)r\rfloor$
contribute $O_c(1/r)$ in total. Thus

$$
 \int_0^{c-1} K_{\lfloor u\rfloor,\lfloor xu\rfloor}\,dx
 \le \frac1r\sum_{s=1}^{\lfloor(c-1)r\rfloor}K_{r,s}+O_c(1/r).
$$

Average over $u$, use (Q2) and apply Fatou's lemma to the
nonnegative $B_N$. This yields

$$
 \int_0^{c-1}\left(\frac{x}{1+x}\right)^\gamma dx
 \le \liminf_N\int_0^{c-1} B_N(x)\,dx
 \le \frac34\big((c-1)L-(H-L)\big),
$$

contradicting (Q3). In averaging the $o(1)$ term of (Q2), every
fixed bounded initial interval has mass tending to zero. There
is no uniform convergence assumption near $x=0$.

## 2. The parameter range and the Haar conclusion

At $\gamma=1$ and $c=m/L$, the margin in (Q3) is

$$
 f(m)=H-m+\frac43\left(\frac mL-1-\ln\frac mL\right).
$$

It is strictly concave for $m>1$ because
$f''(m)=-1/(m(m-1)\ln2)+4/(3m^2)<0$. Both endpoints of
$[11/6,4]$ give strict positivity.

* At $m=11/6$ the bound
  $\int_0^{c-1}x/(1+x)\,dx\ge(c-1)^2/(2c)$ gives
  $f(m)\ge H-m+2(m-L)^2/(3mL)>3/1000$.
  Use $H=(11\log_2 11-5\log_2 5)/6-1-L$ with
  $\log_2 11>3.45943$, $\log_2 5<2.32194$ and $L<1.58497$.
  These rational bounds follow by taking integer powers.
* At $m=4$, $H=8-3L$ and $4/L-1>3/2$. The trapezoidal sum
  on $[0,3/2]$ with step $1/4$ bounds the integral from below
  by concavity of $x/(1+x)$. It equals
  $(\sum_{j=1}^5 j/(4+j)+3/10)/4=73/126$.
  Thus $f(4)\ge4-3L+(4/3)(73/126)>0$ using $L<1.585$.

For each such $m$, continuity permits $c>m/L$ and $\gamma>1$
in (Q3). Therefore $\sum_j J_j<\infty$. By the upper entropy
deficit bound of Carry (2), the relative entropies of the trit
restrictions of $\mu$ against uniform measure are bounded. The
density martingale is uniformly integrable and gives absolute
continuity with respect to Haar measure. On the units its density
is positive almost everywhere
by [Carry §4](CARRY.md). Indeed all six initial exponents have
positive probability, and their uniformly weighted forward maps
preserve unit Haar measure and forget any initial state through
$j$ trits after $j$ steps. The positive-density set is forward
invariant up to null sets, so normalized Haar measure on that
set is stationary and must be unit Haar measure.

For either first-trit unit class, almost everywhere the scaled
cylinder masses converge to a finite positive value. Since from
each unit some gap at most six leads to a unit, every depth-$b$
unit cylinder has mass at least $(p(1-p)^5)^b$. Dominated
convergence gives the logarithmic average $-Lb+o(b)$ of Carry (6).

## 3. Exact clocks at every endpoint

The finite policy proof in [Policy §§1–3](POLICY.md) is independent
of $p$. In §§4–5 its use of $p$ requires the logarithmic average,
a geometric law with positive weights and a finite exponential
moment, and the affine dependence of negative log word weights
on total gap. These hold throughout the enlarged interval.
In detail, for a block of $b$ inverse steps the legal weight
$Z_b$ is within fixed positive factors of the depth-$(b+1)$
cylinder mass, since the remaining unit digit has either of two
positive probabilities. The two-sided tilt in Policy (5) gives
mean total $mb+o(b)$ from either conditional Haar law. The mean
conditional entropy is $(H-L)b+o(b)$ by Policy (6). Truncation
at fixed $b$ retains all edges through six. The stationary
one-step construction and uniform convergence from every unit
therefore give both policy conclusions with this $p$.
Here $H>L$ since $H$ increases with $m$ and $H(11/6)>L$.

For $n/t\to p\in[1/4,6/11)$ choose a fixed $p'>p$ below $6/11$
and $0<\epsilon<(1/p-1/p')/10$. Apply the policy at $p'$.
In reverse order use one legal gap in $[3\epsilon n,3\epsilon n+6]$,
then $n-4$ policy gaps, then the three adjusting gaps of
[Every row §1](EVERY_ROW.md). On a set of probability at least
$1/2$ the policy prefixes are within $\epsilon n$ of their predicted
totals and every selected policy word has probability at most
$2^{-(H'-L-\epsilon)(n-4)}$, where $H'=h_2(p')/p'$. The remaining
total is at least $(1/p-1/p'-4\epsilon)n+o(n)$, eventually at
least 39. Since $1/p'>L$, the initial surplus keeps every
nonempty reverse prefix at positive deficit. This gives a final
record of the forward deficit, with a primitive unit launch.
The size restriction of Every row §2 persists because every
reverse gap boundary has deficit at least $2\epsilon n-O(1)$.

Let $\epsilon\downarrow0$ and then $p'\downarrow p$ after taking
the lower limit in $n$. The log count is at least
$t h_2(n/t)-Ln-o(t)$ uniformly on $[1/4,1/2]$ by subsequence
compactness. [Ladder (1)](LADDER.md) supplies the matching
record upper bound on its full range $0\le n/t\le1/2$.
For $F$, use endpoint $z$ if it is a unit and $W_1(z)=2z+1$
otherwise, reducing $t$ by one in the latter case. Tower (3)
takes the primitive launches to the desired $F$ histories at
the exact clock. This step gives a lower bound without a record
requirement on the $F$ clock.

## 4. Endpoint and cylinder consequences

**The ratio $6/11$ is allowed in the lower bound.** At $m=11/6$
the inequalities $f(m)>0$, $H(m)>L$ and $m>L$ are all strict.
By continuity these persist on a short interval immediately below
$11/6$. Sections 1–2 and the policy construction apply there too.
Thus for $n/t\to6/11$ we may take $p'>6/11$ arbitrarily close
to $6/11$ in §3. The same limit in $\epsilon$ and $p'$ gives the
record lower bound for every unit and the primitive lower bound
for every trit target. No matching upper estimate for ratios above
$1/2$ is asserted.

**The smallest unit cylinder has the Haar exponent.** Write
$\mu_{p,n}(z)$ for the mass at $z\bmod 3^n$ of the geometric
trit law with parameter $p$. Then

$$
 \log_2 \min_{3\nmid z}\mu_{p,n}(z)=-Ln+o(n)
                \qquad(1/4\le p\le6/11).                         \tag{Q4}
$$

The error is uniform in $p$. Further, uniformly in $p$ and the
supplied unit $z$,

$$
 \log_2\mu_{p,n}(z)=-Ln+o(n)
                \qquad(1/4\le p\le1/3).                          \tag{Q5}
$$

To prove the lower estimate, take any sequence $p_n\to p$ in
the interval of (Q4) and any supplied unit $z_n$ at each depth.
Use the policy at the fixed limit $p$ with tolerance $\epsilon>0$
and no adjusting gaps. For all large $n$ we have at least
$2^{(H-L-\epsilon)n}/2$ different legal gap words from $z_n$,
each with total $T$ satisfying $|T-mn|\le\epsilon n$. Legality of
all divisions implies that the first $n$ gaps of each such word
specify precisely the given trit row. Indeed iterating the inverse
rule gives $z_n\equiv Y_n\pmod{3^n}$, independently of the remaining
gaps. The events specifying these first $n$ gaps are disjoint.

Under the independent geometric law of parameter $p_n$ each
event has log mass
$$
 n\log_2 p_n+(T-n)\log_2(1-p_n)
      \ge -nH-O(\epsilon n)-o(n)
$$
because $H=-\log_2 p-(m-1)\log_2(1-p)$ and $p_n$ stays in a
compact subinterval of $(0,1)$. Summing and letting
$\epsilon\downarrow0$ proves the lower bound along every such
sequence. Subsequence compactness gives uniformity. For (Q4) the
opposite inequality follows by averaging over the $2\cdot3^{n-1}$
units, which carry all the mass. For (Q5), use
$\mu_{p,n}(z)=p^n A_n(z,1-p)$ in the notation of
[Rényi (10)](RENYI.md). Its upper exponent is $-L$ for
$p\le1/3$. Convergence of $n^{-1}\log_2\sup_z A_n(z,t)$ is
uniform for $2/3\le t\le3/4$ by monotonicity in $t$ and continuity
of the limit. This proves (Q5) without any assertion of a
constant-factor comparison with Haar measure at each point.

## 5. Full rows and the two maxima in Envelope

For $2n\le k\le3n$ the lower count of §3 applies at $t=n+k$.
The upper bound for the largest entry in either table follows
from [Sharp excess (1)](SHARP_EXCESS.md) since $n\le k/2$ and
$k\asymp n$. This proves the first line of (Q1). In the maximum
of Envelope (1), each permitted term is at most
$\Phi(n-j,k)\le\Phi(n,k)$ by monotonicity in the excess and
$\partial_r\Phi(r,k)=-\log_2(r/(r+k))-L\ge0$ for $0<r\le n$.
Thus $j=0$ attains the maximum.

For $s_0\le s\le\kappa$ put $p=1-2^{-s}\in[1/4,1/3]$.
Take an integer $t$ nearest to $n/p$ and weight the lower count
at this clock by $(3^n/2^t)^s$. Using
$h_2(p)-s=-p\log_2(2^s-1)$ gives the claimed lower exponent.
The upper exponent follows from [Rényi (10)](RENYI.md) at
$2^{-s}\ge2/3$, multiplied by $(3/2)^{ns}$, using Tower (5)
for $F$. These bounds are uniform in $s$ on the closed interval.
For the upper bound, the normalized log of the largest row sum
after removing $(3/2)^{ns}$ is decreasing in $s$ and its limit
is continuous, so a fixed fine grid suffices. For the lower
bound use the ratio-limit form of §3 and compactness.

Finally $D_j\le(3/2)^j$ and
$\lambda_s=3^{s-1}/(2^s-1)\ge(3/2)^s$ on this interval.
Hence $j=0$ also attains the maximum in Envelope (2).
Together with the original two proposed formulas these arguments
give the ranges $n\le k\le3n$ and $s_0\le s\le1$.
The added ranges have no leading exponential dependence on the
endpoint. They do not control merge dates of small launches on
a hypothetical escaping ray, or the order-two moving mass.
