# Reading every cycle frequency from one interval of collision probabilities

**Explore · PROPOSED, source-qualified.** Take a random low word,
keep a gap of zeros and put the same random high word over it
and over one power of two. At the end compare two states and the
numbers of odd departures. Every trajectory used in the comparison
can be kept exponentially large. The observed statistic is a
**conditional probability** over the high word, one number per
low word.

* Any subsequential law, even restricted to **any open interval**
  in a specified upper part of the range, determines the odd
  frequencies of **all** positive cycles and the natural density
  of the corresponding basins, grouped by frequency. It also
  determines the total escape density. This determination is
  analytical, with no stability bound.
* The full distributions converge **if and only if every ordinary
  positive orbit has a limiting odd frequency**. This does not
  presume that an escape has one.
* A particular tail probability has an explicit maximal limit.
  Attaining it is equivalent to positive Collatz. The missing
  direction is to prove a lower bound up to that maximum.

These are distributional consequences of earlier proposed
arrival and coupling theorems, with a new inverse problem due
to losing the sign in the collision probability. We solve
the latter in §§4–5. No density or exclusion of unobserved
components is inferred from simulations.

## 1. Experiment

Use $T(x)=(3^e x+e)/2$, $e=x\bmod2$, on positive integers.
Let $Q_j$ count the odd departures in the first j steps. Put
$$
 \gamma=\log_2 3,\qquad \rho=1-\gamma/2,\qquad c=\rho/\gamma .
$$
Fix $a>0$. With r tending to infinity use
$$
 m=\lfloor r/\rho\rfloor,\qquad d=\lfloor 2a\sqrt r\rfloor,\qquad
 X\in[2^r,2^{r+1}),\qquad W\in[2^{2r},2^{2r}+2^r).
$$
Draw X and W independently and uniformly among integers. For large
r both X and $2^d$ are below $2^m$. Set
$$
     A=2^m W+X,\quad B=2^m W+2^d,\quad l=m+r .
$$
Study the distribution over X of
$$
 H_r(X)=\Pr_W\{\, T^l A=T^l B,\quad Q_l(A)=Q_l(B)\,\}.           \tag{1}
$$
The high leading bit ensures all states through date l are
at least $2^r$ by halving alone. It can be removed without
changing the event, because the first l bits determine the
grades and the additive parts, and a common multiple of
$2^l$ cancels at equal grades. In particular (1) is a finite
rational number, with no eventual test.

We will see that **all** weak subsequential limits agree on
$(\operatorname{erfc}(a),1)$, where
$\operatorname{erfc}(z)=2\int_z^\infty e^{-w^2}\,dw/\sqrt\pi$.
The interval in the first assertion can be any nonempty open
subinterval there. For instance, when $a=2$,
$$
 \lim_{r\to\infty}\Pr_X\{H_r(X)>\operatorname{erfc}(1/2)\}
 \ \le\ \Phi(5\sqrt\rho)-\Phi(3\sqrt\rho)
                         =0.07449926\ldots .                     \tag{2}
$$
Here $\Phi$ is the standard normal distribution function.
Equality holds exactly when all positive starts reach one.

## 2. Precise inputs and normalization

Two integers are in the same component C when their paths meet
at possibly different times. We use the following written results
with their own dependencies.

1. [Order §1, especially (3)–(4), and §§2–3][order] in its
   single-arm marginal, including [Renewal §§3, 6–7][renew].
   The natural densities $p_C$ are positive and sum to one.
   The centered counts have the arrival law specified below.
   With arbitrarily high probability a fixed finite list of
   integers is reached at time $r/\rho+O_{\Pr}(\sqrt r)$, with
   centered count $O_{\Pr}(\sqrt r)$. The list may depend on
   the error probability.

2. [Kernel (1)][kernel], just its absorption assertion.
   Starting from $3^i W+y$ and $3^j W+z$ with initial grades
   i and j, after r extra steps the probability of simultaneous
   state and grade equality is
   $\operatorname{erfc}(|i-j|/\sqrt r)+o(1)$ if
   $\log(2+|y|+|z|)=o(r)$ and $|i-j|\le r^{O(1)}$.
   The event requires only r fair bits of W, as seen after (1).
   One can also use the extreme-pair proof in
   [Collisions §3][coll], allowing log displacements $o(r)$
   at its tie step.

Compare [Pad][pad] on a longer high word, [Window][window]
on two differently delayed arms, and [Slabs §2][slabs] on
eventual marks. Here the post-gap budget and initial word
have the same bit length. The shift by a single power of two
produces the fold in (4) below.

For each C take a fixed positive representative $x_C$. Consider
the functions on $u\ge0$
$$
 V_{C,r}(u)=\frac{Q_j(x_C)-j/\gamma}{\sqrt r},\qquad
                  j=u\sqrt r ,
$$
using linear interpolation for fractional j. These functions
are uniformly Lipschitz and zero at zero. Along any subsequence
of r we may take a further subsequence on which they converge
locally uniformly, simultaneously for every C, to $V_C$.
Changing representatives does not affect these limits by
eventual meeting. For $u\le0$ extend them all by $-cu$.

Let Z be normal of mean zero and variance $1/(4\rho)$,
independent of C drawn with probabilities $p_C$, and $U=-Z/c$.
The marginal of Order gives along this subsequence
$$
                 (Q_m(X)-m/2)/\sqrt r \ \Rightarrow\ V_C(U).     \tag{3}
$$
Indeed the length parameter there is $L=r/\rho$. On the scale
$\sqrt r$ the pre-arrival fluctuation is Z and the time already
spent after arrival is $(-Z/c)_+$. For $U>0$ the centered
post-arrival correction is $V_C(U)+cU$, canceling Z.

For $U\le0$ the definition gives $V_C(U)=Z$. Use of the
arrival law does not presume every launch in an escaping
component visits its fixed representative. The finite-list
approximation suffices, since each member differs from the
chosen representative by bounded clock offsets after meeting.

At date m the two starts in (1) are exactly
$$
          3^{Q_m(X)} W+T^m X,\qquad
          3^{Q_m(2^d)}W+T^m(2^d).
$$
The latter offset is one or two and its grade is
$(m-d)/2+O(1)$. The first offset has log size
$O_{\Pr}(\sqrt r)$, by the finite-list arrival bound. Indeed
either the visit was earlier by $O_{\Pr}(\sqrt r)$ steps and
each step grows by at most two, or there are only that many
steps left and halving lower bounds the remaining trajectory.
The grade difference is $O(r)$. The kernel input now applies
conditionally, with uniformity on the good sets by the
subsequence criterion. Thus
$$
 \begin{aligned}
 H_r(X)&=\operatorname{erfc}
    \left(\left|a+(Q_m(X)-m/2)/\sqrt r\right|\right)+o_{\Pr}(1),\\
 H_r(X)&\Rightarrow
               \boxed{\ \operatorname{erfc}(|a+V_C(U)|)\ }.       \tag{4}
 \end{aligned}
$$
A related version uses one actual parity at date l. Give W
one additional fair bit below the leading one by using
$[2^{2r},2^{2r}+2^{r+1})$. Replace the conditional probability
by the conditional mean of $(-1)^{T^l A+T^l B}$. Then both
lines of (4) hold by the terminal sign assertion of Kernel,
which uses additional Fourier inputs.

## 3. Which components contribute above the threshold?

Each component contains one cycle or escapes to infinity.
For a cycle of primitive shortcut period P with q odd steps put
$$
                         D=1/\gamma-q/P .
$$
For $u>0$ we have $V_C(u)=-Du$ with $0<D\le c$.

Indeed the positive additive drift makes $2^P>3^q$.
The standard cycle has $D=c$. Every other cycle stays above
two, so $2^P\le(10/3)^q$ by taking the product of the step
ratios. Thus its D is at most
$1/\gamma-1/\log_2(10/3)<c$.

For an escaping component $V_C(u)\ge0$ for $u>0$. The log
corrections $\log_2(1+1/(3x))$ at odd departures tend to zero,
and the endpoint is positive. The affine product formula
therefore gives $Q_j(x_C)\ge j/\gamma-o(j)$.

Let $\sigma=1/(2c\sqrt\rho)$ be the standard deviation of U.
For $0<h<a$, (4) gives
$$
 \lim_r\Pr\{H_r(X)>\operatorname{erfc}(h)\}
   =\sum_D p(D)\left[
       \Phi\!\left(\frac{a+h}{D\sigma}\right)
       -\Phi\!\left(\frac{a-h}{D\sigma}\right)\right],            \tag{5}
$$
where $p(D)$ is the sum of $p_C$ over cycles with that D.
Only $U>0$ and cycle components can contribute. The limiting
law has no atoms in the test interval or at one. Thus the
subsequence argument proves the full limit.

For $a=2,h=1/2$, the bracket strictly increases in D up to c.
Indeed $a-h>c\sigma$, so on $[a-h,a+h]$ the centered normal
density of scale $D\sigma$ is strictly increasing with scale.
This proves (2), including strictness in the presence of even
one other component by its positive density. Each nonstandard
cycle contributes a bracket below $0.00060$ by the bound on D,
compared with $0.07449\ldots$ for the standard cycle.

## 4. The full inverse statement

We prove that (5) on **any open h-interval** determines
every $p(D)$. The folding around a is a real obstruction to a
direct Laplace inversion. Two arguments occur simultaneously,
and there may be infinitely many D accumulating at zero.


### Sparsity from the periods

Summing over distinct primitive cycles gives
$$
                       \sum_C P_C D_C<\infty .                   \tag{6}
$$
Indeed $\gamma P_C D_C$ is the log correction over that cycle.
The octave proof in [Signed §5](Signed.md) works on the entire
union of periodic points since every iterate of T is injective
on that union. Thus the sum of the reciprocal states on the
union is finite. This argument does not require an external
irrationality exponent.

Merge equal D and set $\lambda=(2\sigma^2 D^2)^{-1}$. Then
the set of $\lambda$ is bounded away from zero, has counting
function $O(\sqrt X)$ up to X and, in $[X/2,2X]$, distinct
terms are at distance $\gg\sqrt X$ for large X. For the count
use $\sum D<\infty$. For separation, (6) bounds the respective
denominators P by $O(\sqrt X)$. Distinct rational frequencies
differ by at least a constant times $1/X$, and the absolute
derivative of $\lambda$ in D on that band is $\gg X^{3/2}$.
The estimates hold also on the union of two candidate lists
satisfying (6) and the rational period constraint.

### Removing the fold

Suppose two lists give the same restriction. Their cumulative
probabilities then differ by a constant there. Differentiate
(5) on the open interval and absorb the difference of weights
and the factors $1/(\sqrt{2\pi}\sigma D)$ into $b_j$ at the
distinct $\lambda_j$. Put
$$
        L(z)=\sum_j b_j e^{-\lambda_j z},\qquad \Re z>0 .
$$
The coefficients are $O(\sqrt{\lambda_j})$. The sums and all
derivatives converge normally on compact subsets there. With
$w=a-h$ the differentiated identity becomes
$$
                 L(w^2)+L((2a-w)^2)=0,\quad 0<w<2a,             \tag{7}
$$
where we extended by real analyticity. In particular L extends
across an open segment of the imaginary axis away from zero.

Use $-L((2a-\sqrt z)^2)$ with the principal square root for
small $|z|$ off the negative real axis. The outer argument has
strictly positive real part and the functions agree on the
positive real segment. Take a fixed $z_*$ in that extension
with $\Re z_*=-\eta<0$.

Here are details showing why even this small extension implies
an exponential bound on the coefficients. Form
$$
 P_j(s)=\prod_{i\ne j}(1-s/\lambda_i)=\sum_{k\ge0} c_{jk}s^k.
$$
The counting estimate gives
$\log\prod_i(1+R/\lambda_i)\ll\sqrt R$ by partial summation,
using $\int_0^\infty R\sqrt t/(t(t+R))\,dt=O(\sqrt R)$.
These entire products therefore satisfy
$|c_{jk}|\le(C/k)^{2k}$ for $k\ge1$, uniformly in j,
by Cauchy's estimate on $|s|=k^2$. On the connected analytic
domain just obtained, the functions
$$
                  \sum_{k\ge0}c_{jk}(-1)^k L^{(k)}(z)
$$
are locally uniformly bounded independently of j. Indeed on
each compact set the derivatives are bounded by $C_1 k!C_2^k$.
On the original half-plane the sum equals
$P_j(\lambda_j)b_j e^{-\lambda_j z}$ by absolute convergence,
using $\sum_k|c_{jk}|\lambda_i^k\le\exp(O(\sqrt{\lambda_i}))$.
Hence this identity holds at $z_*$ too.

Write $X=\lambda_j$. The factors of $P_j(X)$ from $\lambda_i<X/2$
have absolute value at least one. In $[X/2,2X]$ the other
$O(\sqrt X)$ terms have absolute value $\gg 1/\sqrt X$ by
separation. Above $2X$ their log sum is bounded below by
$-2X\sum_{\lambda_i>2X}1/\lambda_i\ge -C\sqrt X$
by the same counting estimate.

Thus $|P_j(X)|\ge\exp(-o(X))$ as X tends to infinity. From
the uniform bound at $z_*$ we get $b_j=O(e^{-\eta\lambda_j/2})$.

Now $g(w)=L(w^2)$ is analytic near every point of the real
line, including zero. Equation (7) extends to all real w.
Since g is even, $g(w+2a)=-g(w)$ there. But g tends to zero
at infinity, so it is identically zero. Removing the smallest
remaining exponential by taking a limit on the positive real
axis proves every $b_j=0$. The finite-list case also follows
directly from this last paragraph. This proves uniqueness,
including the escape mass $1-\sum_D p(D)$.

## 5. When does the whole distribution converge?

If every orbit has a limiting odd frequency, the positive-time
profiles $V_C$ are linear and unique for every C. Equation (4)
then gives convergence. Conversely suppose the laws of (1)
converge. The limiting distribution of $|a+V_C(U)|$ is fixed.
Remove the contributions of $U\le0$ and of all cycles with
$U>0$, which are fixed independently of the subsequence.
For the remaining measure $V_C(U)\ge0$, so the absolute value
loses no information. This step only uses that the cycle data
are fixed, although §4 shows how they are identifiable.

Fix any family of limiting profiles along one subsequence.
For every $s>0$, replacing r on it by $\lfloor s^2r\rfloor$
gives the profiles $V_C(su)/s$ for positive u. For integer
$j\ge1$ write
$$
          M_j(u)=\sum_{C\ {\rm escaping}} p_C V_C(u)^j .
$$
It is continuous with growth at most a constant times $u^j$ by
the common Lipschitz bound. All subsequences have the same j-th
moment for the remaining measure. Omitting the common Gaussian
normalizing constant, this means
$$
        s^{-j-1}\int_0^\infty M_j(v)\exp(-v^2/(2s^2\sigma^2))\,dv
                               =K_j,\qquad s>0 .
$$

It follows that $M_j(v)=k_j v^j$, with $k_j$ independent of
the subsequence. Choose $k_j$ to match the integral at $s=1$,
then change variables to $v^2$ and use uniqueness of the
Laplace transform. For completeness, a locally integrable
difference with polynomial growth and zero Laplace transform
vanishes almost everywhere by multiplying by $e^{-x}$ and
pushing to $[0,1]$ via $e^{-x}$. All polynomial moments of this
finite signed measure vanish. Here continuity removes the
null set.

By polynomial approximation on a compact interval the measures
$$
               \sum_{C\ {\rm escaping}} p_C\,
                            \delta_{V_C(v)/v},\quad v>0,
$$
are therefore the same for all v and all subsequences. Their
mass is fixed too. Each particular component C can see only
the **finite** set of atoms of mass at least $p_C>0$. Thus
the continuous function $V_C(v)/v$ is constant on $(0,\infty)$.
The set of possible slopes across subsequences is finite as
well. Apply this conclusion to $r=j^2$ to see that the sequence
$Q_j(x_C)/j$ has finitely many possible limit points. Its
successive differences tend to zero, so it must converge.
Changing the start inside C preserves that limit. This proves
the converse.

## 6. Boundary and replay

The finite identities, rational periods and numerical
calibration are tested in [check_fold.py](check_fold.py).
Distributional and analytic uniqueness statements are written
arguments. Even convergence of the full observable would
permit cycles and escapes with limiting odd frequency. A lower
bound matching (2) is open. A separate obstacle is that the
analytic recovery in §4 amplifies errors. Agreement of a
histogram with the prediction for the standard cycle does not
bound how small an undiscovered basin can be.


[order]: https://github.com/GettysburgResearch/collatz/blob/d9626f4940b1f039e2216886c75605fd52ccb198/research/survival-mixing-20261220/ORDER.md
[slabs]: https://github.com/GettysburgResearch/collatz/blob/d9626f4940b1f039e2216886c75605fd52ccb198/research/survival-mixing-20261220/SLABS.md
[coll]: https://github.com/GettysburgResearch/collatz/blob/d9626f4940b1f039e2216886c75605fd52ccb198/research/survival-mixing-20261220/COLLISIONS.md
[renew]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/RENEWAL.md
[kernel]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/response/KERNEL.md
[pad]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/response/PAD.md
[window]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/WINDOW.md
