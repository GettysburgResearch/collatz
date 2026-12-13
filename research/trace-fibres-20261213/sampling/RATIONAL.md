# The same obstruction at every fixed mixed rational shift

**PROPOSED written theorem.** In the notation of [SHIFT](SHIFT.md),
let $B_a(J)=\sum_{j=1}^J D_j(a)$, with $B_a(0)=0$.
Write $B(J)=B_0(J)$ and $d_j=D_j(0)$ as in
[TORSION](TORSION.md). The inputs are the real and diagonal
density properties there.

For every $a\in\mathbb Z[1/6]$ the accumulation sets of
$B_a(J)/J$ and $B(J)/J$ are the same. The statement remains
true for arbitrary varying $a=a_J$ with denominators dividing
$2^b3^d$ provided
$$
                       b=o(J),\qquad 3^d=o(J).                   \tag{1}
$$
In particular universal convergence is equivalent to the
vanishing of the uncorrected critical cell discrepancy
of SHIFT (2) at **any one fixed** such shift. The denominator
condition here concerns pointwise values, with no average
in a.

## 1. Two identities at powers of three

Set $Q=3^d$ with $d\ge1$, $\phi=2\cdot3^{d-1}$ and use
all integer a modulo Q coprime to three. Write $U_d(J)$
for the mean of $B_{a/Q}(J)$ over these units. We have
$$
                |B_{a/Q}(J)-U_d(J)|\le Q/3.                      \tag{2}
$$
In fact for $p>0$ odd and prime to three, let $L_J(p/Q)$
be the elapsed time through J odd transitions of the
positive rational $p/Q$ with binary parity. Then
$$
 B_{a/Q}(J)=
    \sum_{p} f(p/Q)\,
      \#\{1\le h\le L_J(p/Q):2^ha\equiv p\pmod Q\}.               \tag{3}
$$
In (4) of ASYMMETRY use $p=Qz+2^h a$. It is odd and the
displayed congruence is exactly the integral restriction.
The first h parities from z and $p/Q$ coincide. The powers
of two run through all trit units in each interval of
$\phi$ consecutive h, by the primitive root property at
powers of three. The count in (3) differs from its average
$L_J(p/Q)/\phi$ by at most one. By
[PR 229 DIAGONAL (4)][I] the sum of $f(p/Q)$ over this
set of p is $Q/2-(Q/3)/2=Q/3$. This proves (2).

For $m\ge0$ put
$$
             G_m=3^{-m}\sum_{y\ge1} f(y/3^m).
$$
These quantities are bounded and tend to one by Riemann
sums. Averaging over **all** trits gives
$$
  V_d(J):=3^{-d}\sum_{a\bmod 3^d} B_{a/3^d}(J)
       = B((J-d)_+)+\sum_{m=(d-J)_+}^{d-1}G_m.                   \tag{4}
$$
Indeed, with $D_0(s)=\sum_{x\in\mathbb Z}f(x+s)$, we have
$$
          \tfrac13\sum_{i=0}^2 D_j((s+i)/3)=D_{j-1}(s)
                   \qquad(j\ge1).
$$
This is trit projection of the stationary observation. It
holds pointwise by the density expansion, or by the
almost-everywhere identity and left continuity. To check
left continuity at fixed j one can first expand the outer
j geometric gaps at fixed real endpoint and drop the
ternary restrictions for a bound. The unrestricted series
sums to $3^j f$ by the stationary equation. Each finite
term is left continuous, hence the nonnegative tail is
uniformly small in a sufficiently short left neighborhood
of any fixed point, by subtraction. The outer sum over
integer translates is then locally uniformly convergent
by the inverse-square bound at this fixed j.
Averaging $D_0$ at the remaining depth gives $G_m$.
This proves (4).

Since $U_d=\tfrac32 V_d-\tfrac12 V_{d-1}$, for $J\ge d$
we obtain the exact unit average
$$
       U_d(J)= B(J-d)-\tfrac12 d_{J-d+1}
                    +\sum_{m=0}^{d-1}G_m+\tfrac12 G_{d-1}.       \tag{5}
$$
In particular one must retain a gap at the boundary in
a pointwise-in-J statement. No boundedness of the individual
$d_j$ is assumed.

## 2. Passing to mixed denominators

Directly from (4) of ASYMMETRY, for $b\ge0$ and $J>b$,
$$
             B_{2^ba}(J-b)\le B_a(J)
                   \le B_{2^ba}(J)+C b.                          \tag{6}
$$
Indeed for the dates $h>b$ the f factors are exactly the
same at date $h-b$ for the new shift and the grade changes
by between zero and b. The shorter dates have bounded
total weight per date by the density envelope.

Use reduced denominator $2^b3^d$ in (1), so (2) and (5)
apply to $2^ba$ when $d>0$. For $d=0$ the latter shift is
integral. The upper bounds give
$B_a(J)\le B(J)+O(b+3^d)$. For a lower bound use
monotonicity in J. Among the $\lceil\sqrt J\rceil$ consecutive
indices ending at $J-b-d+1$ there is one with
$d_j\ll\sqrt J$ since $B(J+1)\ll J+1$ by the individual
clock bound in TORSION. Use this index as the last gap in
(5), reducing the J argument as necessary. Together with
(2) and (6) this gives
$$
     B(J-b-d-\lceil\sqrt J\rceil)-O(3^d+\sqrt J)
               \ \le\ B_a(J)\ \le\ B(J)+O(b+3^d).                 \tag{7}
$$

To justify the accumulation-set assertion even for varying
shifts, set $e_J=b+d+\lceil\sqrt J\rceil=o(J)$ and use
(7). This bounds the lower and upper limits by the
corresponding extremes for $B(J)/J$. Conversely if $B(J)/J$
approaches its lower limit, the upper bound gives that same
lower limit for the shifted sequence. At an index J
approaching the upper limit, take $N=J+o(J)$ with
$N-e_N\ge J$. For instance use
$N=J+\lceil\sup_{J\le m\le 2J}e_m\rceil$. The lower
bound at N gives the desired upper limit for the shifted
sequence. For any number strictly between the two extremes,
take a sequence of downward crossings by $B(J)/J$ from
above to below that number. Its downward steps are
$O(1/J)$ by monotonicity and the growth bound. At each
crossing the lower comparison index may be within a short
earlier excursion, so choose the **first** downward
crossing after a value exceeding the target by a fixed
positive amount. The downward step bound then guarantees
at least a fixed fraction of J consecutive preceding values
above the target. Both sides of (7), divided by J, force
convergence to the target there. This proves the assertion.

[I]: https://github.com/GettysburgResearch/collatz/blob/5b8a18d5af76c266a52251877620e2b554e6d0d7/research/pursuit-20261211/arithmetic/DIAGONAL.md
