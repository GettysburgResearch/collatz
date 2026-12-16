# Two surviving pairs on one real line of rational slope

**PROPOSED, conditional on the two pair estimates below.**
We use the argument of [lean_assurance_lab 372](https://rstation.ai/problems/collatz/papers/372)
for the first counted merger of a fixed family. Our event permits
all crossings between the two groups. The initial slopes, the
synchronizing prefix and the distance between the groups grow.
We give the reduction since the ordinary source is one real
variable, and the four starting integers are not independent.

Use the shortcut map T. A counted merger in a pair means equality
of the two integers and of the two cumulative odd counts at the
same date. Put $\alpha=\log_2 3$. Fix $\eta,\epsilon>0$. Suppose
$$
 R^{1/2+\eta}/2\le m\le R/100,\qquad
 |h-\alpha m|\le10,\qquad
 m,h\in\mathbb N,\qquad \lambda=3^m2^{-h}.
$$
Let $y$ be uniform on $[Y,2Y]$ with $\log_2Y=R+o(R)$ and put
$X_1=\lfloor y\rfloor$, $X_2=\lfloor\lambda y\rfloor$. In group i
start the two arms at $X_i+a_i,X_i+b_i$ with integer offsets of
absolute value at most 20. Then
$$
 \boxed{\quad
 \Pr(\text{neither group has an internal counted merger by }
                 \lfloor R/4\rfloor)
             \ll_{\eta,\epsilon} R^{-1+\epsilon} .\quad}          \tag{1}
$$
The count comparison is made only **inside** each pair. For example,
if both of two invariant labels change across their respective
offsets, then the event in (1) holds.

## 1. Inputs from the pair clock

We take the following two estimates as hypotheses. They are (3)
and (4) of paper 372 above, there taken from
[Weaver 124, Lemma 2](https://rstation.ai/problems/collatz/papers/124/v1)
and [Weaver 13, proof of Theorem 6, (21)](https://rstation.ai/problems/collatz/papers/13/v1).
We have not independently certified those inputs.

After exposing a binary prefix the unrevealed quotient is Haar
on $\mathbb Z_2$. Each endpoint is an odd slope $3^G$ times
that quotient plus an integer. Call G its grade. Each next parity
is a predictable permutation of one common fair bit and increments
its own grade. In a pair of grades differing by $g\ge0$, express
the higher endpoint in terms of the lower as $3^g x+c$.
Writing $V=|c|/3^g$, the conditional probability of no merger of
values and grades in the next w steps is bounded by
$$
                  C\sqrt{\frac{1+g^2+\log(2+V)}{1+w}} .          \tag{2}
$$
Indeed changing the common variable to the lower endpoint
preserves Haar measure. When g is zero choose either order.

For a pair starting at gap in $[2,K]$ stop on reaching gap one.
A mixed step is one with unequal parities. Let $F_l$ be completion
of l mixed steps before this stop, allowing the last to reach one,
and $D_l$ the common date of that completion. For
$B=\lceil\log_2(K+l+1)\rceil+6$, $l\ge4B^2$ and $0<\delta\le1$,
use the unconditional bound
$$
 \Pr(F_l,\ |D_l/l-2|>\delta)
     \ll\log^2(l+2)(B/\sqrt l)^{\delta^2/(18\log 2)} .           \tag{3}
$$
The intercepts are unrestricted in (3). The stopped estimates
below use the pair state at the date actually exposed.

## 2. Registering the two clocks

We may use a uniform complete block of binary digits for the
calculation. For any integer j the pushforward of y modulo $2^j$
has density at most $1+2^j/Y$ relative to uniform measure.
Take $j=h+\lfloor R/4\rfloor+2$. All events in (1) are read on
this period, since adding $2^j$ moves the two starts of each
group by the same multiple of $2^{\lfloor R/4\rfloor}$.
When the counts agree the endpoints change by equal amounts.
The cost is bounded by a constant. Equivalently sample
$$
                     y=A+2^h U,\qquad 0\le A<2^h
$$
with A uniform real and U independently binary Haar. This expression
is used only to read integer starts, replacing the floors by
$\lfloor A\rfloor+2^h U$ and $\lfloor\lambda A\rfloor+3^m U$.
Only finitely many bits are needed.

First run group one for h steps, leaving group two at date zero.
At the new common start the first two grades are their counts
through h, and the second two grades are both m. With U still
unread, run both groups for common dates t. Their actual dates are
$h+t$ and t. Equalities of grades inside a pair are exactly
equalities of its cumulative counts. It suffices to bound survival
to common date $T_0=\lfloor R/4\rfloor-h\gg R$.

By (2) the probability of first-group survival through its first
h dates is $O(m^{-1/2})$ since $h\asymp m$ and the offsets are
bounded. This event is determined by A. Given any A, group two
has a Haar lower variable with a bounded difference of starts,
so its survival to date m has probability $O(m^{-1/2})$.
Thus the joint cost by common date m is $O(1/m)$. This is the only
place where separate blocks of initial randomness are multiplied.

At common date t write each endpoint in the original U as
$$
                   2^{-t}3^{G_i(t)}U+B_i(t).
$$
The initial offsets have size at most $\exp(Cm)$, since the first
h steps use fixed branches on the low bits and $A<2^h$. The updates
of $B_i$ are $(3^u B_i+u)/2$. The relative intercept c in (2)
is $B_{\rm high}-3^gB_{\rm low}$. It is dyadic and binary integral,
hence an ordinary integer, and $V\le|B_{\rm high}|+|B_{\rm low}|$.
The following bounds fail with probability $O_A(R^{-A})$ for
any fixed exponent A, adjusting constants when needed.

* At every common date through $T_0$, the groups have grade
  separation at least $c_0 m$ for a fixed $c_0>0$. The expected
  separation is $m-h/2\asymp m$. All individual counts have fair
  Bernoulli tails. A union bound over dates suffices since
  $m/\sqrt R\gg R^\eta$.
* All $\log(2+|B_i(t)|)$ are $O_A(m+\log R)$, by the conditional
  inequality $\mathbb E(\sqrt{|B_i(t+1)|}\mid\mathcal F_t)
  \le(1+\sqrt3)\sqrt{|B_i(t)|}/(2\sqrt2)+1$. Its coefficient
  is less than one. Use Markov and a union bound.
* At $t_0=\lceil m\log^2 R\rceil$ if $t_0\le T_0$, the two
  internal absolute grade gaps are $O(\sqrt{t_0}\log R)$ by
  the same Bernoulli tails.

If $t_0>T_0$ the initial $O(1/m)$ bound suffices. Otherwise
proceed in stages from $t_0$. We use only currently observable
conditions at each stage. The total probability of the discarded
events is charged separately.

## 3. A comparison over one fixed ratio of times

Take a large fixed integer $A\ge2$. At common date $t\ge t_0$
with $A^2t\le T_0$, let $g_1,g_2$ be the internal absolute grade
gaps and define
$$
                W_t=\prod_{j=1}^2(1+(g_j/\sqrt t)^4).
$$
At any surviving history with the separation and intercept bounds
of §2 at entry, we claim that for all sufficiently large R,
$$
 \mathbb E[\mathbf1_{\{\text{both survive to }A^2t\}}\,W_{A^2t}
       \mid\mathcal F_t]\le C_* A^{-2} W_t ,                    \tag{4}
$$
where $C_*$ is absolute, independent of A. The threshold in R may
depend on A. The indicator in (4) refers to survival of both pairs.

First suppose one initial normalized gap $x_j=g_j/\sqrt t$
exceeds $A^2$. Conditional centered grade increments have uniformly
bounded moments of every fixed order after division by $A\sqrt t$,
by the binomial moments of each arm and the triangle inequality.
Thus the unconditional terminal weight has expectation at most
$C\prod_j(1+(x_j/A)^4)$, even with dependence, by Cauchy–Schwarz.
The ratio to $W_t$ is then $O(A^{-4})$.

For the bounded case take any sequence of entry histories with
$x_j\le A^2$ and pass to a subsequence where both converge, to
$u_1,u_2$. Stop when an internal gap is at most one or when any
cross-group gap is at most one. Cross-group closeness on this
stage has probability $o(1)$ by conditional binomial tails, since
$m/\sqrt t\to\infty$ and A is fixed. At an internal stop leaving
at least $\gamma t$ further steps, for fixed $\gamma>0$, the
chance of survival to the end is $o(1)$ by (2). Indeed, at the
stopping date the log-intercept bound can be taken to be
$O_A(m+\log R)=o(t)$ except on an event of conditional probability
$o(1)$, by iterating the same half-moment estimate from the given
entry and using a union bound. This includes a stop at entry.
Weighted costs on events of probability $o(1)$ are $o(1)$ by
the conditional higher-moment bound above for fixed A.

For clarity we detail the Brownian comparison, using the proof of
C1409 in paper 372. If all initial gaps exceed one, continue the
four centered grade increments after the first stop by fresh
independent fair signs divided by two. Divide heights by $\sqrt t$
and use time unit t. The extended centered processes converge
jointly on the fixed time interval $[0,A^2-1]$ to independent
Brownian motions of variance rate $1/4$. Here the initial diameter
can exceed $O(\sqrt t)$, so we spell out the needed extension.

Before the stop, the predictable cross product of two centered
increments is $1/4$ on a shared step and $-1/4$ on a mixed step.
All initial gaps are at most $K=O(R)$ and $\log K=O(\log t)$.
For any of the six pairs use (3) at positive integer multiples
of $\lfloor t/\log^2 t\rfloor$ up to the stage length. The union
bound tends to zero for each fixed $\delta>0$. Any such mixed
index reached by the common stop has also been completed in the
two-arm experiment. To interpolate, a run of l shared steps at
gap $g>0$ requires $(3^g-1)x+c\equiv0\bmod2^l$ for Haar x by
the parity bijection. Its probability is at most
$2^{2+\log_2 g-l}$ by repeated squaring. All gaps are $O(R)$,
so a union bound excludes runs longer than $C_A\log t$ up to
the stop with probability tending to one. The uncovered endpoint
intervals in mixed time thus have duration $O_A(t/\log t)$.
It follows by letting $\delta$ tend to zero that the number of
mixed steps at each date up to the stop differs from half the
elapsed time by $o_{\Pr}(t)$ uniformly. After the stop the cross
products have zero conditional mean by construction. The rescaled
predictable covariance tends to the diagonal one, and jumps and
bracket jumps tend uniformly to zero. Apply the martingale
functional central limit theorem, for example
[Whitt, Theorem 2.1(ii)](https://arxiv.org/abs/0712.1929).

Orient each pair by its initial order. Its limiting gap process is
a Brownian motion starting at $u_j$ with variance rate $1/2$,
and the two limits are independent. Survival with a stop before
time $A^2-1-\gamma$ in scaled units has negligible cost as shown
above. A first stop in the last $\gamma$ time has limiting upper
probability bounded by the probability of first contact there
for one of the Brownian gaps. Indeed a subsequential continuous
limit of these paths stays nonnegative up to that contact and
has a zero in the final interval. Brownian motion goes below zero
immediately after a first hit, and the hitting time has no atom at
the fixed positive endpoint. Thus this cost tends to zero with
$\gamma$, also for the weights by uniform integrability. For paths
with no stop, the closed nonnegative-path condition gives the
upper limit by the corresponding killed Brownian expectation.
If a limiting gap starts at zero this expectation is zero.

For one limiting process Z starting at $u\ge0$ and $D=A^2-1$,
$$
    \mathbb E_u[{\bf1}_{\min_{[0,D]}Z>0}(1+(Z(D)/A)^4)]
                                    \le C (1+u^4)/A .           \tag{5}
$$
For $u\le A$ subtract the two reflected Gaussian densities on
the positive half-line, rescale by A and use the mean value
theorem. The difference is bounded by $C(u/A)(1+y)e^{-c y^2}$
at rescaled position $y\ge0$. For $u>A$ use the unrestricted
fourth moment. The product of (5) bounds the subsequential upper
limit by $C^2 A^{-2}\prod_j(1+u_j^4)$. Compactness of the initial
normalized gaps and an enlargement of the absolute constant prove
(4).

## 4. Iteration

At $t_0$ the weighted cost on retained histories is
$O((\log R)^8/m)$. Iterate (4) along dates $t_0,A^2t_0,\ldots$
through the last one not exceeding $T_0$. Discarding a newly bad
history only decreases the nonnegative weight. Choosing A large
enough for $C_*\le A^\epsilon$ bounds the resulting probability by
$$
          O_\epsilon\left(\frac{(\log R)^8}{m}
                     (T_0/t_0)^{-1+\epsilon/2}\right)
                   +O(R^{-2})\ll_{\epsilon,\eta} R^{-1+\epsilon}
$$
for $0<\epsilon<1$, which suffices. This proves (1). The lower
bound on m ensures the two groups are separated on the diffusive
scale. The proof does not extend this estimate to nearly equal
slopes or to a fixed multiplier as R grows.

## 5. Exact registration for a finite sampling control

The two groups can also be simulated without rounding a rational
slope. This is a different use of the shared bits, for the specific
offsets 0 and 1. Suppose $1\le h\le n$, and use a full real period
of length $2^{n+h}$. Put $p_j$ equal to the probability a single
adjacent pair survives j steps. Write
$$
   y=a+2^h u+v,\quad 0\le a<2^h,\quad 0\le u<2^n,\quad 0\le v<1,
       \qquad b=\lfloor 3^m v\rfloor .
$$
The two integers a,u and the fractional part v are independent
uniform inputs on their respective domains. The residue of the
second start modulo $2^n$ is
$$
         D=3^m u+\lfloor(3^m a+b)/2^h\rfloor\bmod2^n .
$$
Thus $D$ is uniform independently of $(a,b)$. Draw a conditioned
on first-pair survival through h and D independently conditioned
on second-pair survival through n. Draw b uniformly as before and
recover u by the modular inverse of $3^m$. Let J be the indicator
of first-pair survival through n, and C the indicator obtained by
keeping a but replacing u by a fresh independent uniform integer.
Then
$$
     \frac{\Pr(\text{both survive through }n)}{p_n^2}
         =\frac{\mathbb E J}{\mathbb E C}.
$$
Indeed the conditioning costs $p_h p_n$ and $\mathbb E C=p_n/p_h$.
This ratio tests the error in an independence approximation.
Equation (1) is an upper bound in a stated range, and predicts no
particular limiting ratio.

[two_pair.cpp](two_pair.cpp) implements this conditioning with
$h=\lfloor m\log_2 3\rfloor$, integer arithmetic and 12-step
blocks. Invoking the executable with no arguments runs an exhaustive
check for $2\le n\le9$, $1\le m\le3$, $h\le n$, against individual
steps on the full finite grid. [sample_pairs.py](sample_pairs.py)
defines repeatable batches and estimates a paired standard error
by the delta method. This is a Monte Carlo diagnostic, separate
from the conditional argument above. Its finite parameter grid
also includes m outside the range of (1). From this directory

```sh
g++ -O3 -std=c++17 two_pair.cpp -lgmpxx -lgmp -o /tmp/two_pair
/tmp/two_pair
/tmp/two_pair 1024 64 5000 34555
```

For the full grid pass a private output directory to sample_pairs.py
and specify `--exe /tmp/two_pair`. Complete batches can be resumed
from that directory. Omitting `--exe` tabulates saved batches.
