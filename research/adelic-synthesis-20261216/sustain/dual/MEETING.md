# When do two ordinary trajectories first meet above a growing height?

**PROPOSED, conditional on the analytic inputs of
[High pass](HIGHPASS.md).** We use [Diffusion §§2–3](DIFFUSION.md)
and its contact estimate, **without** the small-cutoff averaging
at the end of that note. This requires the trit and clock estimate
(J), the affine pair bound and the stopped mixed-clock estimate.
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
