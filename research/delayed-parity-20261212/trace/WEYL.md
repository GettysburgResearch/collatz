# A quantitative polynomial test down to a moving threshold

**PROPOSED written theorem.** Use the shortcut map T on
positive integers. Let $X\ge2Y\ge2$ and $B=\log_2(X/Y)$.
Suppose $|f|\le1$ and
$$
                   f(x)=f(Tx)\qquad(x>Y).
$$
We allow the cutoff Y and the entire function f to change
at each X. Write $e(t)=\exp(2\pi i t)$. For each such f
the ordinary mean $d(f)$ exists, holding f fixed when
defining that mean. For every fixed integer $k\ge1$ we have
$$
 \boxed{\displaystyle
  \sup_{\deg P\le k}
   \left|\frac1X\sum_{1\le x\le X}(f(x)-d(f)) e(P(x))\right|
                  \ll_k B^{-a/(8k)},}                            \tag{1}
$$
where P runs through real polynomials, with **no coefficient
bound**. We can take
$$
        a=\frac1{8(A+1)},\qquad
     \|m/\gamma\|\gg m^{-A},\quad \gamma=\log_2 3,\quad
                     m\ge1,\quad A\ge1 .                         \tag{2}
$$
Here the norm is distance to an integer. Fix any such A by
the classical lower bound for linear forms in logarithms of
two and three. Constants may depend on this choice.
The unweighted mean error alone is $O(B^{-a})$.

For example, mark the **first** state at most Y ever
reached, including date zero. Use a separate symbol for
never reaching it. Formula (1) holds in **sum norm** over
all these labels, with their individual indicators as f
and a single P. This follows by taking arbitrary linear
combinations with coefficients of modulus at most one.
The same works for the minimum of the entire trajectory
clipped above at Y, or for the full meeting component.
For component labels take $Y=1$ and use the identification
of ordinary densities in [MEET](MEET.md). In particular
(1) applies to products of bounded functions of several
first-entry labels for thresholds at most Y.

**Relation to other results.** For component colours, the
uniform little-oh for every fixed degree is already
[PR 232, COMPONENT_SUMS (1)](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/grid/COMPONENT_SUMS.md).
Our additions are the rate, the moving threshold and a
different argument at intermediate frequencies. We compare
synthetic expansions at several nearby times. On matching
their grades to the nearest available scale the final tests
involve **the same f** with different dilations of P.
An oscillatory integral then controls their common
correlation. The analytic inputs besides (2) are
[TAO (1)](../harmonic/TAO.md) using Tao's Proposition 7.3
and the translated fusion upper bound
[PR 231, RANGE (4)](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/synchronization/RANGE.md).
We include the elementary inverse argument for passing to
general polynomials.

## 1. Nearby dates and ordinary means

Assume B sufficiently large throughout. Let
$$
      H=\lfloor2^{\sqrt B}\rfloor,\qquad
      j=\lfloor\sqrt B/20\rfloor,\qquad M=\lfloor B^{1/8}\rfloor.
$$
For a polynomial $R(v)=\sum_{i=1}^k r_i v^i$ set
$U=\max_i |r_i|$. We allow $U\le X H^{-1/2}$. Put
$$
       F_R(W)=\frac1W\sum_{1\le x\le W}f(x)e(R(x/W)).
$$
For $X/2\le Z\le 2X$ and $0\le t\le j+M$ we have
$$
    F_R(Z)=\sum_q\pi_t(q)F_R(Z\,3^q2^{-t})
                       + O_{k,D}(B^{-D})\qquad(D>0),             \tag{3}
$$
with the fair binomial weights. Indeed split into even
and odd inputs, first replacing f by $f\circ T$ at cost
$O(Y/W)$ at each current width W. The even image gives
$\tfrac12 F_R(W/2)$. For the odd image we obtain
$z\equiv2\bmod3$ up to $(3W+1)/2$. The normalized argument
$(2z-1)/(3W)$ in R can be replaced by $2z/(3W)$ at cost
$O_k(U/W)$, and the endpoint change costs $O(1/W)$.
Use intervals of length $D_0=\lfloor H^{1/8}\rfloor$
up to $3W/2$ and freeze the exponential on each at cost
$O_k(U D_0/W)$. For the extra-trit comparison on each
complete interval replace $f(z)$ by $f(T^m z)$ where
$m=\lfloor(\log_2 D_0)/4\rfloor$. The total cost over
all intervals is $O(2^mY/W)$ since all steps retain
at least half the input. Apply TAO (1) there and undo
the replacement. The leftover interval costs $O(D_0/W)$.
All errors are smaller than any power of $B^{-1}$ since
$W\ge X2^{-j-M-1}$. The odd term is therefore
$\tfrac12 F_R(3W/2)$ to that accuracy. Iteration proves (3).

For $0\le h<M$ choose $b_h$ the nearest integer to $h/\gamma$
and put $\delta_h=\gamma b_h-h$. Then with
$W_q=X3^q2^{-j}$ we have
$$
        F_R(X)=\sum_q\pi_j(q)F_R(W_q2^{\delta_h})
                            +O_k(B^{-1/8}).                       \tag{4}
$$
Indeed (3) at date $j+h$ uses the law of a length-j
binomial plus an independent length-h binomial. Replacing
the latter by $b_h$ costs $O((1+h)/\sqrt j)$ in sum norm
by unimodality and the maximum point probability. This
also works with X replaced by $Z\in[X/2,2X]$, keeping
j and M fixed.

By (2) the rotations $h/\gamma\bmod1$ for $0\le h<M$
have interval discrepancy $O(M^{-1/(A+1)})=O(B^{-a})$.
Use the Erdős–Turán inequality up to
$M^{1/(A+1)}$ and the geometric sum bound $O(m^A/M)$
at frequency m. Thus the $\delta_h$ cover
$[-\gamma/2,\gamma/2]$ to $O(B^{-a})$ and have interval
discrepancy of that order relative to uniform measure.

Take $R=0$. The function $F_0(2^s)$ changes by
$O(|\Delta|+2^{-s})$ on a shift $|\Delta|\le1$, by
counting the changed endpoints. For $|\rho|\le1/2$
choose $\delta_h$ within $O(B^{-a})$ of $\rho$.
Compare (4) at X with (3) at $Z=X2^\rho$ and date j.
It follows, using two such comparisons for longer shifts,
that
$$
     \sup_{-1\le\rho\le0}|F_0(X2^\rho)-F_0(X)|\ll B^{-a}.          \tag{5}
$$

To compare $X'\ge X$ to X, use just the one-step
recursion proved for (3) with $R=0$ at each current
width W above X, with $B_W=\log_2(W/Y)$. Stop at the
first width at most X. The fair walk of log widths has
increments $-1,\gamma-1$ of negative mean, so this
occurs almost surely, in $[X/2,X]$. Its expected visits
to each unit interval are bounded uniformly in the start.
Indeed from the first visit, the chance of a visit after
l more steps is at most $O(e^{-c l})$ by the bounded
increment tail bound, since the displacement must be
within one. Thus the expected accumulated error is
$O_D(\sum_{i\ge0}(B+i)^{-D})$. One can first stop also
at a fixed date and then pass to the limit by boundedness.
Together with (5) this proves the Cauchy assertion and
$$
                          F_0(X)=d(f)+O(B^{-a}).                  \tag{6}
$$

## 2. Cancellation between different dilations

Center and rescale f by replacing it with
$g=(f-d(f))/2$. Then $|g|\le1$ and $d(g)=0$.
Write $F_R$ for its sums from now on. For
$U\le B^{a/2}$, (6) and partial summation give
$$
                      |F_R(X)|\ll_k B^{-a/2}.
$$
Indeed all partial sums divided by X are $O(B^{-a})$
using (6) above $X2^{-B/2}$ and the trivial bound below.
The total variation of the phase factor is $O_k(U)$.

For $B^{a/2}<U\le XH^{-1/2}$ average (4) over h.
At fixed q put $W=W_q$, $v_h=2^{\delta_h}\in[1/2,2]$.
The average on this channel is
$$
   \frac1W\sum_{1\le y\le2W} g(y)\frac1M\sum_{h<M}
           v_h^{-1}\mathbf1_{y\le W v_h}\,e(R(y/(W v_h))).
$$
Square by Cauchy–Schwarz over y and expand the second
moment in h. For a pair $h,h'$ its oscillatory sum
divided by W differs by $O_k((1+U)/W)$ from
$$
     \int_0^{\min(v_h,v_{h'})} e(R(t/v_h)-R(t/v_{h'}))\,dt ,
$$
by total variation. This error is negligible in B.
The omitted prefactors are uniformly bounded. For
$|\delta_h-\delta_{h'}|\ge B^{-a/4}$ some nonconstant
coefficient of the polynomial in the integral has size
$\gg_k U B^{-a/4}\gg_k B^{a/4}$ by the mean value
theorem. The integral is $O_k(B^{-a/(4k)})$.
For completeness, on $[0,2]$ the largest of the absolute
derivatives of orders 1 through k is at least a constant
times the largest nonconstant coefficient at every point,
by Taylor's theorem at that point. Split where any derivative
crosses a fixed smaller threshold or the first derivative
changes monotonicity, with $O_k(1)$ intervals ignoring
identities. The derivative tests for oscillatory integrals
give the claimed bound. By discrepancy the other pairs
constitute $O(B^{-a/4})$ of all pairs. Taking the square
root, summing the q weights and restoring the error of
(4) gives
$$
                |F_R(X)|\ll_k B^{-a/(8k)}
                              \qquad(U\le XH^{-1/2}).             \tag{7}
$$

## 3. Two elementary facts about polynomial phases

We give details to keep losses in small inverse powers
of B separate from losses in X. Write $K^{O_k(1)}$ for
a polynomial bound with degree and constants depending
only on k, with $K\ge2$. All interval lengths used in
this section can be taken integral.

**Spacing.** If at least $D/K$ of $1\le h\le D$
satisfy $\|h\beta\|\le r$, with $D\ge10K^2$ and
$0<r\le1/(100K^2)$, then
$$
      \|m\beta\|\ll K^2 r/D\quad\text{for some }1\le m\le2K.
                                                                    \tag{8}
$$
Two successive hits at gap at most $2K$ give such
an m with $\epsilon=\|m\beta\|\le2r$ initially.
If $\epsilon>0$, along each residue class modulo m
the real lifted progression has step of magnitude
$\epsilon$. A class of length l has at most
$(l\epsilon+2)(2r/\epsilon+1)$ hits. Summing the
bounds gives $D/K\le4rD+2m(2r/\epsilon+1)$.
With the stated sizes this implies (8).
The zero case is immediate.

**Weyl converse.** Suppose $P(x)=\sum_{i=0}^k\theta_i x^i$
and
$$
           \left|Z^{-1}\sum_{x=1}^Z e(P(x))\right|\ge1/K .
$$
For $Z$ larger than a sufficiently large power of K
depending on k there is $1\le q\le K^{O_k(1)}$ with
$\|q\theta_i\|\le K^{O_k(1)} Z^{-i}$ for all $i\ge1$.
For degree one use a geometric sum. For higher degrees
we give the common induction step in a form also used
below.

Suppose first that for at least $D/K$ shifts
$1\le h\le D\le Z$ one has
$$
    \left|Z^{-1}\sum_{x=1}^Z e(P(x+h)-P(x))\right|\ge1/K,
$$
with D sufficiently large polynomially in K. By the
degree $k-1$ converse and pigeonholing one denominator
q works for $D/K^{O_k(1)}$ shifts, so for $i=k,\ldots,2$,
$$
    \left\|q\sum_{l=i}^k\binom{l}{i-1}\theta_l h^{l-i+1}\right\|
                          \le K^{O_k(1)} Z^{-(i-1)} .
$$
Descend in i. Given the bounds for $l>i$ below, multiply
by the current common denominator as needed. The
contribution of each $l>i$ modulo one is at most
$K^{O_k(1)}h^{l-i+1}/(D Z^{l-1})\le K^{O_k(1)}/Z^{i-1}$.
Thus (8) for the remaining linear expression in h gives,
after incorporating the small multiplier and i into a
common denominator $q'\le K^{O_k(1)}$,
$$
      \|q'\theta_i\|\le K^{O_k(1)}/(D Z^{i-1})
                              \qquad(2\le i\le k).                 \tag{9}
$$
Enlarging the multiplier at later stages preserves all
previous estimates up to polynomial factors.

To complete the induction use $D=\lfloor Z/(100K^2)\rfloor$.
Averaging the original large sum over shifts $1,\ldots,D$
changes it by at most $2D/Z$. Cauchy–Schwarz over x
then gives mean square of the shifted phase average
at least $(4/(5K))^2$. Expand the square, discard the
diagonal of size $1/D$ and translate each cross term
to an initial interval. The error per pair is at most
$2D/Z$.
There are consequently at least $D/K^{O(1)}$ positive
differences with absolute correlation at least
$K^{-O(1)}$, since each occurs at most D times for each
sign. Apply (9) with K enlarged by a fixed power.
This supplies the desired bounds for the higher
coefficients. Split off their rational parts of
denominator $q'$, leaving a phase of total variation
$K^{O_k(1)}$ besides the linear term. On each class
modulo $q'$ use the geometric sum for the linear term
and partial summation. The original lower bound
forces $\|q'\theta_1\|\le K^{O_k(1)}/Z$. This proves
the converse, hence (9) without any further hypothesis.

## 4. Removing fast oscillations and rational parts

Put $Z=\lfloor X\rfloor$. For any integer $0\le h\le H$,
$$
             \frac1Z\sum_{1\le x\le Z}|g(x+h)-g(x)|
                                        \ll B^{-1/4}.             \tag{10}
$$
Indeed take $m=\lfloor B/2\rfloor$ and discard $x\le2^m Y$.
The remaining trajectories stay above Y until m.
Their marks agree if their states and grades agree by m.
This event depends only on x modulo $2^m$ by the affine
formula. RANGE (4) bounds the exceptional proportion on
a period by $O((1+\sqrt{\log(2+h)})/\sqrt m)$, and
rounding costs $O(2^m/Z)$. This proves (10).

If the correlation in (1) for g is at most $B^{-1/8}$,
there is nothing to show. Otherwise (10) allows us to
average the phases over shifts $1,\ldots,H$, holding
g fixed. The error is $O(B^{-1/4}+H/Z)$. The Cauchy–Schwarz
and differencing step of §3 now gives the hypotheses
of (9) with $D=H$ and $K=B^{O(1)}$. For degree one
just put $q'=1$ and skip (9). Thus up to a constant
we can write
$$
            P(x)=P_0(x)+\theta_1 x+R_2(x/X),
$$
where $e(P_0)$ has integer period $q'\le B^{O_k(1)}$
and every coefficient of $R_2$ is $O_k(B^{O_k(1)}X/H)$.
In particular the variation of $R_2(x/X)$ in any
$H^{2/3}$ consecutive steps up to $Z+H$ is exponentially
small in $\sqrt B$.

Average once more, over shifts $lq'\le H^{2/3}$ with
positive l. Equation (10) and the variation bound show
the same correlation equals itself times the ordinary
mean of $e(lq'\theta_1)$ up to $O_k(B^{-1/4})$.
Its magnitude being at least a constant times
$B^{-1/8}$, the finite exponential average has magnitude at
least $1/2$. Hence
$\|q'\theta_1\|\ll q'H^{-2/3}$. Absorb the rational
linear term into $P_0$ and write the remainder as
$R(x/X)$. Its maximum coefficient is at most
$XH^{-1/2}$ for large B. Finally average over shifts
$1,\ldots,q'$. This replaces $e(P_0)$ by its period
mean at cost $O_k(B^{-1/4})$ by (10) and the variation
bound for R on such a short interval. Apply (7) to
finish (1), including the harmless factor two for
centering.

These arguments allow the failure set to have positive
density. A small correlation against every polynomial
phase for the **centered** indicator does not bound
that density from above.
