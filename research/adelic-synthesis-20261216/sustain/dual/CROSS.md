# The first contact between the groups

**PROPOSED, with the inputs of [Two groups](TWOGROUP.md).** One
can extend its product-size upper bound from above the square-root
scale down to a fourth root. In an intermediate range the proposed
bound is smaller by a power than $R^{-1}$. This concerns the event
that both specified pairs remain distinct in the counted sense.
It is different from survival of four mutually distinct trajectories.
The proof uses the ordered-path method of
[lean_assurance_lab 372](https://rstation.ai/problems/collatz/papers/372)
as well as the registration in Two groups.

Retain the notation and hypotheses of Two groups except now take
**all** $1\le m\le R/100$ with positive h satisfying
$|h-m\log_2 3|\le10$. For every $\epsilon>0$ the probability in
Two groups (1) satisfies
$$
 \boxed{\qquad
  \Pr(\text{both survive})\ll_\epsilon R^\epsilon
   \begin{cases}
      m R^{-3/2}+m^{-2}R^{-1/2},&1\le m\le\sqrt R,\\
      R^{-1},&\sqrt R\le m\le R/100 .
   \end{cases} \qquad}                                          \tag{1}
$$
For example $m$ of order $R^{1/3}$ gives $O_\epsilon(R^{-7/6+\epsilon})$.
For the fixed slope $3/2$ an explicit registration at the end gives
order $R^{-1/2}$ with adjacent starts. There is no uniform product
upper bound of order $R^{-1+o(1)}$ down to fixed m.

## 1. Order survival

We need the following conditional bound for $r=3,4$ arms in one
binary filtration. Grades at entry are in strictly increasing
order. Stop upon any adjacent gap at most one. For $R^\xi\le b\le H$
and $H\le R$, suppose the initial diameter is at most
$\sqrt b\log^C R$ and the grades are between zero and $C'R$.
For fixed $\xi>0$, $C,C'>0$ and any $\delta>0$, the chance to avoid
this stop for H more dates is
$$
         \ll_{\delta,\xi,C,C'} R^\delta
                      (b/H)^{r(r-1)/4}.                         \tag{2}
$$
The intercepts may be arbitrary. This uses only the stopped mixed
clock estimate and martingale comparison described in Two groups.
We include the uniformity argument.

Set $p=r(r-1)/2$. Use artificial times $t=b,A^2b,\ldots$ for a
large fixed integer A, rounding b up initially. The stage length
is $(A^2-1)t$. Use the nonnegative weight
$1+(\operatorname{diameter}/\sqrt t)^8$. We claim the expected
surviving weight at the next time is at most $C_r A^{-p}$ times
its initial value, for R sufficiently large and $C_r$ absolute
at each r. When the initial rescaled diameter D exceeds $A^2$,
the unrestricted moment bound in Two groups §3 gives ratio
$O_r(A^{-8})$. Otherwise pass to a subsequence with all rescaled
positions relative to the first converging. As in that section
the centered processes, after independent continuation at the stop,
converge on this stage to independent Brownian motions with variance
rate $1/4$, since $\log R=O_\xi(\log t)$. A surviving path remains
ordered. Closed order gives the same Brownian probability as avoiding
a collision, since a Brownian difference crosses immediately upon
hitting zero. The endpoints are uniformly integrable for the eighth
moment by the sixteenth moment estimate.

For completeness the ordered Brownian density at the end, in
coordinates divided by A, is the determinant of Gaussian densities
with means the starting positions divided by A and common variance
$(A^2-1)/(4A^2)$. This is the reflection formula. Paths with a
collision cancel under the signed sum over permutations by swapping
the first colliding pair after first contact. Coincident starting
positions give zero survival. If $D\le A$, replacing the rows by
successive divided differences factors out the Vandermonde product
of the starting positions divided by A, bounded by $(D/A)^p$.
The remaining entries are bounded by
$C_r(1+|x|^r)\exp(-c x^2)$ in their own final coordinate x, by
the derivative bound for Gaussians with means in $[0,1]$. Integration
against the final weight costs $O_r((D/A)^p)$. If $D>A$, the
unrestricted estimate $O_r(1+(D/A)^8)$ suffices. Both bounds
are $O_r(A^{-p}(1+D^8))$. This proves the claim uniformly by
compactness, enlarging the constant. Iterate the claim while total
elapsed time fits in H. Taking A large absorbs the stage constants,
and the initial log powers fit in the remaining $R^\delta$ loss.
This proves (2), including when b and H are comparable.

## 2. The stage where groups become comparable

In this proof $\ll_*$ allows a factor $R^\delta$ for **any**
fixed $\delta>0$. We only use a bounded number of such losses and
logarithmic sums. To apply the estimates requiring polynomially
large m, fix $0<\epsilon<1/4$ and $\xi=\epsilon/10$ at the outset.
If $m<R^\xi$ the single pair estimate $O(R^{-1/2})$ suffices for
(1). In the rest take $m\ge R^\xi$.

Use the aligned dates and grades of Two groups §2, and put
$$
          b=\left\lfloor\frac{\min(m^2,R)}{\log^4 R}\right\rfloor,
       \qquad H=\lfloor R/8\rfloor .
$$
The actual date in each arm through common time H is at most
$\lfloor R/4\rfloor$ for large R. Through common time b, the two
groups stay separated by at least $c m$ except with probability
smaller than every power of $1/R$, by the same individual binomial
tails. Through time H we also impose the following bounds, with the
same kind of exceptional cost or with cost $O(R^{-10})$.

* Every grade is within $O(\sqrt{s+h}\log R)$ of its mean at each
  common date s. For times $s\ge b$ when $b\gg m$, the whole
  grade diameter is therefore $O(m+\sqrt s\log R)$.
* If $m\le\sqrt R$, at all dates $s\ge b$ the absolute intercepts
  $|B_i(s)|$ in Two groups §2 are at most $R^{C}$ for an absolute
  C. Indeed $b\gg m+\log R$ with diverging ratio, so the contracted
  initial half moment $\exp(O(m))$ has already become bounded.

Only bounds at the current history are used in conditional estimates.
We can discard all exceptional events by their unconditional costs.

For $m\le\sqrt R$, survival of both pairs to b costs $\ll_*m^{-2}$.
Indeed run Two groups §§2–4 to b in place of its horizon. The initial
cost through m is $O(1/m)$, the starting scale $t_0=\lceil m\log^2 R\rceil$
is below b, and $m/\sqrt b\to\infty$ as needed there. For
$m\ge\sqrt R$ we get $\ll_*R^{-1}$ in the same way if $t_0\le b$,
and otherwise $1/m\ll_*1/R$ already. When $m>b$ the initial bound
is used through m itself, which is inside the available horizon.
This settles the second range of (1).

## 3. What happens after the first close approach

Assume now $R^\xi\le m\le\sqrt R$ and condition on the history at
b with both pairs surviving. The bound below is for their further
survival together with the good tests in §2, whose exceptional costs
were charged unconditionally. Order them within each group, calling
the four arms A,B,C,D from bottom to top. Until the first adjacent
gap at most one they stay in that order, since a difference changes
by at most one per step. We bound the further cost by
$$
                     \ll_* (b/H)^{3/2}+H^{-1/2}.                \tag{3}
$$

At any first **internal** gap at most one from b through $H/2$,
the probability of that pair surviving through H costs
$O(\sqrt{\log R/H})$ by Two groups (2) and the current intercept
bound. This includes a close pair at date b. Charge this at its
first occurrence, without a sum over dates. In the remaining event
A stays below B and C below D, with both internal gaps at least
two, through $H/2$.

If the middle pair B,C does not reach a gap at most one by $H/4$,
(2) on four arms costs $\ll_*(b/H)^3$. Otherwise let its first
approach occur at $\tau\in[M,2M)$ with M ranging over dyadic
multiples of b up to $H/4$. Reaching this bin with no earlier
close pair costs $\ll_*(b/M)^3$ by (2) from date b through
date $M-1$. For $M\le 2b$ simply use one. At the contact, if B,C
do not merge in the counted sense by $H/3$, their cost is
$\ll_* H^{-1/2}$ by Two groups (2). This estimate by itself does
not require either remaining arm to survive.

If instead B,C merge at date $\rho\le H/3$, the remaining
three paths are ordered A, B=C, D with adjacent gaps at least
two, and must stay so through $H/2$. There is no assumption
about their relative order during $[\tau,\rho)$. The two internal
inequalities alone enforce the required order at the merger.

* For $\rho-\tau\le M$ the grade diameter at merger is
  $O(\sqrt M\log^2 R)$, since $M\ge b$ and $m=O(\sqrt b\log^2 R)$.
  Apply (2) to three arms from that history for cost
  $\ll_*(M/H)^{3/2}$.
* For $\rho-\tau\in[J,2J)$ at dyadic $J\ge M$, the delay costs
  $\ll_*J^{-1/2}$ by (2) of Two groups at $\tau$. From the
  merger the three-arm cost is $\ll_*(J/H)^{3/2}$ using diameter
  $O(\sqrt J\log^2 R)$. The product is $\ll_* H^{-1/2}$.

In these applications to three arms, if the proposed initial scale
exceeds the remaining duration, it is comparable with H up to
an absolute constant and the trivial bound suffices. The
conditional estimates are uniform over the allowed histories, so
the products follow by conditioning at the respective stopping
times. Summing over J and then over M with weight $(b/M)^3$ proves
(3). Multiply by the cost to b to obtain (1), using
$b\le m^2$, $H\asymp R$ and choosing the finitely many losses
small enough.

## 4. A fixed slope with large correlation

Take $m=h=1$, $\lambda=3/2$ and both pairs adjacent with offsets
0 and 1. On the real intervals
$$
                  4v+2+2/3\le y<4v+3
$$
the two starts in the first pair are $4v+2,4v+3$ and those in
the second are $6v+4,6v+5$. Two shortcut steps on the first and
one on the second give in both cases $3v+2,9v+8$ with the same
within-pair count difference one. No earlier merger is possible.
Thereafter the difference of the two grades changes by a fair
independent sign at each mixed step and holds at all other steps.
Indeed whether a step is mixed is predictable, and its sign uses
the next fresh fair bit of v. The mixed signs can be sampled from
a separate stream of fair signs, revealing only when needed.
With probability $\gg R^{-1/2}$ even the first $\lceil R/4\rceil$
signs of that stream fail to take the initial gap one to zero,
by the reflection principle or the central binomial coefficient.
This event keeps both pairs distinct for the required dates.

The displayed intervals occupy a fixed positive fraction, and
their v indices include complete binary periods for these finite
events with a negligible leftover since $\log_2 Y=R+o(R)$.
This gives the lower bound. The matching upper bound follows
from a single adjacent pair by Two groups (2).
