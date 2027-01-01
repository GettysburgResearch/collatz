# Joint differential independence at a smooth boundary

**Explore · PROPOSED, unconditional within the stated growth regime.**
Use the ordinary positive shortcut $T(2u)=u$, $T(2u+1)=3u+2$
from a fixed escaping positive integer. Write
$$
 X_n=T^n(x),\qquad e_n=X_n\bmod 2,\quad Q_n=\sum_{i<n}e_i,
 \quad p=\limsup_{n\to\infty} Q_n/n,\quad R=2\cdot3^{-p}.
$$
For $a>0$ put
$$
                 F_a(z)=\sum_{n\ge0}(R^nX_n)^a z^n.
$$
The common normalization puts the circle of convergence at one.
For a single $a$ it does not affect differential algebraicity over
$\mathbb C(z)$ since it amounts to scaling the variable by $R^a$.

## 1. Results

* If $p=1$, the $F_a$ for **all positive real** $a$ are jointly
  differentially algebraically independent over $\mathbb C(z)$.
* More generally, suppose
  $$
          E_n=pn-Q_n,\qquad
               E_n/\log(n+2)\longrightarrow+\infty.             \tag{1}
  $$
  Then the $F_a$ for **all positive integer** $a$ are jointly
  differentially algebraically independent over $\mathbb C(z)$.
  Thus, for instance, the ordinary forward orbit series in
  [Boundary](../Boundary.md) admits no algebraic ODE in this regime.

Joint independence means that every finite list of distinct
series and derivative orders yields algebraically independent
functions. In both assertions the coefficient field can even
be the field of fractions of germs holomorphic on a neighborhood
of the closed unit disk. A coefficient can have an arbitrarily
small positive margin beyond the disk.

For $p=1$, (1) follows from [Rows (1)](Rows.md) and
[Columns §1](Columns.md). Indeed any $n$ parity letters with
$E_n$ zeros can be split into at most $2E_n+1$ constant pieces.
Thus $E_n\gg (\log n)^{8/7}/(\log\log n)^{1/7}$ on a fixed escape.
Otherwise (1) is an additional assumption. In particular it
need not hold merely by the definition of $p$, and it fails at
the critical value $p=\log_3 2$ on an escape since $X_n\to\infty$
and the product in (2) below converges. No additional cycle or
escape is excluded by these differential tests.

The problem for several functions differs from that for one
smooth function with a natural boundary. A differential relation
between two functions need not allow either to be continued
analytically. We obtain an actual spectral gap for a two-sided
limit by linearizing at selected coefficients.

## 2. Selecting dates

By [Boundary §1](../Boundary.md) the parity word of an escape
is not eventually periodic and
$$
 b_n=R^n X_n=D_n3^{-E_n},\qquad
    D_n=x\prod_{i<n,\ e_i=1}(1+1/(3X_i))\longrightarrow D>0.    \tag{2}
$$
These two facts suffice below. Under (1) we have $E_n\to\infty$,
$\liminf E_n/n=0$, and all $b_n^a$ decrease faster than every
negative power of $n$ in the sense of an upper bound.

Choose a positive increasing function $f$ on sufficiently large
integers with $f(j)/j$ decreasing and $\liminf E_j/f(j)=0$.
We use one of the following two choices.

* If $\liminf\log E_j/\log j<1$, take $f(j)=j^\alpha$ with
  that lower limit less than $\alpha<1$.
* Otherwise take $f(j)=j(1+1/\log j)$. In this case
  $E_j\ge\sqrt j$ eventually.

In either case, for $j$ sufficiently large and $n\ge3j/2$,
$$
 E_j\left(1-\frac{f(n)/n}{f(j)/j}\right)\ge H_j,
                 \qquad H_j/\log j\to\infty .                   \tag{3}
$$
Indeed the parentheses are bounded below by a positive constant
in the first case, and by a fixed positive multiple of
$(\log j)^{-2}$ in the second case.

First use all dates. Later we will also use only **defects**
for a fixed integer $P>0$ with $pP$ integral, defined by
$$
             e_j\ne e_{j+P}
       \quad\text{or}\quad Q_{j+P}-Q_j\ne pP .                  \tag{4}
$$
There are infinitely many defects. From any date to the next
allowed date the change of $E$ is bounded by a constant $K$
depending on $P$, by using complete $P$-blocks before that
date and one remainder. For all dates allowed use $K=0$.
In either case $\liminf E_j/f(j)=0$ on the allowed set.

Select allowed dates $n\to\infty$ with $E_n/f(n)\to0$ which
are records from below of this ratio among earlier allowed
dates after some fixed start, and which are also minima of
$E$ among later allowed dates. Indeed begin at any such record
and replace it by the last place of the minimum on the allowed
tail starting there. This remains a record since $f$ is
increasing and $E$ positive. For every selected $n$,
$$
 \begin{aligned}
 E_j&\ge E_n f(j)/f(n)-K &&(j\le n\text{ sufficiently large}),\\
 E_j&\ge E_n-K &&(j\ge n).
 \end{aligned}                                                  \tag{5}
$$
Use the next allowed date, which is at most $n$ in the first
line. Also $E_n/n\to0$. For $p=1$ with all dates allowed,
the last minimum is just before an even departure, so $e_n=0$.

Pass to a subsequence with the word converging on fixed
two-sided windows around $n$. For every fixed integer $j$,
$$
 c_j=\lim b_{n+j}/b_n=3^{q_j-pj},\qquad q_0=0,\quad
                         q_{j+1}-q_j\in\{0,1\}.
$$
The sequence $c$ is bounded above and positive, since (5)
gives $E_{n+j}\ge E_n-K-o(1)$ for each fixed $j<0$ and
$E_{n+j}\ge E_n-K$ for $j\ge0$. Here
$f(n+j)/f(n)\ge(n+j)/n$ for $j<0$.

## 3. One large index in each convolution

Suppose there is a polynomial relation with coefficients
holomorphic beyond the disk, clearing denominators. Use
$\theta=z\,d/dz$ for the derivatives, which gives an equivalent
question by triangular change. Choose a nonzero relation
$\Phi$ of least total degree in the derivative variables.
Let $a$ be the smallest exponent of a series used and $r$
the largest order used for that exponent. The evaluated
formal derivative
$$
                  C(z)=\Phi_{\theta^r F_a}
$$
is nonzero by minimality, and its coefficients $C_i$ decrease
faster than every power by (1) and finite convolution. We claim
that for any selected limit of §2,
$$
                  \sum_{i\ge0} C_i c_{h-i}^{a}=0
                           \qquad(h\in\mathbb Z).               \tag{6}
$$

Take degree $n+h$ of the relation for fixed $h$ and divide by
$n^r b_n^a$. In a monomial with $d$ series factors include also
the coefficient function, of index $l$ and coefficient bounded
by $C_0\exp(-\epsilon l)$ for some $\epsilon>0$. If it has
a largest index, in the sense $l\ge(n+h)/(d+1)$, the total
contribution of all such terms tends to zero. Indeed all series
factors have absolutely summable coefficients, even after the
derivatives, and $1/b_n^a=\exp(o(n))$.

Otherwise choose one largest series index $k$, breaking ties
by position. It is at least $(n+h)/(d+1)$, and all remaining
series indices $j$ are at most $(n+h)/2$. For $k\le n$, (5)
and monotonicity of $f(j)/j$ give
$$
            E_n-E_k\le (n-k)E_n/n+K .
$$
For $k>n$ the excess $k-n$ is bounded by $|h|$ and (5) gives
the same bound with an extra $O_h(1)$. Since
$n-k=l+\sum j-h$, each other index $j$ costs, in the upper
bound on the product of coefficients divided by $b_n^a$,
a factor at most
$$
    O(1)\,3^{-a(E_j-jE_n/n)}
                   \le O(1)\,3^{-a(H_j-K)}
$$
for large $j$, by (3) and (5) with that $j$. More explicitly,
$jE_n/n\le(E_j+K)(f(n)/n)/(f(j)/j)$. The finitely many
small $j$ cost a bounded factor. The extra factor
$3^{a l E_n/n}$ is absorbed by half the exponential decay
in $l$. These bounds apply to any of the series exponents
since each is at least $a$ and $b_j$ is bounded.

All fixed derivative powers of the other indices can be
included in these summable bounds. At index $k$ the derivative
factor divided by $n^r$ stays bounded for exponent $a$.
For any larger exponent $a'$ an extra $b_k^{a'-a}$ absorbs
every power of $n$ since $k\gg n$. Thus dominated convergence
applies in $l$ and the other indices, separately for each
choice of largest factor. At fixed other indices only the
choice $\theta^r F_a$ contributes in the limit. Its normalized
coefficient tends to $c_{h-i}^a$ for $i=l+\sum j$. Summing
over the choices differentiates the monomial exactly once in
that variable, proving (6).

## 4. The contradiction

For $p=1$ use all dates in §2. Since $E$ is integer and
nondecreasing, (5) implies $E_{n+j}=E_n$ eventually for
each fixed $j\le0$. Thus $c_j=1$ for $j\le0$, while
$c_1=1/3$. In (6) subtract the equation at $h-1$ from the
one at $h$ for $h=1,2,\ldots$. Successively
$(3^{-a}-1)C_{h-1}=0$, since the coefficients at lower
indices have already vanished. This contradicts $C\ne0$ and
works for every positive real $a$.

For the general integer-power assertion, (6) says that the
smooth multiplier $C(e^{i\theta})$ annihilates the periodic
distribution with coefficients $c_j^a$. This follows directly
by Fourier multiplication using the summable coefficients
of $C$ and boundedness of $c_j^a$. There is a fixed open arc
where the multiplier is nonzero. The distribution has a gap
there. Apply [EveryArc §2](../EveryArc.md) with $B=3$,
integer exponents $a q_j$ and parameter $a p$. It follows
that $p$ is rational and every limit in §2 has a common
period $P$ depending only on $a,p$ and the arc. Enlarge $P$
by an integer factor so $pP$ is integral. The same $P$
works for $c$ by positivity.

Repeat §§2–3 with just the defects (4) for this $P$.
The same multiplier and gap apply, but the defect is
preserved at the origin in the limiting word. Periodicity of
$c$ forces $q_P=pP$ and $q_{P+1}-q_P=q_1-q_0$, contradicting
(4). This proves the second assertion.
