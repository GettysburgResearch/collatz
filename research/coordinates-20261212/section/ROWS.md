# Inverse rows at prescribed erasures

**PROPOSED.** Work on the nonnegative integers with F, P, E, Q and
$H(x)=3x+2$ from [the section](RULES.md). A C step erases a trailing
binary 10. Allow all delays. Write $R^d x=y$ if the output of the
$d$-th erasure starting at x is y. This is a partial function, with
$R^0 x=x$. Its domain is not assumed to be full, even for $d=1$.
The weight $J_d(x)$ is the product through that erasure of $3/4$ at
A, $3/2$ at B and $1/4$ at C. Write
$$
 W_d(y)=\sum_{R^d x=y}J_d(x).
$$
The sign of the real error in [the height formula](RULES.md) gives
$J_d(x)H(x)\le H(y)$.

## 1. A bound independent of the target and all physical clocks

For $0<u<1$ put $r=(1+\sqrt{5+4u})/2$ and $s=\log_2 r$. Then
for every integer $d\ge1$, real $L\ge1$ and $y\ge0$,
$$
 \sum_{\substack{x\ge L\\ R^d x=y}}\frac{J_d(x)}{H(y)}
 \ \le\ \sum_{\substack{x\ge L\\R^d x=y}}\frac1{H(x)}
 \ \ll_u\ u^{-d} L^{s-1}.                                      \tag{1}
$$
The rightmost bound holds also for all sources with **fewer than d**
erasures in their entire infinite future, in place of $R^d x=y$.
Thus, for each $c<1/6$, the right hand side can be made a negative
power of L throughout $1\le d\le c\log_2 L$. This follows by taking
u close to 1 since $r(1)=2$ and $r'(1)=1/3$. For fixed d the exponent
can be taken arbitrarily close to $\log_2((1+\sqrt5)/2)-1$.
All of these bounds are on actual integer sources.

**Proof.** A word in A, B, C has bit length b given by costs 2, 1, 2.
The sources of a word form one residue class modulo $2^b$. Indeed,
after a prefix of cost i and with q non-erasing moves, changing
the high input by $2^i t$ changes the current output by $3^q t$.
The next bit or pair of bits therefore selects exactly one lift
modulo the new power of two. The assertion applies to words that
include C and to words hitting the fixed point 0.

Count in a dyadic octave $[2^m,2^{m+1})$ with $m\ge1$. Stop at
the first bit length at least m. If at most d erasures have occurred
through that date, charge the prefix the weight $u^{\#C}$. The sum
of weights of all words of bit length b is $a_b$ with
$$
 a_0=a_1=1,\qquad a_b=a_{b-1}+(1+u)a_{b-2}\le r^b.
$$
Here the inequality follows by induction, using $r^2=r+1+u$.
A stopped word has length m or $m+1$, so at most one source in the
octave. This counts at most $u^{-d}(r^m+r^{m+1})$ sources, also
covering every source with fewer than d erasures for all time.

If the d-th C occurred earlier, write down **only** whether each
move was C or P, ending at that C. Starting at y and working back,
each symbol specifies at most one preceding state, using E or Q.
There are at most $\sum_{j=0}^m\binom{j}{d}\le
(1+u)^{m+1}u^{-d}/u$ such binary records, since the number of moves
is at most m. This is $O_u(u^{-d}r^m)$ because $1+u<r$.
This argument applies whether or not the source is eventually periodic.
Divide by $3\cdot2^m$ and sum over $m\ge\lfloor\log_2 L\rfloor$,
handling the first octave separately if necessary. This proves (1).

In particular $W_d(y)$ is finite at **every** ordinary y. For fixed d,
$$
                 W_d(y)/H(y)\longrightarrow0\quad (y\to\infty).    \tag{2}
$$
Indeed each of the finitely many $x<L$ contributes to at most one
y. No decision about whether these x ever have d erasures is needed.
This last argument gives no effective onset in y.

## 2. An unbounded observable on the ternary integers

On $\mathbb Z_3$ use Haar probability and form a partial inverse
string from $z=E(y)$. At each stage stop on residue 1. On residues
0 and 2 respectively apply Q and use the weights $3/4$ and $3/2$.
Denote by $w_k$ the product of the first k weights, zero if there
are fewer than k legal steps. Then
$$
 W_1(y)=\tfrac14\sum_{k\ge0} w_k(E(y)).                              \tag{3}
$$
This formula extends the ordinary values. The formula is exact even
at an ordinary y having an infinite reverse string since the inputs
are recovered by the partial bijection, with a unique first erasure.

Under Haar, E is measure preserving, and Q on either legal residue
takes conditional Haar back to Haar. Thus $4W_1$ has the law
$Z=1+M Z'$ with an independent copy $Z'$ and M uniform on
$\{0,3/4,3/2\}$. The expansion stops almost surely.
For $p\ge1$,
$$
  W_1\in L^p\quad\Longleftrightarrow\quad
  c_p=\big((3/4)^p+(3/2)^p\big)/3<1.
$$
Sufficiency follows by summing $\|w_k\|_p=c_p^{k/p}$.
Necessity follows from $Z^p\ge 1+M^p(Z')^p$.
In particular $\mathbb E W_1=1$ and $\mathbb E W_1^2=7$.
For the second value use $c_2=15/16$ and
$(1-c_2)\mathbb E Z^2=1+2(3/4)\mathbb E Z=7$.
There is a nonempty range of exponents strictly above two.

## 3. Transfer of the entire first moment to ordinary targets

For each **fixed** d, extend the d-erasure weight to Haar targets
by composing the inverse formula. Let $W_{d,\le k}$ keep only histories
of at most k moves, ending at the d-th erasure. For $d\ge1$,
$$
 \lim_{k\to\infty}\limsup_{X\to\infty}
    \frac1X\sum_{X\le y<2X}(W_d-W_{d,\le k})(y)=0.                 \tag{4}
$$
Consequently the empirical laws on ordinary octaves converge in first
Wasserstein distance to the Haar law and have mean tending to 1.
The statement also holds on each fixed positive-proportion subinterval
of an octave with normalization by its own length. It is important that
the values in these empirical laws include the **entire**, possibly
unbounded, inverse strings.

For a finite word ending on its d-th C, let q be the number of P moves,
b its bit length and $J=3^q/2^b$. Its legal inverse targets form one
trit cylinder of depth q, since at each P the two alternatives are
distinguished by a single trit, and E is an isometry. Inverting from
a nonnegative integer with these residues always gives a nonnegative
integer. Its mean contribution over Haar targets is $2^{-b}$. These
are precisely the probabilities on words with letters A, B, C of
probabilities $1/4,1/2,1/4$ respectively, stopped at the d-th C.
They sum to one. For fixed k the truncated weight is periodic and
its empirical distribution therefore converges to its Haar distribution.

For a tail word of more than k moves, look first at the **nonminimal**
inputs $x\ge 2^b$. Writing $x=x_0+2^b t$ with $0\le x_0<2^b$ and
$t\ge1$ gives $y=F^{q+d}(x_0)+3^q t\ge 3^q$. Thus a word contributing
any such input has $3^q<2X$. Its target cylinder contains at most
$X/3^q+1\le 3X/3^q$ points of the octave. Summing over these words
and dividing by X costs at most three times the probability of fewer
than d erasures in the first k moves of the independent letter law.
This tends to zero as k increases.

The **minimal** inputs $x<2^b$ have a different bound, independent
of k. In input octave $[2^j,2^{j+1})$ we have $b>j$. Stopping on
reaching j bits as in §1, at most d erasures have then occurred.
Consequently at most $O_u(u^{-d}r^j)$ such inputs occur in that
octave, over all possible outputs and word lengths. Each x contributes
at most once. Since $J_d(x)/X\le 8/H(x)$ for a target in the
specified octave, the cost of $x\ge B$ is $O_u(u^{-d}B^{s-1})$.
For fixed B the remaining finitely many inputs, including zero, all
drop out for sufficiently large X by uniqueness of their d-th erasure
output whenever defined. Let B increase. This proves (4).
Convergence of the
full law in first Wasserstein distance follows by coupling each sum
to its truncation at cost its mean tail, then using finite support
for the truncated laws.

## 4. The remaining issue

To pass from (2) to the full question one must let d grow, and also
handle paths that have a final C followed by an infinite P string.
For instance, if an escaping path undergoes infinitely many erasures,
then along its d-th erasure outputs the contribution of that single
source to $W_d(y)/H(y)$ stays bounded below. Indeed the identity in
[RULES](RULES.md) expresses the ratio as $1/H(x)$ times a product
of $1-1/(2H(\text{output}))$ over P moves. Their output heights
have a finite reciprocal sum by [the simple-orbit packing
argument](../backward/STRIP.md#3-separating-the-two-types-of-failure),
since each P output represents a distinct genuine odd state on the
original orbit. A run of C rules before P strips pairs of excess
factors of two from the next odd update. Thus a uniform version of
(2) as d grows would exclude this case. No such uniformity, exclusion
of P-only escape, or exclusion of cycles is claimed.
