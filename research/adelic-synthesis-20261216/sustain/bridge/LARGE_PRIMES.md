# A rank bound at every exponential-size prime, including erasures

**PROPOSED theorem.** This extends [Lifting](LIFTING.md) to primes without an arrival or any other designated residue. It combines a one-variable polynomial lift, [Return](../dual/RETURN.md) and [Compression](COMPRESSION.md). The latter uses the classical fixed-dimensional p-adic Subspace Theorem. The rank is allowed to grow.

## 1. The result

Fix $\eta>0$ and let $X\to\infty$ be positive integer launches with
$$
 n=\lceil16\log_2 X\rceil,\qquad x_0=X,\qquad
 2x_{t+1}=3^{u_t}x_t+u_t,\quad u_t=x_t\bmod2,\quad
 x_t\ge X\quad (0\le t\le n).
$$
Use the cube $A_{ijk}=x_{i+j+k}$, $0\le i,j,k<n$. No size bound after date $n$ is needed.

For **every** prime $p$ with $\log p\ge\eta n$, any slice rank $r\ge1$ fit in characteristic $p$ differing on a fraction $\epsilon$ of the cells satisfies, eventually,
$$
          \boxed{\quad r\gg_\eta
                           \min(n^{1/3},\epsilon^{-1/6}).\quad}       \tag{1}
$$
For zero errors omit the second term. All that is needed is that every completely successful Cartesian subarray has slice rank at most $r$ after reduction. Thus the same result holds for rational fits of rank $r$ with congruence only on successful entries and arbitrary denominators elsewhere, by restricting first and using saturated lattices as in [Budget](../../BUDGET.md).

With a rational input of small height at any date of the recurrence recovered below, the power $1/3$ improves to $1/2$. This includes the case of even a single branch discrepancy between two agreements. Section 5 gives the precise statement. No assertion on the number of exponential-size prime factors of a trajectory is used.

## 2. Lifting a full modular recurrence without an assigned value

Let $y$ be a two-sided sequence over $\mathbb F_p$ of minimal recurrence order $d\ge1$ with invertible shift. Assume
$$
                 (2y_{t+1}-y_t)(2y_{t+1}-3y_t-1)=0
                                                        \quad(t\in\mathbb Z).
$$
For $\log p>C(d+1)^3$ with an absolute $C$, it is the reduction of an algebraic two-sided recurrence $Z$ of order $d$ satisfying the same branch equation. Here reduction means a homomorphism to $\mathbb F_p$ on a subring of a number field containing all the terms and $1/2$.

Choose bits $w_t$ giving the modular branches on $0\le t<M=4(d+1)^2$. Run these branches symbolically from one indeterminate $U$,
$$
                    z_t(U)=(3^{q_t} U+C_t)/2^t .
$$
For $d\le b\le M-d$ let $F_b(U)$ be the determinant of the $(d+1)$-square with rows $0,\ldots,d-1,b$, columns $0,\ldots,d$, and entries $z_{i+s}(U)$, multiplying each row $i$ by $2^{i+d}$ to clear denominators. Every polynomial has degree at most $D=d+1$ and coefficient log height $O(D^2)$. Indeed the coefficient sum norm of a product is at most the product of the norms, and the sum of the row indices is $O(d^2+M)$ because only one row is late. Each $F_b$ vanishes at $\bar U=y_0$ modulo $p$. The first $d$ rows on either the first $d$ or the last $d$ columns have determinants nonzero there by [Lifting §2](LIFTING.md).

We claim that the polynomials have a common algebraic zero $\theta$ with a ring map $\mathbb Z[\theta]\to\mathbb F_p$ sending $\theta$ to $\bar U$. If all the polynomials are identically zero take any integer lift. Otherwise let $g$ be their primitive gcd over the rationals. The rational span of the coefficient rows of
$$
                U^iF_b \qquad (0\le i\le D)
$$
contains $g$. Indeed in a Bézout expression for $g$, reduce all multiplier polynomials except the first modulo a chosen nonconstant first polynomial. The multiplier of that first polynomial then has degree at most $D$ by comparing degrees. If one polynomial is a nonzero constant the claim about the span is immediate.

All rows have degrees at most $2D$ and are multiples of $g$. Choose a row basis of size $m\le2D+1$. On keeping only coefficients in degrees above $\deg g$ this basis matrix has rank $m-1$, since the subspace of lower-degree multiples is exactly the line of $g$. Use $m-1$ independent columns there and form the alternating-cofactor combination of the original rows. It is a nonzero integral polynomial $H$ proportional to $g$, of coefficient log height $O(D^3)$ by determinant expansion. This includes $m=1$ with the empty minor equal to one. The polynomial $H$ still vanishes at $\bar U$ modulo $p$ but is nonzero as a polynomial there. The scalar in $H=cg$ is an integer by primitivity, so $g(\bar U)=0$ modulo $p$.

Choose an irreducible primitive factor $h$ of $g$ which vanishes at $\bar U$ modulo $p$, and take any complex root $\theta$ of $h$. Gauss's lemma identifies $\mathbb Z[\theta]$ with $\mathbb Z[U]/(h)$ even if $h$ is not monic. This proves the claim. The map extends upon inverting two and the two initial determinants, since their images are units.

The first $d$ rows now determine a monic recurrence over this localized ring with unit constant term. The $F_b(\theta)$ give its validity on all available rows. Extend it in both directions. Its reduction is $y$, and the symmetric-square argument of [Lifting §4](LIFTING.md) gives the branch equation globally over the number field. The same proof gives a periodic branch choice for $Z$ and a rational periodic reference $b$ satisfying
$$
                         h(b_t)\le d\log6                       \tag{2}
$$
at every phase. In this application the initial recurrence need not be rational. The periodic reference is rational because each phase is the fixed point of a rational affine map. Its shift rank over $\mathbb Q$ is at most $d$ by equality of the ranks of a rational matrix over $\mathbb Q$ and over the extension field. This verifies the rationality step in [Lifting §4](LIFTING.md).

**If an input is available.** Suppose some $y_s$ is the reduction of a rational of logarithmic height $B$, with denominator prime to $p$. Center the forward window at $s$ and substitute that input directly. The determinants $F_b$ at this rational have numerator log height $O(D^2+DB)$ by the same coefficient bound, so the lift follows already for
$$
                        \log p>C(D^2+DB).                       \tag{3}
$$
No elimination or number field is needed. If $d=0$ the zero sequence itself lifts and has constant reference zero.

## 3. From a fit to the actual branch word

Assume $r\le\kappa n^{1/3}$ and $\epsilon\le c r^{-6}$ with sufficiently small constants depending on $\eta$. By [Rigidity §§2–3](../../RIGIDITY.md) over $\mathbb F_p$, a two-sided recurrence $y$ of order $d\le r$ agrees with $x_t\bmod p$ on
$$
        I=[s,e]=[\lceil n/8\rceil,\lfloor3n/4\rfloor]
$$
except at $E\le C_0 r^4\epsilon n$ dates, with $C_0$ absolute. The recurrence can be taken over the base field. In Rigidity the initial kernel for the successful columns and its normalized states are over that field. Extension to an infinite field is used only to choose a separating scalar functional, and the final normalized state can be chosen among the original states. For small $c$, large $n$ and $r\ll\sqrt n$ the agreements contain at least $(r+1)(r+2)/2+1$ consecutive dates by dividing at the exceptions. The quadratic branch expression therefore vanishes identically on $y$ by invertible shift and its dimension bound. Apply §2, using $\kappa$ small. Take the periodic branch choice on its lift. The same bits give a valid branch choice on $y$ by reduction.

Between its first and last agreements with $x$, consider every split of these two branch words from a common residue. Include differing bits with identical next residue as a one-step split and return. Each first return takes $m\le E+1$ steps. All differing bits are covered by such intervals. Partition $I$ into $O_\eta(1)$ intervals each of length at most $\eta n/(10\log 3)$, up to rounding. For any two split starts in the same interval at distance $h$, with first return lengths $m,m'$, we have $h\ge m$ and
$$
                          p>3^{m+h+m'+2}
$$
by taking $c$ small enough. [Return §3](../dual/RETURN.md) gives $m'\ge2^{h-1}$. Thus all split starts in one interval lie within $1+\log_2(E+1)$ of its first start. Their entire return intervals are covered by a single interval of length $E+2+\log_2(E+1)$. Discard also the dates before the first and after the last agreements, at most $E$ in total.

Consequently the actual departures in $[s,e)$ are partitioned into $K=O_\eta(1)$ pieces with total reference height
$$
                 L\ll_\eta r+E+\log(n+1).                       \tag{4}
$$
Use (2) on the regular intervals, and the unrestricted reference $0\mapsto C/2^m$ on each exceptional interval of length $m$. Intersect and merge intervals as needed. The selected periodic bits need not have a short period.

## 4. The initial cost on an interior interval

For completeness the use of [Compression](COMPRESSION.md) on this interior is justified directly. Restart at $x_s$, set $N=e-s$ and use $R'_t=2^t/3^{\sum_{i=s}^{s+t-1}u_i}$. Then
$$
  \max_{t\le N}\frac{R'_t}{x_s}\le e^{n/(3X)}/X,\qquad
  N\log2-\log x_s\ge(7/16)n\log2-O(1),
$$
since $x_s\le2^s X$. For a bounded number of pieces (6) of Compression yields integer coefficients with $D\le e^L$, $|b_j|\le 2e^L$ and the required binary divisibility. The dichotomy (4) of Compression applies as stated to these integers. Its proof needs only $\log x_s=O(N)$, the bounds on the coefficients, and the two- and three-power form of $R'_t$. If $(K+1)L\le n(\log2)/40$, the first alternative fails by the first displayed estimate and $\log X\ge(n-1)(\log2)/16$. The second fails by the second estimate, taking a sufficiently small fixed tolerance in that dichotomy. Hence $L\gg_\eta n$. This contradicts (4) for sufficiently small $c$ since $E\le C_0 c n/r^2$. This proves (1).

## 5. A stronger alternative for ranks through square-root size

Run the same proof with $r\le\kappa\sqrt n$, $\epsilon\le c r^{-6}$ and constants chosen sufficiently small depending on $\eta$. The only issue is the lift. If at some date $y_t$ has a rational representative of log height $B\le c_1 n/(r+1)$ for sufficiently small $c_1=c_1(\eta)>0$, then (3) applies and gives the same contradiction. In particular no split between the first and last agreements is possible, **even for any prior choice of valid modular bits on $y$**. Indeed its return of length $m\le E+1$ gives
$$
                (3^a-3^b)y_t\equiv D-C\pmod p
$$
with $D-C$ odd by [Return §1](../dual/RETURN.md). The numerator is nonzero and both sides' integer coefficients have magnitude at most $3^m<p$. Thus $3^a-3^b$ is nonzero and invertible modulo $p$, and the displayed equation supplies a representative of height $\le m\log3$. This satisfies (3) since $(r+1)(E+1)\le O(c n+r+1)$.

It follows that throughout the interval from first through last agreement the residues agree exactly and all corresponding departures have the same branches. A prime divisor of any state there forces the same contradiction with $B=0$. Thus an approximate fit in this larger rank range can survive only if its reconstructed interior is exact and has no small rational input. This does not exclude such interiors for ranks beyond (1).

## Remaining issue

The theorem supplies lower bounds for each sufficiently large prime, without summing its divisibility with any others. It does not force low rank, show the existence of these primes, or handle precision concentrated in powers of a smaller prime. The fixed number of exceptional intervals in §3 is used in a fixed-dimensional Subspace Theorem.
