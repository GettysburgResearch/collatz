# Exponential growth forces linear Hankel rank

**Explore · PROPOSED.** A finite, single-trajectory result for
ordinary positive Collatz. No distribution estimate, irrationality
bound or Subspace Theorem is used. The rank in the main result is
over $\mathbb Q$. The matrix uses a weight on the parity letters.
For the aligned $(1,2),(2,1)$ problem the rank bound applies to the
**ordinary binary choices themselves**, with no weights. Binary
entries do not mean rank modulo two.

## 1. Ordinary Collatz statements

Let $x_i=T^i x$, $T(2z)=z,\ T(2z+1)=3z+2$,
$e_i=x_i\bmod2$, $J_i=\sum_{j<i}e_j$. Use binary logarithms.
For $0\le d<n$ define the rational matrix
$$
             H_{n,d}(i,j)=e_{i+j}3^{-J_{i+j+1}},
              \qquad 0\le i<n-d,\quad 0\le j\le d.
$$
For example, column dependence means that some fixed rational
linear combination of the indicated shifts vanishes on every row.
A linear recurrence of order at most $d$ valid throughout this
weighted word forces rank at most its order, by expressing later
columns in earlier ones. The entries are determined entirely by
the finite parity tape.

* Suppose $J_m/m\to p>1/\log 3$ along a fixed ordinary orbit.
  For every $0<\tau<1-1/(p\log 3)$ put $d=\lfloor\tau n\rfloor$.
  Then
  $$
             \operatorname{rank} H_{n,d}=d+1\quad\text{for all sufficiently large } n.               \tag{1}
  $$
  Thus the lower limiting ratio of the rational linear complexity
  of the weighted tape to its length is at least $1-1/(p\log 3)$.
  The proof in §2 applies also to finite paths with
  $\log x=o(n)$ and $J_i=pi+o(n)$ uniformly through $n$.
* Without **any** regularity on the odd counts, if $\log x\le n/4$,
  $K=\log x_n\ge160$ and $d=\lfloor K/16\rfloor$, then
  $$
                  \operatorname{rank} H_{n,d}>d/8.              \tag{2}
  $$
  In particular a positive upper exponential growth rate alone
  forces positive upper linear rank density. One can use the
  largest height on a finite path by ending the test at its date
  when the length assumption there holds.

Neither statement rules out escape. Large rational rank is
common on arbitrary words. The point is that here it follows from
one trajectory with possible exceptional growth. For zero growth
rate (2) still records a bound in terms of absolute height.

## 2. An affine recurrence

Consider positive integers $z_0,\ldots,z_n$ satisfying
$$
      b z_{i+1}=3^{p_i} z_i + a_i,\qquad b=2^h,\quad h\ge1,
$$
where $h$ is fixed, $p_i$ are bounded nonnegative integers and
$a_i$ bounded signed integers. Put $P_i=\sum_{j<i} p_j$,
$A_i=a_i3^{-P_{i+1}}$, $Z_i=z_i3^{-P_i}$. Thus
$$
                           b Z_{i+1}=Z_i+A_i.                    \tag{3}
$$
Assume
$$
 \begin{aligned}
   P_i&=pi+o(n)\quad(0\le i\le n),\qquad
   g=p\log 3-h>0,\\
   \log z_0&=o(n),\qquad \log z_n=gn+o(n).
 \end{aligned}
$$
For every fixed $0<\tau<\min(g,h)/(g+h)$, $d=\lfloor\tau n\rfloor$,
the matrix $(A_{i+j})_{0\le i<n-d,0\le j\le d}$ has rank $d+1$ for all sufficiently large $n$.

In §1 take $h=1$, $p_i=a_i=e_i$. The assumption on $z_n$
follows by unrolling (3), using positivity and
$2^i 3^{-P_{i+1}}\le2^{-gi+o(n)}$. The same formula gives
$\log z_i\le gi+o(n)$ uniformly in the general case by the
triangle inequality. A limiting density implies the uniform
error through $n$ by splitting off any fixed initial segment.

### Short coefficients if many columns are lost

Write $L=n-d$ and suppose along a subsequence that the rank
is at most $d+1-\epsilon n$ for fixed $\epsilon>0$.
Scale row $i$ by $3^{P_i}$ and column $j$ by $3^{P_j}$.
The resulting entries are
$$
                    a_{i+j}3^{P_i+P_j-P_{i+j+1}} .
$$
Their common denominator and maximum magnitude are $2^{o(n)}$.
Clear that denominator and keep a basis of the original rows
after scaling, say $r$ rows. For the resulting integer matrix
with entries bounded by $H=2^{o(n)}$, consider its images on
$\{0,\ldots,U\}^{d+1}$. There are at most
$(1+2(d+1)HU)^r$ images. Taking $\log U=o(n)$ sufficiently large
compared with $\log(2(d+1)H+1)/\epsilon$, two vectors have the
same image. Their difference supplies a nonzero polynomial
$$
             C(t)=\sum_{j=0}^d c_j3^{P_j}t^j\in\mathbb Z[t],
                    \qquad \max|c_j|\le2^{o(n)}
$$
with $C(S)A_i=0$ for $0\le i<L$, where $S$ shifts the subscript
forward one date.

### Removing the special root

Factor $C(t)=(bt-1)^m Q(t)$ with $Q(1/b)\ne0$.
The quotient has integer coefficients by primitive polynomial
division. Since $b^m$ divides the highest nonzero coefficient
of $C$ and three is odd, $m=o(n)$.
Write
$$
               Q(t)=\sum_{j=0}^d q_j3^{P_j}t^j
$$
padding zeros. Each $q_j$ is integral: comparing coefficients
of $t^{j+m}$ in descending order shows that $b^m[t^j]Q$
is divisible by $3^{P_j}$, since every higher coefficient of
$Q$ already has that divisibility.

Moreover $\max|q_j|\le2^{o(n)}$. For $m\ge1$ expand
$(1-bt)^{-m}$ at zero. A summand in $q_j$ from $c_l$, $l\le j$,
has magnitude at most
$$
        |c_l|\binom{m+j-l-1}{j-l} b^{j-l}3^{P_l-P_j}.
$$
The binomial factor is at most $\binom{m+d}m=2^{o(n)}$
and the final factor is at most $2^{-g(j-l)+o(n)}$.
For $m=0$ the assertion is immediate.

### Two incompatible sizes for the same relation

Put $Y_i=Q(S)Z_i$, defined through at least $L+m$ since
$\deg Q\le d-m$. By (3),
$$
                     (bS-1)^{m+1}Y_i=0\quad(0\le i<L).           \tag{4}
$$
The numbers $Y_i$ all have odd denominator. The finite sequence
$b^iY_i$ has vanishing differences of order $m+1$.
Its last $m+1$ values, at $L,\ldots,L+m$, are divisible by
$b^L$ in the ring of rationals with odd denominator.
By the unit coefficient on the first term of a difference,
the same holds all the way back to index zero. For $0\le i\le m$
the denominator of $Y_i$ divides a power of three of exponent
at most $i\max p_j=o(n)$, by the divisibility built into $Q$.
In ordinary absolute value
$$
                  |b^i Y_i|\le2^{gd+o(n)}\quad(0\le i\le m).
$$
Since $hL>gd+\Omega(n)$, these numbers vanish.
Equation (4) then gives $Y_L=0$.

Now propagate (3) **backwards from the last date**. Using
$2^h=b$ and $Q(S)Z_L=0$ gives the exact identity
$$
 b^d Q(1/b)\,3^{P_L-P_n} z_n
   =\sum_{j=0}^d q_j
      \sum_{u=j}^{d-1} b^{u-j}a_{L+u}
                     3^{P_j+P_L-P_{L+u+1}} .                    \tag{5}
$$
For $u\ge j$ the powers on the right combine to
$2^{-g(u-j)+o(n)}$. Hence this side has magnitude $\le2^{o(n)}$.
But $b^d Q(1/b)$ is a **nonzero integer**, and
$$
             \log\big(3^{P_L-P_n}z_n\big)
                         =gn-(g+h)d+o(n)>\Omega(n).
$$
This first proves rank $d+1-o(n)$. Using the endpoint in (5) keeps the error
small even though the state grows appreciably across the
columns.

### From small defect to no defect

If a nonzero column relation exists at width $d+1$, its shifts
by $0,\ldots,D-d$ are column relations at width $D+1$, where
$D=\lfloor\tau' n\rfloor$ for any $\tau<\tau'<\min(g,h)/(g+h)$.
Indeed the row range shrinks to $0\le i<n-D$. These relations
are independent by their successive first nonzero indices.
The resulting linear defect contradicts the just-proved estimate
at $\tau'$. This proves (1). [Scattered](Scattered.md) allows
large intervals of rows to be deleted.

## 3. A finite estimate with unrestricted profile

Return to the ordinary map and the parameters of (2).
Here $d\ge10$ and $d\le5n/64$ since $x_n\le2^n x$.
If the rank is at most $d/8$, clear the rescaled entries
by $3^{d+1}$. They are bounded by $3^{2d+1}$. Take $U=2^d$.
Each basis row gives fewer than $2^{6d}$ possible integer
values on the box, so the same pigeonhole gives
$\max|c_j|\le2^d$ and $m\le d$.
The factor removal still gives integral $q_j$ with
$|q_j|\le 2^{4d}$: in the expansion use
$\sum_{r=0}^d\binom{m+r-1}r=\binom{m+d}d\le2^{2d}$
and $2^{j-l}3^{P_l-P_j}\le2^d$.

As before $2^iY_i$ is divisible by $2^L$ at every date through
$m$. The integer $3^i2^iY_i$ has magnitude at most
$$
         (d+1)\,2^{4d}6^i\,2^{i+d}x\le 2^{9d}x
                                  \qquad (0\le i\le m),
$$
using $x_{i+j}\le2^{i+j}x$. The coarse bound $9d$ can be
used when $\log x+10d<n$. To check this last condition without
a borderline loss, note the sharper elementary bound
$2x_{j+1}+2\le3(x_j+1)$, so
$$
  K\le \log x+1+n\log(3/2)\le .835n+1,\qquad
  \log x+10d\le n/4+10(.835n+1)/16<n
$$
in the stated range. Hence the integers vanish, giving $Y_L=0$.
In (5) the right side is at most
$(d+1)^2 2^{4d}2^d3^d$. The left side is at least $2^K/3^d$.
This would give $K\le 5d+2d\log3+2\log(d+1)<10d$,
contrary to $K\ge16d$. This proves (2).

[TwoBlock](TwoBlock.md) treats the binary aligned choices and
modular ranks. [check.py](check.py) exercises the arithmetic,
including multiplicities at $1/b$.
