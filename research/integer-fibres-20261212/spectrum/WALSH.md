# A Brownian zero set for the Walsh spectrum of Collatz labels

**PROPOSED, source-qualified written theorem.** Work on the actual
positive integers with $T(2x)=x,\ T(2x+1)=3x+2$. Let $|f|\le1$,
possibly complex, with $f(Tx)=f(x)$ above a fixed cutoff. Assume
natural means $p$ and $q$ for $f$ and $|f|^2$, respectively, with
$V=q-|p|^2>0$. This includes indicators of hitting a specified
integer when their density is strictly between zero and one.

Set $\gamma=\log_2 3$, $\mu=1-\gamma/2$. Form the function on
the n-dimensional Boolean cube
$$
       f_n(e)=f\left(2^n+\sum_{j=0}^{n-1}e_j2^j\right)
$$
and take the Walsh coefficients with respect to uniform measure
and characters $(-1)^{\sum_{j\in J}e_j}$. Draw a **nonempty**
set J with probability proportional to $|\widehat f_n(J)|^2$.
The normalizing constant tends to V. With a standard real
Brownian motion B started at zero, put
$$
 Z=\{0\le t\le1:B(1-t)=0\}.
$$
Then in distribution for the Hausdorff distance on nonempty
compact subsets of $[0,1]$,
$$
 \boxed{\qquad
     \{j/n:j\in J\}\ \Longrightarrow\
           \mathcal S=\bigcup_{z\in Z}[z,\min(1,z/\mu)] .
        \qquad}                                                    \tag{1}
$$
In particular the largest index divided by n tends to one and
the smallest has the arcsine limit. Almost surely the limiting set
is a **finite union of closed intervals**. In fact $\min Z>0$
almost surely by continuity and $B(1)\ne0$, and the intervals
from all $z\le\mu$ have a common strictly positive lower length
on that sample. Those from $z\ge\mu$ are nested.

For a single block of bits $0\le a<b\le1$, the limiting fraction
of the nonconstant energy avoiding positions from $an$ to $bn$ is
$$
              \frac2\pi\arcsin\sqrt{\frac{1-b}{1-\mu a}} .         \tag{2}
$$
For any finite collection of blocks the answer is the probability
of **no Brownian zero** on the union of the intervals
$[1-b,1-\mu a]$. This includes overlapping images even when the
original bit blocks are disjoint. For example, a block ending at b
and a later one starting at c with $b\ge\mu c$ have exactly the
same limiting avoidance probability jointly as their entire convex
hull. The limit describes macroscopic gaps, not the proportion of
the individual bits present within a covered interval.

### Inputs and distinction from the angular spectrum

We use the following written theorems with their stated inputs.
This note does not claim an independent proof of them.

* [PR 230, ARCSINE (1)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/ARCSINE.md)
  concerns **one angular frequency** and its phase. We also use
  [SPECTRUM (2)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/marks/SPECTRUM.md)
  and the adjacent-input estimate in the high-frequency tail
  proof of ARCSINE.
* [PR 230, FLOW, assertion 1](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/FLOW.md)
  gives Brownian grade increments up to a strict precritical time
  on each translated smooth progression.
  [PAIR (1)](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/ramanujan/PAIR.md)
  transfers the exact grade and terminal state to a full interval
  after the progression spacing has been erased.
* [PR 212, coalescing grade paths](https://github.com/GettysburgResearch/collatz/blob/36c64bdf5d3e7f13a0bd949a01c3a9d6371681ed/research/astra-global-20261128/cycles/COALESCING_GRADE_PATHS.md)
  supplies a pair of coalescing grade paths on a common binary
  input after the slopes and offsets have been normalized.

The new steps concern the distribution of the **whole set** of
Walsh positions at linear scale. We transport the angular statement
across two different heights, allow repeated releases of the two
integer paths on disjoint parts of their binary inputs, and use
a duality at zero to identify the law.

## 1. Averages on two octaves related by a power of three

Use real M tending to infinity and write
$$
 F_M(v)=f(\lfloor2^{M+v}\rfloor),\quad 0\le v<1,\qquad
 Rv=\{v+\gamma\}.
$$
Let $\mathcal P_m$ average on the $2^m$ equal bins of $1\le y<2$
for **ordinary** measure $dy$, with $m\ge0$ integral. Define
$G_M(y)=F_M(\log_2 y)$. Suppose that
$$
       M/n\to L>0,\qquad m/n\to r,\quad 0\le r<L,\qquad
                       k/\sqrt n\to g,\quad k\in\mathbb Z .
$$
We claim
$$
 \int_1^2 \mathcal P_m(G_M-p)\,
         \overline{\mathcal P_m(G_{M+\gamma k}-p)}\,dy
        \longrightarrow
 V\int_{L-r}^L\frac{\exp(-\mu g^2/t)}{\pi\sqrt{t(L-t)}}\,dt .       \tag{3}
$$

### Projectors and rotations

On the angular circle use the projection $P_m$ onto frequencies
$0<|\ell|\le2^m$. For either height, the bin average of the centered
function can be replaced in $L^2$ by $P_m F_M$ in the corresponding
coordinate (using the correct height on each side).
Indeed the constant coefficient tends to p by partial summation.
For $|\ell|\le 2^{m-\epsilon n}$ the difference from bin averaging
in $L^2$ is $O(2^{-\epsilon n})$ by the derivative estimate for this
frequency range and the bounded change of variable. For the high
frequencies $|\ell|\ge D=2^{m+\epsilon n}$ take the mean-zero
periodic primitive H of their sum. Then
$\|H\|_2=O(1/D)$ and $\|H'\|_2=O(1)$. The bin endpoints in v are
separated by $\gg2^{-m}$, so
$$
              \sum_{\rm endpoints}|H(v)|^2
                 \ll 2^m\|H\|_2^2+\|H\|_2\|H'\|_2=O(1/D).
$$
For instance integrate the fundamental theorem for $|H|^2$
on disjoint intervals at these points, counting the circle seam
only a bounded number of times. Integrating by parts in each
bin with weight $(\ln2)2^v$, the squared norm of the high-frequency
bin averages is $O(2^m/D+D^{-2})$. Finally the intervening band
has arbitrarily small limiting energy as $\epsilon\downarrow0$
by the atomless first marginal of ARCSINE, also when $r=0$.
This proves the replacement. At $r=0$ it proves (3) directly.

ARCSINE says the nonzero circular energy measures on
$$
      \left(x,z\right)=
      \left(\frac{\log_2|\ell|}{M},
          \sqrt M(\ell\gamma-\operatorname{nint}(\ell\gamma))\right)
$$
converge to V times the measure with first marginal arcsine on
$[0,1]$ and $z$ conditional on x centered normal with variance
$\mu^3/(2\pi^2(1-x))$. In particular
$\|F_M\circ R^j-F_M\|_2=o(1)$ for any integers $j=o(\sqrt n)$,
by tightness. The same applies after $P_m$.

### Transporting the height

By swapping the two heights and conjugating we may take $k\ge0$.
We claim, with $K=\operatorname{nint}(k/\mu)$,
$$
            \|P_m F_{M+\gamma k}-(P_m F_M)\circ R^K\|_2=o(1).      \tag{4}
$$
First smooth F on the real log line at width $2^{-m}$ with
a fixed smooth compactly supported kernel of integral one.
At either terminal height this smoothed function, after subtracting
p, differs from $P_m F$ by $o(1)$ in $L^2$ for $r>0$. Indeed the
seam costs $O(2^{-m})$ in squared norm. The Fourier multiplier
elsewhere differs from the low-pass cutoff by $o(1)$ off the
intervening band just used. The same holds uniformly for heights
$M+O(\sqrt n)$ by the sequence form of the input.

For this smoothed function the dilation recurrence of SPECTRUM (2)
holds to $O(n^{-3})$ uniformly over these heights. The argument
there uses only the smooth compactly supported weight for the
recurrence. Its annular lower bound and zero integral are not needed
for that step. In detail the physical width is $2^{M-m+O(\sqrt n)}$,
the even branch rescales by $1/2$, and on the odd branch the class
two modulo three at scale $3/2$ is replaced by the whole population
using the translated trit estimate there. The resulting log steps
are $-1$ and $\gamma-1$ with weights $1/2$ each.

Iterate $T_0=\operatorname{nint}(\gamma k/\mu)$ times from
$M+\gamma k$. The result, to uniform error $o(1)$, is the average
of the smoothed function at
$$
              M+v+\gamma(k+j)-T_0,\qquad
                         j\sim\operatorname{Bin}(T_0,1/2).
$$
Outside probability $o(1)$, $|j-T_0/2|\le n^{1/3}$, so the
log displacement from $M+v$ is $O(1+n^{1/3})$ and
$k+j-K=O(1+n^{1/3})$. Replace the shifted function by its value
in the octave M at $R^{k+j}v$. To justify removal of the integer
octaves, one unit step in log height costs $O(n^{-1/2})$ in
$L^1$ on a unit interval, uniformly in this range. Indeed on
doubling a real argument, the floor becomes twice its former
floor or one more. Use even invariance and the adjacent estimate
in ARCSINE, with the bounded change of measure from a log interval
to a physical octave. Smoothing preserves the bound. The number
of integer steps takes at most two values for a fixed j as v
varies, so telescoping costs $o(1)$ in $L^1$, hence also $o(1)$
in $L^2$ by boundedness. Replace the smoothed function by its
angular projection plus p and $R^{k+j}$ by $R^K$ using the
tightness above. Averaging proves (4).

### The integral

After (4) the product in (3), written in v, differs from
$(P_m F_M)\overline{(P_m F_M)\circ R^K}$ by $o(1)$ in $L^1$. Its integral against $(\ln2)2^v$
equals its unweighted integral up to $o(1)$. Indeed the product
is asymptotically invariant in $L^1$ under R, by Cauchy and the
rotation bound. Average the weight over a fixed number of rotations
before letting that number increase. Uniform equidistribution for
the irrational rotation applies also to this Riemann integrable
weight, whose integral is one.

The unweighted integral is exactly the sum over $0<|\ell|\le2^m$
of $|\widehat F_M(\ell)|^2 \exp(-2\pi\mathrm i K\ell\gamma)$.
ARCSINE and $K/\sqrt M\to g/(\mu\sqrt L)$ give
$$
           V\int_0^{r/L}
             \frac{\exp[-\mu g^2/(L(1-x))]}
                  {\pi\sqrt{x(1-x)}}\,dx.
$$
Substitution $t=L(1-x)$ gives (3).

## 2. Releasing and joining the grades before the last block

Fix disjoint nonempty bit blocks
$$
 0\le a_1<b_1<a_2<b_2<\cdots<a_s<b_s\le1,
$$
using bit positions $[\lfloor a_i n\rfloor,\lfloor b_i n\rfloor)$.
Take two independent fair choices of bits on these blocks and
common independent fair bits elsewhere. Both integers x and $x'$
have leading bit one at position n. Denote by $Q_j$ the odd count
on the first j shortcut departures. Each marginal parity tape
through date n is uniform by the elementary triangular parity
bijection. In particular $Q_j$ is determined by the lowest j
bits. Measure time now by $t=\mu j/n$ and put
$$
      X_n(t)=(Q_j(x')-Q_j(x))/\sqrt n .
$$
We determine the law at the **beginning** of the last block,
that is, at $j=\lfloor a_s n\rfloor$. The limiting transition
description starts at zero. On
$$
                         U=\bigcup_i[\mu a_i,b_i]                  \tag{5}
$$
run a free Brownian motion of variance rate $1/(2\mu)$.
Outside U, run the same motion stopped on hitting zero, keeping
it at zero until the next free interval. When starting a free
interval already at zero, run freely from zero. Adjacent like
transitions can be combined. Use the process only up to
$\mu a_s$ in this section. The only needed distributions are at
the finitely many block starts.

To prove this, consider consecutive starts a and c with first
block $[a,b]$, and use $A=\lfloor an\rfloor$, $B=\lfloor bn\rfloor$,
$C=\lfloor cn\rfloor$. At A condition on the lower A bits of
both inputs. Their grades $q_1,q_2$ are each $A/2+o(n)$ outside
a negligible event. We will prove convergence of the transition
to C along every deterministic sequence of such lower prefixes
with $(q_2-q_1)/\sqrt n$ converging to a finite g and with
$\max_{t\le A}|Q_t-t/2|=o(n)$ in both arms. This suffices
to compose the kernels. The incoming differences are tight by
the marginal binomial laws and the limiting kernels are continuous
on bounded continuous tests. Continuity for the stopped motion
also follows from its reflected Gaussian density on either open
half-line and the remaining mass at zero.

Take first a raw date $\lfloor un\rfloor$ with
$a<u\le c$ and $\mu u<b$. For this calculation condition also
on all bits at positions at least B. At date A the two inputs
are now independent translated progressions of lengths $2^{B-A}$
with respective spacings $3^{q_i}$. This is the exact binary
lift $T^A(y+2^A v)=T^A y+3^{Q_A(y)}v$. FLOW gives independent
centered grade increments from A of limiting variance
$(u-a)/4$ each on dividing by $\sqrt n$. In fact its strict
time condition here is
$$
       \mu(u-a)<(b-a)+(\gamma/2)a=b-\mu a .
$$
The input allows arbitrary translations and the spacings are bounded by a fixed
power of the progression length, supported on the prime
three. The convergence is uniform in the upper bits by the arbitrary
sequence formulation. Thus we get free Gaussian increments for
the difference at rate $1/(2\mu)$ on our time scale. If $\mu c<b$
this proves the transition already. If $\mu c=b$ take dates just
below c, then use the marginal second moment bound on centered
increments from the independent fair **marginal** parity tapes
after A, now averaging over all higher bits. A raw interval of
length at most $\delta n+O(1)$ has expected absolute centered
increment after scaling $O(\sqrt\delta+n^{-1/2})$ for each arm.

Suppose next $\mu c>b$. Take a fixed small $\delta>0$ and set
$j=\lfloor(b/\mu+\delta)n\rfloor<C$. Given the lowest j bits
$y_1,y_2$, all remaining bits up to C are common fresh bits.
The states at j have the form
$$
                  3^{h_i}w+z_i,\qquad h_i=Q_j(y_i),
                  \quad z_i=T^j y_i ,
$$
where w has uniform low $C-j$ bits. We may use $T(0)=0$ when
describing a prefix. We claim that, with conditional probability
tending to one given the lower A bits,
$$
          h_i=j/2+o(n),\qquad
          \log(2+|z_2-3^{h_2-h_1}z_1|)=o(n).                        \tag{6}
$$
The maximal bound required above on the given prefixes holds in probability by the marginal
uniformity and the maximal inequality, with deterministic vanishing
relative tolerances. After A the same bound persists up to j
with conditional probability tending to one. For an input y put
$d_t=3^{Q_t(y)}2^{-t}$. The affine intercept at j is
$\frac12\sum_{0\le v<j,\ T^v y\ {\rm odd}}d_j/d_{v+1}$, of size
$2^{o(n)}$ by the uniform bound. The two prefixes have
$|y_2-y_1|<2^B$ since the bits from B to j are shared.
The linear terms in the difference in (6) have magnitude at
most $3^{h_2}2^{-j+B}=2^{-\mu\delta n+o(n)}$.
This proves (6), also with the two arms interchanged.

Order the arms by current grade. Absorb the entire smaller
affine expression into a fresh Haar variable on the binary
integers. Its coefficient is odd, so this is legitimate for
the low $C-j$ bits that determine all the remaining grades
through C. The other expression has slope three to the absolute
grade difference and an integer intercept with log size $o(n)$.
By the coalescing grade theorem, conditional on these prefixes
the rescaled difference therefore runs as Brownian motion at the
same variance rate, **stopped on hitting zero**, for elapsed time
$\mu(c-b/\mu-\delta)$. This uses tightness of the incoming scaled
difference, and convergence along deterministic subsequences
of grade gaps divided by $\sqrt n$, including a zero limit.
The normalization of that theorem doubles the centered grade,
so each arm here has variance rate $1/(4\mu)$.

Finally the difference at j is within $O(\sqrt\delta)+o(1)$
in expected absolute distance of the difference at the date
$\lfloor(b/\mu-\delta)n\rfloor$, by the same marginal estimate
as before. At that earlier date the free Gaussian calculation
applies. Send $\delta$ down to zero, using continuity of the
stopped kernel in both its initial value and its positive duration
and tightness on the intermediate dates. We have proved free
evolution from $\mu a$ to b followed by stopped evolution to
$\mu c$. The first block starts with difference zero because
all lower bits are shared. Induction proves the stated law at
the beginning of the last block. No input independence is assumed
for the two parity tapes after they return to common bits.

## 3. Passage from the last block to the actual labels

Let $a=a_s,b=b_s$ and again use $A=\lfloor an\rfloor,B=\lfloor bn\rfloor$.
Condition on the low A bits in both arms and on the common
upper bits at positions at least B. At date A, each input
lies on a progression as in §2, independently of the other
arm under this conditioning. Up to date A every physical
state is at least $2^{n-A}$ so f is unchanged for large n.
The conditional label mean for arm i equals, up to $o(1)$,
the uniform interval mean over the corresponding bin in
$[2^{M_i},2^{M_i+1})$, where
$$
                M_i=n-A+\gamma q_i,\qquad m=n-B .
$$
The bins are the $2^m$ equal parts and the common upper bits
specify the same bin for both arms. Here $q_i=Q_A$ for that arm.

Here are details justifying the error. The progression has step
$3^{q_i}$ and length $2^{B-A}$. Its offset relative to the
lower edge of the bin is $O(3^{q_i})$, by applying $T^A$
to a prefix below $2^A$ and using the affine intercept bound
$\frac12\sum_{r<q_i}3^r$. Moving the interval of comparison by
this amount costs $O(2^{A-B})$. Use the first point of the
progression as the interval start in PAIR, with residue offset
zero in its notation. Apply the comparison at a further date
$\lfloor un\rfloor$, with
$$
                 (1-\mu)a<\mu u<b-\mu a .
$$
The left strict inequality gives its late regime, and the right
one permits FLOW on the progression and the interval. On both
populations the grades through that date are uniformly within
$o(n)$ of half the elapsed time with probability tending to one.
This follows by FLOW at a fixed fine mesh and bounded increments,
then refining the mesh. Thus the states stay exponentially large
by the positive linear term and $1-\mu a-\mu u>0$. In particular
the possible fixed exceptional inputs of f do not affect the
comparison. All these arguments work for $q_i=A/2+o(n)$ and
arbitrary upper bits by the sequence form of the inputs.
The intervals above have integral endpoints, so their means
are exactly the corresponding ordinary bin averages of $G_{M_i}$.

Average now over the common upper bits. For the product of the
centered labels, conjugating the second one, apply (3) with
$$
       L=1-\mu a,\quad r=1-b,\quad k=q_2-q_1 .
$$
For every converging scaled difference $k/\sqrt n\to g$ the
result divided by V tends to
$$
     \int_{b-\mu a}^{1-\mu a}
          \frac{\exp(-\mu g^2/t)}
               {\pi\sqrt{t(1-\mu a-t)}}\,dt .                       \tag{7}
$$
This is the probability for the free motion started at g at
time $\mu a$ to hit zero during $[b,1]$. For example, for
total duration H and lower endpoint u in elapsed time, condition
at u on a Gaussian of mean g and variance $u/(2\mu)$ and use
the reflection principle for the remaining time. This gives the
integral of $\operatorname{erfc}(|x|\sqrt{\mu/(H-u)})$ against
that Gaussian. Differentiating in $0<u<H$ and integrating by
parts on the two half-lines gives derivative
$-\exp(-\mu g^2/u)/(\pi\sqrt{u(H-u)})$ from the derivative jump
at zero, and the terminal value is zero. This proves (7).

As before the conditional statement passes to the random scaled
difference by tightness and continuity. Combining with §2, the
normalized centered covariance converges to the probability the
switched motion ends at zero at time one, including when $b=1$
and that probability is zero.

## 4. Time reversal and the random closed set

For clarity, the absolute value of the motion in §§2–3 has two
kernels on $[0,\infty)$. On U it has reflected kernel N and off
U it has absorbed kernel A, which retains its mass at zero.
On the dual space $(0,\infty)$ let D be the killed kernel, which
**discards** mass on hitting zero. For a positive time t,
$x\ge0,\ y>0$, and variance rate $1/(2\mu)$, one has
$$
 N_t(x,[0,y))=D_t(y,(x,\infty)),\qquad
 A_t(x,[0,y))=N_t(y,(x,\infty)).                                  \tag{8}
$$
Indeed on the positive half-line the densities are the sum
for N and difference for D of the Gaussian densities at the
difference and the sum of the two arguments. For A use the same
positive density as D with missing mass placed at zero. Integration
gives both identities, including $x=0$.

In (8) the common test is $\mathbf1_{x<y}$. Apply (8) successively
from the last interval back to the first, integrating the dual
coordinate only over positive values. Thus the **forward**
probability from zero of ending below y equals the survival
probability **backwards** from y, with killing on U and reflection
off U. Let $y\downarrow0$. If the first reversed interval is
killed the survival probability tends to zero. Otherwise it begins
with positive reflection time and the first reflected law converges
in total variation to the one from zero by the Gaussian density.
Consequently the final mass at zero in the forward calculation
equals
$$
             \Pr\{Z\cap U=\varnothing\},                            \tag{9}
$$
since absolute Brownian motion starting at zero realizes the
reverse reflected process, with killing precisely on the specified
zeros. The constant variance factor leaves the zero set unchanged.
At any prescribed positive Brownian time there is no atom at zero.

Finally, for the random bits in §2, multiplying the Walsh expansions
and averaging keeps only pairs of equal index sets that avoid
all the resampled bits. Centering by p contributes an additional
constant term $|\mathbb E f_n-p|^2=o(1)$. The normalized covariance
therefore gives exactly the desired avoidance limit. For
$0\le a<b\le1$, a stretched interval $[z,\min(1,z/\mu)]$
meets $[a,b]$ precisely for $z\in[\mu a,b]$. This gives (1)
on all finite unions of blocks via (5) and (9). A single block
gives (2) by the Brownian last-zero formula or (7) at $g=0$.

To see convergence for the Hausdorff distance directly, partition
the indices at the floors of a fixed equally spaced grid times n.
Inclusion-exclusion on the empty cells gives convergence of the
joint occupancy vector. Closed grid cells may be used on the
limit side since the event of touching a grid cell only at a
prescribed interior endpoint would require a Brownian zero at
one of two deterministic times of positive length. At 1 the last
cell is occupied, and at 0 the limiting set is bounded away from
zero on each sample almost surely. Replacing points by the centers
of their occupied cells costs at most one mesh width plus $1/n$
in Hausdorff distance. Let the grid refine. This proves (1).

### What this leaves open

All the limits describe averages on the ordinary integer cube.
They allow labels with finitely many exceptional edges, for which
positive variance is already possible. They do not establish
positive variance for any component indicator or show that every
such indicator has zero variance. Excluding nontrivial components
would need a further use of the invariance at the smallest states.

### Lean scope

[Walsh.lean](Walsh.lean) proves the exact resampling formula for
arbitrary finite Boolean cubes and arbitrary blocks over a commutative
ring. Both sides use raw sums. For the centered identity take the
two functions to be a centered function and its complex conjugate,
and divide by the square of the cube size. The file also proves
the order reversal for composing finite dual kernels without a
mass-preservation assumption, and the interval intersection test.
The continuous kernels, measure limits, arithmetic inputs and
asymptotic proof are written. Replay with Lean 4.36.0 and Mathlib
using `lean -DwarningAsError=true Walsh.lean`.
