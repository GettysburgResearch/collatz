# A lower bound at every dyadic scale from any escaping path

**PROPOSED written theorem, source-qualified.** We take the ternary
depth to infinity first and then vary one dyadic denominator at a
time. An escaping component forces a persistent **excess** in these
samples. This holds at every sufficiently large scale even for a
path growing arbitrarily slowly or intermittently. An upward passage
through a logarithmic height window costs at least
\(\nu/\log(3/2)=0.35475\ldots\) times the mass of the component.
Each return across the same window costs extra. A restriction on
running maxima in terms of average excess follows as well.

The opposite estimate remains **OPEN**, including for \(q=1\).
An upper bound of zero on the lower limit in (1) would exclude
escapes at that denominator. Additional bounded cycles are allowed.

## 1. Samples and hypotheses

Fix \(q\ge1\) coprime to six. Write \(Y_q=\{m/q:m\ge1\}\) and
\(X_q=\{m/q:m\ge1,\ m\text{ odd}\}\), allowing unreduced fractions.
On \(Y_q\) use the deterministic shortcut
\(T x=(3^b x+b)/2\) with \(b=m\bmod 2\), and on \(X_q\)
write S for passage to the next odd state. In particular \(q=1\)
uses ordinary positive integers. Put
\[
 a=\log2,\qquad b_*=\log3,\qquad
 \ell=b_*-a,\qquad \nu=a-b_*/2 .
\]
Logs are natural. Independently of these orbits let \((B,Z)\)
be the series
\[
        \sum_{i\ge1}3^{i-1}2^{-(g_1+\cdots+g_i)},\qquad
                \Pr(g_j=g)=2^{-g},\quad g\ge1
\]
with independent gaps and values in the real and ternary fields.
Use the same gaps in both. Define, for \(v>0\),
\[
 K_d(v,z)=3^d\Pr(B<v,\ Z\equiv z\bmod3^d),\quad
 F_d(v,z)=K_d(v,z)/(v(3v+1)),\quad G(v)=\Pr(B<v).
\]
Here \(K_d\) uses the **full real** random variable, denoted by
\(K^{[d]}\) in the sources. All sampled points have denominator
prime to three.

Our inputs are the proposed results of PR 233 at
[52975dae3138620482529508193c898321e9c367](https://github.com/GettysburgResearch/collatz/tree/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212).
In particular we retain the hypotheses and review boundaries of
[(S) in DENOMINATORS](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/DENOMINATORS.md)
and [MARKED](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/MARKED.md)
including the cited input of Tao. Use
[RATIONAL_FLUX (1)](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/RATIONAL_FLUX.md)
and [SURVIVAL (1)–(4), §4](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/SURVIVAL.md)
for the odd deficit
\[
 \Delta(q)=q\nu-\lim_{d\to\infty}\sum_{y\in X_q} F_d(y,y)
             \ \ge0 .
\]
It is positive exactly when some start on \(Y_q\) tends to infinity.

For \(k\ge0\) use **all positive numerators** to set
\[
 \begin{split}
 C_{d,k}(q)&=\frac1{2q2^k}
   \sum_{m\ge1}F_d\left(\frac{m}{q2^k},\frac{m}{q2^k}\right)-\nu,\\
 D_k(q)&=\lim_{d\to\infty}C_{d,k}(q).
 \end{split}
\]
This is the sample \(C_d(q2^{k+1})\) of
[DYADIC_TOWER](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/backward/DYADIC_TOWER.md),
which estimated a sum over k at fixed d. We prove existence of
each finite limit \(D_k(q)\) and
\[
 \boxed{\displaystyle
       \liminf_{k\to\infty} D_k(q)
           \ \ge\ \frac{\nu}{\ell}\,\frac{\Delta(q)}q .}          \tag{1}
\]
The order avoids any assumption that a prescribed finite trit
depth already resolves the full history of a moving target.

Two escaping starts are in one component if their orbits meet,
with arbitrary clock offsets. Write \(w_C\) for the normalized
source mass of an escaping component C, defined in (5) below.
Each such mass is strictly positive and
\(\sum_C w_C=\Delta(q)/q\). If one such C has an orbit with
\(u_t=\log T^t x\) and pairs of dates \(i<j\) satisfying
\[
       u_j\longrightarrow\infty,\qquad
          \frac{u_i-u_j}{\sqrt{u_i}}\longrightarrow\infty ,
\]
then
\[
 \boxed{\displaystyle
   \limsup_{k\to\infty}D_k(q)
       \ \ge\ \frac{\nu}{\ell}\frac{\Delta(q)}q+
             \nu\Big(\frac1a+\frac1\ell\Big)w_C .}                \tag{2}
\]
Finally put \(L_C=\liminf_{n\to\infty}
 n^{-1}\max_{0\le t<n}\log T^t x\) for \(x\in C\).
Changing finitely many initial states or shifting dates does
not change this number. We obtain
\[
 \boxed{\displaystyle
 \limsup_{K\to\infty}\frac1K\sum_{0\le k<K}D_k(q)
    \ \ge\ \frac{\nu}{\ell}\frac{\Delta(q)}q+
        \nu w_C\Big(\frac1{L_C}-\frac1\ell\Big).}                 \tag{3}
\]
The right side is infinite for \(L_C=0\). Only one chosen
component receives the additional term in each of (2)–(3).
For instance any escape of subexponential growth would make
the dyadic averages unbounded. The running maximum in (3) is
important when a path revisits lower heights.

## 2. Positive representation after the first limit

Use the source \(r\ge0\) and the comparison \(M\ge0\) of
[SHALLOW §§1–4](https://github.com/GettysburgResearch/collatz/blob/52975dae3138620482529508193c898321e9c367/research/coordinates-20261212/section/SHALLOW.md),
evaluated on the diagonal \((y,y)\). Denote the raw survival by
\[
 c(y)=\begin{cases}3y/(3y+1)&y\in X_q,\\1&y\in Y_q\setminus X_q,\end{cases}
 \quad U_t(x)=\prod_{i<t} c(T^i x),\qquad U(x)=\lim_t U_t(x).
\]
For nonnegative functions on \(Y_q\) use
\(V h(y)=\sum_{T x=y}c(x)h(x)\) with **both** ordinary branches
when present. The cited source obeys \(V M=M+r\), with r summable.
Writing \(M_d(y)=K_d(y,y)/y\), we claim
\[
 H(y):=\lim_{d\to\infty} M_d(y)
      =M(y)+\sum_{t\ge0} V^t r(y),\qquad
     \sum_{y\in Y_q}\frac{|M_d(y)-H(y)|}{y}\longrightarrow0.   \tag{4}
\]
For odd y the pointwise limit and the increase of the iterated
odd transfer of M to that limit are SURVIVAL (3) and §4.
Its convergence of the sums with weight \(1-c(y)\) gives
convergence in weighted sum norm by nonnegativity, first on
finite sets and then on their complements. This weight is
comparable to \(1/y\) on \(X_q\) at fixed q.

For the series in (4), group the contributions to odd y by
removing the initial even steps from their starts and then by
the number of full odd gaps. This gives the sum of the iterated
odd transfers of \(s(x)=\sum_{h\ge0}r(2^h x)\) on \(X_q\).
The odd transfer sends M to \(M+s\) there by SHALLOW §4, so
the series telescopes to \(H-M\) on odd points. The series
is finite at every even point too, since transport through
its initial halvings contributes with weight one to the
corresponding odd sum.

To extend the limit to even y use the first fair bit of the
series, for \(d\ge1\),
\[
 M_d(y)= M_d(2y)+
  \mathbf1_{z=(2y-1)/3\ \in X_q}\ c(z) M_{d-1}(z),
\]
omitting the whole second term unless indicated. The factor
three in the trit density on that branch and the probability
\(1/2\) give \(3z/(2y)=c(z)\). Thus convergence propagates
from y to \(2y\), and \(V H=H\). The right side of (4) is also
fixed by V and agrees at the odd points, hence agrees everywhere
by this same propagation. Moreover \(M_d(2^h x)\le M_d(x)\)
for odd x, with the corresponding inequality for H. Summing
the geometric weights first gives the claimed convergence on
the entire lattice by the odd weighted tail bound.

By SURVIVAL (4) the masses are
\[
       w_C=\frac1q\sum_{x\in C}r(x)U(x),\qquad
            \frac1q\sum_{x\in Y_q}r(x)U(x)=\frac{\Delta(q)}q.    \tag{5}
\]
A bounded path repeats a cycle and has \(U=0\). An escape
has \(U>0\) by RATIONAL_FLUX §2. It visits arbitrarily large
trit units after any odd departure. SHALLOW gives \(r>0\)
at all sufficiently large units, proving \(w_C>0\).

Given k independent fair bits, compose their affine maps
\(f_j(v)=(3^j v+j)/2\), \(j\in\{0,1\}\), to give
\(F_e(y)=A_e y+B_e\). Define
\[
 J_e(y)=\frac{A_e y}{F_e(y)(3F_e(y)+1)},\qquad
                        J_k(y)=\mathbb E_e J_e(y).
\]
The order of independent bits may be reversed for the expectation.
For \(d\ge k\), exposing the outer k bits gives DYADIC_TOWER (3)
in the form
\[
 C_{d,k}(q)+\nu
  =\frac1{2q}\mathbb E_e
           \sum_{y\in Y_q} M_{d-\#1(e)}(y) J_e(y).
\]
In fact the decoded positive inputs after this trit test are
exactly \(Y_q\). At fixed k, \(J_e(y)\le 2^k/(3y)\), so (4)
proves existence and permits the termwise limit. We get
\[
 \boxed{\displaystyle
 D_k(q)=\frac1{2q}\sum_{x\in Y_q} r(x)
            \sum_{t\ge0} U_t(x)J_k(T^t x)
                              +O_q((1+k)^{-4}).}                 \tag{6}
\]
Only the background estimate in this formula remains to justify.

By the stationary relation for G followed by a change of variable
\(v=F_e(y)\),
\[
 \frac12\int_0^\infty G(y)J_k(y)\,\frac{dy}y
        =\frac12\int_0^\infty \frac{G(v)}{v(3v+1)}\,dv
        =\nu .
\]
The last identity is DENOMINATORS (5). We can replace this integral
by \(\sum_{y\in Y_q}M(y)J_k(y)/(2q)\) with the error in (6).
Here are the estimates. Each \(J_e\) is a product of two monotone
factors valued in \([0,1]\), with total variation at most two.
On a dyadic octave \([2^m,2^{m+1})\) at large m, SHALLOW §3 gives
the grid sum of M on every subinterval up to error
\(O_q(2^{-m+o(m)})\) after comparison to q times its trit-mean
integral. The trit mean is \(y^{-1}(1+O(m^{-5}))\).
Also \(G(y)=1+O(y^{-1/2})\), by the finite square-root moment.
Thus by partial summation the error per octave is \(O_q(m^{-5})\).
Sum for \(m\ge\nu k/(4a)\).
On the remaining range \(J_k(y)\ll e^{-c_1 k}\) for some \(c_1>0\)
as k grows. Indeed \(A_e\le e^{-\nu k/2}\) and
\(B_e\ge e^{-\nu k/8}\) except with exponentially small probability,
by the binomial tail and by the first one from the outer end.
The grid mass of M and integral of \(G(y)/y\) up to this range
are \(O_q(1+k)\), using \(G(y)\le2y\) at zero. This proves (6).

## 3. The periodic factor in the local limit

For \(s\in\mathbb R\), \(D\ge0\), put
\[
 j_D(s)=\frac{e^s}{(e^s+D)(3(e^s+D)+1)},\qquad
 P(s)=\sum_{m\in\mathbb Z}\mathbb E j_B(s+m b_*),\qquad
 p(z)=\frac{2}{b_*\sqrt{2\pi}}e^{-2z^2/b_*^2}.
\]
Then P is positive continuous and \(b_*\)-periodic, of mean
\(2\nu/b_*\). We claim the following uniform approximation
on \(|z|\le R\) for any fixed R, with \(u=\nu k+z\sqrt k\).
\[
       \sqrt k\,J_k(e^u)=b_*p(z)P(u-ka)+o_R(1).                 \tag{7}
\]
Keeping the period is necessary in the proof. A central limit
theorem for the fair multiplier alone does not give (7).

Condition on \(r=\#1(e)\). The argument of \(j_{B_e}\) is
\[
                  s=u-ka+r b_*=z\sqrt k+(r-k/2)b_*.
\]
The range \(r/k\notin[0.45,0.55]\) costs exponentially little
by the binomial tail. Inside that range, \(j_{B_e}(s)\le e^{-s}/3\)
for \(s\ge0\). For \(s<0\), separate according as the first one
among the outermost bits occurs within
\(\lfloor|s|/(2a)\rfloor\) bits. If so \(B_e\ge e^{s/2}\)
and the bound is \(e^{s/2}\). If not, the conditional probability
is at most \(0.55^{\lfloor |s|/(2a)\rfloor}\) by sampling without
replacement, with probability zero if more than k bits were
requested. The same bounds hold for the infinite fair series
without conditioning, with \(1/2\) in place of 0.55. This proves
uniform summability on the lattice of s values for both cases.
For the first, after multiplication by \(\sqrt k\), use also
the bound \(O(k^{-1/2})\) on the largest binomial atom.

On \(|s|\le M_0\) for fixed \(M_0\) we have \(r/k\to1/2\)
uniformly. Here the conditional law of \(B_e\) converges to
that of B. For fixed n the outermost n bits converge to the
independent fair law. Write \(r_i\) for the number of ones in
the first i outer bits. Each one at i contributes
\(3^{r_i}2^{-i}/3\) to \(B_e\). Uniformly for \(r/k\le0.55\),
\[
 \mathbb E\!\left[3^{r_i/2}2^{-i/2}\mid r\right]
 \le\left(\frac{1+(\sqrt3-1)r/k}{\sqrt2}\right)^i\le\lambda^i
                      \quad\text{for some }\lambda<1 .
\]
Indeed expand \(\prod_{h\le i}(1+(\sqrt3-1)e_h)\)
and use \(\Pr(e_{h_1}=\cdots=e_{h_j}=1\mid r)\le(r/k)^j\)
for distinct positions. The square-root moment of the omitted
tail is \(O(\lambda^n)\) by subadditivity. This proves the
claim and hence uniform convergence of the expectations of
\(j_{B_e}(s)\) there, since these functions are bounded and
uniformly Lipschitz in D for bounded s. By Stirling's formula,
\[
            \sqrt k\,2^{-k}\binom kr=b_*p(z)+o_{R,M_0}(1)
\]
throughout this range of s. Sum on it, then let \(M_0\) grow
using the uniform tails. This proves (7) and continuity of P.
Finally
\[
 \int_0^{b_*}P(s)\,ds
   =\mathbb E\int_0^\infty\frac{dv}{(v+B)(3(v+B)+1)}
   =\mathbb E\log(1+1/(3B))=2\nu
\]
by the same integral as in §2.

## 4. Counting crossings

Fix one escaping \(x\in Y_q\) and set \(u_t=\log T^t x\).
Write \(Q_t(x)\) for the number of odd departures before t.
The exact product formula and \(U(x)>0\) give
\[
 u_t=\log x+Q_t(x)b_*-ta-\log U_t(x)
      =\log(x/U(x))-ta+o(1)\pmod{b_*}.                          \tag{8}
\]
Thus on **any** intervals of dates with left endpoints and
lengths tending to infinity, and any real shifts \(\theta\)
varying with the intervals, the average of \(P(u_t+\theta)\)
tends to \(2\nu/b_*\). Indeed \(a/b_*\) is irrational by unique
factorization. Use uniform continuity in (8), approximate P by
a finite trigonometric polynomial, and sum the geometric series
for each nonconstant mode. The upper and lower bounds on the
increments are
\[
                     -a\le u_{t+1}-u_t\le\ell+o(1).
\]

Consider an upward passage of the orbit from below
\(\nu k-R\sqrt k\) to above \(\nu k+R\sqrt k\).
For consecutive dividing points \(z_1<z_2\) in any fixed
finite partition of \([-R,R]\), stop at the first crossing
of \(\nu k+z_2\sqrt k\) and take the last date before it at
or below \(\nu k+z_1\sqrt k\). All intervening dates lie
inside the specified bin. The resulting open intervals of
dates are disjoint. For large k each has at least
\[
                ((z_2-z_1)/\ell-o(1))\sqrt k
\]
dates, by the bound on upward increments. All these dates
tend to infinity since their heights do. By (7), positivity,
and the average in (8), the lower limit of the contribution of
such a bin to \(\frac12\sum_t J_k(T^t x)\) is at least
\[
            \frac{\nu}{\ell}(z_2-z_1)
                     \min_{[z_1,z_2]}p .
\]
For a longer interval it suffices to use the first required
number of dates. A downward passage has the same lower bound
with a in place of \(\ell\), using the lower bound on increments.
Refine the fixed partition to obtain the integral over \([-R,R]\).

There is at least one upward passage for every sufficiently
large k. Let R tend to infinity, using \(\int p=1\). The
resulting lower limit is at least \(\nu/\ell\). Multiplication
by \(U(x)\le U_t(x)\), (6) and Fatou now give (1).

For (2) choose k nearest to \((u_i+u_j)/(2\nu)\) on the indicated
sequence. For every fixed R, the two levels then contain the
whole window strictly between them for large k. There are two
upward passages separated by a downward passage, first before
date i, then from i to j, then after j. Every fixed start in
the same component sees these passages for all sufficiently
late pairs, since its forward path has the same tail up to
translation of dates. Other escaping components still have
one upward passage. Applying Fatou along these k proves (2).

## 5. A sum over k and the running maximum

For a fair word e of length K define \(R_e(y)=A_e y/F_e(y)\).
Appending a fair bit in physical order leaves this ratio unchanged
for zero and decreases it by \(J_e(y)\) for one. Thus
\[
          \frac12\sum_{k=0}^{K-1} J_k(y)
                        =1-\mathbb E_e R_e(y).                   \tag{9}
\]
For each fixed \(\epsilon\in(0,\nu)\) the right side is \(1-o(1)\)
uniformly for \(0<y\le e^{(\nu-\epsilon)K}\). As in §2, with
probability tending to one
\(A_e\le e^{(-\nu+\epsilon/3)K}\) and \(B_e\ge e^{-\epsilon K/3}\).
On that event \(R_e(y)\le e^{-\epsilon K/3}\), and it is always
at most one.

For (3) take a sequence of n realizing \(L_C\) for a fixed
\(x\in C\). Choose
\[
             K=\left\lceil
                \max_{0\le t<n}u_t/(\nu-\epsilon)\right\rceil .
\]
Then \(K\to\infty\) and \(K/n\to L_C/(\nu-\epsilon)\).
Every start in C sees at least \(n-O_x(1)\) of these same
states, with the implied constant also depending on that start.
So (9) gives a lower bound of \((\nu-\epsilon)/L_C\) on the
lower limit along this sequence of
\((2K)^{-1}\sum_{k<K}\sum_t J_k(T^t x')\) for each \(x'\in C\).
For other escaping starts the lower limit is at least
\(\nu/\ell\) by §4. Insert the survival factors as before and
use Fatou in (6), then let \(\epsilon\) decrease to zero.
This proves (3), including the infinite case.

## 6. Verification and the outstanding upper bound

[DyadicCrossings.lean](DyadicCrossings.lean) checks the one-step
rational identities and (9) at arbitrary finite depths, and
the discrete crossing selection and span bound for rational
heights. The local limit, the real-height applications and the
analytic inputs remain written arguments.
[check_dyadic_crossings.py](check_dyadic_crossings.py) performs
an independent exact replay of finite word comparisons and
checks crossing counts on finite paths. Run `python -OB check_dyadic_crossings.py` here for 1,020 fair
words, 558 peeling tests with 5,469 matched grid terms, and
3,851 finite crossings. Lean 4.36 with Std and warnings as errors
checked the six audited kernels, whose axiom lists use only
`propext`, `Classical.choice` and `Quot.sound`. No finite
experiment tests the order of infinite limits in (1).

The unresolved estimate is whether
\(\liminf_k\lim_{d\to\infty} C_{d,k}(1)\le0\).
For each **fixed d** the fine grid tends to the continuum
value, giving zero discrepancy in the other order. The loss of
uniformity is explicit in (6). A long occupation of high states
can persist at a moving scale, even though every fixed state
has \(J_k(y)\to0\). No passage to the limit through the infinite
sum of visits is justified by summability of the source alone.
