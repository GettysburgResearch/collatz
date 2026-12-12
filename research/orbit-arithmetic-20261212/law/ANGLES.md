# An explicit circle martingale with two Poisson limits

**PROPOSED written theorem.** The tests below concern independent
random variables and the ordinary Poisson kernel on the circle. No
analytic regularity estimate or predecessor growth estimate is assumed.
The unresolved problem is computing one limit at a specified shrinking
radius.

Use the signed shortcut \(T(2x)=x,\ T(2x+1)=3x+2\). On signed odd
integers put
\[
 k(m)=v_2(3m+1),\quad S(m)=(3m+1)2^{-k(m)},\quad
 t_D(m)=\sum_{i<D}k(S^i m).
\]
An escape means an unbounded trajectory. A positive failure means a
positive input never reaching 1. Write E for the **positive odd** escapes
and F for the **positive odd** failures. We keep the distinction
because negative trajectories need no conjectural classification.

This construction uses the clock of
[CLOCK_ATOM](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/CLOCK_ATOM.md).
The tilted exponent 2 also has a ternary analogue in
[PR 232, DYNAMICS_RIESZ §2](https://github.com/GettysburgResearch/collatz/blob/bcdc633bf83af6adaf7f83e57d4ebb976f6c6505/research/pointwise-20261212/grid/DYNAMICS_RIESZ.md).
Here the experiment uses one dyadic angle, with no real seed.

## 1. The experiment

Generate independent gaps \(G_i\) with
\(\Pr(G_i=g)=3\cdot4^{-g}\), for \(g=1,2,\ldots\). In chronological
order these gaps specify the residue of one odd input modulo
\(2^{t+1}\), with \(t=G_1+\cdots+G_D\). Take the representative
\(a_D\in[1,2^{t+1})\). Equivalently form
\[
 I_D=\sum_{i=1}^D 3^{D-i}2^{G_1+\cdots+G_{i-1}},\qquad
          a_D\equiv(2^t-I_D)3^{-D}\pmod{2^{t+1}} .
\]
At D zero take \(a_0=1\). Use
\[
  \Theta_D= a_D/2^{t+1},\qquad
  M_D = 3^{-D}\csc^2(\pi\Theta_D),\qquad
  P_\epsilon(v)=\frac{\sinh(2\pi\epsilon)}
    {\cosh(2\pi\epsilon)-\cos(2\pi v)} .
\]
Thus the experiment can be performed entirely with random gaps and
modular arithmetic before evaluating one function.

**Results.** The positive \(M_D\) is a martingale with mean one
and limit zero almost surely. Under its size-biased probability, the
law of the entire sequence of gaps is discrete. The following two
Poisson limits hold.
\[
 \lim_D\mathbb E P_{3^{-D}/2}(\Theta_D)
     = \frac\pi4+\frac2\pi\sum_{m\in E}\frac1{m^2},             \tag{1}
\]
\[
 \lim_D (40/33)^D\mathbb E P_{(11/40)^D/2}(\Theta_D)
     =\frac\pi4+\frac2\pi\sum_{m\in F}\frac1{m^2}.             \tag{2}
\]
In particular a lower limit at most \(\pi/4\) in (2) suffices
for positive Collatz. An equivalent test with no Poisson kernel is
\[
 \lim_D\mathbb E\left[
       M_D\,1_{\Theta_D<1/2}\,1_{M_D\le4^D}\right]
         =\frac4{\pi^2}\sum_{m\in F}\frac1{m^2}.                 \tag{3}
\]
The same critical truncation with \(\Theta_D>1/2\) in place of
\(\Theta_D<1/2\) has unconditional limit \(1/2\).

## 2. The size bias

For an odd m, prescribing the first D gaps is equivalent to
\(3^D m+I_D\equiv 2^t\bmod 2^{t+1}\). Indeed the congruence is
just the oddness of the terminal integer. Reducing modulo
\(2^{G_1+1}\) shows that the first gap is exactly \(G_1\) when
\(D>1\), since the first two terms of \(I_D\) are
\(3^{D-1}+3^{D-2}2^{G_1}\). Divide out the first step and repeat.
The case \(D=1\) is immediate. Thus these words partition the
signed odd integers, and one more gap gives a refinement.

For each word w of length D and total gap time t, the classical identity
\(\sum_{j\in\mathbb Z}(x+j)^{-2}=\pi^2\csc^2(\pi x)\) gives
\[
  \Pr(w)M_D(w)=4^{-t}\csc^2(\pi\Theta_D(w))
      = \frac4{\pi^2}\!
         \sum_{m\equiv a_D\bmod 2^{t+1}}\frac1{m^2}.            \tag{4}
\]
This proves both the martingale assertion and the size bias. Draw
one signed odd m with probability \(4/(\pi^2 m^2)\), then read
its successive gaps. Distinct m give distinct whole sequences,
since the moduli increase without bound.

For completeness, the almost sure assertion needs no theorem on the
growth of a single orbit. In (4) split the measure on integers into
a finite part and a remainder of arbitrarily small total mass. Each
prescribed infinite sequence has probability zero in the experiment,
so the finite part of the likelihood vanishes eventually almost
surely. The probability that the remainder likelihood ever exceeds
a fixed \(\delta>0\) is at most its total mass divided by
\(\delta\), by summing over disjoint first crossings. Let the
remainder mass tend to zero.

For fixed m eventually \(\Theta_D\) along its sequence equals
\(m2^{-t-1}\) for positive m, or \(1+m2^{-t-1}\) for negative m.
Hence along this sequence
\[
            M_D\sim\frac4{\pi^2 m^2}\, 4^{t_D(m)} 3^{-D}.
\]
If m is positive and reaches 1, then \(t_D=2D+O_m(1)\)
eventually. If m belongs to F, then
\(2^{t_D}\le m(10/3)^D\) since the product of
\(3+1/S^i m\) equals \(2^{t_D}S^D m/m\). For negative m
the same argument gives \(2^{t_D}\le |m|3^D\).
Since \(100/27<4<16/3\), (3) follows by dominated convergence
under (4).

## 3. Exact Poisson transform

For any \(R>0\) let \(r_D(m)=2^{t_D(m)}4^{-D}\) and
\(\epsilon=R/(2\cdot4^D)\). The periodization
\[
      \sum_{j\in\mathbb Z}\frac1{(x+j)^2+\epsilon^2}
                 =\frac\pi\epsilon P_\epsilon(x)
\]
gives the identity
\[
 \boxed{\displaystyle
 \frac\pi{4\cdot3^D\epsilon}\mathbb E P_\epsilon(\Theta_D)
    =\sum_{m\text{ signed odd}}\frac1{m^2+R^2r_D(m)^2}.}         \tag{5}
\]
Both classical periodizations used here follow by Fourier series.
The Fourier transform of \((u^2+\epsilon^2)^{-1}\) at the
integer k is \((\pi/\epsilon)e^{-2\pi\epsilon |k|}\), by
integrating around the semicircle on the side where the exponential
is bounded and picking the pole at \(\pm i\epsilon\). Sum the two
geometric series. Their uniformly convergent sum agrees with the
continuous periodization, and passage to \(\epsilon\downarrow0\)
at nonintegers gives the squared cosecant formula.

For (2) take \(R=(11/10)^D\). Then \(Rr_D(m)\to\infty\) on
positive inputs reaching 1, and it tends to zero on all remaining
inputs by the two inequalities in §2. Apply dominated convergence
to (5) and use \(\sum_{m<0\ \mathrm{odd}}m^{-2}=\pi^2/8\).

For (1) take \(R=(4/3)^D\). Here
\[
 Rr_D(m)=\frac{2^{t_D(m)}}{3^D}
   = \frac{m}{S^D m}\prod_{i<D}\left(1+\frac1{3S^i m}\right).
\]
On a bounded path the states are eventually periodic. The factor
over each lap is greater than one on a positive cycle and less
than one on a negative cycle. Thus \(Rr_D\) tends to infinity
in the first case and to zero in the second.

An unbounded path has no repetitions, so \(|S^D m|\to\infty\).
The displayed product is at most one on negative inputs. On a
positive escape it is bounded by \(\exp(134/3)\) by the reciprocal
bound in [Reciprocal.lean](Reciprocal.lean), applied to the entire
shortcut orbit. One can instead use the elementary argument in
[PEAKS §4](PEAKS.md). The odd states are a subsequence. This proves
\(Rr_D\to0\) on either sign of escape, finishing (1) by dominated
convergence.

## 4. A holomorphic limit and a finite bracket

The same calculation keeps the locations of the surviving poles.
Choose either scale from (1) or (2), write \(R_D=2\cdot4^D\epsilon_D\)
and let A denote E or F respectively. On the product of two complex
upper half-planes take
\[
 K_D(u,v)=\frac{\pi^2}{4\cdot3^D}
      \mathbb E\,\csc^2\left(\pi\left(\Theta_D-
            2^{-t-1}u-\epsilon_D v\right)\right).
\]
Then locally uniformly
\[
 K_D(u,v)\longrightarrow
  \sum_{m<0\ \mathrm{odd}}\frac1{(m-u)^2}
     + \sum_{m\in A}\frac1{(m-u)^2}.                          \tag{6}
\]
Indeed the squared cosecant periodization extends to complex
nonintegers by the identity theorem. It gives
\[
       K_D(u,v)=\sum_{m\text{ signed odd}}
              \frac1{(m-u-R_D r_D(m)v)^2}.
\]
On a compact in the indicated domain
\(|m-u-sv|\gg |m|+1+s\) uniformly for all \(s\ge0\).
Use the imaginary part to bound \(1+s\), then the triangle
inequality to bound \(|m|\). This proves convergence by the
preceding dichotomy for \(R_D r_D(m)\). The same conclusion
holds at \((u,v)=(0,i)\), directly by domination. In particular
the positive real poles of the meromorphic continuation in u of
the limit are exactly the members of A. The angle distribution and
the two scales specify K without enumerating positive or negative
trajectories.

For (2) let \(Q_D\) be the left side of (5) before taking the limit
and write
\[
    B_j=\sum_{m>0\ \mathrm{odd},\ S^j m\ne1}m^{-2}.
\]
There is a finite bracket
\[
 \frac{\pi^2}8+B_D-\frac{\pi^2}4(11/12)^{2D}
 \le Q_D\le \frac{\pi^2}8+B_{\lfloor D/8\rfloor}
                    +\frac\pi2(2^{1/8}\,10/11)^D .              \tag{7}
\]
Indeed if \(S^D m\ne1\), including negative m, then
\(R_D r_D(m)\le|m|(11/12)^D\) by the product bound through
those D departures. Use \((1+x)^{-1}\ge1-x\) for the lower
bound. If 1 has been reached by \(j=\lfloor D/8\rfloor\), then
\(r_D=r_j\ge2^{-j}\). The sum of \((m^2+b^2)^{-1}\) over
positive integers is at most \(\pi/(2b)\) by integration, giving
the last term.

These identities give no rate for \(B_j\) to approach its
limit. In particular (2) and (7) do not establish that the
positive contribution vanishes.

## 5. Checks

Run `python check_angles.py`. This compares residue enumeration with
direct signed steps for depths 1 through 6 and all words with total
time through 16. Both Poisson widths and a complex sample are checked
with an explicit tail allowance for truncating the odd integers.
The exact congruence and counting checks and the floating-point
cross-checks are separate. The tests cover 14,892 words.
