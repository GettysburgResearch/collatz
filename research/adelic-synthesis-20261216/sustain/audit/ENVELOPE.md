# The full inverse row from the cheapest clocks of its suffixes

**PROPOSED.** For a single supplied endpoint at each depth
we give two exponential formulas. One fixes the excess clock,
the other weights histories by any power of their gain between
$\log_2(3/2)$ and one. Both use only the cheapest single
inverse history at each depth up to the requested depth.
The formulas hold uniformly even for exponentially large
or faster growing representatives.

## 1. Statements

Use the ordinary odd map S at any positive odd endpoint z
prime to three, or the primitive F of [Tower](TOWER.md) at
any $z\in\mathcal A$. We use the same notation for either
choice, keeping the choice fixed throughout each formula.
Write $a_{n,k}(z)$ for the number of n-step histories ending
at z with excess k, the sum of the gaps minus n. For F the
gaps are its digits a in Tower. Define
$$
 \ell_j(z)=\min\{k:a_{j,k}(z)>0\},\quad
 D_j(z)=(3/2)^j2^{-\ell_j(z)},\quad
 h_n(z;s)=\sum_k a_{n,k}(z)((3/2)^n2^{-k})^s .
$$
At zero steps the empty history gives $\ell_0=0,D_0=1$.
The minimum exists at each depth. Ordinary inverse steps
can stay in units with gaps at most six, and F has inverses
everywhere with digit at most three.

Write $L=\log 3$ in base two, $\kappa=L-1$, and h for binary
entropy. Put
$$
 \Phi(r,u)=(r+u)h\!\left(\frac{r}{r+u}\right)-Lr
 \quad(r,u\ge0),\qquad \Phi(0,0)=0 .
$$
Uniformly for $n\le k\le 2n$ and all stated endpoints,
$$
 \boxed{\quad
 \log a_{n,k}(z)=
 \max_{\substack{0\le j\le n\\\ell_j(z)\le\kappa j}}
          \Phi(n-j,k-\ell_j(z))+o(n).
       \quad}                                                   \tag{1}
$$
For fixed $\kappa\le s\le1$, write $\lambda_s=3^{s-1}/(2^s-1)$.
Uniformly at the same endpoints with no clock restriction,
$$
 \boxed{\quad
 \log h_n(z;s)=
    \max_{0\le j\le n}
          \big((n-j)\log\lambda_s+s\log D_j(z)\big)+o_s(n).
       \quad}                                                   \tag{2}
$$
In each formula the same estimates hold if the **counted**
ordinary launches are required to be primitive ternary units.
The $\ell_j$ and $D_j$ still use all launches.

These differ from the largest-entry formulas of
[Sharp excess](SHARP_EXCESS.md). For instance if $\log z=o(n)$,
(1) is $\Phi(n,k)+o(n)$ for all clocks in its range, and (2)
is $n\log\lambda_s+o_s(n)$. The most exceptional rows in the
full table can require different representatives. We prove
these specializations below.

## 2. Ordinary records and the remaining histories

An ordinary history of n odd departures is a shortcut word
starting with a one and ending at an odd state. Cut at
the least multiplier reached. This occurs at an odd state
y, because a zero at an even state decreases the multiplier.
Let $r=n-j$ count the ones before the cut. The prefix ends
at a record of the deficit, as in [Ladder](LADDER.md), and
the suffix from y to z has every partial multiplier at
least one. Write b for its excess. In particular
$0\le b\le\kappa j$. For each $(j,b)$ at most $j+1$ such
suffixes are possible. Indeed with shortcut length $t=j+b$
and $q_i$ ones before date i, the suffix launch is
$$
       y=2^{b-\kappa j}z-\tfrac13\sum_{i<t:\,\text{one}}2^{i-Lq_i}.
$$
All summands lie between zero and one. There are at most
$j+1$ possible positive integers y and each determines its
continuation.

For a record prefix with r ones and u zeros, there are at
most $2^{\Psi(r,u)+o(n)}$ choices for $r\le n$, $0\le u\le2n$,
where
$$
              \Psi(r,u)=
 \begin{cases}
              \Phi(r,u),& u\ge r,\\
              u-\kappa r,& u<r.
 \end{cases}
$$
Use Ladder when $u\ge r$ and [Record (2)](RECORD.md) otherwise,
with the bound immediate if there is no record. This function
increases weakly with u. The error is uniform, including
bounded prefix lengths.

For the weighted problem the sum of the $s$-powers of the
gains of **all** ordinary record prefixes at y with r ones,
allowing every clock, is at most
$$
                     \lambda_s^r\,2^{o_s(n)}.                   \tag{3}
$$
Indeed with $p=1-2^{-s}\in[1/3,1/2]$ we have
$$
       ((3/2)^r2^{-u})^s=\lambda_s^r\,3^r p^r(1-p)^u .
$$
Apply Ladder (3) at this p to the sum of the bit weights of
record words starting with a one. For $r=0$ only the empty
prefix occurs. The matching lower bound on units y follows
from [Every row (2)](EVERY_ROW.md).

## 3. Proof of the clock formula

For S, $u=k-b\le k-\ell_j$ and $\ell_j\le\kappa j$ at the cut.
Since $k-\ell_j\ge n-j$, the record count of §2 is bounded
above with $\Psi$ replaced by $\Phi(n-j,k-\ell_j)$. There are
only polynomially many suffix choices giving (1) from above.

For F, a history of excess k starting at a primitive launch
has an ordinary lift of the same depth with endpoint $W_l(z)$
and ordinary excess $k-l$, for some $0\le l\le k$ by Tower (3).
Cut this lift as above, with $y=W_m(v)$. The projected F suffix
has excess $b+l-m$. Hence
$$
              u=k-l-b\le k-\ell_j .
$$
If $\ell_j\le\kappa j$ the previous bound applies. Otherwise
use $u\le k-\kappa j$ and
$$
       \Psi(n-j,k-\kappa j)=\Phi(n-j,k-\kappa j)\le\Phi(n,k).
                                                                    \tag{4}
$$
For the last inequality differentiate the middle expression
in j. With $p=(n-j)/(n+k-(1+\kappa)j)\le1/2$ its derivative
is $L+\log p+\kappa\log(1-p)$, increasing as a function of
p on that range and zero at $1/2$. At $j=n$ use continuity.
Thus always a term of the maximum suffices. Sum over l and
the polynomially many possible cuts and suffixes.

For the lower bound choose a maximizing j in (1), write
$r=n-j$, $u=k-\ell_j$. Then
$$
                 r\gg n,\qquad r\le u\le 2r+2.                  \tag{5}
$$
Indeed the value at zero is at least $(2-L)n$, whereas
$\Phi(r,u)=o(n)$ if $r=o(n)$ since $u\le2n$. For the last
inequality suppose $u>2r+2$. Then $j>0$ and
$\ell_{j-1}\le\ell_j$ by removing the initial departure from
a cheapest history. Since $\partial_r\Phi=-\log p-L$ at
$p=r/(r+u)$, we have
$$
 \Phi(r+1,k-\ell_{j-1})\ge\Phi(r+1,u)>\Phi(r,u).
$$
If $j-1$ is allowed this contradicts maximality. Otherwise
(4) still bounds its value by $\Phi(n,k)$, again a contradiction.

Fix a cheapest suffix of length j. For S, if its start y
is a nonunit, then $j>0$ and replacing y by $4y+1$ gives
a unit at cost two more zeros. For F no adjustment is needed.
Prepend histories of length r and excess u, or $u-2$ when
adjusted. By (5) every limiting ratio of the number of ones
to the required shortcut length lies in $[1/3,1/2]$. Hence
Every row, also its primitive statement in §3, gives at least
$2^{\Phi(r,u)-o(n)}$ choices. The two extra zeros affect the
exponent by $O(1)$. Distinct choices give distinct histories
at the exact requested clock. This proves (1).

## 4. Proof of the weighted formula

For S, (3) and the polynomial suffix count prove the upper
bound of (2) directly, since the suffix gain is at most $D_j$.
For F again take the lift with terminal index l and cut it.
Multiply the lifted gain by $2^{-l}$ to obtain the F gain.
The ordinary suffix gain times $2^{-l}$ is bounded by both
$D_j$ and $2^{-l}(3/2)^j$, since the projected suffix excess
is $b+l-m$. The contribution after summing over all l is
controlled by
$$
 \sum_{l\ge0}\min(D_j,2^{-l}(3/2)^j)^s\ll_s (j+1)D_j^s,
$$
using $\ell_j\le 2j$ for F. This proves the upper estimate.

For each j use a cheapest suffix, adjusting the ordinary
launch by two extra zeros if required as in §3. Prepend
histories with $(n-j)$ departures using Every row. The same
lower exponent as (3) is available also for F by taking a
clock with ratio $1-2^{-s}$ in its primitive lower count.
This covers $r=n-j$ tending to infinity. At bounded r,
uniformly positive lower bounds suffice.

For S with the optional primitive unit restriction, a unit
target need not admit a primitive inverse in a single step.
At bounded r use only
the last $j-3$ departures of the chosen suffix, for large n,
and if needed replace their start by four times itself plus
one. Its gain has lost a factor of at most $4(3/2)^3$.
The new prefix length $r+3$ is bounded and allows a primitive
unit launch by using gaps at most six while staying in units,
then ending the inverse construction with the three gaps of
[Every row §1](EVERY_ROW.md). For F there is always a bounded-digit
history of the required length. Thus all
lower bounds in (2) hold.

## 5. Small targets and a single escaping ray

For S we have $D_j(z)\le z$ by the positive affine correction
from a launch of size at least one. For F similarly
$D_j(z)\le z+7/9$ by the positive correction in Tower §3.
Hence at targets with $\log z=o(n)$, (2) has the stated
specialization since $\log\lambda_s\ge0$. For (1) use
$k-\ell_j\le k-\kappa j+o(n)$ uniformly in j, then (4)
and uniform continuity of $\Phi$ on rescaling by n.

For a hypothetical escaping odd launch y put $z_n=S^n y$.
In the notation of [Radii](RADII.md) set
$$
      m_i^{[n]}=\min\{H(x): S^{n-i}x=z_n\}\qquad(0\le i\le n).
$$
The minimization uses positive odd x. These are minima of
the portions of class $C_i$ merged by date n. In particular
$m_i^{[n]}\ge m_i$ and they decrease to $m_i$ for fixed i.
Then (2) for S gives
$$
 \log\frac{h_n(z_n;s)}{H(z_n)^s}
         =\max_{0\le i\le n}
               \big(i\log\lambda_s-s\log m_i^{[n]}\big)+o_s(n).
                                                                    \tag{6}
$$
Indeed the gain of every history is the ratio of corrected
heights. The left side is the log of the increasing partial
sum of $H(x)^{-s}$ over the launches of $C_0$ merged by date n.

In particular for $\alpha\le s\le1$ the left side is $o_s(n)$
by $\log m_i\ge\nu i-o(n)$ uniformly through n and
$\log\lambda_s\le\nu s$, with a fixed positive term contributed
by y. At $s>\alpha$ the sum actually has a finite limit.
For $\kappa\le s<\alpha$ there is a sharp condition for
**positive upper exponential rate** in (6). It holds exactly
when for some constants $C<\infty$ and $\delta>0$ there are
arbitrarily large i for which
$$
       \log m_i^{[\lceil Ci\rceil]}
                  \le(\log\lambda_s/s-\delta)i,\qquad C\ge1 .
$$
The forward direction follows by choosing a maximizing i
in (6), necessarily comparable to n, and using monotonicity
in the merge date. The reverse direction uses the indicated
dates in (6). Divergence of the class sum alone would not
give this condition. The actual merge dates of low minima
on an escaping ray remain uncontrolled.
