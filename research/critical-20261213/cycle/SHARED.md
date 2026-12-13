# Paying once for a common endpoint

**Proposed strengthening of [DRAWDOWN](DRAWDOWN.md).** If both
copies end inside the same run above $Y$, then
$$
                  h\ln3\le D(Y)+\ln Y+o(p).
$$
One may include the first date at most $Y$ after that run as an
allowed end. Thus, for instance, if both copies end in the same
excursion above $3^{h/2}$ with $h=\Omega(p)$, one of those ends
must lead into a decline by at least $3^{h/2-o(p)}$ before leaving
the excursion.

More generally consider an odd segment of $O(L)$ steps to a common
endpoint $y$, with distinct departures, all log heights $O(L)$.
Allow the endpoint to repeat. For two distinct values $x_i,x_j$
at dates $i<j$ in that segment, possibly $x_j=y$, write
$D=\max(D_i,D_j)$ as in [DRAWDOWN](DRAWDOWN.md). Then
$$
                 v_3(x_i-x_j)\ln3\le D+\ln y+o(L).                \tag{1}
$$
As above, $D_j=0$ if $j$ is the endpoint. The cyclic claim follows
by subtraction through the repeated block. Only the rational
Subspace Theorem is used.

## Proof

Let $n_t,k_t$ be the remaining number of odd steps and total
valuation at date $t$. Put
$$
 U_t=y2^{k_t}3^{-n_t},\quad W=x_i-x_j,\quad
 R=U_i/U_j=2^b3^{-d},\quad b\ge d=j-i\ge1.
$$
Then $|U_t-x_t|\le e^{D+o(L)}$ at both dates by the product
formula for the trajectory in DRAWDOWN §1, and $v_3(U_t)=-n_t$. Here y is prime to three since at least
one odd step leads to the endpoint.

Suppose (1) fails by at least $\epsilon L$ along a sequence,
passing to subsequences with all log heights divided by $L$
convergent, and similarly for $D/L,d/L$. Work at the places
$\infty,2,3$. Each $U_t$ costs $y$ in the products of local
absolute values, since $y$ is odd and prime to three. $R$
costs one. Common denominators can be cleared by a power of
three without changing the products.

Both $U_i,U_j$ must exceed $e^{D+\Omega(L)}$. Indeed if one
were at most $e^{D+o(L)}$, then $W$ differs from the other,
with appropriate sign, by at most $e^{D+o(L)}$. Use that
other term and $W$ as coordinates, replacing $W$ by the
difference at infinity. The product is at most
$ye^{D+o(L)}3^{-v_3(W)}$, exponentially small. The resulting
fixed rational ratio is impossible by the 3-orders. The same
argument works if $R$ is constant, using $U_j$ and replacing
$W$ at infinity by $W-(R-1)U_j$. We may therefore suppose
the $R$ values distinct.

For a fixed large integer $q$ use the coordinates
$$
             U_jR^t\ (0\le t\le q),\qquad
                 WR^t\ (0\le t<q).
$$
At infinity subtract $U_j(R-1)R^t$ from each $WR^t$.
The full product is at most
$$
            y^{q+1}\big(e^{D+o(L)}3^{-v_3(W)}\big)^q .
$$
This is exponentially small for $q$ sufficiently large.
Heights are $e^{O_q(L)}$. Thus the Subspace Theorem yields
a fixed relation along a subsequence. Neither group alone
has a relation since $R$ takes distinct values. Consequently
$$
 W/U_j=F(R),\qquad F=P/Q\in\mathbb Q(X),\qquad
 F(R)=R-1+O(e^{-\Omega(L)}).
$$

Recall that at any of these places where $\ln|R|_v=o(L)$,
a nonzero fixed polynomial in $R$ has log absolute value
$o(L)$. Indeed on $1,R,\ldots,R^m$, replace at that place
a participating row by the polynomial. An exponential loss
would violate the same theorem since the powers have no fixed
relation and the initial product is one.

Since $v_3(F(R))=v_3(W)+n_j=\Omega(L)$, we must have
$d=\Omega(L)$. The leading powers then determine 3-orders,
so $\deg P<\deg Q$. Hence $R$ cannot tend to infinity by the
ordinary approximation. If bounded above and away from zero,
apply the preceding observation at infinity to $P-(X-1)Q$,
a nonzero polynomial, to contradict the exponential error.
After passing to a subsequence $R\to0$, and $F(0)=-1$ after
removing any common powers of $X$. But $v_2(R)=b\ge d$ tends
to infinity too. Thus $v_2(F(R))=0$ eventually. Using both
divisibilities in the integer $W$ gives
$$
 v_3(W)\ln3\le\ln|W|-k_j\ln2
            =\ln y-n_j\ln3+o(1).
$$
This is the final contradiction.

## Unconditional cycle tradeoff

Now use **binary** log heights $H_t=\log_2 x_t$. Write
$\gamma=\log_2 3$, $g=\gamma-1$. For primitive positive cycles
of odd period $p\to\infty$ let $A$ be the maximum valuation.
Fix any finite set $S$ of primes and let $[w]_S$ be the part of
$|w|$ supported on $S$. Then
$$
       A+\max_{0\le i<j<p}\log_2[x_i-x_j]_S\le gp+o(p).          \tag{2}
$$
In particular if two distinct odd states have matching valuations
for the preceding $h$ odd steps and matching parities for the
following $f$ shortcut steps, then
$$
                   A+\gamma h+f\le gp+o(p).
$$
Indeed $3^h 2^f$ divides their difference by subtraction in
each direction. Here take $S$ containing 2 and 3. If a valuation block of length $h$ occurs at
distinct cyclic starts, even with overlap, take $f=0$ at their
ends. Thus near-maximal $A=gp+o(p)$ forces $h=o(p)$.
Conversely $h=(g/\gamma)p+o(p)$ forces $A=o(p)$.

Index the states immediately after a largest jump, so $a_{p-1}=A$
and $x_0=x_p=y$. Put $z=H_0$ and let $m\in[0,p-1]$ be the date
of the minimum. By the logarithm bound cited in DRAWDOWN, $H_m=o(p)$.
Since the departures are distinct,
$$
 H_{t+1}-H_t=g-(a_t-1)+e_t,\qquad
 e_t=\log_2(1+1/(3x_t)),\qquad \sum_{0\le t<p}e_t=O(\log p).
$$
Thus the total excess **apart from** the largest jump is
$$
 E=\sum_{0\le t<p-1}(a_t-1)=gp-A+o(p).
$$
Of this, the portion on steps strictly before date $m$ is
$z+gm+o(p)$. In particular $z\le E+o(p)$. The symbol A in this paper alone
denotes the maximum valuation, whereas CLOCK uses A for the sum.

### Two orientations

Enlarge $S$ to include 2 and 3. Suppose for some fixed $\epsilon>0$
and dates $0\le\ell<u<p$ we have
$$
                \log_2[x_\ell-x_u]_S\ge E+\epsilon p.
$$
For $t\le m$ we have $H_t\le z+gt+o(p)\le E+o(p)$, so $u>m$.
Define $n_t=p-t$, $k_t=\sum_{t\le j<p}a_j$, $U_t=y2^{k_t}3^{-n_t}$.
For $m\le t<p$, all declines from $t$ ending strictly before $p$
cost at most $E-z-gm+o(p)$ in binary logs, so
$$
                   0<U_t-x_t\le 2^{E-z+o(p)}.
$$

Choose $U,V,W$ in one of two ways.

* If $\ell\ge m$, put $U=U_\ell$, $V=U_u$,
  $W=x_\ell-x_u$.
* If $\ell<m$, put $U=U_u$, $V=y3^\ell 2^{-j}$ with
  $j=\sum_{0\le i<\ell}a_i$, $W=x_u-x_\ell$.
  Here the forward error $0\le x_\ell-V\le p(3/2)^\ell$
  is at most $2^{E-z+o(p)}$. Also $W>0$, $U\ge 2^{E+\epsilon p}$
  and $V\le2^{E+o(p)}$.

In both cases define
$$
 V=y2^e3^c,\qquad R=U/V=2^B3^{-d},\qquad C=U-V-W.
$$
We have $B\ge d\ge1$, $c-d<0$, and $|C|\le2^{E-z+o(p)}$.
Here $C\ne0$ since $U-V$ has negative 3-order $c-d$. Moreover
if $R>1$ then $C>0$. Indeed in the first orientation
$U_\ell-x_\ell=R(U_u-x_u)+(Rx_u-x_\ell)$ with the last
parenthesis strictly positive by iteration. In the second the
two errors add.

### The rational function

Pass to subsequences with all relevant binary logs and exponents
divided by $p$ convergent. The proof of (1) applies at infinity
and the primes of $S$, clearing denominators by powers of 2 and 3.
To spell out the changes, if either $U,V$ is at most
$2^{E-z+o(p)}$, use the other and $W$ as coordinates. At infinity
subtract the signed other term from $W$, giving product at most
$y2^{E-z+o(p)}/[W]_S$. Hence $W$ is a fixed multiple of the
other term on a subsequence. Its ratio must be exactly the
corresponding sign by size. That is impossible since the larger
physical state is bounded above by its backward approximation
and $|W|$ is strictly smaller than that state. Likewise constant
$R$ would give $W=(R-1)V$, contradicting $C\ne0$.

We may therefore take $R$ distinct and both $U,V$ at least
$2^{E-z+\Omega(p)}$. Use $VR^t$ and $WR^t$ as above, obtaining
product at most
$$
         y^{q+1}\left(2^{E-z+o(p)}/[W]_S\right)^q.
$$
The same argument yields for fixed $F\in\mathbb Q(X)$
$$
                  W/V=F(R)=R-1+O(2^{-\Omega(p)}).
$$
Since $F\ne X-1$, the polynomial observation in (1) at infinity
excludes $\log_2 R=o(p)$.

If $R$ tends to zero exponentially, only the first orientation is
possible. Then $F(0)=-1$ and $v_2(R)=B\to\infty$, so
$v_2(W)=k_u$ exactly. This is impossible. The two states have
identical parities for the first $k_u$ shortcut steps, and
opposite parities immediately thereafter by subtraction. The
later state has then reached odd $y$, so the earlier is even.
At its corresponding final odd step, date $\ell+n_u-1$, the
earlier copy would thus have valuation strictly greater than $A$.

### A large ratio

It remains that $\log_2 R=\Omega(p)$. Now $F(X)\sim X$ at
infinity. At 3 this gives $v_3(F(R))=-d+o(p)$ by leading powers
when $d=\Omega(p)$, and by the polynomial observation when
$d=o(p)$. Hence $0\le v_3(W)=c-d+o(p)$, so $d-c=o(p)$.
In particular $C>0$ has denominator with odd part dividing $3^{d-c}=2^{o(p)}$.

Write
$$
    F(X)=X^\tau P(X)/Q(X),\qquad
    P(0)Q(0)\ne0,\quad \gcd(P,Q)=1,
$$
with $P,Q$ monic, $a=\deg P$, $b=\deg Q$, so $\tau+a=b+1$.
At 2 we have $v_2(W)=e+\tau B+O(1)$. At any prime of $S$
outside $\{2,3\}$ the polynomial observation gives
$v_r(W)=v_r(y)+o(p)$.

The homogeneous denominator $Q_*=3^{bd}Q(R)$ has binary log
$bB+O(1)$. Apart from fixed coefficient denominators, its part
outside $S$ divides the corresponding part of $y$, up to a bounded
factor. Indeed $W=VF(R)$ is integral, and the common divisor of
the two homogenized polynomials outside 2 and 3 is bounded by
a fixed resultant after clearing coefficients, since $2^B,3^d$
are coprime. At each prime in $S$ the order of $Q_*$ is $o(p)$:
at 2 use the nonzero constant, at 3 use the leading term when
$d=\Omega(p)$, and otherwise use the polynomial observation.
Consequently $z\ge bB-o(p)$ and
$$
          \log_2[W]_S\le z+e+(\tau-b)B+o(p).                    \tag{3}
$$

If $a\ge1$, then $\tau\le b$. Since $v_2(U-V)=e$, the nonzero
$C$ has 2-order at least $e+\min(0,\tau B)-O(1)$. Its denominator
has odd part of subexponential size, so
$$
 E-z\ge \log_2 C-o(p)\ge e+\min(0,\tau B)-o(p)
                         \ge e+(\tau-b)B-o(p).
$$
This contradicts (3) and the assumed violation.

Finally if $a=0$, then $P=1$, $\tau=b+1$.
The polynomial $J=(X-1)Q-X^{b+1}$ is positive for sufficiently
large positive $X$ since $C>0$. It cannot be constant. Indeed a
constant would equal $J(1)=-1$. Put $t=\deg J\ge1$. Directly,
$$
 C=\frac{y}{Q_*}2^e3^{c+bd}J(R),\qquad
 \log_2 C=z-bB+e+tB+\gamma(c+(b-t)d)+O(1).
$$
Here $t\le b$, $c\ge-o(p)$ and $z\ge bB-o(p)$.
Thus $E-z\ge e+B-o(p)$, again contradicting (3). This proves (2).
