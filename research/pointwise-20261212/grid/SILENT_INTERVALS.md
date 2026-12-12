# A pair of count bridges in the presence of silent intervals

**Proposed written argument.** This note supplies the probabilistic
step for [DYADIC_DENSITY](DYADIC_DENSITY.md). On the scales where
the binary run board has large tiles, we allow a joint Brownian
limit with intervals of sticking at equal grades. The cost of
such intervals for the endpoint estimate is bounded by an
exponential of **half** their logarithmic length.

## 1. The experiment and a crude bound

Use $\gamma=\log_2 3$, $\mu=1-\gamma/2$ and a large parameter K.
Consider the pair in [BRIDGES §§1–3](BRIDGES.md), with $k\asymp K$.
On common Haar binary input U the two starting states are
$$
            v_i+3^{-r_i}U,\qquad v_j+3^{-r_j}U .
$$
Here $v_i,v_j$ are positive integers, $0\le r_i,r_j\le k$,
$t_i=3^{r_i}v_i 2^{-k}$ and likewise for j.
Write $\Delta=t_i-t_j$. After $k-p$ ordinary shortcut steps
let $u,v$ be the two **remaining** odd counts, namely $r_i,r_j$
less the realized counts so far. Use the filtration of low
digits of U. At each prefix the unread parities on either arm
separately are fair independent bits. The two states are affine
in the unread input, with slopes $3^{-u}$ and $3^{-v}$. At a tie
$u=v$ their difference is an ordinary integer
$$
                 d=2^p 3^{-u}\Delta+E-E',                          \tag{1}
$$
where $E,E'$ are the two real intercepts so far, obtained by
applying the prescribed words to zero. This is the common-input
identity of BRIDGES (9) with the original starting states.

Put $c_0=1/64$, $X_1=2u-p$, $X_2=2v-p$, and use the test
$$
          F_p= p^{-1}\exp[-c_0(X_1^2+X_2^2)/p].
$$
Write $\mathbb E_n$ and $\Pr_n$ for conditioning at $k-n$.
For any prefix, $1\le m\le n/2$,
$$
  \mathbb E_n F_m\le C\sqrt{n/m}\,
                  e^{-c_0 (X_1^2+X_2^2)/(2n)} F_n,               \tag{2}
$$
using the X values at $p=n$ on the right. Indeed each X
changes by a simple walk of length $n-m$. Its atom at w is
$\ll n^{-1/2}e^{-w^2/(4(n-m))}$ by the binomial estimate.
Completing the square gives
$$
 \mathbb E_n e^{-2c_0 (X_i+W)^2/m}
       \ll \sqrt{m/n}\,
         e^{-2c_0 X_i^2/(m+8c_0(n-m))}
$$
for that walk W. Cauchy–Schwarz gives (2), since the last
denominator is at most $9n/16$. Also
$$
          \Pr_n(u=v=0\text{ at }p=0)\le C\sqrt n\,F_n             \tag{3}
$$
by the geometric mean of the two marginal atom bounds.

## 2. Encoding the distance on a board

Fix $0<\varepsilon<1/4$ and
$K^\varepsilon\le n\le K^{1-\varepsilon}$. Fix $0<b\le1/2$
with $bn$ integral. Suppose
$$
 |\Delta|= 2^{-P_0}3^{B_0}X+O(e^{-cK}),\qquad
  1\le X<2,\quad P_0,B_0\in\mathbb Z,\quad
  x=P_0/\gamma\asymp K,\quad B_0=x+O(\log K).                    \tag{4}
$$
The constants in $\asymp,O$ and $c>0$ are fixed.
Use the powers-of-three board for X, with sufficiently many
rows $O(K)$, as in [TILE_BUDGET](../capacity/TILE_BUDGET.md).
A tie with $p\asymp n$ steps left and $u=p/2+o(n)$ examines
$2^{-P}3^z X$ at
$$
 P=P_0-p,\quad z=B_0-u,\qquad
 (P/\gamma,z-P/\gamma)
     = (x-p/\gamma,\mu p/\gamma)+o(n).                             \tag{5}
$$

Take x in a cell $[x_0,x_0+n]$, $x_0\asymp K$.
In coordinates $((u_{\rm board}-x_0)/n,v_{\rm board}/n)$
consider the list of tiles with
$$
    x_0-2n\le h_i\le x_0+2n,\qquad 0\le z_i=b_i-h_i\le 2n ,
$$
decreasing $a_i$ to at most $4n$. This includes every tile which
meets (5) for $bn\le p\le n$ and large K, and allows neighborhoods
of radius $o(n)$, or a sufficiently small absolute multiple
of n. Indeed at such points $u_{\rm board}<h_i\le b_i<
u_{\rm board}+v_{\rm board}$. The clipping does not change the
part of the tile there.

Along a sequence $K\to\infty$, order this list by decreasing
side, normalize as above, and pass to a subsequence with a
limit for every index, with padding by empty tiles as needed.
The number above each fixed positive side is bounded by area.
By TILE_BUDGET (1), the positive limiting sides $\sigma_i$
have bounded **sum**, by first using a fixed positive floor.
Use the names $H_i,A_i,B_i$ for the limiting parameters
with the corresponding translation and scaling. Their open
triangles have disjoint interiors. Also take $(x-x_0)/n\to q$.

In the time parameter $t\in[0,1-b]$ define O by the condition
that the line
$$
           (q-(1-t)/\gamma,\ \mu(1-t)/\gamma)                      \tag{6}
$$
is in a positive limiting open tile. Thus O is a disjoint union
of relatively open intervals, one per tile with nonempty
intersection. For the rest of this note assume that the sum
of the square roots of the lengths of these intervals is finite.

## 3. The conditional limit and its clock

Suppose that the prefix at $k-n$ has $E,E'\le K^{10}$ and
that the initial values of $(X_1,X_2)/\sqrt n$ converge to
finite limits. All probability in §§3–5 is conditional on
this prefix and uses only the fresh input. In the rest of
the experiment, up to time $1-b$, consider the scaled paths
$$
       S=(X_1+X_2)/\sqrt{2n},\qquad D=(X_1-X_2)/\sqrt{2n}
$$
with one departure per $1/n$ units of time, and the clock A
counting tie dates divided by n, also starting at time zero.
Use linear interpolation.

Pass to a further subsequence with a joint limit in continuous
paths. Tightness follows for S,D from the bounded martingale
increments of size $O(1/\sqrt n)$ and the fourth moment bound
$O((j/n)^2)$ for j steps, and A is 1-Lipschitz. Denote limits
by the same letters. We take as hypothesis that
$$
                   dA\text{ is supported on O up to null sets}.   \tag{7}
$$
More precisely $\int_{[0,1-b]\setminus O}dA=0$ almost surely.
[HORIZONTAL_TESTS](HORIZONTAL_TESTS.md) proves this under its
dyadic tests. We show
$$
 \limsup \frac{\mathbb E_n F_{bn}}{F_n}
             \le C\exp\left(\frac12\int_O\frac{dt}{1-t}\right)    \tag{8}
$$
along this subsequence, with an absolute C, independent also
of b and the limiting initial values.

First the limits are continuous martingales in the joint
filtration, with
$$
     d\langle S\rangle=dt+dA,\qquad
     d\langle D\rangle=dt-dA,\qquad d\langle S,D\rangle=0.
$$
Indeed at each departure exactly one coordinate moves,
by a fresh sign times $\sqrt{2/n}$. The product of the
two unscaled arm signs has sum $o_{\Pr}(n)$ on dates off
the tie set, uniformly through the interval, by
[RATES (1)](https://github.com/GettysburgResearch/collatz/blob/a741bfb92299b0e30743b349f209fcdbd1cc9ee0/research/coordinates-20261212/backward/RATES.md).
That estimate applies at our conditional restart. Both
affine slopes can be made nonnegative powers of three by
rescaling the common Haar input by a power of three, and the
translations can always be replaced by integer lifts through
the required dates. The initial grade range is polynomial.
On the tie set the product equals one except for jumps out of
zero, whose expected number is $O(\sqrt n)$ by the conditional
drift of the absolute unscaled gap. The martingale assertions
now pass to the limit by testing increments and compensated
products against bounded continuous functions of past values,
using the fourth moment estimates.

A is nondecreasing, and $dA$ is carried by $D=0$ by uniform
convergence in a representation of the weak limit. Moreover
$\int 1_{D=0}\,d\langle D\rangle=0$ by the occupation formula.
Together with (7) this gives
$$
                A'(t)=1_{\{D(t)=0,\ t\in O\}}
                                  \quad\text{a.e.}                 \tag{9}
$$
We will also need absorption on each interval in O, because
(9) alone would allow immediate departures from zero.

## 4. Absorption in a tile

In any compact time interval strictly inside one tile interval,
a discrete tie leads, with conditional probability tending to one,
to persistent ties after a further $o(n)$ dates through the rest
of the compact interval. We allow a fixed small enlargement
inside the same tile when stating this.

Here are the details. With probability tending to one uniformly
over dates in the experiment both $|X_i|$ are at most $n^{2/3}$
and both real intercepts are at most $K^{40}$. For the latter
bound restart each marginal at the prefix. The square root of
the intercept has expected value $O(1+K^5)$ at every date by
the fair affine contraction of [SPECTRUM §1](../capacity/SPECTRUM.md),
so use Markov and a union bound. At a tie satisfying those
bounds let $Z_i$ be the center of the corresponding tile. In
(5), $z-b_i,\ \gamma h_i-P,\ a_i-z+P/\gamma$ are all at least
$c'n$ for some fixed $c'>0$ by the strict interior margins.
Using QUADRATIC (3) we see that
$$
  2^{-P}3^z Z_i\in 2^{\lfloor c'n\rfloor}\mathbb Z,\qquad
       |2^{-P}3^z(X-Z_i)|\le 3^{-c'n}.
$$
In (1) the error from (4) is negligible even after multiplication
by $2^p3^{-u}$. Thus the actual integer d is congruent modulo
$2^{\lfloor c'n\rfloor}$ to an integer of magnitude at most
$3K^{40}$. The same reasoning works for either sign of $\Delta$.

Conditioning at this tie leaves a fresh Haar state and its
translate by d. Through $\lfloor c'n\rfloor$ further parities
we can use the small translate instead. With probability
$1-o(1)$ its count and state fuse with the first arm within
$\lfloor\sqrt n\rfloor$ dates, by
[WIENER (6) and its proof](https://github.com/GettysburgResearch/collatz/blob/a741bfb92299b0e30743b349f209fcdbd1cc9ee0/research/coordinates-20261212/backward/WIENER.md).
That proof applies to any fixed polynomial shift by increasing
the constant in the preliminary logarithmic number of steps.
A negative shift just exchanges arms. The congruence therefore
gives equal counts through the end of the indicated block
after those initial dates. Reapply at the midpoint of each
block while still needed, within the fixed compact interval.
The initial transient of every new block is then covered by
the preceding guarantee. The number of blocks is bounded in
terms of the interior margins. The union bound uses the
unconditional chance of failure on a qualifying prefix at
each restart, including when the successive tests overlap.
These estimates apply to the first tie after a stopping time,
by conditioning on each observed prefix. No future bound on
intercepts or counts is imposed in the fresh experiment.

This implies the following path statement in the limit.
From any zero inside a tile interval the limiting D stays zero
through the right endpoint. To see the passage, fix
$[a,d]$ strictly inside that interval and $a<c<d$.
Stop at the first date in $[a,c]$ with $|D|<\delta$ in the
scaled discrete process. If there is such a date, the chance
of failing to reach a discrete tie within $\eta n$ more dates
is $O(\delta/\sqrt\eta)+o(1)$ for $0<2\eta<d-c$, by the
nonzero-gap survival estimate of BRIDGES §3. The preceding
argument gives persistent ties by $c+2\eta$ through d except
on an additional event of vanishing probability. Consequently
the limiting event
$$
   \min_{[a,c]}|D|=0,\qquad \max_{[c+2\eta,d]}|D|>0
$$
has probability zero, by uniform convergence in a representation,
then letting $\delta\downarrow0$. Rational endpoints and
continuity give the assertion inside the interval. If D is
zero at a left endpoint, including time zero, the same
conclusion follows by starting just to its right. Indeed the
probability of $|D(a)|\ge\delta/2$ there tends to zero as a
decreases to that endpoint on the event that the endpoint
value is zero. Keep $c,d,\eta$ fixed, take this limit first
and then take $\delta\downarrow0$. Only countably many
endpoint events are needed.

## 5. Autonomy of the difference and the endpoint cost

Write $a=A'$ using the predictable version in (9). We may
represent the limits by two independent standard Brownian
motions B,C,
$$
         dD=\sqrt{1-a}\,dB,\qquad dS=\sqrt{1+a}\,dC .
$$
For example use $dD$ for the first noise where $a=0$, an
independent noise where $a=1$, and divide $dS$ by
$\sqrt{1+a}$ for the second. Lévy's characterization applies
to the pair in the enlarged filtration.

D is determined by B alone. For a finite subcollection of the
tile intervals form $D^*$ using just B from the same initial
value, absorbing on those intervals upon reaching zero and
following B elsewhere. On a selected interval both processes
are absorbed Brownian motions driven by the same B, by §4.
Their order at the start is preserved, so their expected
absolute difference is unchanged through the interval, by the
martingale property. In each complementary piece their difference
changes by stochastic integrals of $-a\,dB$ on the omitted
intervals. The expected absolute increment over the piece is
bounded by the sum of the square roots of the omitted lengths
there, by the isometry and triangle inequality. These statements
apply also up to any intermediate time. Therefore
$$
          \mathbb E|D(t)-D^*(t)|\le
                          \sum_{I\ \mathrm{omitted}}\sqrt{|I|}.
$$
The right side can be made arbitrarily small. Applying this
at rational times and using continuity proves the assertion.
This argument is why we impose summability even though the
lengths themselves are always summable.

Conditional on B, the terminal S is now Gaussian of mean $S(0)$
and variance in $[1-b,2(1-b)]$. In particular
$$
   \mathbb E(e^{-c_0 S(1-b)^2/b}\mid B)
       \le C\sqrt b\,e^{-c_0 S(0)^2}.
$$
Indeed the denominator in the exponent after Gaussian
integration is $b+2c_0\operatorname{Var}\le1$.
For the difference use the backward Gaussian
$$
 G(t,d)=r^{-1/2}\exp(-d^2/(2r)),\qquad
              r=1-t+(1/(2c_0)-1)b.
$$
Its drift along D is zero when $a=0$ and $G/(2r)$ when $a=1$,
since then $D=0$. Itô's formula, with deterministic multiplier
$\exp(-\frac12\int_{O\cap[0,t]}(1-s)^{-1}ds)$, yields
$$
 \mathbb E e^{-c_0 D(1-b)^2/b}
   \le C\sqrt b\,e^{-c_0 D(0)^2}
              \exp\left(\frac12\int_O\frac{dt}{1-t}\right).
$$
Here $1\le r(0)\le1/(2c_0)$, and the stochastic integrals
are true martingales for fixed b. Multiply the two bounds,
using the conditional estimate for S first. Convergence
of the bounded terminal Gaussian tests at the fixed ratio b
proves (8).

These are written probabilistic arguments. In particular the
zero-set control (7) and the square-root summability requirement
are separate hypotheses at this stage.
