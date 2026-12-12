# Long runs in full binary expansions, counted by date and by digit

**PROPOSED written results.** Sections 1–2 use the classical
Subspace Theorem argument of [LONG_RUNS §§2–3](../grid/LONG_RUNS.md)
for a fixed orbit with a positive limiting logarithmic growth rate.
Section 3 uses [FULL_DIGITS](../grid/FULL_DIGITS.md) to give a
bound on the fraction of marked digits on every nonrepeating
ordinary orbit, with no growth-rate assumption. No December 11
preprint is used.

Let \(x_0\) be a fixed odd positive integer and
\(2^{a_i}x_{i+1}=3x_i+1\), \(a_i=v_2(3x_i+1)\).
Suppose
\[
          \frac{\log_2 x_i}{i}\longrightarrow\alpha>0,\qquad
          \gamma=\log_2 3,\qquad \lambda=\alpha/\gamma .
\]
Use the **entire** ordinary binary expansion of each odd state,
of length \(n_i=1+\lfloor\log_2 x_i\rfloor\). For \(0<\delta<1\)
mark all maximal runs of identical digits of length at least
\(\delta n_i\). Denote their total length by \(L_i\).
Then
\[
 \boxed{\quad
   \limsup_{m\to\infty}\frac{\#\{i<m:L_i>0\}}m
                 \le (1-\delta)\lambda,\qquad
   \limsup_{m\to\infty}\frac{\sum_{i<m}L_i}{\sum_{i<m}n_i}
                 \le (1-\delta^2)\lambda .
       \quad}                                                   \tag{1}
\]
Here \(\lambda\le 1-1/\gamma<0.37\). In particular on a set of
odd-state indices of lower density at least \(1/\gamma\), the
longest run is \(o(n_i)\).

## 1. A single real center for all dates

Put \(E_i=\sum_{j<i}a_j\). Taking logarithms in the recurrence,
\[
 E_i=\gamma i+\log_2 x_0-\log_2 x_i+
                 \sum_{j<i}\log_2(1+1/(3x_j))
      =(\gamma-\alpha)i+o(i)
\]
since the last sum stays bounded. As \(E_i\ge i\) this proves
the stated bound on \(\lambda\). The real series
\[
            Z=x_0+\sum_{j\ge0}\frac{2^{E_j}}{3^{j+1}}
\]
converges. Put \(l_0=\lfloor\log_2 Z\rfloor,\ X=2^{-l_0}Z\).
Then \(1\le X<2\) and
\[
 3^iX=2^{E_i-l_0}x_i+
          2^{-l_0}\sum_{j\ge i}2^{E_j}3^{i-j-1}
       =2^{E_i-l_0}\big(x_i+O(2^{o(i)})\big).                     \tag{2}
\]
Indeed for any fixed \(0<\eta<\alpha\) use
\(E_j\le(\gamma-\alpha+\eta)j\) eventually in the geometric
tail, and then let \(\eta\downarrow0\).

Use the lists of LONG_RUNS §2 for this X and horizon m.
The only change is to cap the precision at \(\lambda\):
\[
  Y=2^H3^{-B}u,\quad b=B/m,\quad h=\min(b,H/(\gamma m)),\quad
  p=\min(\lambda,-m^{-1}\log_3|X-Y|),\quad d=p+h-b.
\]
Use \(p=\lambda\) when \(X=Y\). The exponents satisfy
\(0\le B<m,\ H\ge0\), and u is positive and prime to six.
Keep \(d>0\). Every limiting list has
\[
                              \sum_j d_j\le\lambda.              \tag{3}
\]
Indeed the separation argument (5) and the first bound of (8)
in LONG_RUNS use only \(|X-Y|\le3^{-mp}\), retaining their
proofs with this cap. Equivalently one can apply the cumulative
rank argument there at time \(\lambda\).

## 2. Intervals of possible rows

Fix \(\epsilon>0\) and consider \(\epsilon m\le i<m\) with
\(t=i/m\). Write l for a marked run length and H' for the
index just above its upper bit, numbering from zero. Then
\(x_i\) is within \(2^{H'-l}\) of \(2^{H'}C\) for a positive
odd C, by taking the lower boundary for zeros and upper
boundary for ones. This includes a leading run. Set
\[
    H=H'+E_i-l_0,\qquad B=i-v_3(C),\qquad u=C/3^{v_3(C)} .
\]
These exponents are in range for large m since \(E_i\ge i\)
and \(C\le2^{n_i}\le3^i\) eventually. Equation (2) gives
\[
        |3^i X-2^H C|\le 2^{H-l+o(m)} .
\]
Writing \(y=l/(\gamma m)\), we have \(y\ge\delta\lambda t-o(1)\)
and \(H/(\gamma m)\ge(1-\lambda)t+y-o(1)\).
The center \(Y=2^H C/3^i\) tends uniformly to X, so clipping
\(H/(\gamma m)\) at b changes it by at most \(O(1/m)\).
It follows that
\[
    b\le t,\qquad h\ge (1-\lambda)t+y-o(1),\qquad
    p+h\ge t+y-o(1).                                             \tag{4}
\]
For the last inequality the cap is harmless since
\(t+y-h\le\lambda t+o(1)\le\lambda+o(1)\).
In particular \(d\ge\delta\lambda\epsilon-o(1)>0\).
Different marked runs on one row give distinct labels by
their different upper bit positions.

Extract a limiting list. Only boundedly many labels have heights
at least \(\delta\lambda\epsilon/2\), by the separation in
LONG_RUNS. For one limiting label let \(v=t-b\).
By (4) and \(h\le b\) the limiting possible v satisfy
\[
    0\le v\le
      \min\!\left(\frac{d-\delta\lambda b}{1+\delta\lambda},
            \frac{\lambda(1-\delta)b}{1-\lambda+\delta\lambda}
          \right)\le (1-\delta)d .
\]
The last bound follows by intersecting the decreasing and
increasing affine functions of b, at
\(b=(1-\lambda+\delta\lambda)d/\lambda\).
Also \(y\le d-v+o(1)\). These bounds hold for the approximating
labels with vanishing endpoint errors. Thus that label accounts
for at most \((1-\delta)d+o(1)\) of the m dates and at most
\[
     \int_0^{(1-\delta)d}(d-v)\,dv+o(1)
                       =\tfrac12(1-\delta^2)d^2+o(1)
\]
marked digits in units of \(\gamma m^2\), by Riemann summation.
Sum over the finite retained labels and use (3) and
\(\sum d_j^2\le\lambda^2\). The first \(\epsilon m\) rows cost
at most \(\epsilon+o(1)\) in the date fraction and
\(O(\epsilon^2)+o(1)\) in the digit fraction, since
\(\sum_{i<m} n_i\sim\gamma\lambda m^2/2\).
Every sequence permits this extraction, so sending \(\epsilon\)
to zero proves (1).

Finally use thresholds \(1/j\) for \(j\ge2\), choosing successive
blocks beginning sufficiently late that the bound on the fraction
of marked dates through every later cutoff is at most
\(\lambda+1/j\) at threshold \(1/j\). In each block keep the
unmarked dates for that threshold. Previously discarded dates
are still marked at the smaller threshold, proving the lower
density assertion. Neither existence of such a growing orbit
nor existence of a positive growth rate on an escape is proved.

## 3. A digit bound without any growth hypothesis

**Additional PROPOSED result using [FULL_DIGITS (3)](../grid/FULL_DIGITS.md).**
In this section suppose only that the positive odd orbit is
nonrepeating. Keep the same full bit lengths \(n_i\) and marked
digit counts \(L_i\) as above. Put \(H_i=\log_3 x_i\),
\(S_N=\sum_{i<N}H_i\) and
\[
   \beta=1-1/\gamma,\qquad
   \theta=\limsup_{N\to\infty}
        \frac{\sum_{i<N-1,\ a_i=1} H_i}{S_N}.
\]
Then
\[
 \boxed{\displaystyle
   \limsup_{N\to\infty}\frac{\sum_{i<N}L_i}{\sum_{i<N} n_i}
          \le(1-\delta^2)\beta\theta\le(1-\delta^2)\beta .}        \tag{5}
\]
This weights each date by its digit count, allowing a small set
of unusually tall states to contribute a large share of the digits.
The same bound applies to families of simple paths with
\(H_0^2=o(S_N)\), using the corresponding family limsup.
In particular it applies to complete simple laps based at a
minimum with \(\log x_0=o(N)\).

### Integrating the local count

Let \(r_i(v)\) count all runs on row i with length at least
\(v n_i\). We show for every \(0<v<1\) that
\[
      \limsup_N \frac{\sum_{i<N} H_i r_i(v)}{S_N}
                      \le 2(1-v)\beta\theta .                    \tag{6}
\]
Distinctness gives \(S_N\gg N\log N\). Fix \(1<q<K\),
\(0<\epsilon<v\) and \(\eta>0\). For every real \(M\ge M_0\)
with \(M_0\) sufficiently large, select
\(T(M)=\{i<N:M\le H_i<qM\}\). Split the dates into consecutive
intervals of length \(\lfloor KM\rfloor\) with a uniformly
random offset, truncating the first and last intervals.
Apply FULL_DIGITS (3) on each interval I with threshold v,
which is allowed because \(v n_i\ge v\log_2 x_i\).
Absorb its error by \(\eta\) times the component integral
as explained after that estimate. This gives
\[
 (1-\epsilon/v)\sum_{i\in T(M)} r_i(v)
   \le(1-v+\eta)\int_{\epsilon M}^{qM}
                         \mathbb E\sum_I n_I(u)\,du,               \tag{7}
\]
where \(n_I(u)\) counts components of \(\{H_i\ge u\}\) in I
meeting \(T(M)\).

Let \(\mathcal C_u\) be the components on the full interval
of N dates, and \(h(C)=\max_{i\in C}H_i\).
A component meeting \(T(M)\) has \(M\le h(C)\).
Every cut inside a component adds at most one to the count,
and each possible cut has probability \(1/\lfloor KM\rfloor\).
Consequently
\[
 \mathbb E\sum_I n_I(u)
       \le \sum_{C\in\mathcal C_u}1_{\{M\le h(C)\}}
                       +\frac{2}{KM}\sum_{i<N}1_{\{H_i\ge u\}} .
\]
Integrate in u over the range in (7), then in M from \(M_0\)
to infinity. The first term costs at most
\(\int_0^\infty\sum_{C\in\mathcal C_u}h(C)\,du\).
For the second, a date i contributes only for \(M\le H_i/\epsilon\),
and the u interval has length at most \(qM\), giving a total
at most \(2q S_N/(K\epsilon)\).

Write \(n(u)=|\mathcal C_u|\). Each component at height u
with maximum at least t, for \(t>u\), contains a distinct
component at height t. Thus
\[
 \begin{split}
   \int_0^\infty\sum_{C\in\mathcal C_u}h(C)\,du
       &\le \int_0^\infty
            \left(u n(u)+\int_u^\infty n(t)\,dt\right)\,du\\
       &=2\int_0^\infty u n(u)\,du
         =H_0^2+\sum_{i<N-1}(H_{i+1}^2-H_i^2)_+ .
 \end{split}
\]
The last equality counts components by their first date.
Only \(a_i=1\) gives positive rise, then
\(H_{i+1}-H_i=\beta+O(1/x_i)\).
The last display is therefore at most
\(2\beta\sum_{i<N-1,\ a_i=1}H_i+o(S_N)\),
using \(H_0^2=o(S_N)\), \(H_i/x_i=O(1)\) and \(N=o(S_N)\).

On the left of (7) the integral over M counts each row with
weight \((1-1/q)H_i\) up to a loss at most \(M_0\). The total
error is \(O_v(NM_0)=o(S_N)\). Divide by \(S_N\) and take
the limsup to obtain
\[
 (1-\epsilon/v)(1-1/q)
    \limsup_N\frac{\sum_{i<N}H_i r_i(v)}{S_N}
       \le (1-v+\eta)\left(2\beta\theta+\frac{2q}{K\epsilon}\right).
\]
Let K tend to infinity, then q to infinity, then \(\epsilon,\eta\)
to zero. This proves (6).

Finally (6) also holds with weights \(n_i\) instead of \(H_i\)
in both numerator and denominator since \(n_i=\gamma H_i+O(1)\)
and \(r_i(v)\le1/v\). On each row
\[
            L_i/n_i=\delta r_i(\delta)+\int_\delta^1 r_i(v)\,dv .
\]
Using (6) and the uniform bound \(1/\delta\) in this integral
gives (5), since
\(2\delta(1-\delta)+2\int_\delta^1(1-v)\,dv=1-\delta^2\).
