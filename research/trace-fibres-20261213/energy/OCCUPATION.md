# A variable shift length in the occupation estimate

**PROPOSED written theorem.** On N consecutive positive odd Collatz
states, or N consecutive positive shortcut states, suppose
\[
        \#\{i<N:x_i\le X\}\le C_0 X^\rho\quad(X\ge1)
\]
for fixed \(0<\rho<1\). Put
\[
 S=N^{1/\rho},\qquad L=\log S,\qquad
 \gamma=\frac{\log2}{\log(1+\rho)}>1 .
\]
Use natural logarithms. On the odd observations put
\(u_i=\{\log_2 x_i\},\ y_i=2^{u_i}\), and write \(D(v)\)
for the supremum over intervals I of the modulus of
\(N^{-1}\sum_{i:x_i\text{ odd}}1_I(u_i)e(vy_i)\), with
\(e(t)=\exp(2\pi\mathrm i t)\). For \(1\le|v|<S\),
\[
 \boxed{D(v)\ll |v|^{-1}+\exp\big(-cL (\log(S/|v|)/L)^\gamma\big).}       \tag{1}
\]
The constants may depend on \(C_0,\rho\). For \(0<\epsilon<1/4\)
take the least even r at least \(C\epsilon^{1-\gamma}\) with C
sufficiently large. For every choice of complex weights,
\[
 \boxed{\int_0^1\left|\sum_{i<N}w_i e(t x_i)\right|^r\,dt
       \ll_\epsilon S^{-1+\epsilon}
                         \left(N\sum_{i<N}|w_i|^2\right)^{r/2}.}      \tag{2}
\]
Consequently the set A of values on any \(NS^{-o(1)}\) dates
satisfies, for all sufficiently large fixed integers m,
\[
          |mA|\ge S^{1-O(m^{-1/(\gamma-1)})-o(1)} .
\]

This removes a logarithmic factor from both
[PR 232, SIMPLE (6)](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/rotation/SIMPLE.md)
and
[PR 232, RESTRICTION (1)](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/rotation/RESTRICTION.md)
in the distinct case. For all distinct paths the former gives
\(\rho=H_2(\log_3 2)\), with binary entropy in bits.
Any stronger uniform occupation theorem can be substituted for it.

## Adaptive shifts

Use SIMPLE (4) and (5), with the precise normalization by N
in RESTRICTION §1 also when the odd observations form a proper
subset. In particular some \(0<a<\rho/4\) gives
\[
                 D(v)\ll |v|^{-1}+|v|S^{-a}\qquad(|v|\ge1).
\]
At a frequency v with \(k=\log(S/|v|)>0\), take integers
\(2\le H\le Q/8\) and \(HQ\le S^{\rho/4}\), with
\(H Q\le\min(S,N)/8\). For a suitable child \(v'\) these
inputs give
\[
 \begin{split}
 D(v)^2 &\le D(v')+
       O(H^{-1}+HQ/N+H/Q+HQ e^{-\rho k}+ S^{-a}),\\
      c_0|v|Q^{-B}&\le |v'|\le 2|v|H/Q.
 \end{split}                                                       \tag{3}
\]
Here B is a fixed finite type exponent for \(\log_2 3\).
The second line is
[ROTATION (5)](https://github.com/GettysburgResearch/collatz/blob/fa63693e44312363bec66d8d3acb71dd55c68248/research/pointwise-20261212/rotation/ROTATION.md).

Write \(b=a/4\). Start with \(v_0=v\), \(k_0=k\), and while
\(|v_i|>S^b\) put
\[
 k_i=\log(S/|v_i|),\quad s_i=\min(k_i,\lambda L),\quad
 \sigma_i=\frac\rho{100}(s_i/L)^{\gamma-1},\quad
 H_i=\lfloor e^{\sigma_i s_i}\rfloor,\qquad
 Q_i=\lfloor e^{(\rho-2\sigma_i)s_i}\rfloor ,
\]
with a fixed \(0<\lambda<\min(a/4,b/(4B),1/8)\).
If \(L(k/L)^\gamma\) is bounded by a sufficiently large constant,
(1) is trivial. Otherwise \(\sigma_i s_i\) starts sufficiently
large and can only increase. In (3) all size conditions hold,
and the child obeys
\[
 \begin{split}
 D(v_i)^2&\le D(v_{i+1})+C_1 e^{-\sigma_i s_i},\\
 |v_{i+1}|&\ge S^{b/2},\qquad
 k_{i+1}\ge k_i+(\rho-4\sigma_i)s_i .
 \end{split}
\]
Before the cap, gaps increase by a factor at least
\(1+\rho/2\). The sum of the \(\sigma_i\) in this phase is bounded
independently of the initial k. Indeed, reading backwards from
the last such step bounds their sum by a convergent geometric
series of ratio \((1+\rho/2)^{1-\gamma}\).
Consequently the product of \(1-4\sigma_i/(1+\rho)\) is bounded
below by a positive constant. After reaching the cap there are
only \(O_{\lambda,\rho}(1)\) more steps. At the first stopping
date m with \(|v_m|\le S^b\) this proves
\[
     s_i\gg (1+\rho)^i k\quad(i<m),\qquad
                      L\gg(1+\rho)^m k .
\]
In particular \(\sigma_i s_i/2^i\gg L(k/L)^\gamma\) and
\(L/2^m\gg L(k/L)^\gamma\). If \(m>0\) use
\(D(v_m)\ll S^{-b/2}\) and iterate backwards with
\(x+y\le2\max(x,y)\), whose accumulated prefactor is bounded
by two. If \(m=0\) use the direct discrepancy estimate.
This proves (1). The geometric sum would fail at \(\rho=1\),
so the argument does not supply a fixed-order version of
[SHIFT_FAMILIES](SHIFT_FAMILIES.md).

## Weighted consequence

Apply RESTRICTION §§2–4 with \(\Phi(d)=d^\gamma\) using (1).
The only needed choice of r in its frequency decomposition is
\((r/2)c_1 d^\gamma\ge5d\) for
\(\epsilon/8\le d\le1/2\) and a sufficiently small fixed
\(c_1>0\). This follows with the stated r. The assignment of dates
within an octave to the next odd date is injective as an
assignment of indices, even if a state repeats. One can also
pass directly from the mask bound to any small octave
\([H,2H)\) with \(H<S/2\). The corresponding mask polynomial
in the real frequency v has period H, since the assigned
mantissas equal \(x_i/H\). Its normalized moment over \([0,H]\)
is at most twice its normalized moment over \([0,S]\), by
counting full periods. A terminal halving string leaves at most
one unassigned date per octave, absorbed by \(r\ge2/\rho\).
The octave summation uses positivity after replacing the weights
by their absolute values. This gives (2). For the sumset claim
apply Parseval and Cauchy to the m-fold convolution of the
uniform law on the chosen dates, with
\(\epsilon=C_2m^{-1/(\gamma-1)}\), choosing \(C_2\) large enough
that \(r\le2m\).

The argument is a frequency and occupation estimate. It gives
no upper bound on an individual stopping time.
