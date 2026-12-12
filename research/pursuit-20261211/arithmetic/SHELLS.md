# One small cell would suffice

**Proposed written theorem.** Let \((R,Z)\) be the real and
ternary random affine series and f its [real density](DENSITY.md).
At each positive odd integer x use the canonical conditional law
of Z at \(R=x\) from [Sections, §1](../symbolic/Symbolic63Singular.md).
Write \(\nu_x\) for the resulting law of \(x-Z\) on
\(\mathbb Z_3\). Form a **single** probability and its successive
conditional rescalings:
\[
 \pi(x)=2f(x),\quad \tau=\sum_{x\ {\rm odd}>0}\pi(x)\nu_x,\qquad
 V_j={\cal L}\!\left((4/3)^j W\mid W\in 3^j\mathbb Z_3\right),
                    \quad W\sim\tau .
\]
The conditioning event has probability exactly \(3^{-j}\).
Use the average \(M_N=N^{-1}\sum_{j=0}^{N-1}V_j\).
At ternary resolution r define
\[
       m_{N,r}=\min_{a\bmod 3^r}3^r M_N(a+3^r\mathbb Z_3),\qquad
       \Delta_r(\mu)=r\ln3-H(\mu\bmod3^r),
\]
where H is entropy in natural units. Put
\(\beta=\sum_{x:\,U^j x\ne1\ \forall j}\pi(x)\) using
\(U(x)=\operatorname{oddpart}(3x+1)\) on positive odds.

Take **any** \(r=r(N)\to\infty\) with \(3^r=o(N)\), for example
\(r=\lfloor(\log_3 N)/2\rfloor\).

* If every positive start reaches 1, then
  \[
       m_{N,r}\longrightarrow0,\qquad
       \frac{\Delta_r(M_N)}{\tfrac12\ln r}\longrightarrow1.        \tag{1}
  \]
  The averages converge in total variation to a singular law.
* If even one start avoids 1, then \(\beta>0\) and
  \[
    \liminf_N m_{N,r}\ge\frac\beta4,\qquad
    \limsup_N\frac{\Delta_r(M_N)}{\tfrac12\ln r}
                                  \le1-\frac\beta4 .              \tag{2}
  \]
  Every weak subsequential limit of the averages dominates
  \((\beta/4)\) times normalized Haar measure on **all** of
  \(\mathbb Z_3\).

In particular a single sequence of cells with
\(M_N(a_N+3^r\mathbb Z_3)=o(3^{-r})\), even on a subsequence,
would establish the full conjecture. So would a single singular
weak limit of the averages. We have not established either.

The analytic dependencies are [the real density](DENSITY.md)
and [Sections, §§1–2,7](../symbolic/Symbolic63Singular.md).
We need the restriction identity from §7, which follows directly
from the reverse gap probabilities. The harder mutual singularity
of the shifted individual laws is unnecessary for these tests.

## 1. Lifting through the initial zeros

For a multiplier c let \(c_*\mu\) denote pushforward by
multiplication by c. Use \(E_j(x)\) for the total number of
halvings in the first j odd steps and \(s_j(x)=2j-E_j(x)\).
By [the odd mesh formula](DIAGONAL.md), \(\sum_x\pi(x)=1\).
For any set B of odd integers with \(x\in B\) exactly when
\(U(x)\in B\), the restriction identity gives
\[
 \left.\left(\sum_{y\in B}\pi(y)\nu_y\right)\right|_{3^j\mathbb Z_3}
     = 3^{-j}\sum_{x\in B}\pi(x)
                        (3^j 2^{-E_j(x)})_*\nu_x.                 \tag{3}
\]
Indeed a reverse word of j gaps with numerator divisible by
\(3^j\) comes from an odd integer x and leads forward to
\(y=U^j x\). Its conditional weight is \(f(x)/(3^j f(y))\).
Thus the mass of multiples of \(3^j\) on the left is
\(3^{-j}\pi(B)\), even for the bad set B by itself. Taking the
whole set gives
\[
                    V_j=\sum_x\pi(x)(2^{s_j(x)})_*\nu_x.          \tag{4}
\]
In particular all \(\nu_x\) have zero mass at zero.

For any r let \(P_r=2\cdot3^{r-1}\) and \(Q_r\mu\) be the
average of \((2^i)_*\mu\bmod3^r\) over \(0\le i<P_r\).
The unit grid theorem [in Lean](../pointwise/Pointwise63Slide.lean)
shows that this operation makes each valuation class uniform.
Indeed the powers of two visit every unit exactly once at depth
r, and hence visit every unit equally often at any smaller
depth. It follows from (3) that
\[
              \sum_{x\in B}\pi(x)Q_r\nu_x=\pi(B)\,u_r,             \tag{5}
\]
where \(u_r\) is uniform on all \(3^r\) residues.

## 2. A complete sweep of the units

If x never reaches 1, all odd states v along it are at least
three. Since \((3v+1)^4\le 2^7v^4\), multiplication gives
\[
                2^{4E_n(x)}(U^n x)^4\le 2^{7n}x^4,\qquad
                s_n(x)\ge n/4-\log_2 x.                          \tag{6}
\]
Moreover the integer sequence \(s_n\) starts at zero and each
increment is at most one. Hence in \(0\le j<N\) it visits
every integer in \([0,N/4-\log_2 x)\). Extract whole consecutive
blocks of \(P_r\) such **values**, selecting just one index for
each. The fraction \(a_x\) of times so chosen can be taken with
\[
       0\le a_x\le\tfrac14,\qquad
       0\le\tfrac14-a_x\le (P_r+1+\log_2 x)/N .                   \tag{7}
\]
Use no times at all for a good x, so \(a_x=0\) there.
[Shell.lean](Shell.lean) proves the growth bound, crossing of
every intermediate value and coverage of the unit residues in
each completed block.

By (4), the chosen part of the average at resolution r is
\(\sum_x \pi(x)a_x Q_r\nu_x\). In particular it is bounded
above pointwise by \(M_N\bmod 3^r\). We claim the **uniform**
lower estimate
\[
              m_{N,r}\ge\frac\beta4-O((3^r+r+1)/N).              \tag{8}
\]
To see why even the thinnest valuation classes are covered, use
(3) with all roots, now weighting each summand on the left
by \(1+\log_2 y\) before summing. This gives
\[
 \sum_y\pi(y)(1+\log_2 y)\nu_y(3^l\mathbb Z_3)
      =3^{-l}\sum_x\pi(x)(1+\log_2 U^l x)
      \ll 3^{-l}(1+l).
\]
The last bound uses \(U^l x+1\le(3/2)^l(x+1)\) and
\(f(x)\ll x^{-2}\). On a nonzero class of valuation \(l<r\),
\(Q_r\) divides the mass of that shell equally among
\(2\cdot3^{r-l-1}\) residues. Use the last display with \(l=r\)
for the zero class. Thus the contribution of \(1+\log_2 x\)
in the error of (7), summed with the weights and normalized
by \(3^r\), is \(O(1+r)\) uniformly. For the \(P_r\) error
use (5) directly. Applying (5) to the main term on the bad set
gives (8). This also proves the claimed domination in every
weak limit, by testing each fixed cylinder and using that
cylinders are closed and open.

## 3. Entropy and the good case

We give the details since a positive lower bound on the minimum
by itself does not control an entropy deficit of order \(\ln r\).
The section calculation gives
\[
     \sum_x\pi(x)\Delta_r(\nu_x)=\tfrac12\ln r+O(1),
       \qquad \Delta_r(\nu_x)=\tfrac12\ln r+O_x(1).               \tag{9}
\]
For the averaged **upper** bound one can use exactly the argument
of Sections, §2 under its reference law \(\pi_{1,r}\). The odd
numerator p has individual mass \(O(3^{-r})\). Given its normalized
residue \(2^{-A_r(p)}p\bmod3^r\), its elapsed time \(A_r(p)\)
and integer part \(\lfloor p/3^r\rfloor\), the numerator is fixed.
The last two entropies cost at most \(\tfrac12\ln r+O(1)\)
and \(O(1)\), respectively, by the first absolute moment bound
in that section. Specifying the final odd source x also costs
\(H(\pi)<\infty\). For the lower bound use the compressed range
there, whose exceptional mass is \(O(\log(r+2)/\sqrt r)\)
under the reference law by its inverse-square bound. This gives
(9) with constants independent of r after averaging.

Also, by (5) with all roots,
\[
                      \sum_x\pi(x)\Delta_r(Q_r\nu_x)\le H(\pi).
\]
Indeed mixing with index x increases entropy by at most the
entropy of that index. Apply convexity of the deficit to the
splitting of \(M_N\) into the selected blocks and the individual
remaining shifts. Each shift preserves entropy. We get
\[
     \Delta_r(M_N)\le H(\pi)+
                    \sum_x\pi(x)(1-a_x)\Delta_r(\nu_x).
\]
For every fixed bad x the selected weight tends to \(1/4\).
Use (9) and Fatou on the nonnegative selected terms divided by
\(\frac12\ln r\). This gives (2) and the upper bound 1 for
the ratio in (1).

Finally if all positive starts reach 1, every \(s_j(x)\) becomes
constant because the gap at 1 is two. Thus \(V_j\) and its
averages converge in total variation by cutting off a small
tail of \(\pi\). The limit is a countable mixture of singular
measures and is singular. A subsequence of minima bounded below
by a positive constant would imply the limit dominates a positive
multiple of Haar measure by testing fixed cylinders, an impossibility.
For the entropy lower bound choose a fixed finite set of roots
of \(\pi\)-mass at least \(1-\epsilon\). On all but a bounded
number of initial dates each of these roots contributes one
fixed shifted law. Mix those finitely many laws and the remaining
mass, paying at most the logarithm of one plus the number of
chosen roots. By the second part of (9) the lower limit of the
ratio is at least \(1-\epsilon\). Let \(\epsilon\) decrease to
zero. This proves (1).
