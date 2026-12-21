# A coupled limit through the arrival window and a single order test

**PROPOSED.** A positive solution to the following inequality would settle the conjecture:
$$
 \liminf_{n\to\infty}\Pr\!\left(
 Q_{\lfloor L\rfloor}(X)
       - Q_{\lfloor L\rfloor}(3^d X) > d + \sqrt L/4\right)=0,      \tag{1}
$$
where $X$ is uniform on the ordinary octave $[2^n,2^{n+1})$,
$\gamma=\log_2 3$, $\rho=1-\gamma/2$, $L=n/\rho$ and
$d=\lfloor\sqrt L\rfloor$. The inequality inside the probability uses just two unmodified trajectories at the same deterministic time. There is a proof of vanishing for **every fixed strictly earlier fraction** of this time. We have no proof of vanishing at the time in (1).

We prove a coupled scaling law that explains the boundary. It also gives an exact answer with a longer time. Put $h=\lfloor L^{3/4}\rfloor$ and $j=\lfloor L\rfloor+h$. Let $p$ be the natural density reaching 1. Then
$$
 \boxed{\displaystyle
  \lim_{n\to\infty}\Pr\big(
       Q_j(X)-Q_j(3^d X)>d+h/20,\quad
       |d+Q_j(3^d X)-j/2|<h/40\big)
                          =\operatorname{erf}(1)\,p(1-p).}          \tag{2}
$$
The thresholds in (1) and (2) are chosen for slack. We do not need to assume an odd frequency limit, a common escape speed, or periodicity of bounded trajectories with a prescribed period. Compare [PR 248, Window][window], which cancels early fluctuations by padding inputs and uses a single-trajectory count increment. We use the two distinct slopes and can keep the entire pair of paths on the square root scale.

## 1. The law

Group positive integers by eventual meeting, allowing different dates. Write $C$ for one such component and $d_C$ for its ordinary density. They have total mass one by the fixed-floor approximation of [PR 248, Renewal §§3,6][renew]: each membership is invariant and has a mean, and outside arbitrarily small probability a visit to a fixed finite set occurs. For the standard component $d_C=p>0$. Any counterexample implies $1-p>0$ by the positivity argument of Renewal §7, applied to a failing unit reached after an odd departure. One can also use [PR 246, Flux §2][flux].

Choose a representative $z_C$ per component. On $u\ge0$ form the curves
$$
       b_{C,n}(u)=
          \frac{Q_{\lfloor u\sqrt L\rfloor}(z_C)
                    -\lfloor u\sqrt L\rfloor/2}{\sqrt L},
$$
with piecewise linear interpolation. From any subsequence one can extract a common further subsequence on which all converge locally uniformly to $b_C$, by countability and the $1/2$ Lipschitz bound. Any fixed representative gives the same limit by eventual meeting. For the usual component $b_C=0$. Otherwise
$$
            b_C(u)\ge a u,\qquad a=\frac1{\log_2(10/3)}-\frac12 .
                                                                    \tag{3}
$$
Indeed all states are at least three, so $T^k z_C\le z_C(10/3)^{Q_k}2^{-k}$, whereas the endpoint is positive. In particular $a>1/20$ and $\gamma a/\rho>1/2$.

Use any $d/\sqrt L\to x>0$. Set $Y_0=X,Y_1=3^d X$ and adjusted grades
$$
    G_0(k)=Q_k(X),\qquad G_1(k)=d+Q_k(3^d X).
$$
Take two variance-rate $1/4$ Brownian motions started at $0,x$ and coalescing upon contact. Call their time-one values $W_0\le W_1$. Independently of the motions put labels drawn from $(d_C)$ on the distinct values. Thus the two labels $C_i$ agree if the positions agree, and are drawn independently on distinct positions.

**Claim.** Along the extracted subsequence, jointly with the actual component labels, the two interpolated curves indexed by $v\in\mathbb R$, on any fixed compact interval, satisfy
$$
   \boxed{\displaystyle
         \frac{G_i(k)-k/2}{\sqrt L}
         \ \Longrightarrow\
         W_i+b_{C_i}\left((v-\gamma W_i/\rho)_+\right),
                \qquad k=\lfloor L+v\sqrt L\rfloor .}              \tag{4}
$$
The limits of a possible escape enter only through the ordinary counts on one fixed path. In particular there is no random-walk premise about an escaping path.

## 2. Independent component choices off the diagonal

We use [Threshold §§2–4](THRESHOLD.md) with $b_i=0$ for the displacements in its §2. Fix $\kappa>0$ small, $t=\lfloor(1-\kappa)L\rfloor$ and put
$U_i=(G_i(t)-t/2)/\sqrt L$. They converge jointly to the two coalescing motions at time $1-\kappa$. The proof is exactly the two-queue argument of [Rotation §2](ROTATION.md) without the clock shift there. Early order is a consequence of this law. More precisely at any fixed fraction in $(0,1)$ the probability in (1) with that earlier date is $o(1)$, because the limiting grades are ordered.

In the successive limits $n\to\infty$ and $\kappa\downarrow0$ the joint law of the $U_i$ and the actual labels is that of the $W_i$ with the labels just specified. To see this first keep only a finite partition of the components. Use the **variable** crossing and rounding from Rotation §3 with $B=\lfloor\kappa n\rfloor$ and the adjusted grades here. The common predicted log height is $n+v_0-j+\gamma G_i(j)$, $v_0=\log_2(X/2^n)$. One may take the base real uniform on $[2^n,2^{n+1})$ and round down to $X$: at the cut the resulting perturbation in the predicted state is exponentially small. Equivalently use the integer cells in [Single §3][single]. The second input has initial grade $d$, so the crossing substitution still reads $(k-(n-B)/(2\rho))/\sqrt L=U_i/\rho+o_{\Pr}(1)$. In particular the bins used to replace the labels also locate $U_i$ to vanishing scaled error. Bounded continuous tests of both coordinates can be inserted before summing the bins by compact truncation and uniform continuity.

On the limiting diagonal both selected integers at the crossing can use the **same** rounded representative, so both marks agree, with probabilities given by the ordinary component densities. The log phase weight is $(\log 2)2^{v_0}$, of bounded variation and mean one, so this remains true uniformly in the common rotation by partial summation and interval approximation. Off the diagonal the limiting joint positions have the killed Gaussian density described in Rotation §2. Approximate this density times any bounded continuous position test by rectangle functions in $L^1$. The [Single (3)][single] rotation estimate gives the product of the two means by the same two-interval calculation as Rotation §4, also with this bounded phase weight. The density approximations are uniform as $\kappa\downarrow0$ by $L^1$ convergence to the time-one density. Finally exhaust the countable components by finite lists, with their complements as a single additional mark. This establishes the labeling rule.

## 3. Reaching a fixed finite set

For the **post-cut paths** use the fixed-date representatives in Threshold §4. Both replacements and the preceding argument about the actual labels are assertions about the same $U_i$ and original launches. We need no joint independence between the two replacements. On a bin with representative grade $k_i$ and with a uniform redraw of $X$ as there, the starting integer
$$
           Z=\lfloor3^{k_i}2^{-t}X\rfloor
$$
is the rounded linear image of an ordinary octave. Its nominal remaining time is
$$
       H_i=\frac{n-t+\gamma k_i}{\rho}
           = L-t+(\gamma/\rho)(k_i-t/2).
$$
For fixed compact bin ranges and fixed $\kappa$, this is $\kappa L+O(\sqrt L)$. Up to the negligible rounding errors, the following bounds hold uniformly over the representatives, outside an arbitrarily small unconditional exceptional probability $\epsilon$ on each arm.

* The representative reaches some state in a fixed finite list by $H_i+O_\epsilon(\sqrt{\kappa L})$ steps, and
$\max_{j\le H_i}|Q_j(Z)-j/2|=O_\epsilon(\sqrt{\kappa L})$.
* Its first visit to this list occurs at $H_i+O_\epsilon(\sqrt{\kappa L})$. The centered count through the visit, including its maximum absolute deviation, is still $O_\epsilon(\sqrt{\kappa L})$.

The first assertion is [Renewal §3.1][renew] on the at most two usual octaves covering the rounded image at bounded density cost. Their integer bit lengths are $n-t+\gamma k_i+O(1)$. For the second, an earlier visit outside this range is excluded by the lower bound $T^j Z\ge Z3^{Q_j(Z)}2^{-j}$ and the maximum bound. The possible extra steps cost at most half their number in centered count. The constants in these bounds can be fixed from $\epsilon$ before taking $\kappa$ small. This uses an independent bin draw as justified in Threshold §4. More explicitly, failure of the bounds for the representative redrawn within the selected cell is charged by the limiting bin probabilities using the mean conditional approximation. In the actual path comparison one needs only equality with that representative after the short joining interval, and not before it. All members of the finite list are fixed before applying that comparison, and neither arm can reach it during joining.

Return now to the actual arm and denote its first such visit date by $s_i$. With probability as close to one as desired, in the order of limits just given,
$$
  {s_i-L\over\sqrt L}=\gamma U_i/\rho+O_\epsilon(\sqrt\kappa)+O(\xi)+o(1),
 \qquad
 {G_i(s_i)-s_i/2\over\sqrt L}
                     =U_i+O_\epsilon(\sqrt\kappa)+O(\xi)+o(1) .
$$
Here $\xi$ is the scaled bin width, taken to zero first at fixed $\kappa$. The last estimate also holds for all dates in the specified fixed window up to the visit by the same maximum bound. Beyond the visit the class of the finite state is the actual component. Subsequent centered counts on the scale $\sqrt L$ therefore converge to $b_{C_i}$ at the remaining nonnegative scaled time, uniformly for bounded times and for this finite list. The Lipschitz bound permits the stated visit-date error. Take $n$ large along the subsequence, remove the bin width and send $\kappa$ to zero at fixed error tolerance, then remove the tolerance and compact truncations. Together with §2 this proves (4).

## 4. Consequences for order

When $p=1$, (4) at $v=0$ gives an ordered pair along every extracted subsequence. Thus the probability in (1) tends to zero. Otherwise take $x=1$ and the event
$$
       -1.2<W_0<-1.1,\qquad -1<W_1<-0.9,\qquad
       C_0\text{ fails},\qquad C_1\text{ succeeds}.
$$
Its probability is a fixed positive constant times $p(1-p)$ by strict positivity of the reflected difference density on the open ordered region. On this event the first limiting coordinate at zero is at least $W_0+(\gamma a/\rho)|W_0|>-0.6$, while the second is below $-0.9$. This gives a reversal by more than $1/4$. Portmanteau and subsequence extraction give the same positive lower bound for the liminf in (1). In fact (4) shows that an order reversal with fixed positive margin at **any fixed location** $v$ of the critical window has positive lower probability when $p<1$: take an ordered pair sufficiently far to the left and sufficiently close together.

For (2) the finite-set argument gives a visit at $L+O_{\Pr}(\sqrt L)$ and adjusted centered count $O_{\Pr}(\sqrt L)$ on each arm. A successful finite state has bounded centered count thereafter, with bound depending only on the fixed list. For a failing one (3) gives at least $a h-o_{\Pr}(h)$ subsequent centered count. Thus the test agrees up to vanishing error with failure on arm zero and success on arm one. The chance of distinct Brownian positions is $1-H(1)=\operatorname{erf}(1)$, giving (2).

The estimates identify what would have to break order. Neither the preceding fractional-time comparison nor its limiting Brownian path controls the final window without the component terms. In particular one cannot take a sequence of earlier fractions tending to one and assume a uniform rate.

[window]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/WINDOW.md
[renew]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/RENEWAL.md
[single]: https://github.com/GettysburgResearch/collatz/blob/ff97b5a6888e7c93535ea3ec61b0b9b49fb048c5/research/complexity-20261220/flip_audit/SINGLE.md
[flux]: https://github.com/GettysburgResearch/collatz/blob/4c6a5e16d1131f973b470e67a6a0a5f7a337b663/research/nine-escape-20261217/nine/FLUX.md
