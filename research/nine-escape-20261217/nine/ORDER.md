# Distinct integer labels give mutually singular phases

**PROPOSED written theorem.** We use the one-step comparison of
[Center](CENTER.md) and [Transfer](TRANSFER.md). We give the
affine estimates explicitly, building on [mixed families][mixed]
and [Arm](ARM.md). This result concerns comparison of two limit
measures. Singularity with respect to length, as in
[Gauge](GAUGE.md), would not by itself imply it.

## 1. The separation result

Let $a=\log 2$, $b=\log 3$, $\nu=a-b/2$ and $T$ the positive
shortcut. On a set $C$ of positive integers suppose we have
two integer labels $l(x),g(x)$ satisfying the following whenever
$x>R$ for some fixed $R$.
$$
  \mathbf1_C(x)=\mathbf1_C(Tx),\qquad
  l(x)=1+l(Tx),\quad g(x)=(x\bmod 2)+g(Tx)\quad(x\in C).         \tag{1}
$$
Suppose $\theta(x)=a l(x)-b g(x)-\log x$ is bounded on $C$.
Its limit measure $\mu$ in natural density, counting zero off
$C$, exists. Indeed the argument of Gauge §1 works unchanged
on a compact interval containing all the values.

Let $C',l',g'$ satisfy the same assumptions, with measure $\mu'$.
If for all sufficiently large $x$,
$$
     x\in C\cap C'\quad\Longrightarrow\quad
                  (l(x),g(x))\ne(l'(x),g'(x)),                    \tag{2}
$$
then
$$
                         \boxed{\mu\perp\mu'.}                     \tag{3}
$$

In particular **all distinct translates** of one such real measure
by the group $a\mathbb Z+b\mathbb Z$ are mutually singular.
For disjoint components the two measures stay mutually singular
under arbitrary translations from that group. This uses constant
integer shifts of the labels. Examples of the hypotheses follow.

* For all starts visiting a fixed $y$, take $l,g$ to be time
  and grade at the **first** visit. Use $R=y$. The path is
  simple, so boundedness follows by Center §4. This applies to
  periodic $y$ as well. The unwrapped angle used here differs
  from the one to $y$ in [Diagonal](DIAGONAL.md) by $-\log y$
  before reduction modulo a period.
* For an escaping component with representative $y$ take
  $l(x)=t-j$, $g(x)=Q_t(x)-Q_j(y)$ when $T^t x=T^j y$. These are
  well-defined since the common future has no repetitions.
  The real angle, plus $\log y$, is a difference of two bounded
  corrections by Center §4.
* On the cycle of 1 and 2, reduce the real measure for first
  visits to 1 modulo $P=2a-b$. Its translates by distinct
  elements of $(a\mathbb Z+b\mathbb Z)/P\mathbb Z$ are mutually
  singular. Indeed reduce to (3) on the line by taking the
  countably many lifts. The same conclusion holds for the
  cycle angles of Diagonal with their respective periods.

Two different labels in the theorem may have the same domain.
With the same real phase conventions, the exact common part
of the two measures is the measure obtained by restricting to
starts where both labels agree. To see this, the agreement set
again satisfies (1) by cancellation. Remove it from both
domains and apply (3) to the remainders.

The proof couples samples at a sequence of geometric log heights.
For coincident limiting phases, the two samples at a high level
are related by a power of 2 and a power of 3 up to a short
interval. Small grade differences then force fusion. Large
differences cannot keep changing sign. The last statement
requires simultaneous control of many possible related integers,
proved in §§2–3. The centered grades have the same empirical
mean along these levels, contradicting persistent ordering.

## 2. Simultaneous affine estimates

Use a Haar binary anchor $X$ and a finite family $3^d X+u$ with
$d\ge0$, $u\in\mathbb Z$. Include $X$ in the family. A member's
effective grade after $s$ steps is $d+Q_s(3^dX+u)$. Fusion means
equality of both current states and effective grades. On a
cylinder of the first $s$ anchor bits the states are affine in
the unread bits, with slopes 3 to their effective grades. Thus
fusion, once attained, persists.

### Two members

Order a pair by effective grade and write the higher state as
$3^k$ times the lower plus $c$, with $k\ge0$, and
$J=\sqrt{|c|/3^k}$. There are absolute constants $0<r<1$ and
$C$ such that, conditional on the current cylinder,
$$
 \begin{split}
 \Pr(\text{no fusion by }s\text{ further steps})
       &\le C(1+k+r^k J)/\sqrt{1+s},\\
 \Pr(\text{signed gap ever reaches }-D)
       &\le C(1+r^k J)/D\qquad(D\ge1).                            \tag{4}
 \end{split}
$$
The signed gap in the second assertion keeps its original
orientation. We take integer $D$. These estimates follow from
the pair argument in Arm §§2–4, as detailed next.

Until the first tie the embedded gap at mismatches is simple
symmetric random walk. The mean holding at $j>0$ is
$O(1+v_2(j))$, by the matched valuation calculation of Arm §3.
To bound the first tie time, stop at zero or $K=\lceil\sqrt s\rceil$,
assuming $1\le k<K$. The upper exit has probability $k/K$.
Expected visits at each $j<K$ are at most $2k$, by gambler's
ruin. Thus expected time to exit is $O(kK)$, giving a tie
time tail $O(k/\sqrt s)$ by Markov. Other $k$ are immediate.

With $r$ chosen as in Arm §3, the conditional expected $J$ at
the first tie is at most $r^kJ+C$. Indeed the potential
$r^kJ$ acquires additive error at most $r^{k-1}$ per step at
positive gap and the expected visits at $j$ are at most $2j$,
with the stated mean holding times. At successive ties,
including consecutive ties, the sampled $J$ has drift
$\mathbb E(J_{\rm next}\mid\text{current})\le\chi J+C$ for
$\chi<1$, as in Arm §4. The expected number of tie visits
before fusion from a tie is $O(1+J)$. For details, outside
a fixed bounded set the drift is at most $-1$, so the expected
number of visits to reach that set is at most the starting $J$.
Inside, the explicit finite tapes of Arm §4 fuse with a uniform
positive probability within a fixed number of tie visits.
Starting a trial in the bounded set, the expected $J$ after
this many visits is bounded by iteration, taking zero after
fusion. Hence the expected cost through the trial and any
return on failure is bounded. Sum over the geometrically
bounded probabilities of reaching each trial.

Each excursion from a tie has duration with tail $O(1/\sqrt s)$
by the first tie bound at gap one. Thus its duration truncated
at $s$ has conditional mean $O(\sqrt s)$. Sum the truncated
costs up to fusion and apply Markov. Together with the initial
tie estimate this gives the first inequality of (4). Each
excursion has conditional probability at most $1/D$ of reaching
signed gap $-D$ by gambler's ruin. Summing over visits proves
the second inequality.

### A whole interval of arms

Take all $0\le d\le D$ and $|u|\le 3^d M$, $M\ge1$, and set
$L=1+D+\log(2M)$. Write $N_s$ for the number of distinct
surviving labels (state and effective grade) at date $s$.
For $s\ge C L$,
$$
                   \mathbb E(N_s-1)\ll L/\sqrt s.                 \tag{5}
$$
We recall the compression argument of [mixed families][mixed].
At date $j$, writing $X=v+2^j Z$ with $0\le v<2^j$, one label
has state $3^q Z+c$, and we put $R=c-3^q v/2^j$. With branch
bit $e$, $R$ updates to $(3^e R+e)/2$. Its expected square root
in absolute value is at most $\chi\sqrt{|R|}+1$ by fairness,
$\chi<1$. At a fixed grade, distinct $R$ are spaced by at
least one. For the sum
$W_j=\sum(1+\sqrt{|R|})$ over distinct labels, this gives
$$
           \mathbb E W_{j+1}\le\rho\mathbb E W_j+C(1+D+j)
                        \qquad(\rho<1).
$$
Indeed absorb the bounded additive errors for large $|R|$
into the negative drift, counting only boundedly many remaining
terms per grade, with all grades in $[0,D+j]$. Fused labels
can only decrease the weight. Since $W_0\le\exp(C L)$,
at $m=\lceil C' L\rceil$ for large enough $C'$ we have
$\mathbb E W_m\ll L$ and subsequently
$\mathbb E W_j\ll L+j$.

Sort by grade at $m$ and apply (4) to each adjacent pair.
The gaps sum to at most $D+m$ and the pair's $J$ is at most
$\sqrt{|R_1|}+\sqrt{|R_2|}$ by cancellation. Each cut with
an unfused adjacent pair contributes at most one to the upper
bound for $N_s-1$, even if the final order changes. Thus (5)
holds when $s\ge2m$, proving the assertion. In particular
$O(L/\sqrt s)$ bounds the probability that any member fails
to fuse with the anchor.

## 3. A bound for reversed order

Fix a constant $C_1$ and use large real $B$. Draw an integer
$x$ with weights proportional to $1/x$ on $[e^w,e^{w+1})$,
$B-a\le w\le B$. Write $M=\exp(5B^{0.05})$. Consider
simultaneously all integers $d,p,y$ with
$$
 B^{0.4}\le d\le B^{0.51},\quad |p-(b/a)d|\le C_1,
        \qquad |2^p y-3^d x|\le 3^d M.                            \tag{6}
$$
In particular $p>0$ and $y>0$ for large $B$. For any fixed
$c_0>0$, outside probability $O(B^{-c})$ for some $c>0$,
**none** of these choices satisfies
$$
        d+Q_s(2^p y)-Q_s(x)\le -c_0 B^{0.4}
               \quad\text{at any }s_0\le s\le\lfloor B\rfloor,
               \qquad s_0=\lfloor B^{0.61}\rfloor.                \tag{7}
$$

First, uniformly in (6), $d+Q_{s_0-p}(y)-Q_{s_0}(x)$ is at
least $(\nu/(2a))d$ outside exponentially small probability
in a power of $B$. For fixed $d,p$, possible $y$ have form
$\lfloor3^d2^{-p} x\rfloor+v$ with $|v|\le C M+1$. For each
fixed $v$, each such integer has probability $O(e^{-B})$ and
lies in an interval of length $O(e^B)$, since $3^d2^{-p}$ is
bounded above and below. Thus the deviation of $Q_{s_0-p}(y)$
from $(s_0-p)/2$ by more than $\nu B^{0.4}/(8a)$ has probability
$O(e^{-c B^{0.19}}+2^{s_0}e^{-B})$ by covering complete parity
periods and a remainder. The same holds for $Q_{s_0}(x)$.
A union bound over $\exp(O(B^{0.05}))$ choices suffices since
$d-p/2=(\nu/a)d+O(1)$.

For the rest consider the entire family in (5) up to
$D=\lceil B^{0.51}\rceil$. Include arms that need not satisfy
the divisibility in (6). The test that **some** label with
gap $k\ge(\nu/(2a))B^{0.4}$ above the anchor at $s_0$ later
satisfies (7) uses only the first $\lfloor B\rfloor$ binary
bits of $x$. Hence we may use Haar with additive error
$O(2^B e^{-B})$ by interval counts and partial summation.
At $s_0$ the expected label count is $O(B^{0.205}+1)$ by (5)
and the expected weight $W_{s_0}$ is $O(B^{0.61})$.
Discard $\sqrt{|R_x|}>B^2$ for the anchor at cost $O(B^{-2})$
by its individual drift bound. For each remaining label of
positive gap the initial $J$ in (4) is at most
$B^2+\sqrt{|R|}$. Summing the second bound of (4), conditional
on the cylinder at $s_0$, now costs
$$
        O(B^{0.205-0.4})+
        O\!\left(r^{c'B^{0.4}} B^3\right).
$$
This proves the claim. The restriction to the aligned starts
in (6) was used only up to $s_0$.

## 4. Coupling at closely spaced log heights

Take $B_i=(17/16)^i$ and put
$$
   R_i=\exp(-B_i+B_i^{0.05}),\qquad
   t_i=\left\lfloor (B_i-B_{i-1})/\nu-B_i^{0.65}\right\rfloor .
$$
For large $i$ we have $B_i^{0.61}<t_i<B_i/2$. We record the
properties needed of a joint law with a top angle $\Theta$
and samples $x_i$ at these levels. The top angle has law
$\mu$, with a separate cemetery point of mass $1-\mu(\mathbb R)$.
Unconditionally, each $x_i$ has a mixture of the harmonic laws
in §3 with $B=B_i$. On top membership, meaning the top angle
is real, the following hold almost surely for all sufficiently
large $i$.

* $x_i\in C$ and $|\theta(x_i)-\Theta|\le2R_i$.
* With $B=B_i$ there are integer durations $L_i$ and grades
  $G_i$ such that
  $$
  \begin{split}
    l(x_i)-l(x_{i-1})&=L_i,\qquad g(x_i)-g(x_{i-1})=G_i,\\
    aL_i-bG_i&=B_i-B_{i-1}+O(1),\\
    G_i-Q_{t_i}(x_i)&=(L_i-t_i)/2+O(B^{0.36}).                    \tag{8}
  \end{split}
  $$
* The centered grades obey
  $$
     |g(x_i)-B_i/(2\nu)|\le B_i^{0.51}/4,\qquad
     \frac1m\sum_{i\le m}\frac{g(x_i)-B_i/(2\nu)}{\sqrt{B_i}}
                        \longrightarrow0.                         \tag{9}
  $$
  Ignore any finite initial exceptions in this average.

Here is a construction, spelling out the changes from Gauge §§2–3.
Start at the finite top level $K$ with scale $w_K=B_K$ and
harmonic sampling on $[e^{w_K},e^{w_K+1})$. At each level $i$
take an independent fair tape and follow increments $-a+b e$
from $w_i$ to the first crossing of $B_{i-1}$. Write $L_i,G_i$
for the duration and grade, $w_{i-1}$ for the stopped scale in
$[B_{i-1}-a,B_{i-1}]$. Couple the integer samples as in Gauge,
keeping the exact pair of labels on membership and ensuring
$$
  |Q_{t_i}(x_i)-Q_{t_i}^{\rm tape}|\le h_i=\lfloor B_i^{0.03}\rfloor
$$
and log-position displacement at most $R_{i-1}$, outside
probability $O(B_i^{-2})$ per transition.

For the error details, partition the log-position interval
$[0,1)$ into $\lceil R_{i-1}^{-1}\rceil$ equal cells. Until
crossing, the ordinary lengths of their scaled intervals have
logarithms at least $B_{i-1}^{0.05}-O(1)$. For the first
$t_i-h_i$ steps the comparison at $h_i$ further steps thus
costs $O(B_i^{-5})$ per step by Transfer (9) with sufficiently
large exponent, including ordinary rounding and block errors.
It preserves both the initial exact labels and the grade at
$t_i$, since these are determined from the intervening grade
and endpoint, all intervening genuine states exceeding $R$.
Stop the replacements on any premature crossing. Its probability
by time $t_i$ on the fair tape is $O(\exp(-c B_i^{0.30}))$ by
maximal bounded-increment deviation, so we may count it as
failure. More explicitly, when comparing successive numbers
of replacements the already crossed prefixes are left unchanged,
and the newly crossed ones may be discarded at their total
fair probability. From $t_i-h_i$ onward compare just the two
labels until crossing, using the same $h_i$ for class removal.
The remaining $h_i$ bits before reading the grade affect its
error by at most $h_i$. The expected duration is $O(B_i)$,
so the errors sum as claimed. Coupling uniform-on-cell to
harmonic sampling costs $O(R_{i-1}+e^{-B_{i-1}}/R_{i-1})$ at
each end. Conditional on the tapes strictly above $i$ the
unrestricted $x_i$ has the required harmonic law, as in Gauge.

With probability $1-O(B_i^{-2})$ we also have
$0\le L_i-t_i\le 2B_i^{0.65}+2$ and the fair grade from $t_i$
to $L_i$ differs from half this duration by at most $B_i^{0.36}$.
Use maximal bounded-increment deviation through the first
crossing window, then on a stretch of $O(B_i^{0.65})$ bits
after $t_i$. Thus (8) holds on successful transitions with
these additional estimates.

Take a weak subsequential limit as $K\to\infty$ including the
top angle (cemetery off $C$), all lower samples, durations,
grades and fair grades at $t_i$. This is possible by the
compact angle range and coordinatewise tightness on the
countably many discrete coordinates. For example take diagonal
subsequences of finite-dimensional laws. The marginal bounds
persist. The top angle law is as claimed by convergence in
Gauge §1 on the line. With all transitions above a fixed $J$
successful, membership propagates down to $J$ and the angle at
each $i\ge J$ is within $2R_i$ of the top angle by summing
displacements. On this event the assertions through (8) hold
on top membership simultaneously. These conditions for each
finite list of coordinates are closed, so the failure probability
in the limit is at most $O(\sum_{i>J}B_i^{-2})$. Let $J$ grow.

Finally put $S_i=Q_{t_i}^{\rm tape}-t_i/2$. These are centered
independent binomial sums in the unrestricted law. By (8) and
the grade tolerance,
$$
    G_i-\frac{B_i-B_{i-1}}{2\nu}
          =\frac a\nu S_i+O(B_i^{0.36})
$$
on all sufficiently high successful transitions. Summing gives
(9). For details, the partial sums $\sum_{j\le i}S_j$ are
$O(B_i^{0.505})$ eventually almost surely by the binomial tail
and Borel–Cantelli. Their normalized empirical averages converge
almost surely to zero since
$$
        \sum_{i\le m}B_i^{-1/2}\sum_{j\le i}S_j
          =\sum_{j\le m} S_j\sum_{j\le i\le m} B_i^{-1/2}
$$
has a bounded-increment exponential moment bound with variance
parameter $O(m)$, by independence of individual fair bits and
$\sum_{i\ge j} B_i^{-1/2}\ll B_j^{-1/2}$. The geometric sum of
the errors through $i$ is $O(B_i^{0.36})$, negligible after
normalizing. These almost sure conclusions carry over to all
submeasures of the joint law.

## 5. Proof of separation

Assume $\mu,\mu'$ have a common submeasure of positive mass.
Lift it to a joint law of two towers as in §4 on which the real
top angles coincide, with marginals dominated by their
unrestricted laws. This uses conditional distributions given
the angles on standard Borel spaces. We keep the positive
common mass, so the law here is a subprobability. All almost
sure assertions of §4 hold in it for both towers.

At a high level let $B=B_i$, $x=x_i$, $y=x'_i$, and put
$d_i=g(x)-g'(y)$, $p_i=l(x)-l'(y)$. First orient the two
samples so that $d=d_i\ge0$ and write $p=p_i$, interchanging
the systems and negating both differences if necessary. By
(9), $d\le B^{0.51}$ eventually. The angle bounds give
$$
    |ap-bd+\log(y/x)|\le4R_i,\qquad
    |2^p y-3^d x|\le3^d\exp(5B^{0.05}).
$$
Also $|p-(b/a)d|\le C_1$ for a fixed constant since the
logarithms are within $O(1)$ of $B$.

For $p\ge0$ the aligned state $Y=2^p y$ has labels
$l'(Y)=l(x)$, $g'(Y)=g(x)-d$. Fusion with $x$ at effective
initial grade $d$ by time $\lfloor B\rfloor$ is impossible.
All states through this time exceed $R$ and the threshold in
(2), since $T^j x\ge2^{-j}x$ and likewise for $Y$. Fusion would
therefore give a large common state with agreeing labels by
(1). When $p<0$ it is bounded in absolute value. Use
$Y=T^{-p}y$ instead, with the adjusted grade $d+Q_{-p}(y)$.
Indeed $y=2^{-p}3^d x+v$ for an integer
$|v|\le 2^{-p}3^d\exp(5B^{0.05})$, so
$$
       Y=3^{d+Q_{-p}(y)}x+T^{-p}v,
$$
using the affine identity on signed offsets. Its offset has
absolute value at most $C3^{d+Q_{-p}(y)}\exp(5B^{0.05})$.
Again the labels must differ after any putative fusion,
which is impossible.

Apply (5) at $s=\lfloor B\rfloor$ to all arms up to
$D=\lceil B^{0.4}\rceil+O(1)$ with this offset range. Transfer
from Haar costs $O(2^B e^{-B})$ as in §3. Failure probability
$O(B^{-0.1})$ is summable in $i$ and applies to either
orientation by marginal domination. Thus eventually
$$
                          |d_i|>B_i^{0.4}.                         \tag{10}
$$
For later use, the same argument with
$D=\lceil\epsilon\sqrt B\rceil+O(1)$ gives
$$
       \limsup_i\Pr\{|d_i|\le\epsilon\sqrt{B_i}\}\ll\epsilon     \tag{11}
$$
in the common subprobability, for every fixed $0<\epsilon<1$.
The exceptional events where the eventual angle and label
relations have not yet begun have probability tending to zero.

Now keep the orientation with $d_i>0$ at level $i$. With
summably small failure probability the second sample satisfies
$$
    Q_{t_i-p}(y)=Q_{t_i}(y)-p/2+O(B^{0.36})
$$
simultaneously for all $0\le p\le C B^{0.51}$, by its
unrestricted harmonic marginal and the binomial bound through
date $t_i$. Thus, retaining this orientation also at $i-1$,
(8) gives
$$
 \begin{split}
   d_i+Q_{t_i}(2^p y)-Q_{t_i}(x)
     &=d_i-G_i+G'_i+(L_i-L'_i-p)/2+O(B^{0.36})\\
     &=(\nu/a)d_{i-1}+O(B^{0.36}).                               \tag{12}
 \end{split}
$$
Indeed $d_i-G_i+G'_i=d_{i-1}$ and
$L_i-L'_i=(b/a)(G_i-G'_i)+O(1)$, while $p=(b/a)d_i+O(1)$.
If $d_{i-1}<0$, (10) would make the right side at most
$-c_0 B^{0.4}$ for some absolute $c_0>0$. This contradicts
§3 at $s=t_i$ outside a summable exceptional set. The same
holds for the opposite orientation. Borel–Cantelli shows
that in the original orientation $d_i$ has a constant sign
eventually almost surely.

By (9) the empirical mean of $d_i/\sqrt{B_i}$ tends to zero.
Its eventual constant sign therefore forces the empirical
mean of its absolute value to tend to zero as well. For each
fixed $\epsilon>0$, the proportion of indices with
$|d_i|\le\epsilon\sqrt{B_i}$ tends to one. Integrate this
statement in the common subprobability and use (11). Its mass
is $O(\epsilon)$ for every $\epsilon$, a contradiction. This
proves (3).

## Evidence and scope

[check_order.py](check_order.py) checks finite label shifts,
compressed families and the algebra in (12). The estimates
and limiting construction are written arguments. The result
separates the phase measures of different components, while
the possibility of more than one component is still open.

[mixed]: https://github.com/GettysburgResearch/collatz/blob/df768cc753e902553a54333e65e9188cb275a91a/research/astra-global-pursuit-20261128/dynamics/MIXED_AFFINE_FAMILIES.md
