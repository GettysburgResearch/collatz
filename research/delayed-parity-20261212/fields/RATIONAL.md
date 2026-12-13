# All limits of a character sum at small prime moduli

**PROPOSED written classification.** Take any N successive positive
odd states $x_i$ with $2^{a_i}x_{i+1}=3x_i+1$, $a_i\ge1$ and
$\log_2 x_0\le C N$. Repetitions are allowed. Use the division
clock $A_i=\sum_{j<i}a_j$, $A_{i,j}=A_j-A_i$. Choose **any**
prime $q\to\infty$ while $N\to\infty$, at any relative rates.
For a uniform multiplicative character $\chi$ modulo q extended
by zero at nonunits consider the linearly interpolated process
$$
          F_N(t)=\frac1N\sum_{0\le i< Nt}\chi(x_i),
                 \quad Nt\in\mathbb Z,\qquad 0\le t\le1.
$$

Use all cycles c of **odd rationals**, positive or negative.
These are nonzero rationals of 2-adic valuation zero, with
the same affine steps as above and with positive integer a
making the next state an odd rational. Disallow the step to
zero. Let $r_c$ be the least period, $L_c$ the sum of the
exponents a in one lap and $\bar a_c=L_c/r_c$.
Take a random multiplicative character $\psi$ of
$\mathbb Q^\times$ by giving independent uniform circle values
to the primes and an independent fair sign to $-1$.

Every sequence has a subsequence on which, in law in the
uniform topology,
$$
          \boxed{\displaystyle
          F_N(t)\Longrightarrow
                \sum_c P_c(t)\frac1{r_c}\sum_{v\in c}\psi(v) .}    \tag{1}
$$
Here $P_c(0)=0$, the functions $P_c$ are nondecreasing
and absolutely continuous, and
$$
   \sum_c P'_c(t)\le1\quad\text{almost everywhere},\qquad
                   \sum_c \bar a_c P_c(1)<\infty .                \tag{2}
$$
Each $P_c(t)$ is the limit of the fraction relative to N
of dates before $Nt$ where the state is congruent modulo q
to a member of c. Any can be nonzero in the setting of
changing starts. Indeed **every** family satisfying (2)
with the stated monotonicity and regularity, starting
at zero, is realised in (1) by a sequence of distinct
ordinary positive states on each finite path, allowing
the constant C to depend on the family. This includes
mass on negative rational cycles and on nonintegral
rational cycles. They need not be actual limiting cycles
of any of the starts. A single fixed escaping start has
the additional necessary restriction
$$
              \sum_c(\bar a_c-1)P_c(t)\le(\log_2 3-1)t
                   \quad(0\le t\le1).                            \tag{3}
$$

Section 4 also gives an exact obstruction when the prime
is averaged. In that setting failure of cancellation is
equivalent to a positive fraction of dates lying on
long repetitions of one rational periodic word, together
with a specified large-prime divisibility condition.
All arguments are elementary. Compare the
[linear modulus threshold](MODULUS.md) and the
[different sum with clock phase](CLOCK.md). This classification
does not prove that an ordinary escape or extra cycle exists.

## 1. The finite projection and its error

Each word of positive exponents of length r and total l
has unique fixed rational point
$$
           v=\frac{\sum_{j<r}3^{r-1-j}2^{A_j}}{2^l-3^r}.          \tag{4}
$$
Here the clock is local to the word. Both numerator
and denominator are odd. The rotations of the word
give the subsequent states by uniqueness for the rotated
compositions. Thus they are all odd rationals. Conversely
a periodic point determines its exponents, since at
each step $a=v_2(3v+1)$ is forced. Every return word
from a phase v is a repetition of its primitive word.
For later use, if any word sends an odd rational to an
odd rational then all intermediate states are odd
rationals. A nonunit would give negative 2-adic valuation
after the next step, and it would remain negative.

Let $\mathcal V_K$ consist of all phases v of all cycles
with $L_c\le K$. Take $1\le K\le\lfloor(\log_2 q)/16\rfloor$.
By (4) numerators and denominators are bounded by $2^{3K}$.
These phases reduce injectively modulo q, to units, by
cross-multiplication. For weights $|b_i|\le1$ set
$$
   m_y=\frac1N\sum_{i<N:\ x_i\equiv y\bmod q} b_i .
$$
If a residue y occurs at two dates $i<j$ with
$A_{i,j}\le K$ then y is the reduction of the phase (4)
for that word, by the affine formula. Hence for every
residue not represented in $\mathcal V_K$ the number of
occurrences is at most $1+(C+2)N/K$, since
$A_{N-1}\le 2N+\log_2 x_0$. By character orthogonality
we have the exact error estimate
$$
 \mathbb E_\chi\left|\frac1N\sum_{i<N}b_i\chi(x_i)
          -\sum_{v\in\mathcal V_K}m_{v\bmod q}\chi(v)\right|^2
   =\sum_{y\ne0,\ y\notin\mathcal V_K\bmod q}|m_y|^2
               \le\frac1N+\frac{C+2}K .                         \tag{5}
$$
The coefficients in this estimate can even depend on q
if they are fixed before sampling the character.

For a phase v already in $\mathcal V_K$ two consecutive
occurrences of its residue with gap at most K in the clock
must have the exact return word starting at v. Therefore
at all but $1+(C+2)N/K$ occurrences the next exponent
is that of v and the next state has the residue of the
next phase of its cycle. This conclusion does not require
a prime average.

## 2. Limits and the budget on the exponents

Take the cumulative fractions, linearly interpolated, of
visits to each rational phase residue v. Any finite list
is well defined with distinct residues for large enough q.
By compactness and a diagonal subsequence, all these
functions have uniform limits. Using the last assertion
of §1 with $K=\lfloor(\log_2 q)/16\rfloor$, consecutive
phases of a fixed cycle have equal limiting cumulative
fractions. Indeed, up to $o(N)$ dates, each such occurrence
is followed by the next phase. The resulting inequalities
around the cycle imply equality. Write the common function
as $P_c(t)/r_c$. Each finite sum of the $P_c$ is nondecreasing
and 1-Lipschitz. This gives the first part of (2).

The same occurrence argument on a fixed finite list shows
that these phase contributions charge at least
$\sum_c (\bar a_c-1)P_c(t)$ to the lower limit of
$N^{-1}\sum_{i< Nt}(a_i-1)$, omitting the last date if
needed. The other terms of the latter sum are nonnegative.
Together with the total clock bound and then enlargement
of the finite list this proves the rest of (2).
On a fixed escaping path the states are distinct and
$\sum_{i<N}\log_2(1+1/(3x_i))=O(\log N)$ by the harmonic
sum. Telescoping the heights shows the clock through
$Nt$ is at most $\log_2 x_0+Nt\log_2 3+O(\log N)$,
giving (3).

At any fixed set of rational phases, their character values
converge jointly to the values of $\psi$. For any integral
monomial the expectation tests whether a fixed signed
rational product is one modulo q. This is eventually exactly
the test of equality to one in the rationals. The limiting
Fourier coefficients are thus precisely those of $\psi$.
Use (5) at finitely many times, taking K fixed first
and then to infinity. The limiting series is absolutely
and uniformly convergent since $\sum P_c(1)\le1$.
All processes $F_N$ are 1-Lipschitz, so the finite-dimensional
conclusion gives (1). In particular
$$
          \lim\mathbb E_\chi |F_N(1)|^2
                         =\sum_c P_c(1)^2/r_c                     \tag{6}
$$
on this subsequence, by orthogonality on the signed rationals.

## 3. Ordinary realization with changing starts

We detail the converse to prevent a rational cycle from
being interpreted as an ordinary periodic orbit. At stage k
keep a finite initial list of cycles increasing to all of
them. Partition $[0,1]$ into $2^k$ equal subintervals.
In each allocate durations to the listed cycles according
to the increments of their $P_c$. The unused time can
be given to a new rational cycle of period tending to
infinity, outside the list and of mean exponent at most
two. For example use a primitive word of ones with
exactly one two. Its least period is the word length
by uniqueness of the odd exponents. By (2) all these
allocations fit and their total duration weighted by mean
exponents is bounded uniformly in k.

Choose a prime q large enough that the phases used at
this stage and all listed phases reduce to distinct units,
and let the primes tend to infinity. Over $\mathbb F_q$
the two maps $F_a(x)=(3x+1)/2^a$ for $a=1,2$ act transitively
by positive words. Indeed they are permutations, so inverses
are positive powers. The group contains $F_2 F_1^{-1}$,
the dilation by $1/2$, and its conjugation of $F_1$
changes the constant term without changing the slope.
Thus a nonzero translation belongs to the group and yields
transitivity for a prime field.

Choose a large integer scale M. Use a whole number of laps
of each chosen cycle in its allotted duration times M,
rounding down, in any fixed order within each subinterval.
Join the desired residue phases between successive blocks
by the words just proved to exist. For fixed stage and q,
the total additional bridge length and clock and the loss
to rounding are bounded independently of M. Choose M
so large that they cost $o(M)$ as k increases. Thus the
resulting word, of length $N-1=M+o(M)$, has total clock
$A\ll M$ with a uniform implied constant. The cumulative
fractions for every fixed listed cycle converge as claimed
since the mesh tends to zero. At the level of an individual
phase, rounding within a lap also costs negligibly.

It remains to realize the word by ordinary distinct states
with the specified starting residue. For a word of total
clock A and length l the equation
$$
                    3^l x_0+C_{0,l}\equiv 2^A\pmod{2^{A+1}}
$$
prescribes one class of the initial integer, using the
numerator in (4). Its last state is an odd integer and,
by the same 2-adic argument as in §1, every intermediate
state is odd, hence an odd integer since only powers of
two could be denominators. Combine with the desired
residue modulo q by CRT. Taking M large enough relative
to $\log q$, choose a representative in
$[2^{A+5N},2^{A+5N+1})$. The states are positive, have
starting log height $O(N)$ and stay at least $2^{5N}$
through the word. Any repeat would give a positive cycle
of period at most N. By the elementary numerator bound
of [ORBIT](ORBIT.md) its states would be below $2^{4N}$.
Thus the path is simple, proving the converse.

## 4. What persists under an average over the prime?

Suppose the same path for each N is fixed before sampling a
uniform prime $q\in[Q,2Q]$ and then a uniform character,
where $Q\to\infty$ at any rate. For a fixed rational phase v,
partition the dates into classes by declaring $i<j$
equivalent if the actual exponent word between them
sends v to v **in the rationals**. Equivalently they
are separated by whole copies of the primitive return
word starting at v. This is an equivalence relation
by composition and cancellation of injective affine maps.
Each class consists of every return to that phase along
one maximal repetition, with singleton classes allowed.

For every sufficiently large Q, the set of sampled
primes for which $x_i\equiv v\pmod q$ is the same for
all i in a class, since the branch slope is a unit.
Call its fraction of the prime octave the weight of
the class. Then
$$
                \limsup_{N\to\infty}\mathbb E_{q,\chi}
                                         |F_N(1)|^2>0             \tag{7}
$$
if and only if some fixed v and some $\delta>0$ have
the following property on a subsequence. At least
$\delta N$ dates belong to classes **each** of size
$\ge\delta\min(N,Q)$ and weight $\ge\delta$.
Moreover at every such date either $x_i=v$ or
$\log_2 x_i\gg_{v,\delta} Q$ for large Q, since the nonzero
integer difference after clearing the fixed denominator
is divisible by the product of the indicated primes.

To prove the criterion, by (5) and orthogonality the
condition (7) is equivalent to some fixed phase v having
positive upper limit of its expected fraction of dates.
For necessity take K sufficiently large and then a
subsequence using the finite set $\mathcal V_K$.
Sufficiency follows by squaring the expectation as a
lower bound for the expected square. The expected fraction
is the average over dates of their class weights.

It remains to force large classes. Fix a weight threshold
$\epsilon>0$. For dates i and j in different classes
with $i<j$, a prime in both weight sets divides the
numerator of
$$
       \sum_{i\le t<j}3^{j-1-t}2^{A_{i,t}}+
                        (3^{j-i}-2^{A_{i,j}})v .
$$
This rational is nonzero by inequivalence, and its numerator
has log $O_v(A_{i,j})$. Thus the two weight sets intersect
in fraction $O_v(A_{i,j}/Q)$ of the prime octave.
Take one representative per class of weight at least
$\epsilon$ and group the representatives by division clock
in intervals of length $c_{v,\epsilon}Q$, for small enough
c that these pair intersections are at most $\epsilon^2/2$
within each interval. If there are m representatives
in it, the sum of their prime indicators has mean at
least $m\epsilon$ and second moment at most
$m+m^2\epsilon^2/2$. Hence $m\le2/\epsilon^2$.
There are only $O_{C,v,\epsilon}(1+N/Q)$ such classes
on the whole path.

If the expected fraction for v exceeds $2\epsilon$,
at least $\epsilon N$ dates are in classes of weight
at least $\epsilon$. Of these dates those in classes
of size below $\delta\min(N,Q)$ cost $O_{C,v,\epsilon}(\delta N)$
by the preceding count. Taking $\delta$ small proves
necessity. The reverse implication follows directly
by averaging the weights. This proves (7).
