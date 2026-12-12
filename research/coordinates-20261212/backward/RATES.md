# Power bounds on the covariance clock and coupling up to a merger

**PROPOSED written theorem.** We use [WIENER (12)](WIENER.md)
and its scalar input from PR231. This strengthens the vanishing
off-diagonal covariance of
[PR212](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md)
to a power estimate. It gives a quantitative comparison to
independent Brownian motions **up to the first collision**.
The time after collision is needed only to compare the two
killing rules. See [SURVIVE](SURVIVE.md) for the state notation.

## 1. The off-diagonal terms

Take two arms $x_i=3^{e_i}x+b_i$ on a common binary Haar input
x, with $e_i\ge0$ integral and $b_i$ arbitrary integers. Write
$X_i(t)=T^t x_i$, $g_i(t)=e_i+Q_t(x_i)$ and
$D_t=g_2(t)-g_1(t)$. The signs
$\xi_i(t)=(-1)^{X_i(t)}$ give the centered count increments
$-\xi_i(t)/2$. Write $\mathcal F_t$ for the first t binary digits.
Each product $R_t=\xi_1(t)\xi_2(t)$ is predictable, since
the coefficients of the unread input are odd.

There is an absolute $0<\delta<1/8$ such that, for every fixed
$A,C>0$, uniformly for $|D_0|\le N^C$ and arbitrary intercepts,
$$
 \boxed{\quad
 \Pr\left(\max_{r\le N}\left|
   \sum_{t<r:D_t\ne0} R_t\, w_t\right|>N^{1-\delta}\right)
                                      \ll_{A,C}N^{-A}.
 \quad}                                                          \tag{1}
$$
One may take $w_t=1$ throughout. More generally, put
$L=\lfloor (\log_2 N)/4\rfloor$. For $t\ge L$ the real weight
$|w_t|\le1$ may depend arbitrarily on $\mathcal F_{t-L}$ and
on the two counts over $[t-L,t)$. Earlier weights are arbitrary
of modulus at most one. Thus (1) also tests arbitrary fixed sets
of the current grades. The assertion is uniform per choice of
weights, with no supremum over the weights in the probability.

### Proof of (1)

Use the embedded simple symmetric walk at dates of mixed parity.
A mixed departure is known before the new fair bit. At each such
departure the jump of D is a fresh fair sign. For upper bounds on
visits we may construct the jumps from a queue of independent
fair signs, using a separate queue on dates of equal parity.
This realizes the original source law, even if the last jump
comes early. Let $S_j$ be the simple walk of the first N jump
signs from $D_0$, completing the queue if necessary. A visit of
the jump walk supplies one physical run at that level, including
the departure that jumps, or just an unfinished run.

For any fixed $0<\epsilon<1/8$, except with probability
$O_{A,C,\epsilon}(N^{-A})$, the range from $D_0$ is at most
$N^{1/2+\epsilon}$ and every level has at most
$N^{1/2+\epsilon}$ visits. Indeed use the binomial tail and
the union bound for the range. For each level the p-th moment
of its visits is $O_p(N^{p/2})$. Order the p times and use
the binomial point mass bound $C'/\sqrt{1+h}$ at each time
gap h, including the initial gap. Sum and choose p sufficiently
large for a union bound over at most $2N+1$ possible levels.

At level $d\ne0$ the probability of at least l equal departures
from its entrance, conditionally on the past, is at most
$$
                  \min(1,2^{v_2(3^{|d|}-1)-l}).
$$
The states are affine with odd slopes in ratio $3^d$, and
matching words require equality modulo $2^l$. Factoring the
difference of squares gives $v_2(3^{|d|}-1)\le2+\log_2 |d|$.
Thus every nonzero-level visit takes at most $O_{A,C}(\log N)$
dates except with the allowed probability. No such estimate is
used at zero.

For odd residues a modulo $2^{L+1}$ write $B_L(a)$ for the
supremum over b of the sum of absolute correlations in
[WIENER (12)](WIENER.md). We have $B_L(a)\le1$ by partition
according to the two counts. Its average over the period of
$3^d$ is $O(\rho^{2L})$ for an absolute $\rho<1$.
For each $t\ge L$,
$$
 \left|\mathbb E[1_{D_t\ne0}R_t w_t\mid\mathcal F_{t-L}]\right|
                                  \le B_L(3^{D_{t-L}}).           \tag{2}
$$
Indeed one current state is a fresh Haar binary variable
and the other is affine in it with the indicated slope,
with negative powers interpreted by modular inversion.
The terminal sign product is exactly the product of the
two length-L terminal parities. Everything else in the test
is determined by the past and the two counts.

Use (2) only on dates with $D_{t-L}\ne0$. On these dates the
sum of the majorants is at most
$$
 C_{A,C} (\log N) N^{1/2+\epsilon}
     (2N^{1/2+\epsilon}+1+2^{L+1})\rho^{2L}.
$$
Here we used complete periods covering the range of visited
levels and the occupation bounds above. Subtract the conditional
means from the summands including the mask $1_{D_{t-L}\ne0}$.
On each class of t modulo $L+1$ the differences are bounded
martingale differences. By the bounded-increment exponential
inequality and a union bound all partial sums of these
differences together cost $O((L+1)N^{1/2+\epsilon})$ outside
the allowed exceptional probability. Dates with $D_t\ne0$ but
$D_{t-L}=0$ each use a jump out of zero in the intervening L
dates, so their total count is at most $L N^{1/2+\epsilon}$
on our good event. This also handles an arbitrarily long wait
at zero followed by a jump.

Since $\rho^{2L}$ saves an absolute power, taking $\epsilon$
and then $\delta$ sufficiently small proves (1).

## 2. Coupling before the first grade equality

Now use d arms, $d\ge2$ fixed. Assume the initial grade range
is at most $N^C$ for fixed C. Let $\sigma$ be the first date
when two grades are equal, allowing zero. Extend the vector of
centered count increments at dates $t\ge\sigma$ by fresh
independent fair signs divided by two in each coordinate,
independent also of the old source. Let M be the partial sum
of this extended process, started at zero. There is a coupling
with independent Brownian motions B of variance rate $1/4$ such
that for some $\gamma>0$ depending at most on d,
$$
 \Pr\left(\max_{0\le s\le N}
              |M(s)-B(s)|>N^{1/2-\gamma}\right)
                                     \ll_{d,C} N^{-\gamma}.       \tag{3}
$$
Use linear interpolation on M and Euclidean distance.
The fresh increments merely specify an auxiliary path. The
coupling can keep all the original arms on the same space,
including their true continuations.

Here are details of a finite-block comparison to avoid needing
a quantitative martingale invariance principle. Consider h
successive dates, starting from any prefix at a fixed date,
with current grade range $\le h^{C'}$ if not yet stopped.
Write $U_j$ for their vector increments and $A_j$ for
conditional covariance matrices, taken one step at a time.
The diagonal entries are $1/4$. The off-diagonal entries
before the stop are $\xi_i\xi_l/4$ and afterwards zero.
Thus by (1), with conditional probability $1-O_{d,C'}(h^{-3})$,
$$
           \left\| h^{-1}\sum_{j<h} A_j-I/4\right\|_{\rm op}
                                     \le d h^{-\delta}.           \tag{4}
$$
Indeed, if not yet stopped, restart the physical processes
on the prefix and apply the maximal bound until their first
grade equality. This uses (1) with a fixed weight one.

Set $V=(1/4+d h^{-\delta})I$. Stop **before** any step that
would make the sum of the $A_j/h$ exceed V in positive
semidefinite order, replacing that and every later increment
by zero. This is a predictable rule and on (4) no change is
needed, by positivity. Use primes for the stopped data.
Put
$$
 Y_l=h^{-1/2}\sum_{j<l}U'_j,\qquad
           R_l=V-h^{-1}\sum_{j<l} A'_j .
$$
For a bounded smooth function f with bounded derivatives
through order three write $G_R f(y)$ for its average at
$y+\mathcal N(0,R)$. A Taylor expansion conditional on the
past gives
$$
 \left|\mathbb E G_{R_{l+1}} f(Y_{l+1})-
         \mathbb E G_{R_l} f(Y_l)\right|
                \ll_d h^{-3/2}\|D^3 f\|_\infty .
$$
In fact $R_{l+1}$ is known before that step. Replace the
new increment by a Gaussian with covariance $A'_l/h$. Then
the constant, linear and quadratic terms agree, and the
third moments of the lengths have the indicated order.
The two Gaussian averages then combine exactly. The final
residual covariance is at most $2d h^{-\delta} I$ on (4)
and at most V otherwise. Removing the residual noise and
the small extra variance in V, and undoing the stop on the
exception, gives, with $Y=h^{-1/2}\sum_{j<h}U_j$ and
$Z\sim\mathcal N(0,I/4)$,
$$
 |\mathbb E f(Y)-\mathbb E f(Z)|
   \ll_{d,C'} h^{-1/2}\|D^3 f\|_\infty
        +h^{-\delta/2}\|D f\|_\infty+h^{-3}\|f\|_\infty .        \tag{5}
$$

For clarity, (5) gives an actual coupling at power accuracy.
Partition space by a translate of cubes of side $h^{-a}$,
where $a=\delta/16$. Average the translation over a cube.
The probability under either law of lying within $h^{-2a}$
of a wall averages $O_d(h^{-a})$. Choose a translation with
that bound on the sum of both probabilities. The indicator
of any union of cubes, smoothed with a fixed smooth probability
kernel scaled to radius $h^{-2a}$, has j-th derivatives
bounded by $C_{d,j} h^{2aj}$ and is unchanged off these wall
strips. By (5) the laws of the cube labels differ by
$O_{d,C'}(h^{-a})$ in total variation. Match their common
masses cube by cube and sample from the conditional laws.
This couples Y and Z within $\sqrt d h^{-a}$ except with
probability $O_{d,C'}(h^{-a})$.

Partition N into $\lceil N^b\rceil$ blocks of length
$h\asymp N^{1-b}$, differing by at most one, with $b=a/4$.
All restarts satisfy the required grade condition for some
fixed $C'$ since the grade range is at most $N^C+N$.
Use the coupling conditionally on all previous blocks, sampling
the physical paths in each block given their cube label.
For the Brownian path use the Gaussian endpoints and independent
Brownian bridges. The conditional Brownian increment law does
not depend on the past. A union bound costs
$O_{d,C}(N^b N^{-a(1-b)})$, and the summed endpoint errors cost
$O_d(N^b N^{(1-b)(1/2-a)})$. Within blocks each partial
displacement from the left endpoint is
$O(\sqrt h\log N)$ outside probability smaller than any
inverse power of N, by the bounded martingale exponential
bound and the Brownian reflection bound applied coordinatewise.
These estimates prove (3) for sufficiently small $\gamma>0$.

## 3. Survival through a fixed time

Let $\tau$ be the first counted merger and let Z now mean
the initial normalized-offset weight of SURVIVE §2. Assume
also $Z\le N^C$. Start d independent variance-$1/4$ Brownian
motions at the initial grades and denote their first collision
by $\sigma_B$. Then in the coupling of (3), for some $\gamma'>0$
depending at most on d,
$$
        \Pr\big(\{\tau>N\}\mathbin\triangle\{\sigma_B>N\}\big)
                            \ll_{d,C} N^{-\gamma'}.               \tag{6}
$$
Except with probability of the same order, on joint survival
the true paths through N are within $N^{1/2-\gamma'}$ of these
Brownian paths after subtracting the common drift $t/2$.

First sort the initial grades. Up to the first equality the
order is fixed because a gap changes by at most one. Thus
survival of $\sigma$ is positivity of all adjacent gaps along
the auxiliary path. The corresponding Brownian minimum gap
for any fixed adjacent pair has probability $O_d(\epsilon)$
of lying in $[-\epsilon\sqrt N,\epsilon\sqrt N]$ at horizon N
or any horizon in $[N/2,N]$, uniformly in the initial gap.
This follows from the bounded density of a folded Gaussian by
reflection. Initial ties kill both grade tests at zero. Hence
(3) compares the two grade survival events to power accuracy.

Use $r=\lfloor\sqrt N\rfloor$. A Brownian pair initially a
distance s apart has survival probability
$\operatorname{erf}(s/\sqrt t)$ at time t. Its variation over
$[N-r,N]$ is $O(r/N)$ uniformly in s, by differentiation.
Consequently $\Pr(N-r<\sigma\le N)$ is polynomially small.
If $\sigma\le N-r$, select one tied pair by the past, and use
its normalized offset at that time. By SURVIVE (3) and Markov,
except with probability $O_{d,C}(N^{-2})$ **every** weight
through N is $\le N^{C+4}$ (enlarging C if necessary).
For the selected pair this bounds the integer displacement
by $N^{2C+8}$. From that prefix the probability of not fusing
within r further steps is $O_C(\sqrt{\log N/r})$, by the
same restart proof as for (6) of WIENER, allowing any fixed
power of N in the initial displacement. This uses the bound
only at the observed prefix and never conditions on subsequent
offsets. Since $\sigma\le\tau$, (6) follows. On survival of
$\sigma$ the auxiliary path is the true centered path, giving
the last assertion.
