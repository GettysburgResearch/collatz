# The entropy of prescribed trit labels at bias one third

**Proposed written theorem.** This estimate uses [Four §1](../pressure/FOUR.md)
with [Renewal](../pressure/RENEWAL.md), [Interior](INTERIOR.md) and
the pure-mask bounds [Edge §2](../pressure/EDGE.md).
No Subspace Theorem is needed for this estimate. The ideas of [Gaps][gaps] and [Cuts][cuts]
are important here. Logs, entropies and divergences use base two.

## 1. The bound

Use the ordinary clock of [Thermal §2](../inverse/THERMAL.md).
Take b independent bits with probability one third of a one.
The clock t reveals the grade of the final pair and that of the
preceding bits. Write $\pi$ for its law, k for its total grade,
$M=2^b$, $Q_t=3^k$, $\gamma=\log 3$. At this clock let
$$
 \Phi_t(x)=\mathbb E[e^{2\pi i xD(w)}\mid t],\qquad
 D(w)=\sum_{j:w_j=1}2^j 3^{\sum_{j<l<b} w_l}.
$$
Take **any** joint law of n clocks, labels and phases satisfying
$$
             Q_{t_i} x_{i+1}=M x_i+a_i,
 \qquad -1/2<x_i\le 1/2,\quad x_i\ne0,\quad a_i\in\mathbb Z .
$$
In particular the initial phase need not be deterministic.
Let $\mathcal P_i$ give $x_0$ and all clocks and labels before i.
It can include further information, with the fields increasing.
Define
$$
 \begin{aligned}
 d_i&=D(\mathcal L(t_i\mid\mathcal P_i)\Vert\pi),&
 K&=\mathbb E\sum_{i<n}d_i,\\
 w_i&=-\log|\Phi_{t_i}(x_{i+1})|,& W&=\mathbb E\sum_{i<n}w_i,\\
 S&=H((a_i)_{i<n}\mid(t_i)_{i<n}),&
 J&=\mathbb E\#\{i<n:a_i\ne0\}.
 \end{aligned}
$$
The initial phase and past are **not** supplied in S. We claim
that for all sufficiently large fixed b
$$
 \boxed{\qquad
 S\le 6.55 K+6.2 W+C_b\log(n+2).\qquad}                         \tag{1}
$$
The constants are independent of n and of the path law. We can
suppose $W<\infty$.

One use is on a list of disjoint intervals with expected sum of
$\log(2+\text{length})$ equal to $o(B)$, where B is the expected
number of jumps in an ambient path law. Let the data specifying the
list have entropy $o(B)$. Give those data at the start, apply (1)
conditionally on them, and drop conditioning on the other clocks
in the entropy upper bound for each string. Thus the entropy of
**all** the prescribed strings given the clocks is at most
$$
             6.55 K_{\rm list}+6.2 W_{\rm list}+o(B).           \tag{2}
$$
Use the enlarged history, with only the extra list data supplied,
for the causal clock divergences throughout the argument using (2).
Their full sum increases by at most the entropy of the data,
by the chain rule. A bounded extra label at a boundary may simply
be supplied. No assumptions about the lengths between the intervals
or the future after their ends enter (1).

Here is the structure of the proof. A run of zeros can end in
many ways, but unless paid for by nearby jumps, its exit date is
almost forced by the starting phase. Its clock grades then pay for
the log length. Error in this prediction due to the depth at exit
is paid by two ordinary or trit frequency bounds. After the
positions have been given, reverse exposure of the labels uses
the fourth moments over a dyadic grid. A final estimate with b
large absorbs bounded costs per jump.

## 2. Clock payments and depths

Put
$$
   D_i=-\log|x_i|,\qquad U_i=1+D_i/b,
   \qquad k_i=\log_3 Q_{t_i}.
$$
Here $D_i$ denotes depth, distinct from the digit $D(w)$.
Call a grade typical if $|k_i/b-1/3|\le\delta$ for a sufficiently
small fixed $\delta>0$. Take it small enough to use the uniform
results around one third in §3 and §6, and $\gamma k_i<.6b$
for a typical grade. Throughout, C and constants with subscripts
other than b can be chosen independently of b large enough.
A factor $C_b\log(n+2)$ may change between estimates.

We first record
$$
          \mathbb E\sum_{i<n}U_i^{-2}\le C(1+J+K/b).             \tag{3}
$$
On a zero label, $D_{i+1}=D_i-b+\gamma k_i$. The increase
in $1/U$ is at least $.4/U_i^2$ for a typical grade and at
least $-1/U_i^2$ always on a zero. A jump costs at most one
in the potential. The conditional probability of an atypical
clock is $O((d_i+1)/b)$ by the binary event divergence inequality,
since its reference probability is exponentially small in b.
Sum and absorb the term $O(1/b)$ times the left side.

We will also need, for every $\epsilon>0$,
$$
 \mathbb E\sum_{i:a_i\ne0}\log\min(U_i,n+1)
                 \le C_\epsilon J+\epsilon K+C_\epsilon\log(n+2).
                                                                    \tag{4}
$$
We detail the uniformity in b. Call the h zeros between successive
jumps irregular if their total drift $\sum(b-\gamma k_i)$ is
below $.25 b h$. The expected sum of their lengths is $O(J+K)$.
Indeed from just after a jump the reference probability of
irregularity at any prescribed length h is $O(2^{-c b h})$.
Use a fresh clock from $\pi$ at every step with the same causal
label kernels. For each run the exponential moment of a small
positive multiple of its irregular length is bounded by a constant,
even with its exit rule, by summing over lengths. The intervals,
including each exit jump, are disjoint in this scan. The entropy
variational inequality or its successive conditional version
therefore gives the asserted bound. More explicitly, at each
entrance the expectation of the payment minus a constant is at
most the sum of expected $d_i$ through the stopping date, by
the stopped chain rule. Extra observations in the histories may
be sampled with the same conditional kernels under the comparison
law. A final run with no exit can be charged in the same way.

At a jump i with $U_i$ large, for $1\le j\le c U_i$ within
the path,
$$
                        U_{i+j}\le C_1 j.                         \tag{5}
$$
In the expanded equation for $Q_{[i,i+j)}x_{i+j}$ the first
term $M^j x_i$ has magnitude below $1/2$. The remaining integer
sum starts with $M^{j-1}a_i$ and every subsequent term is divisible
by $Q_{t_i}$. Here $0<|a_i|<Q_{t_i}$ since $Mx_i$ is tiny.
The sum is nonzero, giving (5) from $Q_{[i,i+j)}\le3^{bj}$.
Decrease c so $cC_1<1/4$.

As in Gaps §3 integrate $dt/(t-i)$ from $i+1$ to
$i+c\min(U_i,n+1)$ when nonempty. At a common t the distances
to contributing centers are geometrically separated. For two
such centers $i<j$ one has $t-j\le(j-i)/4$ by (5). The
integrands sum to at most twice the nearest one. The part beyond
n consequently costs $O(\log(n+2))$. Inside a regular gap of
length h the distance from its start s to each already active
center i is at least $c' h$, by (5) and $U_s\ge h/4$.
The integral there costs $O(1)$, and on irregular gaps it costs
$O(\log(1+h))$. Jump steps cost $O(1)$ each. A terminal
fragment may instead cost $O(\log(n+2))$. Applying
$\log(1+h)\le C_\epsilon+\epsilon h$ with adjusted parameters
proves (4).

Here are two consequences used below. For any nonnegative clock
function L with $\mathbb E_\pi 2^{L/4}\le C$, we have
$$
 \mathbb E\sum_{j:\ a_{j+1}\ne0}L(t_j)
           \le (4+\epsilon)K+C_\epsilon J+C_b\log(n+2),          \tag{6}
$$
provided $L\le C b$. Only indices in range are used. In fact
$\mathbb E_\pi 2^{(L-8\log U_j)_+/4}\le1+C U_j^{-2}$.
Apply the conditional variational bound at every j and sum,
using (3). When the next label is a jump, either $a_j\ne0$
or $U_j\le U_{j+1}+1$. Thus (4) pays the subtracted log,
with an arbitrarily small coefficient on K. The clipping at
$n+1$ is harmless. By (5), among the jumps with $U_i>n+1$
there are only $O(1)$, since any two within distance $c(n+1)$
would violate (5) after decreasing c. Pay $O(b)$ for each.

For atypical clocks within one date of a jump we will use
$$
 (\log b)\,\mathbb E\#\{j:\ t_j\text{ atypical},
                        \ |i-j|\le1\text{ for some jump }i\}
       \le \epsilon K+C_\epsilon J+C_b\log(n+2).                \tag{7}
$$
For j at a jump or just before one, use the proof of (6) with
$L=c b\,1_{\rm atypical}$ and multiply by $(\log b)/(cb)$.
For j just after a jump that preceding event is predictable and
the same conclusion follows directly from its conditional
probability bound. Increasing b as needed suffices.

## 3. Reverse exposure given the jump positions

Write G for the entropy of the list of jump positions, without
any conditioning. We claim
$$
 S\le G+4W+(4.5+\epsilon)K+C_\epsilon J+C_b\log(n+2).           \tag{8}
$$
For a clock t put
$$
        A_t=1+\sum_{a\bmod M}|\Phi_t(a/M)|^4 .
$$
The same sum on any translated grid is bounded by $A_t$.
Expanding the fourth power, summing over the grid imposes a
congruence on a signed sum of four digits. Taking absolute
values after this step gives the zero-shift bound.

Uniformly in b one has
$$
                         \mathbb E_\pi A_t^{1/4}\le C .           \tag{9}
$$
For a typical t, split off the final pair. The other $b-2$ bits
have a fixed count near fraction one third. On the dyadic grid
the pair frequency is a terminal mark. Equivalently condition
on the exact pair and shift by its digit. Taking fourth powers
after averaging over the pair costs at most the corresponding
average by convexity. Multiplication by the pair's odd
$3$-power permutes the grid. The $b-2$-bit fourth sum on this
grid is bounded by four times its ordinary $2^{b-2}$-grid
sum using the translated-grid bound. This last sum is uniformly
bounded by [Four §1](../pressure/FOUR.md).

For any nearby bit bias p let $\pi_p$ be its clock law. We have
$\pi_p(t)^4(A_t-1)\le C_p$ by the fourth moment at bias p.
Indeed on the given clock the digit multiplied by $-3^{-k}$
is the binary starting residue modulo M. This multiplication
permutes the grid. The expanded congruence count with the
clock restriction can only increase when the restriction on
all four independent words is removed. Use the bounded
all-orders moment of [Renewal](../pressure/RENEWAL.md).
For atypical t in either direction choose p a small fixed
distance from one third in that direction. Then
$\pi(t)/\pi_p(t)\le2^{-c b}$ by the binomial likelihood
ratio, uniformly over those t. Summing over the $O(b)$ clocks
gives (9). In particular (6) applies to $L=\log A_t$.

After giving the clocks, give the final phase to a precision
of $6b+\lceil R\rceil$ binary places, where
$$
 R=\max_{0\le i\le n}\sum_{i\le j<n}(\gamma k_j-b).
$$
This costs at most $O(b)+K/2$ bits in expectation. The length
is known from the clocks, and under product clocks
$\mathbb E 2^{2R}\le\sum_{j\ge0}(11/12)^{bj}\le12$ by the
one-clock moment. The clock law divergence is at most K,
so the estimate follows by the variational bound.

Give the positions and read the nonzero labels in reverse order.
The possible $x_{i+1}$ for the known later labels occupy an
interval obtained by reverse affine iteration. At a jump i the
corresponding $x_i$ for each candidate $a_i$ has uncertainty
at most $2^{-6b}$ by the choice of precision. Their nominal
values lie on one translated M-grid, with at most two
representatives of each grid residue since all actual phases
are centered. For $i>0$ use as label weights the suprema of
$|\Phi_{t_{i-1}}(x_i)|^4$ in these small intervals. Their
sum is $O(A_{t_{i-1}})$, since the derivative of the fourth
power is $O(b\, 3^b)$ by the digit formula, so the total
additive error over the grid is bounded. The first date if
needed costs $O(b)$ bits. The conditional entropy bound by
the log weight sum minus the expected log weight, summed with
(6) and (9), proves (8).

## 4. Comparing exit dates after a long zero run

Consider a jump i preceded by h consecutive zeros after the
previous jump. Fix a small $\alpha>0$, to be sent down later.
We treat bounded h at cost $O_\alpha(1)$ per jump. For large h,
write $H=2^{\lfloor\log h\rfloor}$. Retain exits satisfying
all the following conditions.

* $D_i\le b H^{\alpha/3}$. The total grade q on the h zeros
  satisfies $|q-bh/3|\le b H^{.6}$.
* There are at least $H^{.9}$ dates from i. On every prefix
  from i of integral length $H^{\alpha/4}\le u\le H^{.9}$,
  the log of the trit product lies between $.3 b u$ and
  $.7 b u$.
* Fix $R_0=64$. Among annuli
  $[R_0^l,R_0^{l+1})\subset[1,H^{.9}]$ in offsets from i,
  fewer than $c_\alpha\log H$ contain any jump. Use a fixed
  small enough positive $c_\alpha$.

Here and below use $\alpha<.01$. The total expected
$\log(1+h)$ for failures is bounded by
$$
                      C_\epsilon J+\epsilon K+C_b\log(n+2)        \tag{10}
$$
for arbitrary $\epsilon>0$, with constants also depending on
$\alpha$.

### Cost of the exclusions

The depth condition follows from (4) with a sufficiently small
parameter since $h\le n$. The grade condition on the h zeros
uses the same stopped comparison as in §2. For any fixed
length h its failure under product clocks has probability
$O(2^{-c b h^{.2}})$ by the bounded bit estimate. Consequently
the payment $A\log(1+h)$ on such failures has bounded
exponential moment from each entrance for every fixed A,
by summing over lengths. Take A large.

Here are the deterministic counts for the conditions after i.
The distances from a point t to centers i with
$1\le t-i\le H_i^{.9}$ are geometrically separated for large
$H_i$, where $H_i$ is the dyadic scale at i. Indeed, for two
such centers $i<j$ the preceding gap of j has length at
least $H_j$, so $j-i\ge H_j$ and
$t-j\le H_j^{.9}\le(j-i)/4$. For a short remaining horizon
$n-i<H_i^{.9}$ charge $\log H_i$ to
$\int_{i+1}^{i+H_i^{.9}}dt/(t-i)$. These centers also obey
the separation rule at $t=n$. Before n, a direct bound is
obtained by ordering the short-horizon centers: for successive
ones $i<j$ we have $H_j\le j-i<H_i^{.9}$, hence
$\log H_j\le .9\log H_i$. Their full log cost is
$O(\log(n+2))$.

The number of occupied annuli over all exits is $O(J)$ in
expectation. For an occupied annulus with $l\ge1$ charge
one to the integral of $dt/(t-i)$ on the preceding annulus
up to a constant. At a contributing t there is a future jump
by $i+R_0^{l+1}$ and the previous jump is no earlier than i.
Thus the entire interjump interval containing t has length
at most $R_0^2(t-i)$. By the geometric separation the sum
of all integrands is at most a constant divided by this
interval length. Integrate and add the $l=0$ terms. This
proves the cost bound for the last condition.

For completeness consider the prefix grade deviations after i.
One may start the scan at $i+1$ and condition on the history
through jump i. The omitted first grade is at most b, so the
failure for some length in $[m,2m)$ has reference probability
$O(2^{-c b m})$ for all large m. Use dyadic m starting at
$m\ge H_i^{\alpha/4}/2$ and take the scan through the smaller
of the remaining horizon and $2m$ further steps. The conditional
failure probability is at most a constant times
$$
    \frac{1+\mathbb E(\sum_{i<j\le i+2m}d_j\mid\mathcal P_{i+1})}{b m},
$$
with the same truncation. This is the binary event inequality
and the conditional divergence bound for future clocks. The
weight $\log H_i$ and the constant term in this estimate
cost $O_\alpha(1)$ per jump after summation. At a fixed date j
the sum of coefficients on $d_j$ is arbitrarily small when
the lower cutoff for h is large enough. In fact only centers
with $j-i\le 2 H_i^{.9}$ contribute, with the same distance
separation. Each pays at most
$C\log H_i/\max(j-i,H_i^{\alpha/4})$, hence at most
$C(\log H_i)H_i^{-\alpha/8}/\sqrt{j-i}$. The geometric sum
of the inverse square roots is bounded. This proves (10),
including the prefixes.

### A deterministic comparison

Given the starting phase x just after the previous jump,
the possible retained exit lengths in $[H,2H)$ lie in an
interval of length $O(H^\alpha)$. Here the future clocks of
the different candidates may be different. To see this,
suppose two such lengths $h<h'$ differ by
$\Delta h>H^\alpha$. Write $\Delta q=q'-q$ for the difference
of the total grades on the zeros. The two exit phases satisfy
$$
            X'=M^{\Delta h}3^{-\Delta q}X,
       \qquad X=M^h3^{-q}x .
$$
The depth and grade conditions therefore give, for all large H,
$$
 c b H^\alpha\le \Delta q\le C b H^{.6},
                     \qquad \Delta h\le C H^{.6}.                \tag{11}
$$
For example $b\Delta h-\gamma\Delta q$ has absolute value at
most $2bH^{\alpha/3}$, while
$\Delta q=b\Delta h/3+O(bH^{.6})$.

Use the clocks after the first exit, starting at i itself.
Put $P_j=Q_{[i,i+j)}$ and
$$
                 A_j=P_j x_{i+j}-M^j X\in\mathbb Z.
$$
Use primes for the other path. Choose an empty annulus
$[j,R_0j)$ on the first path between $H^{\alpha/2}$ and
$H^{.8\alpha}$. This is possible by the last condition with
$c_\alpha$ small. We have $0<|A_j|\le2M^j$ by the exit
depth and prefix estimates. Thus
$P_{R_0j}>|A_j|$. On the empty annulus
$A_{R_0j}=M^{(R_0-1)j}A_j$. The multiplier is prime to
three, so $A_l$ stays nonzero modulo $P_{R_0j}$ for all
$l\ge R_0j$, by the recurrence
$A_{l+1}=M A_l+P_l a_{i+l}$. This step accommodates exit
labels divisible by their trit multiplier.

By (11), $P_{R_0j}\mid3^{\Delta q}$. Consequently at all
$l\ge\max(R_0j,\Delta h)$ in range the integer
$$
 C_l=A_l-3^{\Delta q}A'_{l-\Delta h}
    =P_l x_{i+l}-3^{\Delta q}P'_{l-\Delta h}
                                      x'_{i'+l-\Delta h}
$$
is nonzero, where $i'$ denotes the other exit. Now choose
an annulus $[u,R_0u)$ empty on **both** paths, between
$H^{.7}$ and $H^{.85}$ in their respective offsets.
Again there are enough annuli. From $2u$ to $R_0u/2$ in
the l coordinate, both paths have only zeros in the displayed
recurrence. Hence
$|C_{R_0u/2}|\ge M^{R_0u/2-2u}$. Its displayed phase formula
bounds it by $2^{.7 b R_0u/2+O(bH^{.6})}$, a contradiction.
All estimates hold with a threshold on H independent of b.

## 5. The clock cost at exit

At each retained exit put
$$
 R_i=1+\min\big(b,\ |D_i|,\ |D_i-b|,
                           \ |D_i-(2b-\gamma k_i)|\big).
$$
We claim that for every $\epsilon>0$, choosing $\alpha$ small
enough and then b sufficiently large, we have
$$
 G\le (2+\epsilon)K+(1+\epsilon)
           \mathbb E\sum_{\rm retained}\log R_i
                      + C_\epsilon J+C_b\log(n+2).               \tag{12}
$$

Indeed for a given entrance x and dyadic H, keep the set of h
for which any retained continuation exists. This test has at
most $C H^\alpha$ possible lengths by §4. It only depends
on x and the remaining horizon, since one may check all finite
clock and label possibilities. Under fresh clocks, at fixed
length h and fixed exit clock, the h-bit-block grade has
distribution $\operatorname{Bin}(bh,1/3)$ independent of the
exit clock. The needed depth is
$$
              D_i=-\log|x|-bh+\gamma q .
$$
For $R\le R_i<2R$ and the retained depth bound, the possible
grades q thus number at most $C R H^{\alpha/3}$. For
$2R\le b$ use the three intervals centered at the displayed
depth targets. For larger R use the entire depth bound.
Summing the reference probabilities over candidate h and
averaging the exit clock gives at most
$$
                 C H^{2\alpha} R(bH)^{-1/2}.                      \tag{13}
$$
This upper bound drops any other label constraints and future
tests. In particular it holds for a causal rule stopping at
the next jump.

For the stopped clock test use payment
$$
 \left[(1/2-4\alpha)\log H+\tfrac12\log b
                                  -(1+\alpha)\log R_i\right]_+
$$
when the length is in the retained candidate set and the
depth bound holds. Otherwise pay zero, also when there is
no exit. This payment uses no future data. Its exponential
moment at base two is uniformly bounded under the comparison
law of §2, since multiplying (13) by the exponential on
positive payments leaves at most
$C H^{-2\alpha}R^{-\alpha}$, summable over dyadic H and R.
The sum of expected payments is therefore at most
$K+C_\alpha J$ by the same disjoint scan. On a retained
exit the first term inside the positive part is at most the
payment plus $(1/2+\alpha)\log R_i+O(1)$ because
$R_i\le b+1$.

Finally give the number of jumps and the first position
directly at cost $O(\log(n+2))$. The intervening gaps can
be given at $C_\alpha+(1+\alpha)\log(1+h)$ bits each
by the summability of $(1+h)^{-1-\alpha}$. The bound on
retained gaps and (10) give (12), decreasing the error
parameters as necessary.

## 6. Paying for depth by the adjacent masks

We show
$$
        \mathbb E\sum_{\rm retained}\log R_i
                     \le 2 W+\epsilon K+C_\epsilon J
                                          +C_b\log(n+2).        \tag{14}
$$
The retained exits are separated by more than three steps.
Discard boundary indices at cost $O(\log(b+1))$ and the
cases with an atypical clock at $i-1,i,i+1$ by (7).
For the other exits we claim
$$
           \log R_i\le C+2(w_{i-1}+w_i+w_{i+1}).                \tag{15}
$$
In fact if $D_i\le b$ use the real depth estimate of
[Interior (1)](INTERIOR.md) at clock $i-1$. If
$b<D_i\le b+1$ the claim is immediate. If
$b+1<D_i\le 2b-\gamma k_i$, then
$\|Q_{t_i} x_{i+1}\|=M |x_i|$ by the label equation,
so the trit depth in Interior at clock i is exactly $D_i-b$.
This proves (15) in this range too.

It remains to handle $E=D_i-(2b-\gamma k_i)>0$. Take E
larger than a fixed constant, since bounded E is harmless.
Write
$$
            u=a_i/Q_{t_i},\qquad
                  |M(x_{i+1}-u)|=2^{-E}.
$$
The nonzero jump gives $0<|a_i|<Q_{t_i}$. Write $3^r$
for the reduced denominator of u, so $r\ge1$. Set
$N=\min(\lfloor E\rfloor,b)$. We give the details of
the needed pure-mask estimates, including a real center with
a growing trit denominator.

For a clock of length b and total grade k, the phase for the
digit at argument y has solenoid coordinates
$$
                 z=3^k y-m,\qquad v=-m,
      \qquad m=\operatorname{nearest}(3^k y),
$$
as in Interior. We can estimate such a clock's mask by a
constant times the grade-summed iid mask on a prefix of length
$t\le (b-2)/2$, at these same coordinates and with the bias
equal to the prescribed fraction on the first $b-2$ letters.
Indeed, condition on the last pair order and on the prefix
grade, and drop the remaining factor of modulus at most one.
The conditional grade probabilities on the prefix are at most
a constant times the iid probabilities by the binomial correction
in Interior §1. This proves the stated bound, since the total
grade k is fixed.

If $r\ge\sqrt N$, first evaluate clock i at u.
Here $z=0$ and $v=-a_i$ has trit order $k_i-r$. This
order may be large. To extract a pure unit phase, expose
initial letters until their grade first reaches $k_i-r$.
At every earlier step the real coordinate stays zero and
the trit coordinate remains integral without reduction.
At that date it is a unit. The remaining fraction of ones
on the unpaired letters is in a fixed compact subinterval
about one third where [Edge (7)](../pressure/EDGE.md) holds,
and the remaining length is comparable to r, apart from
probability $O(2^{-c r})$. To verify this,
read the unpaired bits backwards and count the positions up
to the prescribed last $r-h$ ones, where h is the grade
of the final pair. Equivalently apply the hypergeometric
deviation bound to every suffix of the unpaired bits of
length at least $r-h$, summing an exponential tail.
The same argument covers $k_i=r$. Conditional on each
exposed prefix the remaining order is uniform at its
remaining count. Apply the preceding prefix estimate on
a fixed small multiple of r and use the pure unit bound
of Edge. Thus the mask at u is $O(r^{-5/4})=O(N^{-5/8})$.
The change to $x_{i+1}$ costs $O(2^{-E})$ by
$\mathbb E(D(w)/M\mid t_i)\ll1$ for a typical clock.
For this last estimate the contribution at distance l
from the end is at most $C2^{-l}(1+2p')^l$ in expectation,
where $p'$ is the unpaired fraction near one third. This
follows by expanding the product of $1+2w_j$ and using
that any specified s unpaired positions are all one with
probability at most $(p')^s$. The final pair costs a
bounded factor. Summing the geometric bound suffices.

If $1\le r<\sqrt N$ use the mask at $i+1$.
Its real coordinate is $M x_{i+1}$ reduced modulo one,
by the phase relation. Thus it is within $2^{-E}$ of
a nonintegral trit rational with reduced denominator $3^r$.
Take a prefix of length $t=\lfloor N/4\rfloor$ as above.
Change the initial real coordinate to that exact rational,
leaving the trit coordinate fixed. This changes the
grade-summed amplitude by $O(2^{t-E})$, since every
$t$-bit digit divided by three to the power of its grade
is bounded by $2^t$.

Here is an elementary uniform bound for the exact centers.
For iid bias p in a sufficiently small neighborhood of
one third let $W_{l,r}$ be the supremum of the grade-summed
amplitude of [Six §2](SIX.md) over real centers of reduced
denominator $3^r$ and arbitrary integral trit coordinates.
For $l\ge C_0(r+1)$, with a sufficiently large absolute
constant $C_0$, one has
$$
             W_{l,r}\le .37 W_{\lceil .46 l\rceil,r}
                                           +O(2^{-c l}).          \tag{15a}
$$
Indeed with prefix grade $q_s$ at date s and reduced real
phase $z_s$, the quantity $3^{r+q_s}z_s$ is an integer
prime to three. This follows from the reduction rule
$3^{e_s}z_{s+1}=2z_s+a_s$ with integer $a_s$ for an
individual bit $e_s$. Put $v=\lceil .46 l\rceil$ and
$j=l-12$. In the absence of activity at dates v through
j as in [Six §5](SIX.md), the integer at j equals the
integer at v times $2^{j-v}$. Since $|z_j|<1/8$, this
forces $q_j\ge(j-v+3)/\gamma-r$. The right side exceeds
$pj$ by a fixed positive multiple of l when $C_0$ is
large and p close to one third. Its binomial probability
is exponentially small. At the first activity in this
range use the twelve-bit bound $.37$ from Six, valid
on this same neighborhood by Edge. As in Six (9), one
first sums grades on the length-v prefix, then exposes
single bits up to the activity test, and may majorize
the prefix amplitudes by their binomial probabilities
in the exceptional term. This proves (15a).

Since $.37<.46^{5/4}$, induction from the trivial bound
one gives $W_{l,r}\ll((r+1)/l)^{5/4}$. At $l=t$ this is
$O(N^{-5/8})$. Both cases now give (15), since
$R_i\le2+N$, and the disjoint triples give (14).

## 7. Large block lengths absorb bounded costs per jump

For any $\epsilon>0$ and all sufficiently large b we claim
$$
                     J\le \epsilon(K+W)+C_b\log(n+2).            \tag{16}
$$
The constants per jump from §§2–6 can then be absorbed, which
is the reason for keeping them independent of large b.

We use the following consequence of [Four §1](../pressure/FOUR.md).
For a fixed $L<\infty$, when $t_j$ is typical and $w_j\le L$,
$$
           x_{j+1}=u_{j+1}+v_{j+1}/M,\qquad
 u_{j+1}\in\mathcal U_L\subset\mathbb Z[1/6],\qquad
                        |v_{j+1}|\le C_L ,                      \tag{17}
$$
where the set is finite. Indeed Four gives uniform fourth-power
tightness for translated grids, with large terms of a length-m
word at indices $2^m\xi+a\bmod 2^m$ for a finite list
$\xi\in\mathbb Z[1/2]/\mathbb Z$, $a\in\mathbb Z[1/3]$.
The odd denominator of a is reduced by modular inversion.
After division by $2^m$ these are within $O_L(2^{-m})$ of
a finite set of rationals of the asserted kind. To see this
write $a=A/3^l$ and represent the modular fraction by
$(A+2^m j)/3^l$ for $0\le j<3^l$. The translated-grid
parameter changes the result by at most $2^{-m}$. Apply
this on the initial $b-2$ letters at argument $3^h x_{j+1}$
where h is the final pair grade. This proves (17).

Consider a jump i and its neighborhood from $i-2$ to $i+1$
in clock dates. Ignore boundary cases. Suppose all four clocks
are typical and $w_j\le L$ throughout this neighborhood.
We claim that at one of $j=i-2,i-1,i$,
$$
                  c_L\le |v_{j+1}|\le C_L                       \tag{18}
$$
with $c_L>0$ fixed. Indeed, if the three magnitudes were all
small, the equations for $s=i-1,i,i+1$ would imply
$$
                 Q_{t_s} u_{s+1}-M u_s\equiv0\pmod1 .
$$
For large b the first term modulo one is a dyadic fraction
from a fixed finite set, the second a trit fraction from
a fixed finite set. Their difference is within
$|v_s|+Q_{t_s}C_L/M$ of an integer. Taking $c_L$ sufficiently
small forces equality. Both fractions are then integers,
by coprimality. Using the consecutive equalities shows
that $u_i,u_{i+1}$ are integers and hence both zero by
centering for large b. Then $|M x_i|<c_L$ and
$|Q_{t_i} x_{i+1}|\le Q_{t_i} C_L/M$, contrary to a nonzero
integer jump. This proves (18).

At the date j in (18), given $x_j$, the possible grades
$k_j$ number at most $C'_L$. Indeed the distance of $M x_j$
to one of the finitely many residues $Q_{t_j}u_{j+1}$
modulo one lies between
$c_L 3^{k_j}/M$ and $C_L 3^{k_j}/M$. These are below
$1/2$ for large b. Each possible distance gives a bounded
interval for $k_j$. Thus the reference probability of
passing this grade test at j is $O_L(b^{-1/2})$
by the binomial atom bound.

To count the tests, fix $T>1$. Discard jumps with $U_i>T$
and any jumps within two dates **after** such a jump.
By (4) their expected count is at most
$C(J+K)/\log T+C_T\log(n+2)$ for $n\ge T$, handling smaller
n by the last term. At the remaining jumps all three possible
test dates obey $U_j\le T+2$, by moving back through zero
labels to the nearest relevant jump. This condition is
predictable. Their total expected number of possible test
dates is at most $C_T(1+J+K/b)$ by (3). The binary event
bound and the preceding reference probability show that
the expected number passing the grade test is at most
$$
                 \frac{C_L}{\log b}\big(K+C_T(1+J+K/b)\big).
$$
The atypical clocks among these neighborhoods cost
$O_T((1+J+K)/b)$ by the same argument at dates with
$U_j\le T+2$ or just after jumps. Failed mask tests
discard at most $4W/L$ jumps in expectation. A successful
date serves at most three jumps. Take T and L large, then
b sufficiently large. These estimates give (16).

Combining (8), (12), (14) with sufficiently small error
parameters gives
$$
                 S\le6.52 K+6.1 W+C J+C_b\log(n+2).
$$
Apply (16) with $C\epsilon<.02$ to obtain (1).

[gaps]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/GAPS.md
[cuts]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/rational/CUTS.md
