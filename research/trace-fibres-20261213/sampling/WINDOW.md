# The square-root window and a test at the atom at zero

**PROPOSED written theorem.** We combine the exact counting in
[TRIADIC](TRIADIC.md) with the joint Brownian limit proposed in
[FLOW (2)](../flow/FLOW.md). These and their cited inputs are
written proofs, except for the specific finite identities identified
there. We include an elementary dual-walk proof for the Brownian
interval statistics. No estimate excluding an extra atom is known.

Fix $c>0$, $h/\sqrt d\to c$, and sample a uniformly on units
modulo $3^d$. Use the shortcut map T and odd clock $L_i$
of TRIADIC, the circle densities $D_i$ of OVERLAP, and
$$
       V_d=\frac{1}{\sqrt d}\sum_{j=1}^h D_{d+j}(a/3^d).
$$
Write $\phi$ and $\Phi$ for the standard normal density and
distribution function.

* If all positive integers reach 1, then $V_d$ converges in
  distribution to the value at time one of a **standard Brownian
  motion started at c and stopped at zero**. Its law is
  $$
       2\Phi(-c)\,\delta_0+
                 1_{\{z>0\}}(\phi(z-c)-\phi(z+c))\,dz.               \tag{1}
  $$
* If one positive start fails, there is an $\eta>0$ independent
  of the subsequence such that **every** weak limit is
  stochastically dominated by (1) and has mass at zero at
  least $2\Phi(-c)+\eta$. The laws are tight and have moments
  of every fixed positive order bounded uniformly in d.

In particular, under the stated inputs the full conjecture
is equivalent to
$$
      \boxed{\displaystyle
      \lim_{\varepsilon\downarrow0}\liminf_{d\to\infty}
                     \Pr(V_d\le\varepsilon)\le 2\Phi(-c).}           \tag{2}
$$
One value of c suffices. The probability refers to a
neighborhood of zero. No claim about exact zeros in the
finite sampling problem is intended.

## 1. The general subsequential law

Along any sequence take a subsequence on which
$$
               \ell_y=\lim L_h(y)/\sqrt d\quad
                           (y>0\text{ odd})
$$
exists for every y. This is possible by countability and
$h\le L_h(y)\le 2h+\log_2 y$. For all y we have
$c\le\ell_y\le2c$. On the basin of one $\ell_y=2c$,
and on failures $\ell_y\le\kappa c$ with
$\kappa=\log_2(10/3)<2$.

Run coalescing standard Brownian motions on the line for
time two from every initial v. Write $W(v)$ for the
terminal position. Give each distinct terminal position
an independent odd label of law $\pi_*$ from TRIADIC,
independently of the motions. Write $Y(v)$ for the label
seen from v. Then along the chosen subsequence
$$
      \boxed{\displaystyle V_d\Longrightarrow
          V=\frac12\int_{\mathbb R}
                     1_{\{0<W(v)\le\ell_{Y(v)}\}}\,dv .}            \tag{3}
$$
This coupling can be used jointly for several c with
the corresponding subsequential lengths, using **one**
map W and one labeling.

For clarity W can first be built on rational starts by
consistency of the finite coalescing systems. They preserve
order. On a fixed bounded interval the expected number
of distinct terminal positions from any finite sorted list
is bounded by one plus the sum of the nonmeeting
probabilities for consecutive starts. By reflection these
probabilities are at most $C$ times their initial gaps.
An increasing union therefore still gives a finite list
almost surely. Extend to the whole line by right limits.
At any fixed real v the two rational approximations from
either side agree in terminal position almost surely by
the same estimate. One-point Gaussian tails on the integers
give divergence to the corresponding infinity at both ends.
This realizes the required finite-dimensional laws and a
measurable monotone step function, with only finitely many
values in any bounded target interval. No terminal value
equals a given fixed real number almost surely, by the
countable construction. The integrand in (3) is measurable.

## 2. Proof at the discrete sampling points

Use (2) of TRIADIC with normalization $1/\sqrt d$, keeping
the exact label Y. For a fixed bounded mark or set of
labels, the total contribution from one date t before
division is bounded by an absolute constant. The mean of
the unrestricted date sum with any further nonnegative test
is half its probability under the stationary odd grid law
conditioned on units, by TRIADIC §2. For each fixed $q\ge1$
it follows that one can restrict
$$
                           |t-2d|\le A\sqrt d                       \tag{4}
$$
in $L^q$ up to an error tending to zero as $A\to\infty$,
uniformly in large d. In detail, at distance $u>A\sqrt d$
with A larger than $8(c+1)$, the displayed date test
requires $|L_d-2d|\ge u/4$ or $\log_2 Y\ge u/4$, using
$L_h(Y)\le2h+\log_2 Y$. The first probability is
$O_q((\sqrt d/u)^{3q})$ by TRIADIC (5), the other is
exponentially small. Take q-th roots, sum over dates and
divide by $\sqrt d$. This also proves the stated moment
bounds. Within (4) the restriction to $Y\le K$ costs
$O_q(A\,\pi_*(Y>K)^{1/q})$. The same truncations are valid
for (3) by Gaussian tails and the label law.

For each of the finitely many labels y under consideration
write $X(u)$ for the representative of $X_d(u)$ in $(0,2)$
and set
$$
 P_{d,t}=\frac{t-L_d(X(2^t a))}{\sqrt d},\quad
 Y_{d,t}=S^d X(2^t a),\quad
 I_{d,t}(y)=1_{\{Y_{d,t}=y,\ 0<P_{d,t}\le L_h(y)/\sqrt d\}} .
$$
We can replace the y contribution at this date by
$F_d(2^t a) I_{d,t}(y)$ in mean absolute error $o(1)$
uniformly over (4), with $F_d$ as in TRIADIC §3.
Indeed truncate the translates at fixed height, then for
each even translate use the same two-arm joining proof.
An early join at the same grade forces **exactly the same
elapsed time** as well as the same label. The tail is
uniformly small by quadratic decay.

After summing and normalizing, $F_d$ can be replaced by
$1/2$ in mean absolute error $o(1)$. To see this, for
each fixed nonnegative i we have
$$
                 \sup_{t\text{ in (4)}}\mathbb E
                         |I_{d,t+i}(y)-I_{d,t}(y)|\to0 .
$$
On any subsequence of dates with $(t-2d)/\sqrt d\to v$,
apply FLOW with shifts t and $t+i$, depth d, $N=d$
and common shift zero. The limiting particles from v
coincide, with a continuous marginal position, and the
labels agree. This proves uniformity by compactness.
Thus we can replace $F_d(2^t a)$ by its average through
any fixed number of subsequent shifts by reindexing
and discarding the bounded endpoint cost. Let that
number increase after d, using the doubling argument
of TRIADIC §3 for its convergence in norm to $1/2$.

For a finite label list and fixed A, the remaining sum
is a uniformly bounded integral of step functions at
$v=(t-2d)/\sqrt d$, with mesh $1/\sqrt d$, times $1/2$.
For each fixed list of v coordinates in the interior
of the interval, FLOW applied at their rounded dates
gives joint convergence of the indicators to the
corresponding ones in (3). The endpoint tests have
null boundaries by their Gaussian marginals. Expand
each positive integer moment as an integral over a
power of the interval and use bounded convergence.
Boundedness of the truncated sums makes these moments
determining. The mean absolute errors already proved
preserve the truncated distributional limit. Removing
the truncations gives (3), and the identical proof
applies to mixed moments for finitely many windows.

## 3. Interval lengths and the zero test

For fixed $r>0$ put
$$
          M(r)=\operatorname{Leb}\{v:0<W(v)\le r\}.
$$
Its law is the distance between two coalescing standard
Brownian motions started r apart and run for time two.

Here are details of this one-dimensional duality. On the
space-time parity lattice connect each site x to $x+\xi(x)$
in the next layer by an independent fair sign, resampling
all signs at every date. Use sites of the other parity as
boundaries at each layer. If z is a boundary on the next
layer, the preimage of its strict left half-line is the
strict left half-line bounded by $z-\xi(z)$ on the present
layer. Indeed z is a site on the present layer and only
the arrow there needs to be checked. Backward boundaries
therefore perform coalescing fair walks, using independent
signs until they meet. In particular the preimage length
of the interval between two boundaries, counting mesh
units of two, equals their final backward distance.

Use spatial scaling $1/\sqrt n$ and $2n$ layers, with
boundaries approximating 0 and r. The two backward
walks converge to the asserted pair. For completeness
run independent walks up to first meeting, then use
the first walk's increments for both. Before joining
their distance cannot cross zero without hitting it.
Donsker's theorem for the independent paths gives the
stopped limit because a Brownian difference crosses
strictly after its first hit in every immediate time
interval almost surely, and the hitting time has no atom
at time two. For any finite list of forward sites the
same construction, attaching paths successively to
the first earlier path they hit, gives the finite
coalescing limit. Before a meeting the independent
difference argument applies on each piece, triple
first collisions have probability zero by polarity
of a point for nonsingular planar Brownian motion,
and already joined paths are a single path.

Thus on any bounded starting interval the scaled
forward preimage lengths converge to those of W by
the same integral moment argument as in §2, with
mesh $2/\sqrt n$. Outside large bounded intervals
the expected discarded length tends to zero uniformly
by the one-walk Gaussian tail bound from Hoeffding's
inequality. This proves the stated law for $M(r)$.
In particular $M(2c)/2$ has law (1): before absorption
the difference has variance rate two and the elapsed
time is two. Reflection gives the displayed density
and remaining atom. It also gives
$$
                      \Pr(M(r)=0)=2\Phi(-r/2).
$$

If every start converges, (3) is exactly $M(2c)/2$.
In general $0\le V\le M(2c)/2$ under the same coupling.
If any start fails, write p for the strictly positive
mass of failure under $\pi_*$. With positive probability
$M(\kappa c)=0$ but $M(2c)>0$, since these events of
zero mass are nested and their probabilities are strictly
different. On this event there are finitely many
terminal values in $(0,2c]$. If all their labels are
failures, V vanishes. The extra probability is at least
$$
        \eta=\mathbb E\left[
           1_{\{M(\kappa c)=0<M(2c)\}}\,p^{\,\#\{W(v)\in(0,2c]\}}
                        \right]>0 ,
$$
where the exponent counts **distinct** positions.
This bound is independent of the length subsequence.
In the convergence case (1) is continuous at every
positive test threshold. In the failure case use
the open set $(-\infty,\varepsilon)$ on every weakly
convergent subsequence. Tightness proves (2).
