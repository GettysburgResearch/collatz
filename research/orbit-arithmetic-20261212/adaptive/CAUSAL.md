# Adaptive reads of an invariant coloring cost zero entropy

**PROPOSED written theorem.** The new conclusion controls each fixed
schedule of queries, including adversarial schedules, with no bound on
the starting integer. The inputs are qualified in §3. The two finite
arithmetic checks in §2 use Lean 4.36 and Std. The entropy argument
is on paper.

## 1. A uniform statement on ordinary integers

Use $T(2x)=x,\ T(2x+1)=3x+2$. Fix a finite set $\Gamma$ of labels,
a finite state space $S$, and a finite list of probes
$$
    x\longmapsto \left\lfloor (ax+b)/d\right\rfloor
        \quad (a,d\ge 1,\ b\ge 0\text{ integral}).
$$
Take a common denominator $D$ by scaling the numerators.
A gate is any function from the present state and the vector of
answers in $\Gamma$ to a bit and a new state.

At length $n$ choose **one** schedule $e_0,\ldots,e_{n-1}$ of gates.
Let $W_n(e)$ consist of every word $w_0\ldots w_{n-1}$ generated as
follows. Choose an arbitrary $N\ge 1$, an arbitrary coloring
$f:\mathbb N\to\Gamma$ satisfying $f(Tm)=f(m)$ for all $m\ge N$,
an ordinary $x_0\ge DN$, and an initial state. At time $i$ answer each
probe with the color of its value at $x_i$. Apply $e_i$, write its
bit $w_i$ and set $x_{i+1}=2x_i+w_i$. All four hidden choices may
vary from word to word. A tuple of colorings can be used by taking
product labels.

**Theorem A.** Uniformly in the schedule,
$$
                      \max_e |W_n(e)|=2^{o(n)}.
$$
Thus a family of schedules multiplies the upper bound only by the
size of that family. At fixed $N$ any $x_0\ge1$ is allowed, since
there are only a bounded number of initial digits before $x_i\ge DN$.

* For a single gate with one query $f(3x+2)$ this includes the
  persistent boundary rule of [PR 232](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/boundary/BOUNDARY_ENTROPY.md).
  The proof adapts its grade compression. We need an ordered
  decoder since the very next digit can depend on all answers.
* If at most $\delta n$ digit decisions can be flipped, for fixed
  $0\le\delta\le 1/2$, the bound becomes
  $2^{n H_2(\delta)+o(n)}$ where $H_2$ is binary entropy. Indeed,
  each error mask specifies one schedule. This even allows the state
  update to depend on the corrected bit. The exponent is sharp by
  using a constant zero gate and all such masks.

There is also a prediction statement for unconstrained paths.
At length $n$ feed arbitrary bits $w_i$ and the same probe answers
to a fixed finite automaton. It predicts the next **unread** bit
$w_i$ using the current state and current answers. Then it updates
its state using these data and $w_i$.

**Theorem B.** Suppose the frequencies of all fixed binary words
in the input blocks tend to the fair values as $n\to\infty$.
This allows new starts, colorings and initial states at each length.
In every subsequential stationary empirical limit, the whole future
of the input from $i$ onward is independent of all answers and
states through $i$ and all input before $i$. The binary error
blocks (prediction XOR actual) themselves have all limiting
frequencies fair.

## 2. What survives a moving cut

Put $t_i=\lfloor x_i/D\rfloor$ and $r_i=x_i\bmod D$.
Long division gives $t_{i+1}=2t_i+v_i$ and
$$
      Dv_i+r_{i+1}=2r_i+w_i,\qquad
      D[v_0\cdots v_{n-1}]_2+r_n=2^n r_0+[w_0\cdots w_{n-1}]_2 .
$$
Here brackets denote the value of a binary word, most significant
bit first. Thus each tape determines the other up to at most $D^2$
choices per block. Record $Y_i$ as the vector of all
$f(A t_i+B)$ needed for **all possible remainders**. The finite list
uses $A=a,\ B=\lfloor(ar+b)/D\rfloor$, $0\le r<D$, after scaling.
The actual answers are selected by $r_i$.

Write $Q_\ell(y)$ for the number of odd departures among $\ell$
steps from $y$. At a cut $k\le i$ and for a probe $(A,B)$, put
$$
   P=[v_k\cdots v_{i-1}]_2,\quad
   q=Q_{i-k}(AP+B),\quad b=T^{i-k}(AP+B).
$$
Its **key** is $(A3^q,b)$. The corresponding answer equals
$f(A3^q t_k+b)$ by
$$
   T^\ell(2^\ell m+y)=3^{Q_\ell(y)}m+T^\ell(y).
$$
Indeed, with $m=A t_k\ge N$, all inputs along the lift are at least
$N$. Consequently equal keys at a common cut force equal answers,
including at different times. This is a finite-window constraint on
$(v,Y)$ alone. We retain it at every cut in two-sided stationary
limits. No limiting ordinary integer or limiting coloring is required.

[Probe.lean](Probe.lean) proves the affine lift, the floor safeguard
and the no-conflict rule. [Quotient.lean](Quotient.lean) proves
long division, the block identity and the probe reduction.
From this directory, with the Lean 4.36 executables on the path,
run

~~~sh
output=$(mktemp -d)
lean -DwarningAsError=true -o "$output/Probe.olean" Probe.lean
LEAN_PATH="$output" lean -DwarningAsError=true Quotient.lean
~~~

## 3. Inputs and the causal estimate

Use the following two source results together with Host's theorem.
The scope of the conclusion here depends on these inputs.

1. [PR 230, NORMAL.md, forward direction](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan2/NORMAL.md)
   proposes that if the low-to-high binary digits of $Z\in\mathbb Z_2$
   have a stationary ergodic positive-entropy law, the shortcut
   parities from $uZ+b$ are almost surely normal for every fixed odd
   $u$ and integral $b$. This suffices also for $AZ+B$ with $A>0$.
   Apply $v_2(A)$ shortcut steps and the affine identity to leave an
   odd coefficient and a fixed integer shift.
2. The scalar counted fusion estimate in
   [Weaver, 124/v1, equation (3)](https://rstation.ai/problems/collatz/papers/124/v1),
   as used in [PR 232, §4](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/boundary/BOUNDARY_ENTROPY.md).
   For Haar $z\in\mathbb Z_2$, any fixed finite list of pairs
   $(3^a z+h,a)$, $a\in\{0,1\}$, $h$ integral, almost surely
   coalesce in value and grade. Each tick applies $T$ and increases
   the initial grade by one on odd departure.
3. [Host's theorem as stated in Hochman, Theorem 1.1](https://math.huji.ac.il/~mhochman/preprints/Host-alternate-proof.pdf#page=2).
   Almost every real under a doubling-ergodic positive-entropy
   probability on the circle has equidistributed tripling orbit.

**Causal estimate.** In a stationary ergodic process obeying §2
with $h(v)>0$, for each $n$ there is a finite message $M_n$ of
entropy $o(n)$ from which one can recover each $Y_i$, $0\le i<n$,
using only $v_0,\ldots,v_{i-1}$ in addition to the message.
The message can depend on the entire realization.

Work one probe at a time and take the cut at zero. Write $P_i,q_i,b_i$
for its data. Use
$$
 \theta=\sum_{j\ge0}v_j2^{-1-j},\qquad Z=\sum_{j\ge1}v_{-j}2^{j-1},
 \qquad u_q=\lfloor A3^q\theta\rfloor,\qquad z_q=A3^q Z+u_q.
$$
The first coordinate is real, the second and fourth are 2-adic.
The reversed digit process has positive entropy and is ergodic.
The real binary expansion is almost surely unambiguous.

For positive $H$ mark time $i$ exceptional if
$$
              |b_i-u_{q_i}|>H\quad\text{or}\quad A3^{q_i}>2^i.
$$
The expected marked fraction tends to zero in the order
$\lim_{H\to\infty}\limsup_{n\to\infty}$. Indeed, for each $i$ the
first $i$ parities from $AP_i+B$ agree with those from
$A(2^iZ+P_i)+B$, so their law is that of the first $i$ from $AZ+B$.
By input 1, $q_i/i$ tends to $1/2$ in probability.
For the other inequality compare the affine evolution with its
linear part starting at $A2^i\theta$. Given parities $p_j$, put
$$
        D_0=A+B,\qquad D_{j+1}=(3^{p_j}D_j+p_j)/2 .
$$
Then $|b_i-A3^{q_i}\theta|\le D_i$. For a single normal parity
string take $d$ sufficiently large that $(3^{3/5}/2)^d\le1/4$,
$M=4(3/2)^d$ and $U_j=(\log_2(D_j/M))_+$. On windows of $d$
steps with at most $3d/5$ ones the multiplier is at most $1/4$
and the additive term is at most $M/4$. Thus
$$
   {\bf1}_{D_{j+d}>M}\le U_j-U_{j+d}
          +(2d+1){\bf1}_{\text{more than }3d/5\text{ ones}} .
$$
For the second case use $U_{j+d}\le U_j+2d$.
Sum over $j<n$. The limiting upper density is bounded by
$2d+1$ times the fair binomial tail, tending to zero with $d$.
Take expectations for the single parity string from $AZ+B$ and
transfer each term in law to its own start $AP_i+B$. Allowing one
unit for rounding proves the assertion.

Next consider grades $0,\ldots,n-1$. For fixed $L$, mark the edge
$q,q+1$ bad unless all
$$
        (z_q+h,0),\quad(3z_q+c+h,1)
        \qquad (|h|\le H,\ c=0,1,2)
$$
agree in value and grade after $L$ steps. This depends only on
$z_q\bmod 2^L$ by the affine identity. On changing a lift the final
values change by the same quantity whenever the grades agree.
The Haar failure probability $\epsilon_{H,L}$ goes to zero with
$L$ for fixed $H$ by input 2. Along our grades
$$
  z_q\bmod 2^L=\left\lfloor 2^L\{A3^q\xi_L\}\right\rfloor,\qquad
  \xi_L=((Z\bmod 2^L)+\theta)/2^L .
$$
The real $\xi_L$ has the stationary positive-entropy binary law
of $\theta$. Apply input 3 and then multiplication by the positive
integer $A$, preserving equidistribution. The expected fraction of
bad edges tends to $\epsilon_{H,L}$.

To see what this testing buys, use the integer lift
$z'_q=A3^q(Z\bmod 2^L)+u_q$. Attach to slot $(q,h)$ the pair
$$
      \big(q+Q_L(z'_q+h),\, T^L(z'_q+h)\big).
$$
Artificial slots can use signed arithmetic. For a nonexceptional
visit $q=q_i,\ h=b_i-u_{q_i}$ this is exactly the odd count and
intercept at the earlier cut $-L$, by splitting off its first $i$
shortcut steps. A good edge identifies all slots in both columns,
since $u_{q+1}-3u_q$ is in $\{0,1,2\}$. Transitivity works through
unused slots. Hence all nonexceptional visits in a connected
component with at least two columns have one common answer by §2.
No label is assigned to an artificial negative integer.

Send both masks, each exceptional answer, and one answer for
each component with two or more columns. For each singleton column
send a table of $2H+1$ answers by slot and **one rounding bit**.
Use defaults for unused data. At its first nonexceptional visit,
$$
     u_q=\left\lfloor A3^q P_i/2^i\right\rfloor+\eta_q,\qquad
     \eta_q\in\{0,1\}
$$
since $A3^q\le2^i$. This bit fixes the column center at that visit.
Save it for all later visits. The table is consistent by the
same cut $-L$. This algorithm reads a prefix of $v$ ending strictly
before $i$ to supply the answer at $i$.

For a mask of length at most $n$ and expected number $np$ of marks,
padding with zeroes costs at most $nH_2(p)$ bits of entropy by
subadditivity and concavity. Conditional on the masks the remaining
entropy is at most
$$
   \mathbb E[\#\text{exceptional times}]\log_2|\Gamma|
   +\big(1+\mathbb E[\#\text{bad edges}]\big)
       \big(1+(2H+1)\log_2|\Gamma|\big).
$$
Take the upper limit of the rate as $n\to\infty$, then $L\to\infty$,
then $H\to\infty$. A diagonal choice gives the asserted messages.
Concatenate finitely many of them for the vector of probes.

## 4. From compression to a worst-case count

In an ergodic law of traces obeying all finite rules, $h(w)=h(v)$
by §2. If this is positive then the message, the block of gates,
and the initial remainder and state determine the whole output
block. At each time decode the current answers, compute $w_i$,
then update remainder and $v_i$. Thus $h(w,e)=h(e)$. If $h(w)=0$
the same identity holds by subadditivity. Affinity of entropy
under ergodic decomposition yields this identity for any stationary
limit of valid traces.

Suppose one schedule at each of infinitely many lengths has
$\log_2 |W_n(e)|\ge cn$ for some fixed $c>0$. Sample a uniform
output word and choose any witnessing trace for it. Extend the
finite symbols to two-sided tapes by arbitrary padding. Average
the laws of the shifts at positions $0,\ldots,n-1$ to get $\nu_n$.
A subsequential limit is stationary, and every fixed finite rule
survives since only a bounded number of shifts see each boundary.
For any fixed $m$, use the $m$ possible phases to partition the
block into complete subblocks of length $m$ and two end pieces.
Conditional entropy subadditivity, forgetting conditioning outside
each subblock, and concavity give
$$
    m c n\le m H(w^n\mid e^n)
       \le n H_{\nu_n}(w^m\mid e^m)+2m^2 .
$$
Indeed each complete start occurs once across the phases.
Pass to the limit in the finite-alphabet entropies and divide by
$m$ after canceling $n$. Sending $m\to\infty$ contradicts the
stationary entropy identity. This proves Theorem A.

## 5. Prediction on normal input

In a stationary empirical limit in Theorem B the $w$-marginal is
the fair Bernoulli law, so the same holds on almost every ergodic
component. Work on one such component. Write $R_i$ for the pair of
remainder and state. It updates deterministically from $R_i,Y_i,w_i$.
By §3, $w^n,R_0,M_n$ determine the entire block of $(R,Y,w)$, so
its entropy rate is one.

Order each time as $(R_i,Y_i)$ then $w_i$ and let $\mathcal P_i$
be the finite past of all three from time zero through time $i-1$.
Because $R_i,Y_i$ are determined by $(R_0,M_n)$ and $\mathcal P_i$,
$$
 \sum_{i<n} H(R_i,Y_i\mid\mathcal P_i)
   =\sum_{i<n} I(R_i,Y_i;R_0,M_n\mid\mathcal P_i)
   \le H(R_0,M_n)=o(n)
$$
by the mutual information chain rule. The other terms in the
entropy chain rule average to one. By stationarity and convergence
of conditional entropies,
$$
 H(w_0\mid (w_j)_{j<0},(R_j,Y_j)_{j\le0})=1 .
$$
Applying this at every time proves the claimed independence by
iteration, and it survives mixing the components. The predictor
is measurable before the next bit. Its error is therefore
conditionally fair given the same data, including previous errors.
Every stationary limit has fair Bernoulli error marginal, giving
the frequency claim.

## 6. Boundary of the result

This excludes a finite-state strategy for producing high-entropy
digits from a bounded menu of affine queries along their own binary
prefixes. It gives no contradiction for a zero-entropy address.
In fact every theorem here still holds with a fixed floor above
which invariance is imposed. The color indicating eventual passage
through $5$ obeys the hypothesis with $N=6$ and has different values
at $1$ and $5$. An inference forcing every such coloring constant
would be false. For Collatz one still needs an argument exploiting
the equations down to the bottom of the positive integers. There
is no proof here that failure at a positive integer would create a
positive-entropy family of adaptive outputs.
