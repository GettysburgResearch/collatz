# Prescribing the target while keeping the prime factors of a whole segment

**PROPOSED, conditional on the stated inputs.** Use the shortcut map
$T(2v)=v$, $T(2v+1)=3v+2$, and $S(x)=(3x+1)/2^{v_2(3x+1)}$
on positive odd inputs. Let $Q_t(x)$ count odd departures in the
first $t$ shortcuts. A first arrival from above at $y$ means
$T^t X=y$ and $T^i X>y$ for $0\le i<t$. We allow every positive
$y$ with $3\nmid y$, including $1$.

Here are three consequences of the sieve.

* For any finite odd trajectory $x_0,\ldots,x_r$ and any such target,
  we can lift the trajectory to $X_i=x_i m_i$ with the same gaps.
  The $m_i>1$ are pairwise coprime and squarefree, and coprime to
  **all** the $x_j$. The lifted start first arrives from above
  at the target. The same construction works for polynomial values.
* With only $O(r)$ shortcuts we can arrange $r$ consecutive rising
  steps through odd squarefree integers without prime factors $\le r$.
  This can be imposed on several fixed polynomials of those integers
  at once. A single infinite backward orbit through $y$ can have such
  stretches of positive lower density.
* With an arbitrary prescribed parity word one can match every
  repeated prime plus all primes $\le r$ with their exact exponents at
  every date through a word of length $r$, across all the targets.

All three allow the target $y$ to grow exponentially in the total
clock. If a component missing one exists, it can realize these same
finite arithmetic restrictions as the component of one. The arguments
do not infer convergence of a divisor from convergence of its multiple.

## 1. Inputs and the clock choice

Use the local odd-modulus comparison from
[PR 225, equation (1)][prog] and the central first-arrival lower
bound from [PR 230, equations (1)–(2)][arrive] only with modulus
one and no prefix. For repeated primes beyond the progression range,
use [Clusters §1](CLUSTERS.md), whose deep external input is truncated
Vojta. The companion [trajectory comparison](TRAJECTORIES.md)
uses these same sieve ingredients. These are explicit dependencies of
this proposed written argument.

Fix $A>0$ and $0<\eta<1/4$. For large $m$ take any prefix $w$ of
$s\le c m$ shortcut parities, with $h$ ones. Use
$$
 t=s+2(m-h),\qquad Z=2^t/3^m,\qquad
 I=(Z(y-\eta),Zy)\cap\mathbb N,\qquad y\le e^{Am}.                \tag{1}
$$
Constants $c,\delta>0$ below can be reduced finitely many times
and taken independent of the word and the target.
In particular $\log Z=m\log(4/3)+O(s)\asymp m$.
Write $X=u+2^s V$ for this word class with any representative
$u$ having word $w$. The number of starts in $I$ in this class
with $V$ in any specified residue modulo any odd $a\le e^{\delta m}$
and
$$
                    (Q_t(X),T^t X)=(m,y)                          \tag{2}
$$
is $\gg Z/(2^s a\sqrt m)$, and the relative frequencies of the event
(2) in these classes agree with the unrestricted word class up to
$O_B(m^{-B})$ in **absolute** error for any fixed $B$, choosing
$c,\delta$ for that $B$. One may also refine a prescribed class by
any odd modulus if the product is at most $e^{\delta m}$. Thus with
$B>1$ each individual refined residue has conditional probability
at most twice its uniform probability after conditioning on (2), for
large $m$.

To check this, write $Z'=(4/3)^{m-h}$ and
$T^s X=3^h2^{-s}X+\beta_w$, with
$0\le\beta_w\le(3/2)^s$. The image before restricting $V\bmod a$
has spacing $3^h$ in
$(Z'(y-\eta)+\beta_w,Z'y+\beta_w)$, of length $\eta Z'$.
The refinement selects a single residue of spacing $3^h a$.
This interval contains $(Z'(y-\eta/2),Z'y)$ for large $m$ since
$\beta_w=o(Z')$. On the smaller interval the unrestricted central
lower bound applies with $m-h$ odd steps and $2(m-h)$ shortcuts,
giving $\gg Z'/\sqrt m$ successes. The local progression comparison
applied on the larger interval at date $2(m-h)$ transfers the
probability to both residue classes. Its modulus hypothesis holds
for $c,\delta$ small. Each full residue in the larger interval
lifts to the intended start, by the affine formula and the prescribed
word. Rounding the residue counts costs exponentially small relative
errors. This proves the assertions.

The terminal pair suffices to certify strict arrival. Put
$R_j=T^j X-3^{Q_j(X)}2^{-j}X$. The fractions $R_j/T^j X$ are
nondecreasing. An odd departure at a value $\le y$ makes the next
fraction at least $1/(3y+1)$. This would force
$R_t\ge y/(3y+1)\ge1/4$ whereas $0<R_t<\eta$. A visit at or
below $y$ with only halvings remaining cannot end at $y$ in
positive time either.

### A bound for the large primes along the progression

The following uniform detail will be used twice. Fix a finite family
of nonconstant $F\in\mathbb Z[X]$ squarefree over $\mathbb Q$. Choose
$B=5$ above and fix a sufficiently small $\nu>0$ with $2\nu<\delta/2$.
There exists $\delta_0>0$ such that whenever $s\le\delta_0 m$ and
$a\le e^{\delta_0m}$, in a prescribed $V\bmod a$ class,
$$
 \Pr\left(\exists j\le s,\ F\in\mathcal F,\ p>e^{\nu m}:
       F(T^j X)=0\ \text{or}\ p^2\mid F(T^j X)
        \ \middle|\ (2)\right)\ll e^{-b m}                        \tag{3}
$$
for some $b>0$. Indeed $T^j X\le e^{C_A m}$ for a fixed $C_A$,
and these states along the $V$ progression have spacing
$a\,2^{s-j}3^{Q_j(u)}$. Apply Clusters §1 in dimension one with
$X$ there equal to $e^{C_A m}$, $\gamma=\nu/C_A$ and
$J>6/\gamma$. Divide the progression into consecutive groups of
$\lfloor e^{b' m}\rfloor$ terms. Choose $\delta_0,b'>0$ so small
that each group's image diameter is at most $e^{C_A m/J}$ and the
whole progression has length at least $e^{2b'm}$ in number of
terms. Each group then has $O(1)$ exceptional terms per observation.
Sum over the $O(m)$ observations, include any final partial group,
and divide by the lower conditional mass $\gg m^{-1/2}$.
We take $\delta_0<\delta/2$ throughout, so for smaller primes
$p\le e^{\nu m}$ even a refinement by $p^2$ is allowed in §1.

## 2. Lifting an actual ordinary segment

Fix a finite family $\mathcal F$ as above, including $F(X)=X$.
Let $x_0$ be any positive odd integer and let $x_i=S^i x_0$
for $0\le i\le r$, $r\ge1$. Require $F(x_i)\ne0$ on the specified
dates. Write
$$
  A_i=\sum_{j<i}v_2(3x_j+1),\quad
  U=r+1+\log x_0,\quad P=C_1(r+1)^2 U,
$$
with a sufficiently large constant $C_1$ depending on the family.
There exists $C_2$ depending only on the fixed parameters such
that for every integer $m\ge C_2 P$, every $y\le e^{Am}$ prime
to three admits a start $X>x_0$ satisfying (1)–(2) for a word
fixed by the original segment as below. Its first $r$ odd gaps
equal the original ones and, writing $X_i=S^i X$,
$$
                      F(X_i)=F(x_i)\,M_{i,F},                     \tag{4}
$$
where all $|M_{i,F}|>1$ are squarefree, have no prime factor $\le P$,
and are coprime to every $F'(x_j)$ in the list. Here $F'$ denotes
another member of the family, not differentiation. In particular
every originally occurring prime retains its exact order.

The $M_{i,X}$ for the identity polynomial are positive and pairwise
coprime. More generally $M_{i,F},M_{j,G}$ are coprime whenever their
affine substitutions in (5) below are coprime over $\mathbb Q$.
The clocks $m,t$ are common to every target for the given segment
and $m$. The construction gives $\gg Z/(D\sqrt m)$ starts for each
one, with $\log D=O_{\mathcal F}(P)$.

### Proof

One has $x_i\le 2^i x_0$ and $A_i\le 2i+\log_2 x_0$ by
$2^{A_i} x_i\le4^i x_0$. Choose
$$
  s=A_r+1+\left\lceil\log_2(1+\max_{i,F}|F(x_i)|)\right\rceil.
$$
Use the actual word of $x_0$ through $s$ shortcuts and the
representative $u=x_0$. Put
$$
 \begin{split}
  a&=\left(\prod_{i,F}\operatorname{odd}(|F(x_i)|)^2\right)
                 \prod_{3\le p\le P,\ p\ \mathrm{prime}}p ,
       \qquad D=2^s a,\\
  X&=x_0+D z,\qquad
  H_{i,F}(V)=F\big(x_i+3^i 2^{s-A_i} V\big),                     \tag{5}
 \end{split}
$$
where $\operatorname{odd}(u)$ strips the factors of two. Here
$s=O_{\mathcal F}(U)$ and $\log a=O_{\mathcal F}(P)$ by the
elementary Chebyshev bound. Take $C_2$ so large that the restrictions
in (3) hold. For this word $s>A_r$ ensures exact replay, with
$X_i=x_i+3^i2^{s-A_i}a z$.
All starts in $I$ have $z>0$ and $X_i$ grow sufficiently large
compared with $x_i$ that $|F(X_i)|>|F(x_i)|$. Indeed $X\ge
(1-\eta)Z$, $T^{A_i}X\ge 2^{-A_i}X$, and $\log |F(x_i)|=O_{\mathcal F}(U)$.

For an odd prime dividing any original value, the order of $a$
exceeds its order in each individual original value. Thus
$H_{i,F}(a z)$ retains the exact order of $F(x_i)$ at that prime.
The choice of $s$ does the same at 2. All other primes dividing
$a$ remain absent. Consequently the ratios in (4) are integers,
with every prime factor outside $D$ and greater than $P$.

Condition on (2) in the progression $X=x_0+D z$. For
$P<p\le e^{\nu m}$ with $p\nmid D$, the argument in (5) after
$V=a z$ has unit slope. By §1 and Clusters (7), each probability
of a repeat is $O_{\mathcal F}(p^{-2})$. Their sum over all
polynomials and dates is $O_{\mathcal F}((r+1)/P)$. Larger primes
are treated by (3).

For each pair of coprime $H_{i,F},H_{j,G}$ take their nonzero
integer resultant computed **before** $V=a z$. The log of its
absolute value is $O_{\mathcal F}(U)$ by fixed degree and the
coefficient bounds in (5). A common new prime must divide that
resultant. Each such prime is at most $e^{\nu m}$ after increasing
$C_2$. The chance that it occurs in a given pair is
$O_{\mathcal F}(1/p)$ by §1, since the reduction of the first
polynomial is nonzero for $p>P$, $p\nmid D$. Summing the log bounds
on the resultants shows that the total failure probability here is
$$
                  O_{\mathcal F}\left(
                \frac{(r+1)^2 U}{P\log P}\right).                 \tag{6}
$$
All losses together are less than $1/2$ for suitable fixed constants.
For the identity polynomial the roots are
$-2^{A_i}x_i/(2^s3^i)$, all distinct since
$2^{A_i}x_i/3^i$ strictly increases. This proves the pairwise
claim and completes the lift.

## 3. Long rising blocks and an infinite backward ray

Now fix any finite family of nonconstant squarefree polynomials
satisfying $|F(-1)|=1$, including $F(X)=X$. For example one may
add $X^7+X+1$. There is a constant $K$ such that for large $r$ one
can take $m=\lceil Kr\rceil$ in (1), prescribe $s=r+1$ odd
departures in a row, and require every $F(T^i X)$, $0\le i\le r$,
to be squarefree and have no prime factor $\le r$. This works for
every $y\le e^{Am}$ prime to three.

Indeed let $a$ be the product of the odd primes $\le C_3 r$ for
a sufficiently large fixed $C_3\ge1$. Prescribe
$$
            X=-1+2^{r+1}a z,\qquad
            T^i X=-1+3^i2^{r+1-i} a z\quad(0\le i\le r).
$$
The residue representative can equivalently be $2^{r+1}-1$.
The small primes are absent from every polynomial by construction,
and $\log a=O(C_3 r)$. Take $K$ large enough for §1. The same
single-polynomial estimates as in §2 leave total loss
$O_{\mathcal F}(1/C_3)+O(e^{-bm})$, which can be made less than
$1/2$. The inputs climb by a factor greater than $(3/2)^r$ over
these $r$ steps. Pairwise coprimality across dates is not required
in this linear-clock version.

For a fixed $y$ choose successive such arrivals, each time targeting
the preceding start. All these starts are $-1\bmod3$. With $A=1$,
$\log X\le\log y+C_4r$ for a fixed $C_4$, by (1). Thus one can
choose $r_j=r_1 B^{j-1}$ with a fixed sufficiently large integer
$B$ and sufficiently large $r_1$, so that every new target is
$\le e^{m_j}$ where $m_j=\lceil Kr_j\rceil$. To see this by induction,
$\log y+\sum_{i<j} C_4r_i\le Kr_j$ for these choices.
Concatenating at the targets gives one ordinary backward ray
through $y$ tending to infinity toward negative time, since each
segment stays above its target and the targets increase to infinity.
If $y$ is periodic choose the first start above its finite cycle
maximum. Subsequent starts and all intervening states then cannot
repeat except possibly on the terminal cycle. The initial start
of each new segment contributes $r_j$ successive rising departures
of the stated kind. Among the first $N$ dates counted backwards
from $y$, these departures have positive lower density. In fact
while entering segment $j$ we have already seen $r_{j-1}$ of them
and $N\le\sum_{i\le j} t_i\ll_B r_{j-1}$ for $j\ge2$. The
roughness threshold on these marked departures tends to infinity.

This ray is a sequence $(z_i)_{i\le0}$ of ordinary positive integers
with $Tz_i=z_{i+1}$ and $z_0=y$. Its negative end is not a positive
integer launch at time minus infinity.

## 4. Matching across every target

Fix $A>0$ and a finite family of nonconstant squarefree integer
polynomials in one variable. For all large $r$ prescribe **any**
word of $r$ shortcut parities. There are $t,m\asymp r$ and an
arithmetic record with the following simultaneous realization.

For each of the targets $1\le y\le e^{Am}$ prime to three,
exponentially many distinct starts have that word, first arrive
at $y$ from above at time $t$ with $m$ odd departures, and have
the given record. For every $0\le i\le r$ and every $F$ the record
includes all prime orders of $F(T^i X)$ at $p\le r$ and every
prime occurring at least twice, with its exact exponent. None of
the values vanishes.

In particular every requested target can use the *same* exact
repeated-prime data. This includes the empty set of repeated
primes outside a fixed multiple of $r$.

### One cylinder for all the small primes

We give the construction also for a fixed number $d$ of roles, with
one arbitrary word per role and fixed squarefree nonconstant
polynomials in $d$ variables. This will be useful for joint
observations in §5. In each role $j$ extend its length-$r$ word to
a length $s=O(r)$ word with representative $u_j$. Choose a single
class $V_j\bmod a$ in the representation $X_j=u_j+2^s V_j$,
where $\log a=O(r)$. The choices are to fix **all** the prime
orders up to $P=C_6r$ of the values
$$
                  F(T^{i_1}X_1,\ldots,T^{i_d}X_d),\qquad
                        0\le i_j\le r.                            \tag{7}
$$
Here $C_6\ge1$ is fixed. The chosen classes will also exclude
all zeros of these polynomials.

To do this write $e=\max_F\deg F$. At 2 choose an extension of
length $l_2=\lceil (d+2)e(r+1)\rceil$, so $s=r+l_2$.
Uniform lifts modulo $2^{r+l_2}$ yield affine images at dates
$i_j$ with 2-orders of slopes at most $r$ in the variable being
lifted, by [Trajectories (1)](TRAJECTORIES.md). Their joint
density relative to Haar is bounded by $2^{dr}$ (or use the
same bound on residues modulo $2^{l_2}$). The chance that any
given value vanishes modulo $2^{l_2}$ is
$O_F(2^{dr-l_2/e})$ by [Clusters (7)](CLUSTERS.md). This tends
to zero exponentially even after summing over (7). Fix successful
extensions in all roles.

For odd $p\le P$ use precisions
$$
 l_p=\lceil K\log r/\log p\rceil\quad(p\ge5),\qquad
 l_3=\lceil de\,r+K\log r/\log 3\rceil,
 \qquad a=\prod_{3\le p\le P} p^{l_p}
$$
with $K>(d+3)e$. Haar choices of $V_j$ give probability
$O_F(r^{-K/e})$ of vanishing modulo $p^{l_p}$ for each (7).
At 3 the added term pays the density cost $3^{dr}$, since each
date is at most $r$. The union bound over all the $O(r^{d+1})$
cases permits one common choice. This is a choice modulo $a$
by the Chinese remainder theorem. The prime counting bound gives
$\log a=O(r)$. Consequently these classes have all the asserted
properties.

### Keeping all larger prime squares out

Take $m=\lceil C_7r\rceil$, with $C_7$ sufficiently large.
In each role apply §1 to this prescribed cylinder with its own
target, number of ones $h_j$ in the extended word and clock
$t_j=s+2(m-h_j)$. At fixed targets, choose the starts independently
and uniformly in their cylinders conditional on (1)–(2).
There are $\gg Z_j/(2^s a\sqrt m)$ choices per role, exponential
in $r$. For each single observation (7) the probability of some
square of a prime $p>P$ dividing its value is
$$
                            O(1/(P\log P)).                       \tag{8}
$$
Indeed up to $p\le e^{\nu m}$ every joint residue of the $V_j$
modulo $p^2$ has conditional probability at most $2^d p^{-2d}$
by §1. All slopes are units and Clusters (7) therefore gives
$O_F(p^{-2})$. Summing by dyadic ranges gives the stated bound.
For larger $p$ repeat (3) in dimension $d$. Before imposing
(2), divide each progression of the free quotient variables
into groups of $\lfloor e^{b'm}\rfloor$ consecutive terms.
Use Clusters §1 with $X=e^{C_A m}$, $\gamma=\nu/C_A$ and
$J>6d/\gamma$, now taking $b'$ and $\delta_0$ sufficiently
small for that $J$. The images of product groups have
coordinate diameters $\le X^{1/J}$ since the slopes are at
most $3^s a$. The grid bound gives an $O(e^{-b'm})$ bad
fraction, including a possible clipped end in each coordinate
using the lower bounds for the progression lengths. Conditioning
on (2) in each role costs only $O(m^{d/2})$ altogether.
This proves (8).

In dimension one the union over $O(r)$ cases of (7) still has
failure probability $O(1/\log r)$, uniformly for every target.
Take $C_6=1$. The small prime orders already match and all larger
primes have order at most one. This proves §4 with a common
arithmetic record, independently of the number of targets.

## 5. An extension to simultaneous observations on several starts

Fix $d$ roles with arbitrary words as above and a finite set of
vertices in each role. Give each vertex any target from the same
range as in §4. Each requested observation picks one vertex of
each role and evaluates one (7) on their starts. For any fixed
$C_8>0$, one can realize **all** these requirements simultaneously
provided each vertex occurs in at most $C_8 r\log r$ requested
observations. More precisely, there is one start per vertex,
with the word and clock of its role and the prescribed first
arrival, such that the prime orders up to $r$ and all repeated
prime labels and exponents of every requested observation depend
only on the roles, dates and polynomial in (7). They are independent
of the choice of vertices and targets. There is no bound on the
total number of vertices.

To check this, choose all starts independently with the laws above.
The bad event for a request is that a prime $p>P$ has square
dividing its value. By (8) this has probability at most
$C_9/(C_6r\log r)$ for all sufficiently large $r$, where $C_9$
is independent of $C_6$. Indeed the residue bound uses only the
factor $2^d$ and Clusters (7), and the exponential tail is smaller
than $1/(P\log P)$ once $r$ is large for the chosen constants.
The event is independent of all events not using its vertices
jointly. There are at most $D=\lceil d C_8r\log r\rceil$
other events sharing vertices with it. Choose $C_6$ so that
$C_9/(C_6r\log r)\le1/(4D)$, and then choose $C_7$ as in §4.

Here is the needed finite local lemma argument. Put $u=1/(2D)$.
Induct on the size of a family of other events conditioned to be
absent. Under this conditioning the probability of the event in
question is at most $u$. Indeed first condition on absence of all
the non-neighbors, keeping the original probability. Further
conditioning on absence of the neighbors costs at most
$(1-u)^{-D}\le2$ by the induction hypothesis applied one neighbor
at a time. For no neighbors only independence is needed. This
also proves positivity of each conditioning event by multiplying
the successive lower bounds $1-u$. Thus there is positive probability
of no failures. The small-prime data depend only on (7), so this
realizes the claimed records.

## 6. Finite checks and scope

Running `python3 -B examples.py` from this directory gives two small
examples by direct enumeration. They illustrate the conclusions
without requiring any asymptotic estimates.

* The starts $39241,217321,305609$ respectively reach $1,5,7$
  from above after $82$ shortcuts, with $42$ odd departures.
  All have initial word $1011$. At dates $0$ through $4$
  the states are all squarefree and coprime to $3$, with one
  factor of two at date $1$ and none elsewhere.
* The odd segment $(3,5,1)$ has a lift
  $(2173443,3260165,611281)$ with respective multipliers
  $(724481,652033,611281)$. These are pairwise coprime,
  squarefree and free of primes at most $7$. This lift
  first reaches $7$ from above after $88$ shortcuts with
  $44$ odd departures.

For an actual launch one may specify its first $r$ parities,
or even require the arithmetic lift of §2. The resulting starts
can still change with $r$. A solution by this route would have
to force an arrival from a **fixed** ordinary launch, or a descent
below its class minimum. None of the lifts supplies that step.

[Replay.lean](Replay.lean) checks the cross-multiplied strict cap
argument and the exact low-bit replay formula. It also checks a
finite common-support implication. In particular for any finite
target list, an upper bound on the total missing probability
smaller than the available model mass would suffice for common
realization. The direct construction of §4 gives the record
without summing errors over the targets. The file assumes no
analytic estimates and does not formalize their proofs.

[prog]: https://github.com/GettysburgResearch/collatz/blob/bdcaaa01525a00fa1b07e5758eb42dbe7867e597/research/astra-open-range-20261130/explorer_a/LOCAL_TERNARY_PROGRESSION_LAWS.md
[arrive]: https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/arrival/FLOOR.md
