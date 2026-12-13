# Information in arbitrarily spaced symbols through the critical date

**PROPOSED written theorem.** The obstruction to fair signs need
not come from the whole record. It can arise from **any suffix**
of the record. At the critical spacing the error is governed by
the maximum of a Brownian motion, with a further term from its
endpoint when the critical integer is revealed.

Use the octave X, shortcut map T, odd states $z_j$ starting
at index zero, public prime $p\in[P,2P]$, $P=2^{16L^2}$,
and binary logs of [SYMBOLS](SYMBOLS.md). Let
$0\le j_0<\cdots<j_{d-1}\le 3L$, $1\le d\le3L$,
be arbitrary deterministic indices. Set
$$
        H=\left(\left(\frac{z_{j_i}}p\right)\right)_{0\le i<d},
        \qquad Y_n=(Q_n,T^n X),
        \qquad I_{p,n}=-\log\Pr_X(H\mid Y_n).
$$
This is the information of the realized vector, evaluated
at fixed p with the conditional law from the octave.
Allow also the observation $Y_\star$ which is constant.
Write $D_{p,n}$ for the total variation distance at fixed p
between $(Y_n,H)$ and the law with the same $Y_n$ and d
independent fair signs independent of $Y_n$.

Couple X to an infinite sequence of independent fair bits.
Let $q_n$ count its ones before date n and $b_j$ be the date
of its $(j+1)$st one. Use
$$
 \gamma=\log 3,\qquad \kappa=2-\gamma,\qquad \mu=\kappa/2,
 \qquad V_n=(L-n+\gamma q_n)_+,\qquad V_\star=0.
$$
Compute on the fair sequence
$$
   R_n=\max_{0\le i<d}\big\{d-i-(V_{b_{j_i}}-V_n)_+\big\}.
$$
For every $A,\epsilon>0$, with probability $1-O_{A,\epsilon}(L^{-A})$
over p, the following hold simultaneously at **every**
$n\ge0$ and $\star$.
$$
 \boxed{\begin{aligned}
    &d-I_{p,n}=(R_n)_++O_{A,\epsilon}(L^\epsilon),                 &&(1)\\
    &\Pr(R_n>C L^\epsilon)-O_{A,\epsilon}(L^{-A})
             \le D_{p,n}
             \le\Pr(R_n>-C L^\epsilon)+O_{A,\epsilon}(L^{-A}).    &&(2)
 \end{aligned}}
$$
In (1) there is a further exceptional set in the coupling
of total probability $O_{A,\epsilon}(L^{-A})$ for all these
observations together. The coupling does not use p.
The probabilities in (2) are just fair-bit probabilities,
and $C=C(A,\epsilon)$. Both conclusions also hold with
$Y_n=T^n X$ alone. The sign indices must be chosen before p.
Any specified polynomial number of such lists may be used
simultaneously by increasing A. Taking expectations in (1)
gives the same formula for the conditional Shannon entropy
deficit since $0\le I_{p,n}\le L$.

Inputs are [RADICAL](RADICAL.md), the marked trit comparison
in [CHECKPOINTS §§2–3](../renewal/CHECKPOINTS.md), both
using [TAO](../harmonic/TAO.md), and the elementary
prime averaging of SYMBOLS. No assumption about trajectories
after the loss of width is made. The theorem concerns a
random large prime. It does not prove cancellation at a
prescribed small prime.

## 1. A sharp transition at the critical spacing

Take $j_i=\lfloor i/\kappa\rfloor$ and
$d=L-a\sqrt L+o(\sqrt L)$ for any fixed real a.
Use a standard Brownian motion B and set
$$
  t_0=1/\kappa,\qquad M=\sqrt2\sup_{0\le t\le t_0}B_t.
$$
For no observation, in probability over p,
$$
          D_{p,\star}\longrightarrow\Pr(M>a)=
          \begin{cases}
            2(1-\Phi(a/\sqrt{2t_0})),&a\ge0,\\
            1,&a<0.
          \end{cases}                                             \tag{3}
$$
The same holds uniformly for $n\ge6L$. Thus even a loss
of $L^{1/3}$ bits leaves distance tending to one here,
whereas [RANK (1)](RANK.md) gives distance tending to zero
for that loss with consecutive indices starting at zero.

For $n=2t_0 L+\lambda\sqrt L+o(\sqrt L)$, $\lambda$ fixed,
replace M in the limit probability by
$$
             M_\lambda=M+
              \big(-\mu\lambda-\gamma B_{t_0}/\sqrt2\big)_+.       \tag{4}
$$
The conditional deficit $(d-I_{p,n})/\sqrt L$ converges in
distribution to $(M_\lambda-a)_+$, using M alone for (3).
Here the convergence of the laws is in probability over p.

Indeed the successive gaps of the fair b process are
geometric on the positive integers with mean two and variance
two, and the initial gap is offset by one. By the functional
central limit theorem
$$
    (b_{\lfloor tL\rfloor}-2\lfloor tL\rfloor)/\sqrt L
                         \Rightarrow\sqrt2 B_t
$$
on compact intervals, with linear interpolation. At the
critical n this gives jointly
$(q_n-n/2)/\sqrt L\Rightarrow-B_{t_0}/\sqrt2$ by inversion.
For detail, $q_n/L\to t_0$ in probability,
$b_{q_n}-n=O_{\Pr}(1)$ by the geometric waiting time,
and the rescaled centered process has a continuous limit.
For $n\ge6L$ all $V_n$ vanish except with exponentially
small probability by binomial tails and summation.

First drop both positive parts from the expression
$(V_{b_{j_i}}-V_n)_+$, keeping $V_n$ unchanged. This gives
an upper bound for $R_n$ equal to
$$
      d-L+V_n+\max_{i<d}(b_{j_i}-2j_i)+O(1).
$$
For each fixed $0<\eta<1$, on $i\le(1-\eta)L$ the dropped
positive parts make no change with probability tending to one,
since $L-\kappa j_i\ge\eta L$. The same expression with
the maximum restricted to this range is then a lower bound.
Send $\eta$ to zero using continuity. Thus $R_n/\sqrt L$
tends in law to $M_\lambda-a$ in (4) and $M-a$ in (3).
Both laws are continuous by the reflection principle
and the joint density of maximum and endpoint. Equations
(1)–(2) with $\epsilon<1/2$ yield the claims.

## 2. Coupling down to a small width

Throughout the proof take $0<\delta<\min(1/8,\epsilon)$,
$F=\lceil L^\delta\rceil$, $h=\lceil\sqrt F\rceil$,
$k=\lfloor h/2\rfloor$. Use "negligible" for a bound smaller
than every inverse power of L. The actual log width is
$s_l=L-l+\gamma Q_l$. At the grid of multiples of h stop
at the first date u with $s_u\le4F$, or at the largest
multiple of h below $6L$, whichever comes first.
The analogous fair rule uses $q_l$.

The laws of the successive grid counts through this stopping,
including the date of stopping, agree in sum norm up to
negligible error. To prove this use the trit weights of
[CHECKPOINTS (2)](../renewal/CHECKPOINTS.md) at depth k
(suffix length k there corresponds to superscript $k+1$).
For a history of previous grid counts and the current count
use the interval $[2^{s_l},2^{s_l+1})$, dividing that
periodic weight by $2^{s_l}$. At every active or newly
stopped channel $s_l\ge4F-h$. The mean weight is the fair
history probability and its pointwise bound is $3^k$
times that probability.

Here the stopping is a function of the history itself.
Append one bit, recording the old grade when appropriate.
Before resetting the depth this gives precisely the depth
$k+1$ transfer as in [RADICAL §1](RADICAL.md), apart from
the bounded endpoint displacement per channel. Resetting
to k costs negligible sum norm by CHECKPOINTS §§2–3 since
there are at most two grid marks in any $k+1$ consecutive
steps. Explicitly, after the earlier history is fixed,
the one-depth replacement occurs on the last $k+1$ bits
and retains every grid count in that window. Its period-mean
sum norm is $O_D(k^{-D})$ for arbitrary D by the marked
version of RADICAL (3). Earlier histories enter with fair
weights of total at most one. Restricting to histories
which have not already stopped can only decrease this
cost, as previous grid counts are recorded. Averaging
over the actual intervals and the endpoint changes cost
$O(3^{k+1}2^{-4F+h})$ per step after summing histories.
Split off the newly stopped channels before the next step.
Push and splitting contract sum norm. Over $O(L)$ steps
this proves the asserted comparison, including the final
period-to-mean error on each stopped history.

Couple the stopped histories by maximal agreement, using
the original conditional laws to fill in both paths.
Except with negligible probability the stopping dates and
all grid counts through u agree, so
$|Q_l-q_l|\le h$ for $l\le u$, and
$3F\le s_u\le4F$ by a binomial tail at the final grid
date. With negligible exceptions:

* For every $n\ge u$ we have $V_n\le5F$. The fair walk
  after its stopped grid has negative drift and bounded
  increments, giving an exponentially small upper tail
  for its maximum rise by a Chernoff bound summed over dates.
* For each $j<Q_u$ the actual date $t_j$ of $z_j$ and
  the fair date $b_j$ are in the same grid block, so
  $|t_j-b_j|\le h$. For $j\ge Q_u$ the fair date is at
  or beyond u.

Set $s'_n=s_n$ for $n<u$, $s'_n=0$ thereafter, and
$s'_\star=0$. Put $v_i=s'_{t_{j_i}}$. The maximum
$$
            r_n=\max_{i<d}\{d-i-(v_i-s'_n)_+\}                   \tag{5}
$$
differs from $R_n$ by $O(F)$ uniformly in n, including
$\star$. This also shows $r_n=r_\star$ for $n\ge6L$.

## 3. Good starts and label counts

Keep a deterministic set of good starts with exceptional
probability $O_D(L^{-D})$ for a sufficiently large D.
Require the cutoff and grid properties on the actual path,
namely $3F\le s_u\le4F$, $s_l\ge3F$ for $l\le u$.
Use [RADICAL §§1–4](RADICAL.md) with floor $2^F$.
Its width stopping cannot occur before or at u on these
paths. The support and affine error there give, for
$l\le u$ and $x_l=T^l X$,
$$
   2^{s_l}\le x_l<2^{s_l+1},\quad
   0\le x_l-2^{s_l-L}X\le L^{O_D(1)},\quad
   s_b\le s_l+O_D(\log L)\quad(l\le b\le u).                      \tag{6}
$$
Thus the floor is also not hit through u. All odd states
through u have the prime property in
[SYMBOLS §2](SYMBOLS.md), a remaining factor
$\le2^{O_D(\log^2 L)}$ and $O_D(\log L)$ simple primes
absent at later states through u. The divisor count there
works unchanged since $3F\le s_l\le L+O_D(\log L)$.
In particular the odd states used here are below $2^{2L}$.

For any fixed observation $Y_n$, write $b(y)$ for its
cell size among all starts and $J(y)=L-\log b(y)$.
Up to further negligible exceptions simultaneously
for $n\le6L$ and $\star$ we have
$$
                        J(Y_n)=s'_n+O(F).                         \tag{7}
$$
Indeed, when $n<u$ and $a=\lfloor s_n\rfloor$, there
are $O(L 2^a)$ labels by (6), so $J>a+F$ has negligible
probability here. For each label the good starts in this
band have cardinality $\le2^{L-a+O_D(\log L)}$ by the
affine interval in (6), summed over possible grades.
There are at most $2^{a-F}$ labels with $J<a-F$, so the
opposite error also costs negligibly. For $n\ge u$ the
triple $(u,Q_u,x_u)$ determines the observed label with
only $2^{4F+O(\log L)}$ possibilities. The same upper bound
on J up to $O(F)$ follows by counting rare labels.
Take the union over bands and dates. For later dates
$J(Y_n)\le J(Y_{6L})$, giving (7) uniformly. These
arguments apply with or without grade.

## 4. A support bound for every prime

First fix $n\le6L$ or $\star$. Except with negligible
additional probability, for each i
$$
                 I_{p,n}\le i+(v_i-s'_n)_++O(F).                 \tag{8}
$$
For $t=t_{j_i}<u$ and $t<n$ (treat $\star$ as later)
encode the pair $(H,Y_n)$ on this event by its first
i signs, t and $x_t$. Those signs are nonzero. The state
determines the suffix of signs, and t and grade $j_i$
suffice along with it to determine $Y_n$. In the band
$a\le v_i<a+1$ this costs $i+a+O(\log L)$ bits.
The realized joint information exceeds that by more
than F with negligible probability, by counting the
possible pairs and summing over bands. Subtract (7).
When $n\le t<u$ the suffix is already determined by $Y_n$
and $Q_n$, so at most $(6L+1)2^i$ choices of H occur at
a given label. The same counting argument conditionally
gives (8). When $t\ge u$, encode the signs before u and
the triple at u, costing at most $i+O(F)$ for H alone.
This same support bound within each label also gives (8).
In all cases the full sign vector has at most $2^{d+O(F)}$
possibilities on good starts, by encoding a cut position
if needed. Thus $I_{p,n}\le d+O(F)$ with the same exception.
This proves $I_{p,n}\le d-(r_n)_++O(F)$ after also charging
the original bad mass.

## 5. Matching information and comparison with fair signs

Fix $n\le6L$ or $\star$ and a label y of cell size b.
Work on good starts satisfying (7). For an integer
$0\le w\le d$ restrict further to $r_n\le w$.
Only the first $l=d-w$ signs need be tested. They all
precede u since $d-i>w$ at those positions. Their widths
satisfy
$$
                v_i\ge J(y)+d-i-w-C_0F,\qquad i<l.              \tag{9}
$$
In the case $l=0$ the information lower bound below
is automatic.

For a mask S among those l positions with first selected
position i, the square test of SYMBOLS (4) bounds the
number of possible partners for each start by
$$
                         b\,2^{-d+i+w+C_1 F}.                    \tag{10}
$$
In detail, the product of the selected odd states of that
start has at most $6L^2$ distinct prime factors. The
partner's first selected state must draw all its retained
primes from that pool. The remaining small part and the
choices of $O_D(\log L)$ primes cost $2^{O_D(\log^2 L)}$
possibilities. For each of $O(L)$ dates of the partner
state, (6) bounds the number of starts by
$2^{L-v_i+O_D(\log L)}$ with the partner's own width.
Use (9) and $b=2^{L-J(y)}$.

Let f be the mass function of the l signs on this restricted
set of starts with weights $1/b$. Write $m=\sum f$.
By [SYMBOLS §3](SYMBOLS.md), averaging over p, each
nonempty Walsh coefficient has second moment at most
$2^{-d+i+w+C_2 F}$, using (10). The nonsquare term still
has negligible exponential size since pair products are
at most $2^{12L^2}$ and $P=2^{16L^2}$. By Parseval, with
$2^{l-i-1}$ masks per first position,
$$
                   \mathbb E_p \sum_a f(a)^2
                                     \le 2^{-l+C_3 F}.            \tag{11}
$$
Indeed the coefficient for the empty mask is m, bounded
by one. The full conditional law has at most
$2^{l-C_4 F}$ vectors of probability exceeding
$2^{-l+C_4 F}$. Their prefixes therefore receive
restricted mass at most
$(2^{l-C_4 F}\sum_a f(a)^2)^{1/2}$, even though the
vectors depend on p. By (11) and Cauchy–Schwarz this
has negligible expectation on choosing $C_4>C_3+1$.
Average over y and take the union over w and n. Markov's
inequality transfers the estimate to all but a negligible
fraction of primes. Taking $w=\lceil(r_n)_+\rceil$ proves
the reverse of the bound following (8), hence (1)
through $6L$.

For the upper bound of (2) restrict instead to $r_n\le-C_5F$.
All d signs precede u. Now (9)–(10) hold with
$w=-\lfloor C_5F\rfloor$, testing all d signs. The
nonempty mask sum of second moments is negligible
for $C_5$ large. This bounds the expected squared sum
norm of $f-m2^{-d}$ by Parseval and Cauchy–Schwarz.
Average over y and use Markov as above. The complementary
mass can be charged once to total variation. For the
lower bound use the event $I_{p,n}<d-F$. Under the
comparison law it has mass at most $2^{-F}$ by counting
at each y. Now (1), in fact proved with error $O(F)$,
and (5) give (2).

Finally $Y_n$ for $n\ge6L$ is a function of $Y_{6L}$.
Thus the upper total variation bound there follows by
projection, with $V_n=0$ on the fair high-probability event.
For information, simultaneously for all those n,
$$
 I_{p,\star}-J(Y_{6L})\le I_{p,n}
                       \le I_{p,\star}-\log\Pr(Y_{6L}\mid H).
$$
The first error is $O(F)$ by (7). The last is also $O(F)$
except with the stated small probability, by counting
the possible labels on good starts within each H using
the triple at u. This completes (1) and the lower bound
of (2) for all remaining n.
