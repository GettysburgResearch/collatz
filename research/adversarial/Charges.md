# A lower bound on the total of a nonnegative closing relation

**Explore · PROPOSED, source-qualified.** For halving counts near
the critical mean, consider the ordinary cycle numerator but
replace each $+1$ by an arbitrary nonnegative integer. Keep the
same full denominator. In a range including all primitive cycles
of subpower height ratio, divisibility forces the new numerator
to use total charge **at least $0.08559$ times the odd period**.
In particular only a bounded number of disjoint parts of the
ordinary numerator could close separately. Outside this range
we obtain a tradeoff with the proportion of dates of polynomial
height. We do not impose a bound on individual charges.

The input from outside the argument is
$\mu(\log_2 3)=2$ as in [Cubes §5][c], from the
[real curve-period approximation theorem][periods] applied to
a ratio of logarithms of primes as in [Huang §4][huang].
We have not rebuilt that development. We give the dependence
on the exponent in the proof. Compare [Semigroup][s] for the
two finite alphabets, and [Adjacent][a] for a restriction on
the halving sequence itself. Neither the box estimates there
nor a distribution theorem for Collatz are used here.

## 1. Statements

All logs are binary. Put $\gamma=\log 3$ and prescribe a cyclic
list of $k$ integers $g_i\ge1$. Define
$$
 n=\sum_i g_i,\quad L=n-\gamma k>0,\quad D=2^n-3^k,\quad
 A_{i,j}=\sum_{0\le l<j}g_{i+l},\quad
 W_{i,j}=2^{A_{i,j}}3^{k-1-j}\quad(0\le j<k).
$$
Define the positive rational values
$X_i=\sum_{j<k}W_{i,j}/D$ and $R=\max X_i/\min X_i$.
A **charge** in this note is a list $e_i\ge0$ of integers, not
identically zero, satisfying at one cut
$$
                       \sum_{j<k}e_{i+j} W_{i,j}\equiv0\pmod D.
                                                                    \tag{1}
$$
Let $a=\sum_i e_i/k$. We consider sequences $k\to\infty$.

**Theorem 1.** If $\max(1,L)R=k^{o(1)}$, then
$$
 \boxed{\quad
          \liminf a>0.08559,\qquad
          \liminf a>0.08581\quad\text{for binary charges}.
       \quad}                                                       \tag{2}
$$
The conclusions apply to arbitrary such lists even when the
ordinary all-ones charge fails to close. In particular they
apply to any sequence of primitive ordinary positive cycles with
odd minimum M and odd maximum $M^{1+o(1)}$.

**Theorem 2.** Suppose only $\max(1,L)=k^{o(1)}$. For any fixed
$C>0$, a sequence of charges with $a=o(1)$ forces
$$
       \#\{i:X_i\le k^C\}=o(k).                                    \tag{3}
$$
Thus every primitive cycle family with even a fixed positive
proportion at polynomial heights has a positive lower bound
on a. Formula (9) gives the tradeoff. Neither statement treats
signed cancellation as a nonnegative charge.

## 2. Repeated visits under one full turn

Condition (1) is exactly the existence of a positive integral
periodic solution to
$$
               2^{g_i}m_{i+1}=3m_i+e_i .
$$
The unique rational solution is
$m_i=\sum_{j<k}e_{i+j}W_{i,j}/D$ by unrolling. Its denominators
divide the odd D, so integrality propagates from one cut to
the next. It is positive by the hypotheses. In particular
$2^{g_i}X_{i+1}=3X_i+1$.
Multiplying the k ratios for each list gives
$$
       \sum_i\log(1+e_i/(3m_i))
         =L=\sum_i\log(1+1/(3X_i)).                               \tag{4}
$$
For distinct positive integral $X_i$ the second sum is
$O(1+\log k)$ by comparison with the harmonic sum, so
Theorem 2 applies to the primitive case. For $X_i\ge M\to\infty$,
$L\ll k/M$. The irrationality input gives
$L\gg_\eta k^{-1-\eta}$ for every $\eta>0$, so
$M\le k^{2+o(1)}$. This verifies the application of Theorem 1,
including that $R=M^{o(1)}$ is $k^{o(1)}$. A primitive family
with unbounded periods has minima tending to infinity since
a single positive integer can belong to only one cycle.

Take a uniform date i. Put
$$
                 B=\log(k/L).
$$
Under the hypotheses of Theorem 2 this lies between
$(1-o(1))\log k$ and $(2+o(1))\log k$. We have
$$
               \max_z\Pr(m_i=z)\le 2^{-B/2+o(B)}.               \tag{5}
$$
In fact if z occurs r times, cut the period into the r positive
lengths $d_h$ between visits, including the wraparound.
In each piece the sum of the first corrections in (4) equals
an integer minus $\gamma d_h$ and is strictly positive by
irrationality. With the stated input it is at least
$c_\eta d_h^{-1-\eta}$. Thus
$$
     L\ge c_\eta\sum_h d_h^{-1-\eta}
             \ge c_\eta r^{2+\eta}/k^{1+\eta}.
$$
First take fixed $\eta$, then let it decrease to zero. This
gives (5). Only this step and the bound on B use approximation
to $\gamma$. With an upper bound $\mu_0$ for its irrationality
exponent the same argument gives $B\le(\mu_0+o(1))\log k$ and
exponent $1/\mu_0$ in place of $1/2$.

The use of a whole lap in this estimate is essential. The m
values need not be distinct and the charges need not be
stationary on any particular arithmetic progression.

## 3. How much information fits in the nonzero digits?

For a window of length h ending just before i, the trits of
$m_i$ through depth h are fixed by
$$
 m_i\equiv\sum_{r=1}^h 3^{r-1} e_{i-r}
                  2^{-(g_{i-r}+\cdots+g_{i-1})}
                \pmod{3^h}.                                      \tag{6}
$$
Here powers of two are inverted modulo $3^h$. Read backwards,
marking nonzero charges. At each mark transmit its value and
the **sum of the extras** $g_j-1$ since the previous mark,
including the present position and excluding the previous
one. For the first mark start at $i-1$. This includes the
partial clock nearest i. The list determines (6) even though
the individual gaps at the unmarked positions are missing.

Fix $0<u,w<1$. The entropy in bits of this record is at most
$$
  h\left[A(u,w)+a\,C(u,w)+o(1)\right],\qquad
  \begin{cases}
    A=-\log(1-u)-(\gamma-1)\log(1-w),\\
    C=\log(1+(1-u)/(uw)).
  \end{cases}                                                     \tag{7}
$$
For binary charges replace C by $C_0=\log((1-u)/(uw))$.
To see this, use a comparison distribution on the records.
At each position independently put a mark with probability u.
At a mark give the extras field value z with probability
$w(1-w)^z$ for $z\ge0$. Give the positive charge value d
probability $v(1-v)^{d-1}$ with
$v=(1-u)/(1-u+uw)$. Use independent fields. The mark cost
beyond the cost of an empty position is
$d\,C-z\log(1-w)$, since $uwv/(1-u)=1-v$.
In the binary case just omit the charge value. Entropy is
at most expected negative log probability, and the mean sum
of recorded extras is at most $h(n/k-1)$. This proves (7)
since $n/k=\gamma+o(1)$. No randomness of the digits of a
single solution has been assumed.

In the other direction let $p=\Pr(m_i<3^h)$. By (5) the
entropy of $m_i\bmod 3^h$ is at least
$$
                   p(B/2-o(B))-O(1).                             \tag{8}
$$
Condition on the event of probability p. There the values
are distinct modulo $3^h$ whenever they are distinct as
integers, and the largest conditional point probability is
at most the bound (5) divided by p. Drop the complementary
entropy. This also works at $p=0$ by continuity.

## 4. Sizes and constants

For bounded a we have $m_i\le akX_i$ directly from the
numerators. For Theorem 2 we may assume $a\le1$ and take
$h=\lceil(C+1)\log_3 k\rceil+1$ (here C in the exponent of
k is the height parameter). Equations (7) and (8) yield,
for any fixed u and w,
$$
 \frac1k\#\{i:X_i\le k^C\}
     \le \frac{2(C+1)}\gamma
          (A(u,w)+a\,C(u,w))+o(1).                               \tag{9}
$$
When $a\to0$ first take the limit, then send u and w to zero.

For Theorem 1 we can again restrict to $a\le1$. Since
$2^{A_{i,j}}/3^j$ equals $X_i/X_{i+j}$ times the product
of the first j correction factors of X, this ratio is at
most $R\,2^L$. Consequently
$$
       m_i\le\frac{a k R}{3(1-2^{-L})}
                        \le 2^{B+o(B)} .
$$
For fixed positive $\epsilon$ take
$h=\lceil(1+\epsilon)B/\gamma\rceil$ so that $p=1$ eventually.
Combining (7) and (8) and sending $\epsilon$ down to zero gives
$$
           \gamma/2\le A(u,w)+C(u,w)\liminf a
$$
when $C(u,w)>0$, with the binary version using $C_0>0$.
Take $u=85/1000,\ w=127/1000$. The lower bounds
$(\gamma/2-A)/C$ and $(\gamma/2-A)/C_0$ exceed $.085593$
and $.085819$ respectively. [check_charges.py](check_charges.py)
certifies the numerical inequalities by rational bounds and
checks the finite identities on small words.

## 5. Restrictions on decomposing an ordinary cycle

Return to primitive cycles in Theorem 1. At any cut write
$x=X_i$ and let $H_i$ be the semigroup of [Semigroup][s],
i.e. zero and all positive integers m representable by (1)
with numerator $mD$. It follows uniformly that
$$
               \min(H_i\setminus\{0\})\ \ge\
                       .08559\,x\,2^{-L}/R                       \tag{10}
$$
eventually. Indeed, $W_{i,j}/3^{k-1}$ lies between
$(X_i/X_{i+j})$ and $2^L(X_i/X_{i+j})$. Compare the charged
sum to the all-ones sum and use (2). A uniform failure would
give one offending sequence of charges. Thus in this range the
least positive element is at least $x^{1-o(1)}$. For the last
claim use $L=o(1)$ from the elementary power bound in §6.

More sharply, **every decomposition of x into nonzero members
of $H_i$ has at most eleven parts**, for all sufficiently large
periods in this range. In fact such decompositions, with
representations of the parts, correspond exactly to partitions
of the dates into nonempty sets whose weight sums are separately
divisible by D. To see this, add the representations. The only
nonnegative representation of $\sum W_{i,j}$ by these weights
is the all-ones list. Reduce from the right, carrying triples
at index j to $2^{g_{i+j-1}}$ copies at the preceding index.
At each index reduction modulo three after removing lower
places forces remainder one. A nonzero carry would propagate
all the way to the left, since it adds at least two to the
preceding place, and the final digit at the left must be
exactly one. Hence there were no carries. This proves the
partition assertion. Apply the binary bound (2) to each part.
The same argument works for a decomposition with arbitrarily
many parts by choosing a smallest part first.

For instance any proper nonempty subset of the k weights
summing to zero modulo D must use between $.08581k$ and
$.91419k$ of them eventually. By (3), the existence of even
one part of size $o(k)$ would require almost all values of
the original cycle to be larger than every fixed power of k,
even without the subpower ratio hypothesis. The argument
does not require the existence of a proper part.

## 6. Elementary packing used in (10)

For completeness take $r=\lfloor\log M\rfloor$ on a primitive
ordinary cycle. Through r shortcut steps every odd launch in
the cycle must use at least $.60r$ odd departures for large M.
Indeed the ratio of the endpoint to the launch is at least
$1/R=M^{-o(1)}$ and is at most $(3+1/M)^q/2^r$ for q odd
departures. Each parity word of length r occurs on one class
modulo $2^r$, since adding $2^j$ preserves the first j parities
and shifts the endpoint there by an odd number. By the
binomial estimate this gives
$k\le (2+RM/2^r)2^{r h_2(.60)}=M^{h_2(.60)+o(1)}$,
using binary entropy $h_2$. Hence $L\ll k/M=o(1)$.

The ordinary numerator itself has mean charge one, well
above the bound. No contradiction to its divisibility is
obtained. A signed representation can have a small net
correction despite large corrections on shorter pieces, so
the return estimate (5) cannot simply be applied with signs.

[s]: ../exclude-cycles/Semigroup.md
[a]: ../exclude-cycles/Adjacent.md
[c]: ../escape-dec29/Cubes.md
[periods]: https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/docs/382.md
[huang]: https://arxiv.org/pdf/2612.29229
