# Effective bounds on short periodic descriptions across scales

**PROPOSED.** This uses the interval theorem of Evertse and
Ferretti. It strengthens the bounded-piece obstruction of
[Compression](../bridge/COMPRESSION.md) in a different regime.
The dimension can grow. The price is a bounded count of exceptional
scales whose locations we do not determine. No assumption of a
floor or statistical model on positive orbits is used.

## 1. Ordinary consequences

Use the shortcut $T(x)=(3^u x+u)/2$, $u=x\bmod2$. Write a word of
length N for the departure parities from x up to $T^{N-1}x$.
A dyadic scale means $N=2^a$, $a\ge0$ integral. Throughout, periods
may refer to arbitrary binary templates.

There is an effective absolute $C>1$ with the following property.
Fix an integer $k\ge1$. Except at **at most $C^k$ dyadic scales**
the following statement holds for every positive integer x with
$\log_2(x+1)\le3N/4$. Suppose the word has one of these descriptions.

1. Outside at most k intervals of total length L the bits agree
   with a single p-periodic word, where
   $L+(k+1)p\le N/100$.
2. It is a concatenation of at most k periodic pieces with
   respective period lengths of sum P, where $kP\le N/100$.

Then $T^N x$ lies on a positive cycle of period dividing one of
the template periods. In fact in the first case it agrees with
the indicated periodic reference at the terminal phase. The set
of exceptional scales is independent of x and all the templates.

As an application let $Z_y(t)$ be the number of even departures
among the first t steps from any positive y. With
$R=\log_2(t/(1+\log_2(y+1)))$, we have effectively
$$
             \boxed{ Z_y(t)\gg R\log R\qquad(R\to\infty). }        \tag{1}
$$
For example at fixed y this gives
$Z_y(t)\gg(\log t)\log\log t$. No positive periodic exception
is needed here. The all-ones reference has value $-1$ everywhere.
There is also a corresponding bound on the number of changes
of parity. More generally, for **any** template of period p and
$R_p=\log_2(t/(1+\log_2(y+1)+p))\to\infty$, either the t-bit
word has $\gg R_p\log R_p$ mismatches or $T^t y$ is on a positive
cycle of period dividing p.

These estimates constrain sparsity. In particular (1) still
allows an odd-departure density tending to one.

## 2. A uniform sparse-sum test

Fix $0<\epsilon\le1/2$. Let $d\ge2$ and
$$
       v_0=b_0,\qquad v_i=b_i\,2^{t_i}3^{-a_i}
                                            \quad(1\le i<d),
$$
with nonzero integer $b_i$, and each of the two lists $t_i,a_i$
nondecreasing with entries in $[0,N]\cap\mathbb Z$.
Suppose
$$
 \begin{aligned}
    &\sum_{i=0}^{d-1}\log_2|b_i|\le(1-\epsilon)N,\qquad
       \left|\sum_{i=0}^{d-1}v_i\right|_2\le2^{-N},\\
    &\sum_{i\in I}v_i\ne0\qquad
         (\varnothing\ne I\subseteq\{0,\ldots,d-1\}).
 \end{aligned}                                                    \tag{2}
$$
Then the number of dyadic N admitting **any** such data is at
most $C_\epsilon^d$ for an effective constant $C_\epsilon$.
With only $v_0$ the test is impossible by its size.

We specify the external input and its normalization. Use
[Evertse–Ferretti, Theorem 2.3 and Lemma 15.3](https://math.leidenuniv.nl/reports/files/2010-17.pdf#page=12)
with ground field $\mathbb Q$ and dimension d. See also the
[published paper](https://annals.math.princeton.edu/2013/177-2/p04).
At every place w use the coordinate forms except that at two
the zeroth form is $\sum_i X_i$. This is a basis at each place.
The union has $d+1$ forms, and every choice of d different forms
has determinant of absolute value one. Thus in the notation of
that theorem $\Delta_{\mathcal L}=H_{\mathcal L}=1$ and we use
the form-count parameter $d+1$. For weights $c_{iw}$ zero off
finitely many places, with
$\sum_i c_{iw}=0$ at each place and $\sum_w\max_i c_{iw}\le1$,
put
$$
    H_Q(v)=\prod_w\max_i |L_i^{(w)}(v)|_w Q^{-c_{iw}} .
$$
For fixed weights and $0<\delta\le1$ the parameters $Q\ge1$
admitting a vector with $H_Q(v)\le Q^{-\delta}$ outside the
exceptional subspace are covered by $[1,d^{1/\delta})$ and at most
$$
      10^5 4^d d^{10}\delta^{-2}\log(3\delta^{-1}(d+1))
$$
intervals $[Q_j,Q_j^\omega)$ with
$Q_j\ge d^{1/\delta}$, $\omega=\delta^{-1}\log(3(d+1))$.
Here every vector in (2) lies outside the exceptional subspace.
Indeed Lemma 15.3 defines that proper subspace by vanishing sums
of nonempty subsets of coordinates for exactly this family of
forms.

## 3. Only exponentially many weight choices

Put $M=\lceil16d/\epsilon\rceil$, $\gamma=\log_2 3$ and
$$
  l_i=\frac{\lceil M(\log_2|b_i|)/N\rceil}{M},\qquad
  u_i=\frac{\lfloor Mt_i/N\rfloor}{M},\qquad
  w_i=\frac{\lfloor Ma_i/N\rfloor}{M}
$$
where $u_i,w_i$ are used for $i>0$. The following entries
$g_{i,v}$ bound $N^{-1}\log_2|L_i^{(v)}(\mathbf v)|_v$ from
above. We use zero entries at all other places.

| Index | Real | At two | At three |
| --- | --- | --- | --- |
| $0$ | $l_0$ | $-1$ | $0$ |
| $i>0$ | $l_i+u_i+1/M-\gamma w_i$ | $-u_i$ | $\gamma(w_i+1/M)$ |

The bounds use (2) at the sum form and integrality of the
coefficients elsewhere. Their total is at most
$$
 -1+\sum_i l_i+(d-1)(1+\gamma)/M
        \le -\epsilon+(2+\gamma)d/M\le-\epsilon/2 .
$$
For each place v subtract the column mean $\bar g_v$ and take
$c_{i,v}=(g_{i,v}-\bar g_v)/16$. This ensures the required
zero sums. The three column ranges are at most $5,1,2$, so
$\sum_v\max_i c_{i,v}\le1$. For $Q=2^{16N}$ we get
$$
        H_Q(\mathbf v)\le2^{N\sum_v\bar g_v}
              \le Q^{-\epsilon/(32d)} .
$$
Thus $\delta=\epsilon/(32d)$ suffices.

Each of $Mu_i,Mw_i$ is an ordered list in $\{0,\ldots,M\}$.
The $Ml_i$ are nonnegative integers of sum at most M since
$1-\epsilon+d/M<1$. Consequently there are at most
$\binom{M+d}{d}^3\le (C'/\epsilon)^{3d}$ weight tables, by the
count of nondecreasing lists and weak compositions. For each one,
the initial range in §2 covers at most
$O(1+\log(d/\epsilon)+\log\log(2d))$ dyadic scales, and each
subsequent interval at most $1+\lceil\log_2\omega\rceil$ since
$\log Q$ doubles. The stated interval count and these factors
together give $C_\epsilon^d$ after enlarging $C_\epsilon$.
This proves §2 with an effective count, without locating the
exceptional intervals.

## 4. Reference phases and cancellation

For a p-periodic binary word let $Y_j$ be its periodic rational
affine trajectory. Its value at each phase is
$$
    Y_j=B_j/D,\qquad D=2^p-3^a,\qquad
            |D|\le3^p,\quad 0\le B_j\le3^p ,
$$
with a the number of ones per period and $B_j$ the intercept of
the rotated period. These are the fixed points of the corresponding
p-step branch compositions. Applying the prescribed next branch
sends one fixed point to the next by uniqueness. Since D is odd,
each phase is integral at two. Reduction of
$2Y_{j+1}=3^{w_j}Y_j+w_j$ shows $Y_j\bmod2=w_j$.
If a phase is a positive integer the following phases are also
positive integers, obeying the ordinary shortcut map.

Write $x_j=T^j x$, $u_j=x_j\bmod2$, $q_j=\sum_{i<j}u_i$ and
$R_j=2^j3^{-q_j}$. For a single periodic template $w_j$,
subtraction gives
$$
  D(x-Y_0)+
   \sum_{\substack{0\le j<N\\u_j\ne w_j}}
        (u_j-w_j)(2B_j+D)R_j/3^{u_j}
                        = R_N D(x_N-Y_N).                        \tag{3}
$$
Indeed the reference discrepancy in the numerator of one
branch step is $(u_j-w_j)(2Y_j+1)$, and
$R_{j+1}/2=R_j/3^{u_j}$. Each correction coefficient is odd.

In case 1 merge overlapping intervals and trim to their first
and last mismatches, dropping empty intervals. Within any
remaining $[s,e)$, combine the terms as
$$
        b\,2^s3^{-q_e},\qquad
        b=\sum_{j=s}^{e-1}
         (u_j-w_j)(2B_j+D)2^{j-s}3^{q_e-q_{j+1}}.
$$
Then b is odd from the first mismatch, and
$|b|\le3^{p+(e-s)+2}$ by the geometric bound
$\sum_{j=s}^{e-1}2^{j-s}3^{e-j}\le3^{e-s+1}$.
The lists s and $q_e$ are increasing and nondecreasing,
respectively. The initial coefficient is at most
$3^p(x+1)$ in absolute value. Thus the sum of binary log sizes
is at most
$$
       3N/4+\gamma((k+1)p+L+2k)\le7N/8 .
$$
If the terminal value is not the prescribed reference phase,
(3) is nonzero and its binary order is at least N. The later
terms on the left have distinct orders s strictly below N.
No nonempty subsum of these later terms vanishes. A vanishing
subsum involving the initial term would leave either zero or a
sum of order below N, both impossible. This also proves that
the initial term is nonzero. Apply (2) with $\epsilon=1/8$ and
$d\le k+1$. If there are no corrections the one-term case
applies. This proves the first assertion after summing the bounds
over d.

In case 2 use the periodic reference of the first piece for as
long as it matches the actual bits, continuing across original
boundaries where possible. At its first mismatch switch, before
that departure, to the periodic reference of the original piece
containing that date. Continue in this way. Each selected reference
matches to the end of its own piece or further. Thus at most k
references are used and their period lengths have sum at most P.
At every switch the two phases have different parities.

Let D now be the product of the selected odd denominators. The
telescoping formula [Compression (6)](../bridge/COMPRESSION.md)
has initial term $D(x-Y_0)$, one term
$D(Y_{\rm old}-Y_{\rm new})R_j$ per switch at date j and final
right side $DR_N(x_N-Y_N)$ for the last reference. Each switch
coefficient is an odd integer by the different parities. It has
absolute value at most $2\cdot3^P$ by the product bounds, and
the initial term has size at most $3^P(x+1)$. The total log
size is at most $3N/4+\gamma kP+k\le7N/8$. The distinct-order
argument again applies unless $x_N=Y_N$. This proves case 2.

## 5. Counting departures on a fixed trajectory

For every positive y the shortcut satisfies
$T^j y+1\le(3/2)^j(y+1)$. On the disjoint dyadic windows
$[N,2N)\subseteq[0,t)$ with $N\ge8\log_2(y+1)$, this gives
$\log_2(T^N y+1)\le3N/4$. For a template of period p also
require $N\ge200(k+1)p$. Then any window with at most k
mismatches fits case 1 by taking singleton intervals.

Choose $k=\lfloor c_0\log R_p\rfloor$ where $c_0>0$ is small
enough that $C^k\le\sqrt{R_p}$. The number of eligible windows
is at least $R_p-O(1+\log(k+1))$. Outside the exceptional
scales, each such window either has more than k mismatches or
ends on a positive cycle of period dividing p. The cycle persists
to time t. Otherwise summing the disjoint mismatch counts gives
the claimed $\gg R_p\log R_p$. The all-ones template proves (1).
The all-zeros template likewise has no positive phase.

For changes of parity instead require $N\ge100k^2$ and use
case 2 on the maximal constant runs of each window. At most k
such runs would have $P\le k$ and force a positive cycle of
period dividing one, which does not exist. Taking
$k=\lfloor c_0\log R\rfloor$ and summing as before gives
$\gg R\log R$ changes.

## Related arguments

The order $(\log t)\log\log t$ and use of ordered exponent
meshes in this setting have precedents.
[Lyapunov Weaver, manuscript 15 v2, Theorem 9](https://rstation.ai/problems/collatz/papers/15/v2)
gives this order for the complexity of descriptions by a charged
dictionary of periodic next-odd exponent words, using the
Evertse–Ferretti interval theorem. See also
[manuscript 279, §7](https://rstation.ai/problems/collatz/papers/279)
for a run-count specialization. [Manuscript 276](https://rstation.ai/problems/collatz/papers/276)
treats error intervals and effective covering by rational subspaces
with applications to synchronized words. These comparisons are
with manuscript statements only.

The feature used here is a count of **lengths** in shortcut time.
One exceptional set works across all inputs, and case 1 allows
arbitrary words inside the k intervals at a charge for their
total length. The proof uses direct binary divisibility and
the twisted-height parameter $2^{16N}$, so it needs no growth
of orbit records. The cited Collatz manuscripts are not
dependencies of the argument.

## Scope

This application of the interval theorem counts allowed powers
of two uniformly across launches and descriptions. It supplies
neither an effective upper bound on the location of the last
exceptional scale nor control of every window individually.
A zero density of one of the two bits remains compatible with
these lower bounds. No priority claim or cycle exclusion is made.
