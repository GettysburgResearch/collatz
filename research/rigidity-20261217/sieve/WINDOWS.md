# The negative half of the odd-count law, and a local average on one dyadic progression

**Proposed theorem with research inputs.** Put
$$
 T(2x)=x,\qquad T(2x+1)=3x+2,\qquad
 \gamma=\log_2 3,\qquad w=1-\gamma/2 .
$$
Write $Q_h$ for the number of odd departures in h shortcuts. When m is uniform on $[2^{wh},2^{wh+1})$ in integers, the *negative* part of $(2Q_h(m)-h)/\sqrt h$ has a limit regardless of whether any escaping trajectory has an asymptotic odd frequency. It determines the mass of escape and the mass at each cyclic odd frequency. An independent test uses an ordinary fixed label on a progression of spacing $2^h$. Average this label over a short one-sided window attached to each progression point. The covariance with two explicit comparison progressions has a signed difference bounded below by a positive multiple of the total failure density.

Sections 1–2 use [Record cones][r] and [Harmonic band][b], with their stated inputs. Sections 3–5 additionally use [Lifts](LIFTS.md) and hence its research inputs. All windows of low integers used below are ordinary uniform intervals. We leave open the sharp inequality needed to conclude convergence.

## 1. The negative tail

As in [Harmonic band §2][b], write C for a component under eventual meeting and $d_C$ for its natural density. The densities sum to one, and every component has positive density. Let $d_0$ denote the density of the standard component, $d_{\rm f}=1-d_0$ and $d_{\rm e}$ the density of escaping starts. For a cyclic component C let $r_C$ be the odd fraction over its period, and put
$$
      \eta_C=\frac{1-\gamma r_C}{w}.
$$
It equals one on the standard component. On every other cycle
$$
            0<\eta_C\le \eta_*=\frac{1-\gamma/\log_2(10/3)}w<0.43 .         \tag{1}
$$
Indeed over one period the multiplier is strictly less than one by the positive additive terms. At all odd values $y\ge3$ we have $3y+1\le(10/3)y$, proving the upper bound. Using the [check through a million](check_flux.py) one may replace $10/3$ by $3+10^{-6}$ and thus use $\eta_*<2\cdot10^{-6}$.

For $M=2^{wh}$ take m uniform on the integers in $[M,2M)$ and put
$$
                       V_h=\frac{2Q_h(m)-h}{\sqrt h}.
$$
Write $\Phi,\phi$ for the standard normal distribution function and density. For every fixed $u>0$,
$$
     \boxed{\qquad
          \lim_{h\to\infty}\Pr(V_h<-u)
               =\sum_{C\ {\rm cyclic}} d_C\,\Phi(-u/\eta_C) .
          \qquad}                                                       \tag{2}
$$
In particular one lower bound by $\Phi(-u)$ even along a subsequence, at any one positive u, is equivalent to universal positive convergence. If $P(u)$ denotes the limit, then
$$
       d_{\rm e}=1-2\lim_{u\downarrow0}P(u),\qquad
       d_0=\lim_{u\to\infty}P(u)/\Phi(-u) .
$$
The cycle weights aggregated at each odd fraction are determined too. Integrate $k u^{k-1}P(u)$ over $u>0$ for $k=1,2,\ldots$ and divide by $\int_0^\infty k u^{k-1}\Phi(-u)\,du$ to obtain $\sum_{C\ {\rm cyclic}} d_C\eta_C^k$. The zeroth moment is $1-d_{\rm e}$. Moment uniqueness on $[0,1]$ follows from polynomial approximation. These statements use the limiting curve itself and do not interchange a finite-h limit with an unbounded moment.

## 2. The full moving transition

Use more generally
$$
             \log_2 M=wh+\lambda\sqrt h+o(\sqrt h),\qquad
                       \lambda\in\mathbb R.
$$
Fix an anchor $x_C$ in each component. For $s\ge0$ let
$$
                E_{C,h}(s)=
       \frac{Q_{\lfloor s\sqrt h\rfloor}(x_C)-\lfloor s\sqrt h\rfloor/2}
                                  {\sqrt h} .
$$
An anchor change costs $O_C(1/\sqrt h)$ for fixed anchors since the two paths eventually meet. Take a random C with probabilities $d_C$, independently of standard normal Z. Then $V_h$ is approximated in law by
$$
          V_h^*=Z+2 E_{C,h}\!\left(
                        \frac{(-\lambda-\gamma Z/2)_+}{w}\right).       \tag{3}
$$
The error tends to zero in bounded Lipschitz distance, also jointly with the component in the discrete metric. This convention allows a moving right side. Along any sequence one may pass to a subsequence on which the functions $E_{C,h}$ converge locally uniformly for each C, by linear interpolation, the common Lipschitz bound $1/2$ after interpolation, and a diagonal selection. The error from interpolation is $O(1/\sqrt h)$.

To prove (3), cut m at the terminal strict record of [Harmonic band §2][b]. Write D for its date, y for its root and $C(m)$ for its component. Recall that this partitions the starts into record cones with endpoints $y\ge3$. On the standard component one takes the first maximum of the score $22t-35Q_t$ through the first visit to 4, and for failures one takes the first maximum over all time. If $D>h$ then $Y=T^h m$ belongs to the same cone and its own cut date is $D-h$, by taking the strict suffix.

The uniform cone bound and the date-restricted asymptotic [Record cones (3)][r], subtracted at $2M$ and M, give
$$
    Z_h=\frac{2(wD-\log_2 M)}{\gamma\sqrt h}
                  \ \Longrightarrow\ Z
       \quad\text{jointly with the root, independently in the limit}.  \tag{4}
$$
Indeed for each fixed root the centering changes by $O_y(1)$ dates, and the date deviation in that theorem is asymptotic to $\gamma\sqrt h/(2w)$. The root probabilities tend to their natural cone densities, which sum to one by [Harmonic band (3)][b]. In particular the roots are tight and the limiting component law is $(d_C)$.

On $D\le h$ the exact multiplier on the strict word gives
$$
    \gamma Q_D(m)=D-\log_2 m+\log_2 y+O(1)
$$
by [Record cones §1][r], which bounds the additive correction in log units on each simple segment. Thus $(2Q_D-D)/\sqrt h=Z_h+o_{\Pr}(1)$. The subsequent $h-D$ steps give the term in (3) by (4). This uses tightness of the root and the bounded count discrepancy for finitely many chosen anchor changes.

For $D>h$ the segment to Y is also simple, so
$$
              \gamma Q_h(m)=h-\log_2 m+\log_2 Y+O(1).
$$
We need
$$
           \log_2 Y=w(D-h)+o_{\Pr}(\sqrt h)
                            \qquad\text{on }D>h.                       \tag{5}
$$
We include the justification because (4) alone is a law at one date, and does not give (5).

The uniform law on $[M,2M)$ is dominated by a constant times the harmonic law on $[M,3M)$, whose integer masses are proportional to $1/m$. For that latter law, the part on $D>h$ is, up to $o(1)$ in sum norm, the background of [Harmonic band §5][b]. Indeed the proof there identifies the remaining terms separately with $D\le h$. The background mass at Y is
$$
       B(Y)\,\frac{2}{\ln(3)\sqrt h}\,
       \phi\!\left(\frac{2(\log_2 Y-\log_2 M+wh)}{\gamma\sqrt h}\right)
$$
with the weights $B(Y)$ of [Harmonic band §4][b]. Their total in any dyadic octave is uniformly bounded. In every octave the part using summands of duration greater than J has total $O(\sum_{j>J}(1+j)e^{-cj})$, with absolute $c>0$, as proved there. The remaining part at Y is $O_J(1/Y)$ by counting the boundedly many inverse branches and using the bounded cone weights.

Consequently one may first restrict to $\log_2 Y\le K\sqrt h$ with small tail as K grows. A fixed finite set of Y has vanishing mass. On any octave $[L,2L)$ with L tending to infinity, the ordinary proportion for which the cut date of Y differs from $\log_2 Y/w$ by more than $\epsilon\log_2 Y$ tends to zero, by the same cone argument as (4) at that size. With the duration truncated at J this exceptional set therefore has background mass $o_{L\to\infty}(1)/\sqrt h$ per octave, uniformly for fixed J. Sum first through $K\sqrt h$ octaves, then remove the duration and log-height truncations. The cut date of Y is $D-h$ on the event in question. This proves (5).

It follows that on $D>h$ we have $V_h=Z_h+o_{\Pr}(1)$ and the second term in (3) is zero up to $o_{\Pr}(1)$ with $Z_h$ used in place of Z. On the whole sample, $\log_2(2+Y)=O_{\Pr}(\sqrt h)$ by (5) on this part and the at most $O_{\Pr}(\sqrt h)$ further steps from a tight root on the other part. Combining the two cases proves (3), using (4), interpolation and finite truncation of the root law.

Take now $\lambda=0$. In a cyclic component $E_{C,h}(s)\to (r_C-1/2)s$. On $Z<0$ this changes Z to $\eta_C Z$, and on $Z\ge0$ leaves Z unchanged. In an escaping component the trajectory is simple, so the log correction is bounded by [Record cones §1][r]. Hence
$$
            Q_n(x_C)\ge n/\gamma-O_C(1)
$$
from positivity of its terminal value. Every subsequential limit of (3) on this component is therefore nonnegative. For each $u>0$ none of the limiting laws has mass at $-u$. This proves (2).


## 3. A signed difference of ordinary local covariances

Let F be a fixed Boolean label invariant under T except possibly at a fixed finite set of integer inputs. Use its natural mean p and assume $0<p<1$. An example is ever visiting 5 by [Lifts §2](LIFTS.md). Draw U uniformly in integers on $[2^{8h},2^{8h+1})$. Define
$$
 \begin{aligned}
      A_h(U)&=\mathbb E_m F(2^h U+m),\\
      q_h(t)&=\operatorname{nint}\big((h+t\sqrt h)/2\big),\\
      K_h(t)&=\frac{\operatorname{Cov}_U
                   (A_h(U),F(3^{q_h(t)} U))}{p(1-p)},\qquad
      \kappa=\sqrt{\frac{w}{32+2\gamma}} .
 \end{aligned}
$$
Here the m average is again on $[M,2M)$, with M as in §2. For each fixed real t,
$$
            \boxed{\quad K_h(t)=
             \mathbb E\operatorname{erfc}(\kappa|V_h^*-t|)+o(1).\quad}   \tag{6}
$$
In particular with $M=2^{wh}$,
$$
  \boxed{\quad
    \liminf_{h\to\infty}\big(K_h(2)-K_h(-2)\big)
                       \ge 0.02\,d_{\rm f} .
   \quad}                                                              \tag{7}
$$
The difference tends to zero under positive Collatz. A nonpositive lower limit is thus equivalent to universal convergence.

For (6) choose B fixed large enough for F, with rank $R=8h-\log_2 B$ as in [Lifts](LIFTS.md). Run the argument $2^h U+m$ for h shortcuts, retaining $3^{Q_h(m)}U+T^h m$. The first h steps stay above B. We have
$$
        Q_h(m)=h/2+O_{\Pr}(\sqrt h),\qquad
        \log_2(2+T^h m)=O_{\Pr}(\sqrt h)
$$
by §2. Thus both the argument after h shortcuts and the comparison progression obey [Lifts (6)–(7)](LIFTS.md), after truncating the two displayed bounds to large fixed constants. For each fixed truncation the estimate is uniform by subsequences. They are in one group, with limiting extra time $\gamma/16$ in [Lifts (8)](LIFTS.md). The mean of each label tends to p. Their normalized covariance is the Brownian meeting probability plus $o(1)$, namely
$$
      \operatorname{erfc}\!\left(
             \frac{|Q_h(m)-q_h(t)|}
                   {\sqrt{(R/w)(1+\gamma/16)}}\right)+o(1)
          =\operatorname{erfc}(\kappa|V_h-t|)+o(1).
$$
Integrate, remove the truncation and use (3) to obtain (6). The same computation works for mixed moments of any fixed number of such local averages and reference labels. Use independent low draws m in each local average, then one common coalescing system conditional on those draws, with p-Bernoulli colors on its classes. In particular no averaging over independent copies of U is implicit in (6).

For (7) put $k(x)=\operatorname{erfc}(\kappa|x|)$ and $\Delta(z)=k(2-z)-k(-2-z)$. This function is odd, nonnegative on $z\ge0$, and there
$$
 0\le\Delta(z)=\frac{2\kappa}{\sqrt\pi}
           \int_{|2-z|}^{2+z}e^{-\kappa^2v^2}\,dv
                     \le\frac{4\kappa}{\sqrt\pi}z .
$$
For $0\le z\le2$ we also have $\Delta(z)\ge (4\kappa/\sqrt\pi)e^{-16\kappa^2}z$. Under convergence the conditional contribution is zero by symmetry. Every failing component has unchanged positive half in the variable Z. On the negative half it contributes either a nonnegative value in each subsequential limit, or $\Delta(\eta_C Z)$ with $\eta_C\le\eta_*$. Consequently the lower limit in (7) is at least
$$
        \frac{4\kappa\phi(0)}{\sqrt\pi}
              \left(e^{-16\kappa^2}(1-e^{-2})-\eta_*\right)d_{\rm f}.
$$
The coefficient exceeds $0.02$, for example using $0.076<\kappa<0.077$, $\eta_*<0.43$, $e^{-16\kappa^2}>0.90$, $1-e^{-2}>0.86$ and $\pi<22/7$.

## 4. What the comparison curve determines

Even when the right side in (6) has no unique limit, every subsequential curve determines all the negative-tail data (2) for $\lambda=0$. In detail, pass to a subsequence along which $V_h^*$ converges in distribution to a law $\mu$. Then all the limiting values in (6) give the function $k*\mu$, with k as above, and this function determines $\mu$.

Indeed k is integrable with strictly positive Fourier transform at all real frequencies. At zero this is immediate. At $\xi>0$ in the convention $e^{-i\xi x}$, integration by parts gives
$$
             \widehat k(\xi)=\frac{4\kappa}{\xi\sqrt\pi}
                \int_0^\infty e^{-\kappa^2 x^2}\sin(\xi x)\,dx>0.
$$
Pair each positive half-period of the sine with the immediately following negative half-period and use strict decrease of the exponential. Now use evenness, the convolution formula and uniqueness of characteristic functions. By (2), the part of $\mu$ on the strictly negative half-line is independent of the subsequence. Thus knowledge of this two-progression statistic at all fixed comparison shifts recovers the total escape mass and the masses at all cyclic odd fractions, without specifying any failing component in the test.

## 5. A wider range of low-start lengths

There is a different limit with much larger U. Use the same F, take $M\to\infty$ with $(\log_2 M)/h\to a\in[0,\infty)$ and draw U uniformly on $[2^{h^2},2^{h^2+1})$ in integers. Use $A_h$ as above with the new parameters. Put
$$
  \theta=\min(a/w,1),\qquad
  v_{C,h}=\theta/2+\frac1h Q_{\lfloor(1-\theta)h\rfloor}(x_C).
$$
Then
$$
 \boxed{\quad
    \frac{\mathbb E_U A_h(1-A_h)}{p(1-p)}
        =\sum_{C,C'}d_Cd_{C'}
           \operatorname{erf}\!\left(\sqrt w\,|v_{C,h}-v_{C',h}|\right)
              +o(1) .\quad}                                             \tag{8}
$$
In particular the left side tends to zero for every $a\ge w$. For $a<w$ its lower limit is at least
$$
    2d_0 d_{\rm f}
        \operatorname{erf}\!\left(
         \sqrt w\,(1-a/w)\left(\frac1{\log_2(10/3)}-\frac12\right)\right).
$$
Under universal convergence it tends to zero throughout. Thus for $a<w$ even a vanishing subsequence of this nonnegative statistic suffices for convergence, since $d_0>0$.

For the proof we have $Q_h(m)/h-v_{C(m),h}\to0$ in probability. For $a<w$ this follows from the root and date estimate (4) with the original centering $\log_2 M/w$ and deviation $O(\sqrt{\log M})$ supplied by [Record cones (3)][r], and the count formula on $D\le h$ proved in §2. The bounded count increments absorb $o_{\Pr}(h)$ in the date. For $a\ge w$ and $D>h$, the background of [Harmonic band §5][b] directly gives
$\log_2 Y=\log_2 M-wh+o_{\Pr}(h)$ on that part by domination and the Gaussian tail. The simple segment identity then gives $Q_h/h\to 1/2$ there. On $D\le h$ either the probability is negligible or $h-D=o_{\Pr}(h)$, yielding the same count. This proves the probability statement.

Take two independent m samples with common U. Twice the numerator on the left of (8) is the probability of unequal colors. Apply [Lifts (1)](LIFTS.md), valid uniformly here since $h=o(h^2)$ and the logarithms of the low starts are $O(h)$. Use the probability statement and the convergence to the natural component law in total variation from the root bounds. For the lower bound in (8) keep just the terms with exactly one component standard and use [Lifts (4)](LIFTS.md) on each failing anchor, first on finite lists and then by monotonicity. As in §3, mixed moments for any fixed number of choices of a are obtained by the same coalescing system at the positions $2\sqrt w\,v_{C,h}$ with independent component choices.

[r]: https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/riemann/RECORD_CONES.md
[b]: https://github.com/GettysburgResearch/collatz/blob/6c6e77bf4f6684c68522f4e0663f68bf7951c79e/research/closure-20261214/algebra/HARMONIC_BAND.md
