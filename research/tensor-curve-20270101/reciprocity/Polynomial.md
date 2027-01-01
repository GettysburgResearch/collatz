# Polynomial observations at prime shifts

**Explore · PROPOSED written proof.** We extend
[Exponential](../Exponential.md) to nonlinear observations.
We use its notation, the prime-cluster estimate there, and
[Rows](Rows.md) for the final exclusion. Logs here are natural.
For the ordinary shortcut let
$$
 B_0(z)=z/2,\qquad B_1(z)=(3z+1)/2,\qquad
 X_0=x\in\mathbb Z_{>0},\qquad
 e_n=X_n\bmod2,\qquad X_{n+1}=B_{e_n}(X_n).
$$

**E3.** For any nonconstant $g\in\mathbb Q[Z]$,
$$
                      F_g(t)=\sum_{n\ge0} g(X_n)\frac{t^n}{n!}
$$
is differentially algebraic over $\mathbb C(t)$ if and only if
the orbit eventually repeats. In particular this covers $g(Z)=Z^k$
for every positive integer $k$.

The main issue is that $g$ can conceal a branch disagreement even
when the two states are distinct modulo a prime. We keep the
**observations** in agreement. After a bounded number of clean
steps we can start the comparison again at the actual state. Two
disagreements sufficiently far apart in a single comparison
force divisibility of a nonzero resultant.

## 1. A finite set of words

Multiply $g$ by a positive integer so it has integer coefficients.
Suppose $F_g$ is differentially algebraic. Apply
[Exponential §1](../Exponential.md) verbatim with $g(X_n)$ as the
entries. We obtain the nonzero linear operator $L$, shift $u$,
threshold $J$ and nonzero $P\in\mathbb Z[Z]$ there. In particular

* the actual observations $g(X_{p+j})$, $j\ge0$, solve $L$ modulo
  each large prime $p$,
* if another solution agrees through index $j-1$ with $j\ge J$,
  then agreement at $j$ follows unless $p\mid P(j)$,
* $P(j)\ne0$ over $\mathbb Q$ for $j\ge J$.

Here and below a solution of $L$ is an entry sequence in divided
powers. We use this terminology also over number fields.

We claim there is a finite list $\mathcal W$ of infinite binary
words such that each sufficiently large prime $p$ admits a word
$w\in\mathcal W$ and a starting value $z$ over a fixed number field
with the following properties. With $z_0=z,\ z_{j+1}=B_{w_j}(z_j)$,

1. $(g(z_j))_{j\ge0}$ solves $L$ in characteristic zero.
2. At a prime above $p$, all $z_j$ are integral and $z_0\equiv X_p$.
3. The first $J$ letters agree with the actual branches from $p$.

To see this, fix one of the finitely many initial words of length
$J$. For each extension to length $l\ge J$ the states through $l$
are affine polynomials in the initial value $Z$, with coefficients
in $\mathbb Z[1/2]$. Impose the rows $0\le r\le l-u$ of $L$ as
polynomial identities in $Z$ for the observations. Each such row
uses only entries of index $\le r+u\le l$, by the definition of
$u$. If an infinite word works identically, use it with $z=X_p$.
Otherwise there is a fixed finite level at which every extension
has a nonzero polynomial among its rows. Indeed arbitrarily long
valid extensions would give an infinite path by finite branching.

Consequently for primes using this initial word, $X_p$ reduces
from one of a **fixed finite set** of algebraic numbers. Factor
the nonzero row polynomials in one splitting field and omit the
finite primes dividing the leading coefficients or denominators.
At any prime above a remaining $p$, one of the linear factors
must vanish at $X_p$ modulo that prime. For each candidate $z$
repeat the finite branching argument with $Z=z$. Either choose
one infinite word solving every row or a bounded level obstructs
every word. In the latter case all but finitely many primes are
excluded by the nonzero algebraic row values at that level.
All chosen continuations preserve integrality at the prime,
since each branch only introduces powers of two in denominators.
This proves the claim.

Both the actual and the selected solutions therefore agree
modulo the prime through at least $J$ entries. The selected
solution solves $L$ at **all** rows regardless of any later
roots of $P$ modulo $p$.

## 2. Separating disagreements by a resultant

Write $d=\deg g\ge1$ and
$$
 \begin{aligned}
 \Delta(Z)&=g(B_1 Z)-g(B_0 Z),\\
 R_{ab}(Z)&=\operatorname{Res}_Y\big(g(Z)-g(Y),\,
                      g(B_a Z)-g(B_b Y)\big)\quad(a\ne b),\\
 R(Z)&=R_{01}(Z)R_{10}(Z).
 \end{aligned}
$$
We use $B_a Z$ to mean $B_a(Z)$. These polynomials have
coefficients in $\mathbb Z[1/2]$ and are nonzero. For $\Delta$
this follows from the leading coefficient. For $R_{ab}$, if
there were common roots $Y$ for arbitrarily large complex $Z$,
the first equation would give $(Y/Z)^d\to1$, whereas the second
would give $(Y/Z)^d\to 3^{(a-b)d}$. The degrees in $Y$ are fixed
with nonzero constant leading coefficients. Thus the resultant
cannot vanish identically. If two states have equal observations
and after **different** branches again have equal observations,
then both states are roots of $R$. This implication holds also
modulo odd primes, by the resultant identity.

Consider two binary words of length $r$ with different first
letters. Denote their affine compositions by $S_1,S_2$ in time
order. There is an integer $B\ge1$ depending only on $g$ such
that whenever $r>B$ the three polynomials
$$
                 \Delta(Z),\quad R(S_1 Z),\quad R(S_2 Z)          \tag{1}
$$
have no common root over $\overline{\mathbb Q}$. Fix a valuation
above 2 with $v(2)=1$. Of $B_0 Z$ and $B_1 Z$, at least one has
negative valuation, since $B_1 Z-3B_0 Z=1/2$. Thereafter either
branch decreases that negative valuation by exactly one. Hence
one of $S_1 Z,S_2 Z$ has valuation $\le-r$ by the ultrametric
inequality at the first step. The nonzero roots of $R$ have a
fixed finite set of valuations and $0$ has valuation $+\infty$.
Choose $B$ accordingly.

For each such pair there is a nonzero ordinary integer $D(S_1,S_2)$
with
$$
                 \log |D(S_1,S_2)|\ll_g r                         \tag{2}
$$
divisible by every odd prime where (1) has a common root, even
in an extension of the residue field. Indeed take the resultant
in $Z$ of $\Delta(Z)$ and $R(S_1 Z)+U R(S_2 Z)$ with $U$ an
indeterminate. It is a nonzero polynomial in $U$ by (1), using
the product over the roots of $\Delta$. Clear powers of two
and choose any nonzero coefficient. Degrees in the resultant
matrix are bounded in terms of $g$, while each composition has
denominator $2^r$ and numerator coefficients of size $\exp(O(r))$.
This proves (2).

In particular suppose two paths start at the same state modulo
a prime and differ at their first letter. If their observations
agree through step $r+1$ and their letters differ again at step
$r>B$ (first letter at step zero), the prime divides $D(S_1,S_2)$
for their intervening length-$r$ words. We need no control of the
intermediate states themselves.

## 3. Starting with one long interval

Fix a large $N$, put $M=\lfloor N/10\rfloor$ and
$H=\lfloor M^{1/5}\rfloor$. Omit primes in $[M,2M+O(1)]$ dividing
$\prod_{J\le j\le H+1}P(j)$. This costs $O(H)$ primes. For the
remaining primes the selected path from §1 and the actual path
have equal observations modulo the prime through step $H+1$.

We can omit $O_g(H^3/\log M)$ further primes, with constants also
depending on the fixed list $\mathcal W$, so that all branch
disagreements up to step $H$ lie within $B$ dates of the first
one. Indeed suppose the first disagreement is at step $i$, and
$i+r$ is the first disagreement **strictly beyond** $i+B$.
At $i$ the states still agree modulo the prime since the earlier
letters agree. In §2 one of the length-$r$ words is fixed by
$w,i,r$, and the other has at most $2^B$ possibilities since
after its first letter only the next $B$ letters can vary.
There are $O(H^2)$ choices for $i,r$ and finitely many $w$.
Summing (2) and dividing by $\log M$ gives the stated cost.

As in [Exponential §3](../Exponential.md), use Maynard's estimate
there to get $\gg M/(\log M)^k$ bounded groups of primes containing
two with the same chosen word. Here $k$ is fixed. Each prime affects
only a bounded number of the groups, so the omissions above are
negligible. For an assigned word $w$ recurring at the same bounded
positive difference $h$ for arbitrarily large $M$, the words
$(w_{j+h})_{j\ge0}$ and $(w_j)_{j\ge0}$ differ on any fixed prefix
at most $2(B+1)$ times, by comparison with the actual branches.
Thus the bound holds on the entire half-line, so $w$ is eventually
periodic. There are only finitely many pairs $(w,h)$. For all
large $M$ we obtain $\gg M/(\log M)^k$ distinct primes with an
eventually periodic word.

We need one such prime $p$ with a supply of primes to its right.
Take $A>k+3$ fixed. For all integers $H\le l\le N-p$ require
$$
             \#\{\text{primes in }[p,p+l]\}\gg l/(\log M)^A.       \tag{3}
$$
It suffices to test lengths $h=2^jH\le N$ for integers $j\ge0$.
Partition the possible starting range into bins of $h$ consecutive
integers. In any bin only its last $\lceil h/(\log M)^A\rceil$
primes could fail the lower bound $h/(\log M)^A$ at that length,
as every later prime in the bin counts. This costs
$O(M/(\log M)^A)$ primes per length and $O(M/(\log M)^{A-1})$
in total. Use the next smaller tested length for intermediate $l$.
Thus a prime $p$ as required exists. The primes counted in (3)
need not have passed any of the earlier tests.

Let $T$ be a fixed common upper bound for the preperiods among the
eventually periodic words on the list. Put $q=p+T$, and write
$v_n$ for the periodic continuation in **absolute** dates of the
selected word on $[q,\infty)$. These sequences, including all
phases, form a fixed finite set. A defect is a date $n\ge q$
with $e_n\ne v_n$. There are at most $B+1$ defects on $[q,p+H]$,
and if any exist, their last and first dates differ by at most $B$.

## 4. Continuing across several defects

We use two uniform finite tests, over all phases of this finite
set of periodic sequences.

* There is a fixed $R_0>J$ such that if a sufficiently large prime
  $s$ has no defect on $[s,s+R_0)$ with $s\ge q$, the observations
  of the periodic continuation **from $X_s$** solve $L$ modulo $s$
  in relative time $j=n-s$ at all rows. To check this, start the
  periodic branches at a variable $Z$. Each row of $L$ is a
  polynomial in $Z$ of degree at most $d$ over $\mathbb Z[1/2]$.
  Finitely many rows span all of them over $\mathbb Q$. This
  persists modulo every sufficiently large prime by a fixed
  nonzero maximal minor (and is immediate for rank zero).
  Take $R_0$ large enough to evaluate those rows from the prefix.
  They vanish at $X_s$ by the actual shifted equation.
* There is a fixed $K\ge1$ such that if two states modulo any
  sufficiently large prime have equal observations through $K$
  steps under the same periodic branches, then they have equal
  observations forever under those branches. Apply the same
  finite-rank argument to the differences of observations as
  polynomials of degree at most $d$ in two initial values.

Group defects in $[q,N]$ by putting $n_1$ at the first defect,
then $n_{i+1}$ at the first defect strictly after $n_i+B$, stopping
when no further defect exists. Call these the starts. Set
$C=B+K+2$. For any consecutive starts $n_i,n_{i+1}$ retain primes
$s$ with the following properties.

1. $q\le s\le n_i-R_0$ and $[s,s+R_0)$ contains no defect.
2. For every start $n_j$ with $j\le i+1$ and $1\le a\le C$,
   $s\nmid P(n_j+a)$.

The number of retained primes is at least
$$
                    \pi(n_i)-\pi(q)-O(i+1).                       \tag{4}
$$
Indeed each start accounts for at most $B+1$ defects and a bounded
number of discarded neighbors. Each polynomial value is nonzero
for large $M$, has size $O(N^{\deg P})$ up to a fixed constant,
and has only $O(1)$ prime factors of size at least $M$.

For each retained prime use the periodic observation solution
from $X_s$ in the first test. We show that it agrees with the actual
observations through date $n_{i+1}+1$ modulo $s$. At every start
$n_j\ge s$ up to $n_{i+1}$, its predictions from $n_j$ onward
are those of the periodic continuation from the **actual** $X_{n_j}$,
until another comparison is needed.

Here are the details. The assertion is true at the first start
at or after $s$, since the clean prefix excludes even a defect
from a group starting before $s$ (increase $R_0>B+1$ if needed).
For clarity, if such an earlier group intersects the prefix, all
its defects at or after $s$ are excluded by that same condition.
At a start $n_j$ already reached, agreement through $n_j+C$
follows row by row from property 2 and
$$
                P(n_j+a-s)\equiv P(n_j+a)\pmod s ,
$$
since $n_j-s\ge R_0$. If the next start occurs at distance
$r\le B+K+1$, then $r>B$ and we have agreement through its next
step. The two paths from $X_{n_j}$, actual and periodic, differ
at steps 0 and $r$. By §2 this forces $s$ to divide a nonzero
integer bounded in terms of $g,B,K$ alone, impossible for large
$M$. Otherwise there are $K$ consecutive clean steps from
$n_j+B+1$. At that date take the actual state and the state of
the periodic path from $X_{n_j}$. Their observations agree
through $K$ steps. The second test gives identical observations
under periodic continuation forever. This allows us to continue
up to the next start and to use the actual state there as the
new starting value. This proves the assertion by induction,
using just one more step at $n_{i+1}$.

In particular every retained prime divides the **same** nonzero
integer of §2 for the actual and periodic words from $n_i$ up to
$n_{i+1}-1$. Thus if $W_i$ primes are retained,
$$
                        n_{i+1}-n_i\gg W_i\log M .                 \tag{5}
$$
For this application the two paths remain compared from $n_i$
even if their states at the later clean steps were distinct.

## 5. Counting and excluding the defects

There is at most one start up to $p+H$. For $i\ge2$ put
$l_i=n_i-p>H$. As long as $i\le(\log M)^{A+1}$, (3) and (4)
give $W_i\gg l_i/(\log M)^A$ for each pair of consecutive starts.
Thus by (5)
$$
                     l_{i+1}\ge l_i(1+c/(\log M)^{A-1})
$$
for a fixed $c>0$. Since $l_i\le N$, taking logarithms shows that
there are only $O((\log M)^A)$ starts. Indeed even reaching the
provisional cutoff would violate this bound for large $M$.

For $n_i\ge N/4$, we have $q\le N/5+O(1)$. By the prime number
theorem, (4) now gives $W_i\gg N/\log N$, so consecutive such
starts are separated by $\gg N$. Consequently on $[N/4,N]$ there
are only $O(1)$ defects, including any group straddling the left
endpoint. All constants are independent of $N$.

Two distinct sequences from the fixed finite periodic set disagree
on a positive proportion of long intervals. Comparing $N$ and
$N+1$ on their overlap therefore shows that the periodic sequence
$v$ is fixed for all sufficiently large $N$. Dyadic summation
gives $O(\log N)$ defects in the first $N$ dates. If $b$ is a
positive period of $v$, then $e_n\ne e_{n+b}$ at only $O(\log N)$
dates up to $N$. On a positive ordinary orbit without repetitions,
[Rows §1](Rows.md) gives instead
$\gg_b (\log N)^{8/7}/(\log\log N)^{1/7}$ such dates. This is a
contradiction. Conversely an eventually periodic orbit makes
the observations eventually periodic, hence $F_g$ satisfies a
constant-coefficient linear differential equation.

This proves E3. It does not prove simultaneous differential
independence of several observables or supply an equation for an
arbitrary ordinary launch. A nonstandard periodic orbit also
satisfies the differential equation criterion.

## 6. Alternative last step and checks

For the field $\mathbb C(t)$ in E3, one may replace the final use
of Rows by [Lacunary §3](../positivity/Lacunary.md), directly
from the uniform bound on defects in $[N/4,N]$ and stabilization
of the prediction.

Run `python -B check_polynomial.py` in this directory with SymPy.
The [script](check_polynomial.py) tests (1)–(2) on 4,080 path
pairs for three quadratic observations. It uses square-free
resultants and checks 10,796 modular intersections at nine primes.
It also tests the finite rank restart for 42 periodic words with
specified observations and the binomial comparison used in
[Moments](Moments.md). These finite checks do not certify the
asymptotic arguments.
