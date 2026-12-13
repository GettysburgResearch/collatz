# Counts on two opposed lines inside a short common interval

**PROPOSED written estimate.** We use $T(2v)=v,\ T(2v+1)=3v+2$
on the positive integers and $Q_n$ for the odd count through n
steps, excluding the state at n. The comparison below uses four
trajectories to control two, with all four driven by one real
variable. It gives a quantitative conditional limit allowing an
arbitrary real ratio of speeds. The point is to use it repeatedly
even after that ratio changes.

Write $\gamma=\log_2 3,\ \mu=1-\gamma/2$. Let
$$
    X_1(u)=\lfloor A u\rfloor,\qquad
    X_2(u)=\lfloor B(1-u)\rfloor,\qquad
    K=\min(\log_2 A,\log_2 B),\qquad
    |\log_2(B/A)|\le K^{3/5}.
$$
Here and below sets at the ends on which a floor is nonpositive
are assigned dummy values. Use K large.

## 1. Choice of times and assertion

By reflection and interchange suppose $B\ge A$, and put $r=B/A$.
For a small **fixed** $\eta\in(0,1/100)$ use this rule.

* If there is a positive reduced $p/q$ with
  $q\le 2^{K^{1-\eta}}$ and $|r-p/q|\le2^{-K/3}$,
  take $n=\lfloor K/20\rfloor$.
* Otherwise take $n=\lfloor K^{1-\eta}/100\rfloor$.

Allow $n_1,n_2$ to differ from n by at most $K^{2/3}$. Set
$$
   w=2^{-K+\mu n+K^{4/5}},\qquad U\sim{\rm Unif}[0,1],
     \qquad Z\sim{\rm Unif}[-w,w],
$$
independently. Let $P_U$ be the conditional law given U of
$(Q_{n_i}(X_i(U+Z)))_{i=1,2}$ and $P_*$ the product of the
two fair binomials of the respective lengths. For every
rectangular set R of counts there are absolute $c_0,c_1>0$ with
$$
 \boxed{\displaystyle
  \mathbb E_U|P_U(R)-P_*(R)|\ll_\eta
   \begin{cases}
   K^{-c_0\eta} &\text{in the first case},\\
   K^{-c_1} &\text{in the second case}.
   \end{cases}}                                                    \tag{1}
$$
Use the supremum **outside** the expectation. Summing (1) will
allow a small power of K many rectangles. Either estimate holds
if the interval of integration of U is shortened by $O(w)$
at the ends and renormalized.

**Relation to earlier arguments.** Compare the conditional path
limit [PR 230, JOINT](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/JOINT.md)
for fixed positive rational slopes in distinct classes. We use a
short part of the binary tape with a rate, a moving rational
approximation and both signs. The inputs for covariance are
[DUAL (1)](../probe/DUAL.md) and the single-run estimate of
[MOVING §2](../probe/MOVING.md) derived from
[RESIDENCE](../probe/RESIDENCE.md). They include the counted
fusion estimate stated there. In particular this proof does not
apply a theorem about primes over function fields to integers.

## 2. The common binary experiment

Here are details of the martingale estimate we need. There
are at most four arms with starting values $a_j H+b_j$, $a_j$
odd binary units of either sign, driven by the same Haar
binary input H. The coefficients may be random before drawing H.
There can also be two independent sets of arms of this kind.
All use n dates. For two arms in one set, let $a$ be the
ratio of their slopes. At date t let s be the difference of
their grades in corresponding order, so the new ratio is $a3^s$.
The product of the two current parity signs is predictable,
and is four times the conditional covariance of the centered
odd indicators. The marginal variance is $1/4$.

Suppose that after the first $V$ dates, for each pair, no
string of consecutive matches is longer than $C\log K$, with
exception probability $O(K^{-4})$ under the whole experiment.
Then for an absolute $c>0$, in expectation the maximum absolute
partial sum of each off-diagonal conditional covariance is
$$
                         O_C(V+n^{1-c}).                           \tag{2}
$$
This is the estimate of [WIDE §1](../probe/WIDE.md) without
a distinguished level, using the stated match assumption. For
clarity, let $l=\lfloor(\log_2 n)/4\rfloor$, and condition l
dates back at each date after $V+l$. DUAL (1) bounds the
conditional expectation of the sign product by $B(a3^s)$ at
that earlier date, using terminal precision one. Modulo
$2^{l+1}$ the slopes form one coset of the powers of three.
The mean of B there is $O(\rho^{2l})$, $\rho<1$. The period d
is $O(n^{1/4})$. Each mismatch moves s by a fresh fair sign,
so extend its jump sequence to a simple walk. Up to n jumps
the expected visits to each residue mod d are $O(n/d+d)$
by [RESIDENCE (2)](../probe/RESIDENCE.md). Each visit costs
$O_C(\log K)$ dates after V on the good event. Thus the sum of
expected majorants is $O_C(n\log K\,\rho^{2l}+n K^{-4})$.
The centered differences on time classes modulo $l+1$ cost
$O((l+1)\sqrt n)$ in expected maximal sum by the martingale
maximal inequality. Pairs in independent sets have zero
conditional covariance. This proves (2).

For later use, if $\epsilon=V/n+n^{-c}$, the distribution
of the vector of centered counts divided by $\sqrt n$ on
rectangles differs from that of independent $N(0,1/4)$
coordinates by $O_C(\epsilon^{c'})$ for an absolute $c'>0$.
Here and in this assertion we enlarge constants for large
$\epsilon$. Partition the dates into $J\asymp\epsilon^{-1/2}$
blocks of comparable lengths. Replace whole blocks by the
corresponding independent Gaussians, retaining the martingale
past and a Gaussian future. Taylor expansion through order two
for a smooth test gives error
$$
 O_C\big(\|D^2 f\|_\infty J\epsilon+
                 \|D^3 f\|_\infty J^{-1/2}\big).
$$
Indeed each conditional block covariance is the conditional
expectation of its summed predictable covariances, and (2)
bounds the unconditional mean absolute error on that block
after normalization by n. The third moments on a block of h
dates are $O((h/n)^{3/2})$, by the marginal binomial bound.
Sandwich a rectangle using smooth cutoffs of width
$\epsilon^{1/20}$ and use the bounded Gaussian marginal
densities. The argument works with coefficients fixed by any
initial information, requiring the bound (2) averaged over
that information.

## 3. Two readings of each arm

Draw independent $Z,Z'$ of the specified law and use the
four starts at $U+Z,U+Z'$. We may use just n dates in proving
the normal limit. Marginally each start modulo $2^{2n}$ is
uniform up to exponentially small variation and the loss
$O(w)$ at the ends. Thus changes in the **centered** counts
on at most $K^{2/3}$ additional or deleted dates cost at most
$K^{2/5}$ off an exponentially small event by Hoeffding.
Here and below an exponential in a positive power of K suffices.

The following match bound for the two readings on the same
arm is useful in **both** arithmetic cases. At distinct grades
the valuation $v_2(3^s-1)$ is $O(\log K)$, since the common
initial slope ratio is one. The single-interval decoder of
[MOVING §2](../probe/MOVING.md) excludes a match of length
$C\log K$ starting after this many dates, with probability
$1-O(K^{-5})$ for C sufficiently large. As in WIDE §1 it
only needs the valuation bound at the proposed start of the
match. For these two readings alone the common binary model
is exact up to negligible error. Condition on $Z,Z'$ and the
fractional part of the first real coordinate. The second
integer then differs by a fixed integer from a uniform
consecutive input on an interval of length at least $2^K-O(1)$.

At equal grades a different argument is necessary. At every
$t\le n$ on each arm, except with probability $O(K^{-6})$,
$$
 |Q_t-t/2|\le K^{2/3},\qquad
           0\le T^t X-3^{Q_t}2^{-t}X\le K^{20}.                   \tag{3}
$$
Indeed the correction starts at zero and updates by
$B\mapsto(3^e B+e)/2$ with fair e, so its square root has
bounded mean by $(1+\sqrt3)/(2\sqrt2)<1$. Use a union bound
and Hoeffding. At a tie of grade i, matching the next b
parities forces the difference of the current states to be
a multiple of $2^b$. Hence with $D=A$ or $B$ as appropriate
and $a_t=3^i2^{-t}$,
$$
      {\rm dist}(a_t D(Z-Z'),2^b\mathbb Z)\le 2K^{20}+2a_t .
$$
Use $a_t\le K^{C_2}$ off a further $O(K^{-6})$ event by
the same half-moment bound applied to the product. For all
the proposed central indices $a_t D w\ge 2^{K^{4/5}/2}$.
The density of $Z-Z'$ is at most $1/(2w)$ on $[-2w,2w]$.
The total cost on summing the displayed test over $O(n^2)$
possible indices is $O(K^{-5})$ with $b=\lceil C\log K\rceil$
and C sufficiently large. This excludes long matches even
at an exact tie. The pair bounds just proved are statements
about the first n parity digits, so they carry over to any
comparison experiment reproducing those digits in total
variation.
## 4. A nearby short rational line

Fix $Z,Z'$. Write $x=AU$. Split $[0,A]$ into intervals
of length $2^{K/4}$ and discard the last partial one.
On each, freeze the difference between the second line
and a line of slope $-p/q$ at the left endpoint. The error
in either real reading of the second line is at most
$2^{-K/12}$. Integrated over x, changing an integer floor
costs exponentially little, since the original lines are
uniform on intervals of length B. This statement also
holds for the second reading with $Z'$.

Condition in each interval on $x\bmod q$ as a real
number. The four integer starts now have slopes
$q,q,-p,-p$ in one uniform integer variable H on an
interval of length at least $2^{K/4}/q-O(1)$. This
variable can be replaced by binary Haar through $2n$
bits with exponentially small variation. Write each
slope as $2^e a'$ with $a'$ odd, allowing negative $a'$.
Delete the first e dates on that arm, which do not
depend on H. The new slope is $3^{Q_e}a'$ with H still
fresh on every arm. The e dates, with
$e\le 2K^{1-\eta}$, change the **centered** count by
$O(K^{1/2-\eta/4})$ outside probability smaller than
any power of $1/K$, by the original marginal binomial
law. The same bound applies to deleting the last e
dates in a comparison of n post-deletion dates to
the original n. We may work on $n-\max e$ common dates
instead, losing the same error and allowing §3 to apply
to both readings of the same arm, which have equal e.

For any cross pair the ratio a of the resulting odd
slopes is negative, of numerator and denominator at
most $2^{C K^{1-\eta}}$ in absolute value. On
$|s|\le K^{2/3}$,
$$
                      v_2(a3^s-1)\le C'K^{1-\eta}.
$$
The integer numerator cannot vanish by its sign.
The grade difference exceeds this s-range with negligible
probability by the marginal laws. By MOVING §2 as in §3
above, with $V=\lceil C'K^{1-\eta}\rceil$, long runs
after V have probability $O(K^{-5})$. Equations (2)
and (3) and the estimate following (2) now give the
independent normal comparison for the four readings,
with error $O(K^{-c\eta})$ on rectangles. To undo all
deletions use the bounded Gaussian marginal densities.

## 5. No nearby short rational line

In this case the two real numbers $AU,B(1-U)$ reduced
modulo $2^n$ are close to independent uniforms **when
tested on unit boxes**. Divide both by $2^n$ and use
the two-dimensional Erdős–Turán–Koksma inequality with
cutoff $H_0=2^{10n}$. A nonzero pair $(j,k)$ with
$|j|,|k|\le H_0$ has $|j-r k|\ge 2^{-K/3}$ by the
choice of case, including zero coordinates. Its
Fourier mean is bounded by $2^n 2^{K/3}/A$. Hence the
box discrepancy is
$$
      \ll H_0^{-1}+(1+\log H_0)^2 2^{n-2K/3}.
$$
At fixed $Z,Z'$ split each circle at the unit boundaries
of both shifted readings. There are $O(2^{2n})$ boxes,
so the four n-bit readings agree up to negligible total
variation with those obtained from two independent
uniform real variables on $[0,2^n)$. On either of
these condition on its fractional part to obtain
a common binary tape for its two readings.
Section 3 now supplies (2) with $V=O(\log K)$ within
each pair. There is no cross term between the independent
tapes. The resulting power error for rectangles is
absolute, independent of $\eta<1/100$.

## 6. Conditional conclusion

The comparison for four counts at the desired times
follows by the centered changes in §3, with the
corresponding negligible variance adjustments. Replace
the independent normals by independent binomials on
rectangles at cost $O(n^{-1/2})$ by Berry–Esseen. Apply
the result to $R\times R$ and then to R on just the first
readings. Their probabilities are respectively
$\mathbb E P_U(R)^2$ and $\mathbb E P_U(R)$. Subtracting
twice the first moment times $P_*(R)$ and adding
$P_*(R)^2$ proves (1) by Cauchy–Schwarz, reducing
the two positive exponents.
