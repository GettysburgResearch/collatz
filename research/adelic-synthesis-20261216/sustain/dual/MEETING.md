# When do two ordinary trajectories first meet above a growing height?

**PROPOSED, conditional on the analytic inputs of
[High pass](HIGHPASS.md).** We use [Diffusion §§2–3](DIFFUSION.md)
and its contact estimate, **without** the small-cutoff averaging
at the end of that note. This requires the trit and clock estimate
(J), the affine pair bound and the stopped mixed-clock estimate.
Section 5 uses the additional logarithmic-form input of Diffusion
to allow arbitrarily slowly growing cutoffs.
No assumption on the number of orbit components, or the density
of predecessors of a fixed target, is used.

## 1. A moving-height test

Put $\alpha=\log_2 3$, $d=2-\alpha$, $B=2^b$, $X=B2^R$.
Take $R\to\infty$ with $b\ge R/(\log R)^4$. Let
$$
      \lambda=3^M2^{-\nu},\quad M,\nu\in\mathbb Z,\quad
      |\log_2\lambda|\le C,\qquad |M|\le C\sqrt R ,
$$
where C is fixed. Sample an ordinary integer x uniformly on
$[X,2X)$ and start the two shortcut trajectories at
$x,\lfloor\lambda x\rfloor$. Stop each **just before** its first
state $\le B$, retaining every state if it never reaches this
range. Let $\mathcal I_B$ mean that these two lists have an integer
in common. There is no requirement that the dates agree. Then
$$
 \boxed{\quad
    \Pr(\mathcal I_B)=
       \operatorname{erfc}\left(|2M-\nu|\sqrt{\frac d{8R}}\right)
                   + O_C((\log R)^{-1/2}).\quad}               \tag{1}
$$
For every $B\to\infty$ the same formula holds with an $o(1)$
error by §5.
The same formula holds for equality of the two first states
at most B, requiring both states to exist. It holds also for any
two fixed integer offsets of the launches, with the error constant
allowed to depend on the offsets. There is no relative error claim
when a probability tends to zero.

For example take $B=X^\gamma$, $0<\gamma<1$ fixed, and a sequence
of such ratios with $M/\sqrt{\log_2 X}\to z$. The probability of
having met before either trajectory first reaches $X^\gamma$ tends
to
$$
                   \operatorname{erfc}
                    \left(\frac{d^{3/2}|z|}{\sqrt{8(1-\gamma)}}\right).
$$
This concerns the first descent through a high level. Comparing
eventual labels at the bottom of the positive integers would not
by itself supply (1). For the related fixed-label theorem and
a conditional coalescing clock law see
[lean_assurance_lab 355, C1356–C1357](https://rstation.ai/problems/collatz/papers/355).
We make no priority claim.

## 2. The terminal observable

For a positive integer y let $L_B(y)$ be its first state at
most B, with one extra symbol for failure to arrive. Assign
independent uniform signs to the finitely many symbols, and put
$f(y)$ equal to the sign of $L_B(y)$. For **every** assignment
$f(Ty)=f(y)$ for $y>B$. For any two inputs, averaging the product
of their signs over the assignments gives exactly the indicator
of equal symbols. Uniformity over the assignments avoids a factor
depending on the number of possible landing points.

Write $\ell=\log R$, $r_0=R/\ell^6$. We record two facts about
first arrival. All exceptional estimates denoted by
$O_A(R^{-A})$ hold for every fixed A.

* On a real log interval of any fixed positive length at rank
  $b+r$ with $r_0/2\le r\le 2r_0$, starting at the floor of
  the real argument, first arrival occurs by
  $l=\lceil20r_0\rceil$ shortcuts outside a set of measure
  $O_A(R^{-A})$. Through this time all odd counts $p_t$ satisfy
  $|p_t-t/2|\le\sqrt{r_0}\ell$ with the same exceptional cost.
  The complete binary periods of length $2^l$ fit with negligible
  remainder since $b/r_0\to\infty$. Use the parity bijection and
  binomial tails. On the resulting event the log multiplier at
  l is $-\tfrac d2 l+O(\sqrt{r_0}\ell)<-3r_0$, and the additive
  term in the affine formula is at most $2^{O(l)}=o(B)$.
  These bounds apply also on a fixed number of pieces of such
  intervals with the original normalization.
* At rank $b+R+O(1)$, the probability of never arriving is
  $O_A(R^{-A})$. To see this use the label of never arriving,
  and apply the high-interval equation of Diffusion §2 on
  fixed positive log widths. Iterate it with ideal fresh shortcut
  choices for $\lfloor2(R-r_0)/d\rfloor$ steps. Except with
  probability $O_A(R^{-A})$ the centered partial sums of the
  parities are bounded by $\sqrt R\,\ell$ throughout. All
  interval ranks then stay at least $b+r_0/2$ and the last is
  $b+r$ in the preceding range. Stop any ideal history leaving
  this region of valid application early and charge its tail.
  The sum of the interval errors is $O_A(R^{-A})$, since both
  log width in physical units and distance in bits above B are
  $\gg r_0$ before each use. Apply the first fact at the last
  intervals. This is an estimate for a single marginal, so it
  applies to each of two dependent inputs.

## 3. Contact and the arithmetic test in the final interval

Allow any fixed probability density of bounded variation on the
circle. First sample the two starts through $G_{b+R}(t)$ and
$G_{b+R}(t+u)$ on the circle of Diffusion, for an integer
$|u|\ll\sqrt R$. Use the **same** sign function in both
coordinates. Apply (3) there with $v=u$, then average over signs.
To see that the density is allowed, first restrict the integral
in (3) to any subinterval with unchanged normalization. The
piecewise comparison in High pass (1) already holds for any such
restriction. The ideal updates, stopping rule and their probabilities
are unchanged. Integrate these restricted identities against the
finite signed measure representing the density by interval
indicators, with cost bounded by its supremum plus total variation.
At early contact (5) there gives $1+O(\ell^{-1/2})$ for the
correlation, since $f^2=1$ and its approximation in (5) was in $L^1$,
so the bounded density costs only a constant. Exit and late contact together cost
$O(\ell^{-1})$. The remaining histories have
$r=r_0+O(\sqrt R)$ and $|u+V|>4H$ in the notation of Diffusion.

On each wrap piece of the final integral the real arguments have
the form $y,\lambda' y$ with
$$
       \lambda'=3^{M'}2^{-\nu'},\quad
       |\log_2\lambda'|\le2,\quad
       |M'|+|\nu'|\ll\ell\sqrt R,\quad
       |2M'-\nu'|=|u+V|.
$$
Indeed $a_2-a_1=-dk+V$ and the wrap subtracts an integral
multiple of d, so the last equality is exact. Apply the first
fact of §2 separately to both arms. On the good event, suppose
their first states at most B coincide, after dates $t_1,t_2\le l$
with counts $p_1,p_2$. Then
$$
              |3^{p_1}2^{-t_1}-\lambda'3^{p_2}2^{-t_2}|\,y
                                                  \le 2^{O(l)}.
$$
This includes both floor errors. The difference inside the
absolute value, if nonzero, is at least
$2^{-O(l+|M'|+|\nu'|)}$ by a common integer denominator, also for
negative $M'$ or $\nu'$. Since $y\ge2^{b+r_0/2}$ and
$b\gg r_0\ell^2$, it must vanish. Unique factorization then gives
$p_1-p_2=M'$ and $t_1-t_2=\nu'$. Consequently
$$
              |u+V|\le4\sqrt{r_0}\ell=o(H),
$$
a contradiction. The two symbols therefore disagree outside the
charged tails, uniformly on every non-contact terminal history.
The contact probability in Diffusion (4) gives the desired
circle formula. The second fact of §2 allows one to exclude the
extra symbol from equality.

## 4. Ordinary integers and the first common state

Take $u=2M-\nu$, so $\log_2\lambda=u-dM$.
For real $y=2^{b+R+t}$, $0\le t<1$, replace the two real
log arguments $b+R+t$ and $b+R+t+\log_2\lambda$ by their circle
versions with t and $t+u$. The differences are bounded integer
multiples of d, since the physical log ratio is bounded. On each
of the boundedly many pieces the change costs $O_C(R^{-1/2})$
in integrated sign values by the d-shift bound of Diffusion §4.

Take the log sampling density $(\log 2)2^t$ on $[0,1)$,
periodized modulo d by summing over its finitely many translates
on a circle period. It is a fixed bounded-variation density as
allowed in §3. Before periodization this samples y uniformly on
$[X,2X)$. Thus the weighted result of §3 gives the probability
for the real launch parameter directly.

Rounding y to $\lfloor y\rfloor$ in the multiplier changes
$\lfloor\lambda y\rfloor$ by a bounded integer. Sum the pair
estimate through $\lfloor R/4\rfloor$ over all these shifts.
Uniform real y has bounded density after scaling and the binary
period fits. Hence the cost is $O_C(R^{-1/2})$ for every sign
assignment, since all starts remain above B during this test.
The same reasoning covers fixed additional offsets and the
negligible fractional end cells. This proves (1) for the equal
arrival event.

Finally, if the lists intersect above B, the subsequent first
states at most B are equal if they exist. Conversely, equality
of first states at most $2B$ implies an intersection **above B**,
since the predecessor was larger than $2B$ and $Tz\ge z/2$.
The probability of nonarrival in the first implication is
negligible by §2. Apply the equal arrival formula at both B and
$2B$, using $R-1$ instead of R in the latter. The kernel changes
by $O_C(1/R)$. This gives (1) for the stated event.

The proof follows actual labels with a moving absorbing set.
It gives no control of a fixed launch as the height grows, and
does not rule out an escape or a second cycle.

## 5. All rates of growth of the lower height

We use an observation from the local-means comparison in this
packet. The single-coordinate distribution at a low absorbing
level is diffuse. For an integer $D\to\infty$ write $p_y(D)$
for the natural density of the label $L_D(x)=y$, with the extra
symbol included. Under (J) the means exist and
$$
             \max_y p_y(D)\ll_A(\log D)^{-A}                    \tag{2}
$$
for every A. Here is the proof for clarity. Put $h=\log_2 D$
and take a real unit log interval with starting rank
$s=(1+1/100)h+O(1)$. Among its integer launches, the first
$\lfloor h/4\rfloor$ shortcuts have uniform binary periods
up to exponentially small error. The typical final deficit is
$(d/8)h+O(1)$, larger than $h/100$. Binomial tails and the
additive offset bound $(3/2)^{\lfloor h/4\rfloor}$ show that
missing the level D by this time costs $O(e^{-c h})$.
For a given y, at most one launch per parity word of each
length through $\lfloor h/4\rfloor$ hits y at that date, by
the affine formula. Thus its total proportion coming from
those words is $O(2^{h/4-s})$. These estimates also apply to
the boundedly shifted intervals in the signed flux of Harmonic.

For each fixed D that flux tends to $(d/2)p_y(D)$.
By the high-interval proof in Diffusion §2 the difference from
its limit at s is $O_A(h^{-A})$ uniformly in D and y. Explicitly
the integral of the harmonic error over each next unit interval
at rank v costs $O_A((v-h)^{-A-2})$ since the distance above the
cutoff is $v-h$ bits. Sum over the future unit intervals, using
the flux identity. This proves (2) without needing the flux to
have a sign.

For $D\to\infty$, $D\le(\log_2 X)^\kappa$ with $\kappa$ from
Diffusion, use the signs of §2 at cutoff D and apply Diffusion
(1) with rank $N=\log_2 X$. On averaging over signs the
diagonal value is one and the independent term is
$\sum_y p_y(D)^2$, at most the right side of (2).
The original rank is far above this cutoff. The chance of a
nonarrival there is $o(1)$ by the length-one mean estimate of
Diffusion §4 applied to that label and (2), using bounded
density for the ordinary sampling. The log shift and integer
rounding in §4 transfer the equality formula. For this use of
Diffusion (1) with a **uniform** circle law, the product of
the two sign profiles changes by $O(N^{-1/2})$ in $L^1$ under
unit rotation. Average over its first $\lfloor N^{1/4}\rfloor$
rotates, at cost $O(N^{-1/4})$. Equidistribution on the circle
then gives the same limit with the fixed periodized sampling
density of §4, since that density has bounded variation.
The same comparisons are uniform for all the signs.

To conclude, assume $b<R/(\log R)^4$, $B\to\infty$.
Use $D=\lfloor\min(B,N^\kappa)\rfloor$ for an **upper** bound
on $\Pr(\mathcal I_B)$, since a meeting above B implies equal
$L_D$ symbols, even in the case of nonarrival. For the lower
bound take $D'=2^{2N/(\log N)^4}$. This exceeds B eventually,
and satisfies the large-cutoff hypothesis at its own rank.
A meeting above $D'$ implies one above B. Both kernels use
available bit lengths $N(1+o(1))=R(1+o(1))$, so the bounds
agree up to $o(1)$. Equal first landings at B are squeezed by
the same tests, up to nonarrival at B, which is bounded by
nonarrival at D. For nonintegral cutoffs all first-landing
definitions use their integer parts. Thus the limiting law
requires only $R\to\infty$ and $B\to\infty$, with no comparison
between their growth rates.
