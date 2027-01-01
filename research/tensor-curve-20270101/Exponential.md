# Prime shifts exclude nonlinear differential equations for the exponential orbit series

**Explore · PROPOSED, unconditional.** This is a statement about
every fixed positive ordinary start. It uses no arithmetic tensor
curve theorem or prior Collatz estimates. It grew out of looking
for one linearized equation valid at many places, following the
questions in [Sources](Sources.md). We use the prime number theorem
and a prime-cluster estimate of Maynard, with a separate sieve
alternative. All logarithms are natural.

Let $T(2u)=u,\ T(2u+1)=3u+2$, $X_n=T^n(x)$, $e_n=X_n\bmod 2$.
In particular $X_{n+1}+1\le(3/2)(X_n+1)$.

**E1.** The entire function
$$
                 F(t)=\sum_{n\ge0}X_n\frac{t^n}{n!}
$$
satisfies a nonzero polynomial equation over $\mathbb C(t)$ in
$F$ and finitely many of its derivatives **if and only if the
orbit eventually repeats**. In that case even a constant-coefficient
linear equation suffices.

The factorials matter. This does not follow from a natural boundary
for the ordinary series in [Boundary](Boundary.md), nor does E1
prove differential transcendence for that ordinary series.

## 1. The common equation at all prime shifts

Work in the ring of integer sequences in divided powers, denoting
the $n$th entry by $[n]F$. Multiplication uses binomial convolution
and $D=d/dt$ is the left shift. In the reduction of this ring
modulo a prime $p$, $D^p$ is a derivation by the iterated product
rule. It kills integer polynomials in $t$, but it need not kill
a general divided power series.

Suppose there is an equation. We can take it to be
$\Phi(t,F,DF,\ldots,D^rF)=0$ with $\Phi$ an integer polynomial:
clear denominators, then use that a finite list of columns of
rational entries has the same rank over $\mathbb Q$ and $\mathbb C$.
Choose one of least total degree in the jets. Hence the evaluated
partial derivatives $C_a=\Phi_{Z_a}(t,F,\ldots,D^rF)$ are integer
divided power series, not all zero. Put
$$
                     L(Y)=\sum_{a=0}^r C_a D^aY .
$$
For **every** prime,
$$
                        L(D^p F)=0\pmod p.                        \tag{1}
$$
In particular the shifted entries $X_{p+j}$ solve the same
linear equation in $j$ modulo $p$. We never invert a factorial
of growing index modulo $p$.

Write $b_a$ for the first nonzero index of $C_a$, omitting
zero columns. Let $u=\max(a-b_a)$. For all sufficiently large
$j$, row $j-u$ of $L$ involves only $y_i=[i]Y$ with $i\le j$.
The coefficient of $y_j$ is
$$
            \sum_{a-b_a=u} \binom{j-u}{b_a}[b_a]C_a .
$$
This is a nonzero rational polynomial in $j$, since its terms
have distinct degrees. Clear a fixed positive integer denominator
to call the resulting polynomial $P(j)\in\mathbb Z[j]$. Choose
a fixed $J>0$ so all these assertions hold for $j\ge J$ and
$P(j)\ne0$ there. From now on omit a finite set of small primes,
including the prime divisors of the clearing denominator.

## 2. A finite list of branch words, valid beyond the first singular row

Write $B_0(z)=z/2,\ B_1(z)=(3z+1)/2$. We prove the following
property of a finite list $\mathcal W$ of infinite binary words.
For every sufficiently large prime $p$, there exists a rational
solution $Y=Y(p)$ of $L(Y)=0$ and $w=w(p)\in\mathcal W$ such that

* $y_{j+1}=B_{w_j}(y_j)$ for every $j\ge0$, all $y_j$ are
  $p$-integral, and $y_j\equiv X_{p+j}\pmod p$ for $0\le j<J$.
* If $j\ge J$ is the **first** failure of this congruence, then
  $p\mid P(j)$.

Here $w$ prescribes affine branches. There is no integrality
or parity test on the rational solution itself.

To prove the property, every solution of $L$ over $\mathbb Q$
is produced by choosing $y_0,\ldots,y_{J-1}$, imposing the finitely
many earlier linear equations (rows below $J-u$), and solving
successively for $y_j$, $j\ge J$. Thus the entries are rational
linear forms in $J$ parameters subject to linear constraints.
For every $j$ form the quadratic
$$
            (2y_{j+1}-y_j)(2y_{j+1}-3y_j-1).                    \tag{2}
$$
These lie in a finite-dimensional space of polynomials. Take $K$
large enough that those with $0\le j<K$ span all of them, with
$K>J$. For each binary word of length $K$, impose its $K$
branch equations, one linear factor at each date. This gives
finitely many affine solution spaces over $\mathbb Q$. On each
nonempty one, every quadratic (2) vanishes identically. The
coordinate ring of an affine linear space is a domain, so at
each later date one fixed factor vanishes identically. Choose
one such factor if both do. This supplies one infinite word
for each nonempty space.

At all sufficiently large primes the first $K+1$ entries of the
actual shift in (1) satisfy the same linear recursion modulo $p$
since these are fixed rows. Their branch choices through $K$
give a point modulo $p$ on one of the affine systems. Gaussian
elimination on this finite list, excluding finitely many primes,
shows this system is nonempty over $\mathbb Q$ and that the
parameters lift to a rational point integral at $p$ with those
residues. Indeed lift the free coordinates then solve for the
pivots. On this point the infinite continuation is $p$-integral
by the affine branch formulas, which introduce only powers of
two in the denominators. It solves $L$ in characteristic zero,
so it solves (1) modulo $p$ through **every row**, even beyond
a zero of $P$ modulo $p$. At a first failure the difference in
row $j-u$ is just the leading coefficient times the difference
of the entries, proving the property.

Two consequences will be important.

1. If the two sequences have agreed modulo $p$ through absolute
   date $n=p+j$ and the actual branch $e_n$ equals $w_j$, then
   they still agree at $n+1$. If the branches differ, agreement
   continues exactly when $p\mid 2X_n+1$. If it fails,
   $p\mid P(j+1)$, equivalently
   $p\mid P(n+1)$, since $j+1=n+1-p$.
2. If $p$ divides both $2X_i+1$ and $2X_{i+d}+1$ for $d>0$,
   then it divides a **nonzero** integer of size at most $4\cdot3^d$.
   Indeed $2^d X_{i+d}=3^q X_i+C$ along the actual intervening
   word with $0\le C\le3^d-2^d$ by summing the offsets. Use
   $2^d-3^q+2C$, which is odd. The integer is common to all
   such primes. In particular in a fixed length interval there
   can be at most one such singular date for any sufficiently
   large $p$.

## 3. Finding many primes with a periodic continuation

Fix a large target date $N$, put $M=\lfloor N/10\rfloor$ and
$H=\lfloor M^{4/5}\rfloor$. Call a prime in $[M,2M+O(1)]$
good if it avoids $\prod_{j=J}^H P(j)$. At most $O(H)$ are
lost by comparing logarithms. Good primes have the congruence
of §2 through relative date $H$.

We show that inside an interval of length $H/4$ there are
$\gg H/(\log M)^k$ good primes assigned **the same eventually
periodic word**, for some fixed $k$. Here is a short proof
by [Maynard, Theorem 3.4][maynard]. An alternative using an
upper-bound sieve is in [Sieve](positivity/Sieve.md).

Take $m=|\mathcal W|+1$ and choose the fixed $k$ of that theorem
with, for example, $\epsilon=1/100$. Use $y=x=M$ in its notation
and the admissible forms $n+i k!$ for $1\le i\le k$. For primes
at most $k$ the shifts coincide modulo the prime, and for larger
primes there are fewer shifts than residues. There are
$\gg M/(\log M)^k$ starting points with at least $m$ primes
in these bounded positions. Each excluded prime affects at most
$k$ starting points. Thus the same lower bound holds for groups
of good primes, with two assigned the same word at a bounded
positive difference $d$.

For every pair $(w,d)$ arising for arbitrarily large $M$,
compare the words at $p$ and $p+d$ over any **fixed** prefix
from $p+d$. Each predicts the actual parities there except
for at most one index by §2. Thus $w_{j+d}=w_j$ with at most
two exceptions on every fixed prefix, and hence on the entire
half-line. So $w$ is eventually periodic. There are only finitely
many pairs $(w,d)$, so for all large $M$ all the repeated pairs
have this property. Each prime occurs in at most $k$ groups.
Partitioning into intervals of length $H/4$ and then by word
gives the claim.

## 4. Extending the comparison beyond all the initial intervals

For each eventually periodic word on the finite list choose a
period of its tail and extend the tail periodically in both
directions. All these sequences and their phases form a fixed
finite set $\mathcal V$. Restrict the primes obtained in §3
to one residue modulo their common word's tail period. This
costs only a fixed factor. We have a set $\mathcal P$ of size
$$
                A\gg H/(\log M)^k
$$
in an interval of length $H/4$, with the same periodic prediction
$v_n$ in **absolute** dates, $v\in\mathcal V$. At
$n_0=\max\mathcal P+\lfloor H/3\rfloor$, every one is already
on that periodic part and still agrees with the actual states
modulo its prime, since $n_0-p\le H$.

Continue through $N$, discarding each prime only at the first
failure of the state congruence. Call $n$ a defect if $e_n\ne v_n$.
At a nondefect no prime can be lost. At a defect, the primes
lost in moving to $n+1$ divide the same nonzero $P(n+1)$ by
§2. Thus at most a fixed number $B\ge1$ can be lost per defect,
as $p\ge M$ and $n\le N$. All surviving primes divide $2X_n+1$.

As long as at least $A/2$ primes remain after each of two
successive defects, their product divides the nonzero integer
in §2(2) for the gap $d$ between them. Hence
$$
                       d\gg A\log M .
$$
Losing half the primes would require at least $A/(2B)$ defects.
The gaps before the last one alone would require
$\gg A^2\log M$ dates, exceeding $N$ for large $N$. Consequently
at most
$$
             O(1+N/(A\log M))=o(N/\log N)                         \tag{3}
$$
defects occur from $n_0$ through $N$. This argument does not
assume that the indicial polynomial avoids roots up to $N$.

## 5. Eliminating the last possible defects

For all large $N$, $n_0<N/4$. For each $N$ we have a periodic
$v\in\mathcal V$ with (3) on $[N/4,N]$. These choices stabilize:
on the overlap for $N$ and $N+1$ two distinct periodic sequences
from a fixed finite set would disagree at a positive proportion
of dates. Denote the resulting fixed sequence by $v$.

Suppose $N$ is a large defect. Use now **all** primes
$N/4\le p\le 9N/10$. Choose a fixed $R>J$ so that for each
$w\in\mathcal W$ and each shifted phase of $v$, either they
differ in at least two of the first $R$ letters, or they agree
at all indices $j\ge R$. This is possible by finiteness, considering
the first two disagreements or the last one if only one exists.

Discard primes with any defect in $[p,p+R)$. There are
$o(N/\log N)$ of them by (3). For every remaining prime, the
congruence holds through relative date $R$ because the finitely
many $P(j)$ for $J\le j\le R$ are fixed nonzero integers.
Thus the assigned word differs at most once from the phase
of $v$ in the first $R$ letters, by §2. It predicts $v$ exactly
afterwards. Any subsequent loss of the congruence through the
step from $N$ to $N+1$ can again occur only at a defect $n$
with $p\mid P(n+1)$. At most $O(1)$ primes per defect are lost,
a total of $o(N/\log N)$.

Since $N$ itself is a defect, every surviving prime divides
$2X_N+1$. The prime number theorem now gives
$$
      (9/10-1/4-o(1))N\le\log(2X_N+1)
                         \le N\log(3/2)+O_x(1).
$$
This is impossible. Therefore the parity word is eventually
periodic. Two positive integers with the same entire parity
word are equal: for each length $l$ subtract the two affine
formulas to see that $2^l$ divides their difference. Thus a
state repeats. Conversely an eventual repetition with preperiod
$a$ and period $b$ gives $D^a(D^b-1)F=0$. This proves E1.

### Elementary alternative to the prime number theorem

One may use [Sieve](positivity/Sieve.md) instead of Maynard and
the following final estimate. Once $v$ is fixed, summing (3)
over dyadic intervals gives $o(N/\log N)$ defects between
$\sqrt N$ and $N$. Indeed the ratios in (3) tend to zero
uniformly for targets above $\sqrt N$, and the geometric sum
of the numerators is $O(N)$. Use all primes from $\sqrt N$
through $N-R$ in §5. Each nonzero $P(n+1)$ still costs only a
bounded number since $\log p\ge(\log N)/2$. Their original
total log weight is at least $N\log2-o(N)$: the central binomial
coefficient at $2\lfloor N/2\rfloor$ has that lower bound in
log size, each prime above $\sqrt N$ occurs at most once, and
the smaller primes contribute $O(\sqrt N\log N)$ by the factorial
valuation formula. Dropping the final $R$ positions costs
$O_R(\log N)$. This also beats $N\log(3/2)$.

## 6. Scope

The proof uses both ordinary height and the exact possible
ambiguity $2X_n+1$ between the two affine branches. It is not
a theorem that every divided power series with few possible
branch rules is differentially transcendental. We do not know
an independent algebraic differential equation for the orbit
of a general launch. Excluding escape by this route would require
such an upper bound, and a nonstandard cycle would also pass it.

[maynard]: https://arxiv.org/pdf/1405.2593#page=3
