# Moving the real threshold separates finite positive cycle basins

Keep the odd-input setting and notation of the
[bounded-error sign calculation](ADAPTIVE_HAAR_AND_DEFECT.md).
For a fixed nonnegative real $L$ and integer $H\ge1$, let $k_L$
be the first odd arrival at which the real trajectory from $-H$ is
at least $L$. This includes only completed positive gaps and their
odd endpoints. For $L=0$ it is the previous sign clock $\kappa$.
Write $D_L$ for its total raw grade, $R_L=F_{D_L}(0)$ and $J_L$
for the least positive odd representative at conductor $3^{k_L}$.
Use $B_{>L}$ for the ordinary basin of all positive cycles whose
maximum **odd** state exceeds $L$. Then for fixed $L$,

$$
\begin{aligned}
 \mathbb E k_L &= \frac{\log H}{\log(4/3)}+O_L(1),\\
 \mathbb E\frac{3^{k_L}}{J_L}
          &=\tfrac12(\log3)\mathbb E k_L+O_L(1),\\
 \mathbb E\left[\frac{3^{k_L}}{J_L-R_L}-\frac{3^{k_L}}{J_L}\right]
          &=\sum_{v\le H\ {\rm positive\ odd}:v\in B_{>L}}\frac1v+O_L(1).
                                                                         \tag{1}
\end{aligned}
$$

No growth in $L$ is asserted for the constants. At $L=1$ the last
line selects precisely the nonstandard positive cycle basins. The
difference of the source-gap moments for $L=0$ and $L=1$ equals the
ordinary standard-basin harmonic count through $H$ up to $O(1)$,
while the pure ternary moments differ by $O(1)$.

## Landing on a sparse forbidden-pattern set

We use [Weaver 102, Theorem 1](https://rstation.ai/problems/collatz/papers/102)
as an additional written input. For any odd label set
$E\subset[1,M]$ the first-landing probability in $E$ from a uniform
odd octave of scale $X\ge M$ is at most
$C\exp(C\sqrt{\log M})(|E|/M+M^{-g})$ for an absolute $g>0$.
The failed-passage probability has a power bound as well. Thus sets
of cardinality $O_L(M^{1-\eta_L})$ have combined landing and failure
probability $O_L(M^{-c_L})$ for some $c_L>0$.

On every stopped word $F_{D_L}(-H)\in[L,(3L+1)/2]$, since each
odd gap acts by $r\mapsto(3r+1)/2^e$, $e\ge1$. The sign argument
still makes the least representative $J_L$ the image of the same
positive odd integer $V$ whether its source shift is $-H$ or zero.
After reaching zero the waiting time to reach $L$ has bounded mean
depending on $L$: a fixed run of gaps all equal to one takes even
zero above $L$ and independent disjoint potential runs can be tested.
Thus $\mathbb E(k_L-\kappa)=O_L(1)$ and Wald gives
$\mathbb E D_L=2\mathbb E k_L$.

For large $j$ consider positive odd sources in $[H2^j,2H2^j)$.
Set $M=\lfloor2^j/4\rfloor$. Except with probability $O_L(M^{-c_L})$
their first odd landing $w\le M$ has both of the following properties:

* $w> M^{1/2}$.
* The first $m=\lfloor(\log_2 M)/10\rfloor$ raw parity symbols
  from $w$ contain a run of $b_L$ consecutive odd decisions, where
  $b_L$ is any fixed integer large enough that $b_L-2$ consecutive
  unit gaps take a nonnegative real seed above $L$.

Indeed the first excluded set has at most $M^{1/2}$ labels. A raw
parity word of length $m$ fixes one binary residue, and partition
into disjoint blocks of length $b_L$ bounds the number of words
lacking the run by $2^m(1-2^{-b_L})^{\lfloor m/b_L\rfloor}$.
Each residue occurs at most $1+M/2^m$ times among the candidate
labels. This gives $O_L(M^{1-\eta_L})$ bad labels for some
$\eta_L>0$, and the cited landing estimate applies.

If the $L$-stop has not happened by the first $w$, the departure
from $w$ already makes $K\ge v/(3w)>H$. Consequently subsequent
real states are nonnegative. In the asserted run, even if its first
odd decision is the departure from $w$ itself, the remaining unit
gaps force the $L$-stop by the last odd arrival. On this event every
raw state from $w$ through that arrival is at least $w/2^m>M^{2/5}$.
If the stop occurred before the first landing, its odd endpoint
exceeded $M$, and if it occurred at that landing, its endpoint is
$w>M^{1/2}$. Thus all the good sources stop and their ordinary
endpoint exceeds $M^{2/5}$.

The preceding implications concern any actual positive source. When
summing stopped representatives, each can occur at most once. Thus
the total source mass above $H$ remaining unresolved, with weights
$1/v$ or $1/(v+H)$, is $O_L(1)$: on each octave enlarge to all
the exceptional sources and sum $O_L(2^{-c_Lj})$. Also the overshoot
error between the shifted source moment and the pure ternary moment
is $O_L(1)$, since the term from a representative $v$ is
$F_{D_L}(-H)/(J_L(v+H))$. Sum the good-source $O_L(M^{-2/5})$
and the exceptional fractions over the octaves; for $v\le H$ the
total is bounded directly using $F_{D_L}(-H)<J_L$.

For fixed $H,L$, the identification of the entire unresolved mass
with fixed ordinary survivors still holds. In the moving-representative
test of the bounded-error sign calculation, reserve a fixed positive
fraction of the $m$ binary digits after the sign-crossing interval to
contain an independent fixed run of $b_L+2$ raw odd symbols. The
failure probability remains exponentially small in $m$ and a final
odd arrival reveals the source stop. This gives the same summable tail
before taking the finite cutoff to infinity.

## Which small ordinary sources survive

An escape that crosses zero eventually crosses every fixed $L$:
$K_\infty>H$ while $A_{D_i}=U^i(v)/(v+K_{D_i}(v))\to\infty$.
A cycle with odd maximum $>L$ also eventually crosses $L$, since the
positive slope tends to zero and the shadow approaches the ordinary
cycle from below. A source entering a cycle of odd maximum $\le L$
cannot cross after entering its cycle.

Take $v\le cH$ with $c>0$ small enough using the absolute simple
orbit correction bound. Every escape there remains below zero, and
every source reaching a cycle with maximum at most $L$ remains below
zero before its first cycle entry. Thus precisely the escapes and the
basins of cycles with maximum at most $L$ remain unresolved in this
range. The omitted interval $cH<v\le H$ has bounded harmonic mass.
The positive unresolved terms at zero shift and at shift $-H$ are
therefore respectively
$\sum_{v\le H\ {\rm odd}:v\notin B_{>L}}1/v+O_L(1)$ and $O_L(1)$.
The negative odd integer survivors at the latter shift still have
harmonic mass $\frac12\log H+O(1)$.

Apply the two compensated source-drift formulas at this stop.
They give $\mathbb E[3^{k_L}/J_L]=(\log2)\mathbb E k_L-
\tfrac12\log H+O_L(1)$ by the overshoot estimate, and
$\mathbb E[3^{k_L}/(J_L-R_L)]=(\log2)\mathbb E k_L-
\sum_{v\le H,\ v\notin B_{>L},\ v\ {\rm odd}}1/v+O_L(1)$.
Use the first clock estimate and total odd harmonic asymptotic for (1).

This sharpening shows which ordinary mass each choice of positive real
threshold discards. None of these thresholds proves an upper bound for
the singular test at fixed conductor or excludes a positive nonstandard
cycle.
