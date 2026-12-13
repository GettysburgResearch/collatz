# One integer whose late entropy measures all failures

**PROPOSED written criterion.** Take $N=2^L$ and a uniform
integer X on $[N,2N)$ or on $[1,N]$. Use $x_j=T^j X$ with the
positive shortcut map $T(x)=x/2$ on even x and $(3x+1)/2$
on odd x. Compute
$$
      w(x)=\frac{9x-10}{9x^3},\qquad
      A_n=\left\lfloor\frac18+\sum_{j=0}^{n-1} w(x_j)\right\rfloor,
      \qquad B_n=x_n+A_n .                                      \tag{1}
$$
Write $d_1,d_{\rm extra},d_\infty$ for the ordinary densities
of starts reaching one, reaching another cycle, and escaping,
respectively. Let $d_E=d_{\rm extra}+d_\infty=1-d_1$.
All entropies below are in bits.

Uniformly over all integers $n\ge6L$,
$$
 \boxed{\begin{aligned}
   \mathsf H(A_n)&=\tfrac12d_{\rm extra}\log_2 L+o(\log L),\\
   \mathsf H(B_n)&=\tfrac12d_E\log_2 L+o(\log L).
 \end{aligned}}                                                    \tag{2}
$$
Thus **a bound $\mathsf H(B_n)=o(\log L)$ on one such
unbounded sequence of L would suffice for positive Collatz**.
Taking $A_n$ instead tests only for extra cycles. The
upper bound required for either test is open.

Write $\gamma=\log_2 3$, $\mu=1-\gamma/2$,
$t_*=L/\mu$, $s_*=\gamma\sqrt{t_*}/(2\mu)$,
$\theta=\Phi((n-t_*)/s_*)$ with $\Phi$ the standard
normal distribution function. For $Q\sim\mathrm{Bin}(n,1/2)$
put $S=L-n+\gamma Q$. For any $c>0$, uniformly at
$n\ge cL$ we have
$$
 \begin{aligned}
    \mathsf H(A_n)&=\tfrac12\theta d_{\rm extra}\log_2 L
                                  +o_c(\log L),\\
    \mathsf H(B_n)&=\mathbb E[S_+]+
            \tfrac12(1-\theta+\theta d_E)\log_2 L
                                  +o_c(\log L).                  \tag{3}
 \end{aligned}
$$
The pair $(x_n,A_n)$ has the same expansion as $B_n$.
For two independent samples the chance of equality of
their $B_n$ is
$$
                      \tfrac12\theta^2 d_1^2+o(1),                \tag{4}
$$
uniformly at every $n\ge0$. In particular at the critical
date this is asymptotic in additive error to $d_1^2/8$.

The inputs are the ordinary component laws, including
positive mass for every component, from [MEET](../trace/MEET.md)
and its references, the entropy expansion of
[LATE (1)](../trace/LATE.md), and the first-visit upper bound
[ROWS (1)](../meetings/ROWS.md). These include
[Tao's Proposition 7.3](../harmonic/TAO.md). The prime
comparison in §4 uses [RANK (1)](RANK.md) in addition.
There is no random prime or unknown orbit label in (1)–(4).

## 1. The extra clock

The standard cycle contributes alternating terms $-1/9,1/9$.
Also $0<w(x)\le1/x^2$ for $x\ge3$, and the sum of these
upper bounds from three to infinity is at most $1/2$.
Thus $A_n=0$ whenever the terminal point is nonperiodic
or on the standard cycle. Indeed the preperiod consists of
distinct states at least three. The reserve $1/8$ absorbs
the oscillation on the standard cycle. In particular
$A_n\ge0$ always and $B_n\in\{1,2\}$ exactly when
$x_n$ is the same standard-cycle point.

Fix an extra cycle C of shortcut period $p_C$ and let
$\bar w_C>0$ be its mean of w. If it is reached at time
$u\le n$ for the first time, then
$$
                       A_n=(n-u)\bar w_C+O_C(1).
$$
The error is uniform in n, X and the entrance phase.
For a given integer value of $A_n$ this permits $O_C(1)$
times u. By ROWS (1), applied to the finitely many entrance
points of C, and also to a nonperiodic endpoint, we obtain
$$
 \begin{split}
       \sup_a\Pr(A_n=a,x_n\in C)&\ll_C L^{-1/2},\\
       \sup_{y\ {\rm nonperiodic}}\Pr(x_n=y)&\ll L^{-1/2}.
 \end{split}                                                     \tag{5}
$$
A nonperiodic point can occur only on a first visit.

In this note $x_n\in C$ means membership in the cycle
itself. Write $d_C$ for the density of its full basin.
By [trace/MEET (2)](../trace/MEET.md) each point on a fixed
cycle C receives probability $\theta d_C/p_C+o(1)$, uniformly
in n. Consequently the probability of being already on C
is $\theta d_C+o(1)$. That theorem and (5) apply also on
octaves by subtraction of initial intervals. In the normal
arguments the change $L\mapsto L+O(1)$ costs $o(1)$ uniformly
in n, by continuity on compact ranges and the two tails.
We may replace a discrete endpoint of the interval at cost
$O(1/N)$. The fraction in all but finitely many chosen
components can be made arbitrarily small as $L\to\infty$,
by countable additivity of the component densities.
All uses of $O_C$ below take the finite list first.

It follows that every value of $B_n$ outside the standard
pair has probability $o(1)$ uniformly in n. Indeed the
nonperiodic contribution is bounded by (5), each fixed
extra cycle contributes $O_C(L^{-1/2})$ after summing
over its terminal phase, and the remaining components
cost arbitrarily little mass. Squaring and summing gives
(4), since the standard pair receives $\theta d_1/2+o(1)$
on each point.

## 2. Entropy through $6L$

For $cL\le n\le6L$, [LATE (1)](../trace/LATE.md) gives
$$
       \mathsf H(x_n)=\mathbb E[S_+]+
             \tfrac12(1-\theta+\theta d_\infty)\log_2 L
                                         +o_c(\log L).          \tag{6}
$$
The normal scale used there is equivalent up to $o(1)$
in the distribution function. To pass to the octave,
the entropy of a half-and-half mixture differs from
the average of the entropies by at most one bit.
Apply this to $[1,2N]$ and its two halves. Adjusting
one integer costs $O(L/N)$ by conditioning on the changed
point and using the binary entropy of its indicator.
Changing L by one changes the expectation by at most one
and has the stated small effect on the normal argument.

We show that both $\mathsf H(A_n)$ and
$\mathsf H(A_n\mid x_n)$ have the first expansion in (3).
For the lower bound condition on a fixed finite list of
extra cycles at date n. If the probability of being on
one C is b, the first bound of (5) gives at least
$$
      b\big(\tfrac12\log_2 L+\log_2 b-O_C(1)\big)
$$
to the weighted entropy of the conditional distribution
on C, with zero interpreted continuously. Further giving
the exact endpoint there costs at most $b\log_2 p_C$.
Membership in C is already determined by $x_n$.
Sum over the list and then increase it.

For the upper bound restrict the entrance times u of
a fixed C to $|u-t_*|\le R s_*$ for large fixed R.
This gives $O_{C,R}(\sqrt L)$ possible integers $A_n$.
The total discarded probability on that cycle, uniformly
in n, is bounded by $2d_C\Phi(-R)+o(1)$, by applying
the cycle mass formula at the two endpoints and using
the density of its basin. Every $A_n$ here takes
$O(L)$ values since $n\le6L$. Split the entropy by
the chosen cycles, their discarded tails, the remaining
extra cycles, and the event outside all extra cycles,
where the answer is zero. The splitting itself costs
$O(1)$ for any fixed finite list. Let R and then the
list grow. This proves the two matching entropy estimates.

Adding the conditional entropy to (6) proves the claim
for the pair. The conditional entropy of the pair given
$B_n$ is $o(\log L)$. In fact outside all extra cycles
it is recovered as $(B_n,0)$. Inside a fixed finite list
only the terminal phase and cycle need to be supplied.
On the remaining small mass we may give $A_n$ at a cost
$O(\log L)$ per outcome. Splitting into these three events
costs at most $\log_2 3$ bits. This proves the claim for
the single integer through $6L$.

## 3. Arbitrarily late times

At $6L$ the positive-part expectation in (6) is $o(1)$
by a binomial tail. For $n\ge6L$, the pair at $6L$
determines the later pair up to one additional bit.
The later trajectory is known, and the discarded
fractional part before the floor can affect a new floor
in at most two ways. This gives the upper bound for
the pair and $B_n$ in (2) uniformly.

For a lower bound restrict to nonperiodic endpoints and
a finite list of extra cycles. On this event E each
value of $B_n$ has unnormalized mass $O_E(L^{-1/2})$
by (5). Its entropy contribution after conditioning on E
is therefore at least $\Pr(E)(\log_2 L)/2-O_E(1)$,
using $b\log_2 b\ge-1$ on $[0,1]$, extended at zero. Here $\Pr(E)$ tends to
$d_\infty+\sum_{C\ {\rm listed}}d_C$ uniformly in
$n\ge6L$. Increase the list to prove (2) for $B_n$.

The earlier conditional lower bound on the extra cycles
still applies to $A_n$. For the matching upper bound
subtract $\mathsf H(x_n\mid A_n)$ from the pair entropy.
This conditional entropy is at least
$(d_\infty/2+o(1))\log_2 L$ by restricting to nonperiodic
endpoints, where $A_n=0$, and using (5).
This proves (2) and the remaining range of (3), since
$\theta=1+o(1)$ there and the binomial tail stays negligible.

## 4. Reading all three densities from Legendre signs

For the octave sampling only, use the p and d of
[RANK](RANK.md). Write $D_p(Z)$ for the total variation
distance there with observation Z. Let $d=L-h$ with
$$
              h\to\infty,\qquad
                        \tfrac12\log_2 L-h\to\infty .
$$
Then in probability over the single prime, uniformly for
**all** dates $n\ge0$,
$$
 \begin{aligned}
   D_p(x_n)&=1-\theta(1-d_\infty)+o(1),\\
   D_p(A_n)&=\theta d_{\rm extra}+o(1),\\
   D_p(B_n)&=1-\theta d_1+o(1).                                   \tag{7}
 \end{aligned}
$$
In particular, at or after $6L$ the three limits are
$d_\infty$, $d_{\rm extra}$ and $d_E$ respectively.
The same p works throughout any band of h whose two
displayed gaps diverge uniformly.

For the upper bounds, use as principal label classes the
individual points of finitely many cycles for $x_n$, the
class zero for $A_n$, and the standard pair for $B_n$.
Their complements have precisely the right masses in
(7) up to the arbitrarily small cycle tail. For $A_n$ use
(5) to see that the event $A_n=0$ inside the extra cycles
costs only $o(1)$. For any fixed class event, applying
RANK (1) to its binary indicator with gap $h/2$ gives
$o(1)$ discrepancy in probability, since both cells below
the indicated cutoff together weigh at most $2^{1-h/2}$.
This controls the discrepancy of its unnormalized sign
measure from the uniform law of its mass.

For a fixed periodic state, as n runs in one residue class
of the period its class events are nested. The event
$A_n=0$ decreases, since on paths reaching the standard
cycle it holds always, and on the others w is positive.
Any nested family of events on the finite sample has an
$\epsilon$-net in symmetric difference probability
of size at most $1+\lceil1/\epsilon\rceil$, by grouping
their masses into intervals of that size. The error on a
nearby event increases by at most twice this distance in
sum norm. Thus RANK need only be used on finitely many
events for each fixed tolerance and cycle list, even
over unbounded n. One may test the largest required d,
since shorter vectors are projections.

For the other direction use as diffuse events the
nonperiodic endpoints for $x_n$, the chosen finite extra
cycles for $A_n$, and their union for $B_n$. For any of
the corresponding Z, let $q_z$ denote the joint mass of
this event and $Z=z$. Then $\sup q_z=O(L^{-1/2})$ with
a constant depending on the list by (5). At each label,
the actual sign vectors on that event have support of
size at most $Nq_z$. The union of these labeled supports
has probability at most
$$
      2^h\sum_z\Pr(Z=z)q_z\le 2^h\sup_z q_z=o(1)
$$
under the comparison law. Its actual probability is at
least the diffuse mass. This lower bound holds for every
p. Together with the upper bounds and enlargement of
the finite list this proves (7).
