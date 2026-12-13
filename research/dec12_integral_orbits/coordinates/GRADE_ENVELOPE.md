# Recovering fluctuations of the grade minima from counting

**Proposed written theorem.** Suppose an escaping component has
positive lower exponential growth of its grade minima. Keep the
unit convention and notation of [RIVAL_WINDOWS](RIVAL_WINDOWS.md),
and put
\[
 \begin{gathered}
 \gamma=\log_2 3,\qquad \kappa=2-\gamma,\qquad
 D_j=\log_2(M_j/M_0)=\gamma j-G_j,\qquad
 \delta=\liminf_{j\to\infty}D_j/j>0,\qquad b=\gamma-\delta,\\
 f(a)=a\log_2 a-(a-1)\log_2(a-1)-\gamma,\qquad
 2^{b s_b}=3(2^{s_b}-1),\qquad
 0<s_b<1,\qquad \mu_b=(1-2^{-s_b})^{-1}.
 \end{gathered}
\]
[LADDER §4](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf15543c05146dcfd4d0561eea82cfcb07b/research/ordinary-rigidity-20261212/noether/LADDER.md)
identifies the upper counting exponent \(s_b\) at fixed grade
and for their nonnegative union. Here is a formula at **each
scale** of that union, including scales much sparser than the
upper exponent predicts. The formula also detects the exact
scales of maximal exponential growth for a single grade.

For \(L>0\) put \(X=M_0 2^L\). Define for \(n\ge1\)
\[
   \Phi_n(R)=
   \begin{cases}
       0 & R\le0,\\
       R & 0<R\le\kappa n,\\
       n f(\gamma+R/n)& R\ge\kappa n ,
   \end{cases}
   \qquad E(L)=\max_{j\ge1}\Phi_j(L-D_j).
\]
Either formula at the junction gives \(\kappa n\). Each
\(\Phi_n\) is nondecreasing and 1-Lipschitz in R. At fixed
\(R>0\) it is nondecreasing in n, since
\(f(a)-(a-\gamma)f'(a)\) vanishes at two and is increasing for
\(a\ge2\). Write \(C_+(L)\) for the count in
\(X/2<H(z)\le X\) over **all grades at least zero**.
Then
\[
               \boxed{\log_2 C_+(L)=E(L)+o(L).}                  \tag{1}
\]
The same formula holds for the count through \(H(z)\le X\)
and the count through \(z\le X\).

Let \(N_d\) count grade-zero z with \(H(z)=2^d M_0\).
If
\[
      \max_{0\le i\le j}(D_i-D_j)=o(j),                          \tag{2}
\]
then also
\[
                    \log_2 N_d=E(d)+o(d) .                      \tag{3}
\]
Thus it suffices that the grade minima have no drops by a
factor exponential in the later grade. No limiting slope
is required. Formula (3) holds **unconditionally for all
admitted formal references** in RIVAL_WINDOWS §6, with \(G_j\)
their initial costs and \(N_d\) the number of first meetings.

Even without (2), for **every** sequence of integers
\(d\to\infty\), with \(m(d)=\lfloor d/(\mu_b-b)\rfloor\),
\[
 \boxed{\quad
   \frac{\log_2 N_d}{d}\longrightarrow s_b
    \quad\Longleftrightarrow\quad
   \frac{D_{m(d)}}{m(d)}\longrightarrow\delta .
   \quad}                                                       \tag{4}
\]
The same holds for \(C_+(d)\) and for the cumulative counts
at grade zero or grades at least zero, with either height
convention. In particular the counting exponent exists as a
limit if and only if the growth rate of the minima exists as
a limit. The claim applies at any fixed choice of the initial
grade. These results use the written entropy inputs of
RIVAL_WINDOWS. They do not establish positive growth or even
existence of such a component.

## 1. Upper bound

Fix \(b<B<\gamma\). Count all z at grades \(k\ge0\) with
\(H(z)\le X\), cutting each orbit at any date n maximizing
\(T_n-Bn\) as in RIVAL_WINDOWS §2. The date exists because
\[
           T_n-\gamma n
             =\log_2(H(z)/H(S^n z))\le L-D_{k+n} .
\]
Put \(j=k+n\). Since \(T_n\ge Bn\) at the cut and
\(D_j\ge(\delta/2)j-O(1)\), taking \(B>\gamma-\delta/4\)
gives \(j\le4L/\delta+O(1)\). The implied constant is
independent of B in this range. The triples of initial grade,
cut date and total cost thus have polynomially many choices.
There are only \(O(L+1)\) possible initial heights for each
grade because they lie on a dyadic progression. This fixes
the terminal height at a given triple. By RIVAL_WINDOWS (5)
there are \(O_B(1)\) possible terminal integers.

Fix one of the resulting data sets. If \(n=o(L)\) along
a subsequence, the number of possible inverse words is
\(2^{o(L)}\) by the composition bound and \(T_n=O(L)\).
Otherwise pass to a subsequence where
\(n/L\) has a positive limit and \(T_n/n\to a\ge B\).
The estimate RIVAL_WINDOWS (6) gives
\[
               \log_2\#\text{words}
              \le s(T_n-\beta n)+o(L),                          \tag{5}
\]
where we may use any supporting line \(s(u-\beta)\) to f
at a point \(u_0\ge2\) with \(\beta\le B\).
If \(a\ge\mu_B=(1-2^{-s_B})^{-1}\), take the tangent at a.
Then (5) is at most
\[
    \Phi_n(T_n-\gamma n)+o(L)
                    \le \Phi_j(L-D_j)+o(L).
\]
If \(a<\mu_B\), take the tangent at \(\mu_B\). Since
\(s_B\le1\), (5) is at most
\((\mu_B-B)n+o(L)\) and more precisely
\[
       \Phi_n(T_n-\gamma n) + O(\epsilon_B n) +o(L),
\]
where \(\epsilon_B\to0\) as \(B\uparrow\gamma\). Indeed
\(s_B(u-B)\) and the continuous function
\(\Phi_1(u-\gamma)\) differ uniformly by \(o(1)\) on
\([B,\mu_B]\). Its endpoints tend to \(\gamma\) and two,
and both limiting functions equal \(u-\gamma\) on
\([\gamma,2]\).
Thus the bound is \(E(L)+O_\delta(\epsilon_B L)+o(L)\).
Apply this subsequence argument to the largest data set,
sum over the polynomially many choices and let B increase
to \(\gamma\). This proves the upper bound in (1).

For a fixed admitted formal reference and excess d, the same
argument works with \(k=0,\ L=d\), using
\(T_n-\gamma n\le d-D_n\) and the finite-realization
interpretation of RIVAL_WINDOWS §6. This gives the upper
bound in (3) there.

## 2. Lower bound, including late minima

Take a maximizing j and put \(R=L-D_j\). Necessarily j and R
are both comparable to L. Indeed \(D_i\le(\gamma-1)i\)
so the term at \(i=\lfloor L/2\rfloor\) is at least
\(\kappa i\). We have \(\Phi_j(R)\le R\) for \(R>0\),
and \(D_j\ge(\delta/2)j-O(1)\). Finally \(j=o(L)\)
would imply \(\Phi_j(R)=o(L)\) by logarithmic growth of f.

If \(R\ge\kappa j\), set \(n=j\). Otherwise take
\(n=\lfloor R/\kappa\rfloor\). In both cases
\(n\asymp L,\ 1\le n\le j\). At a minimizer y at grade j,
use inverse lists of n odd steps and cost
\[
                  T=\lfloor R+\gamma n\rfloor .
\]
All their unit sources z have grade \(j-n\ge0\) and
\(X/2< H(z)=2^{T-\gamma n}M_j\le X\). Along any subsequence
with \(T/n\to a\), one has \(2\le a<\infty\). By
[PR 231, MULTIPLICITY](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/MULTIPLICITY.md)
there are at least \(2^{nf(a)-o(L)}\) distinct such sources.
Indeed, for fixed \(a'<a\) sufficiently close, first take
the floor-cost result at \(a'\) on \(n-2\) gaps, then
complete the last two with linear slack as in RIVAL_WINDOWS §4.
Let \(a'\uparrow a\).

When \(n=j\) this lower exponent is \(E(L)+o(L)\).
When \(n<j\) one has \(a=2\), so it is again
\(\kappa n+o(L)=R+o(L)=E(L)+o(L)\).
In the latter case the source can have positive grade.
This explains why the linear part of \(\Phi_j\) is attainable
without requiring the inverse lower bound below cost two.
The cumulative claim follows, also for the ordinary height
by \(z\le H(z)\le C z\) and the 1-Lipschitz bound for E.

## 3. One grade when the minima have no large drops

Take integral \(L=d\). In the first case \(R\ge\kappa j\)
the construction already has grade zero. The chosen T equals
\(d+G_j\), so the achieved height is exactly \(2^d M_0\).
In the second case let i be the first index with
\[
                 d-D_i\le\kappa i .
\]
It occurs by j, and the bounded increments of \(D_i\) give
\(d-D_i=\kappa i+O(1)\). Also \(i\ge d\) because
\(D_i+\kappa i=2i-G_i\le i\).
By (2),
\[
                 \kappa i=d-D_i+O(1)\ge d-D_j-o(d).
\]
Take a minimizer at i and i inverse steps of total \(d+G_i\).
The slope tends to two and the achieved lower exponent is
\(\kappa i-o(d)\ge E(d)-o(d)\), proving (3).

For formal references the interval bound in
[COMPETITORS §1](../ladder/COMPETITORS.md) gives
\(D_i-D_j\le3\) for \(i\le j\). In place of minimizers
use the actual endpoint of a finite realization of the
reference and forbid its last gap at the first inverse step,
as in RIVAL_WINDOWS §6. This fixed-size reservation does
not change the lower exponent, by the same two-gap completion.
The argument gives (3) for these references as claimed.

## 4. Localization at scales attaining the upper rate

Define a continuous function on \([0,\infty)\) by
\[
 \psi(t)=
 \begin{cases}
 0 & t=0,\\
 t f(b+1/t) & 0<t\le1/(\kappa+\delta),\\
 \max(0,1-\delta t) & t\ge1/(\kappa+\delta).
 \end{cases}
\]
It has a unique maximum \(s_b\) at \(t_*=1/(\mu_b-b)\).
Indeed on the curved part, with \(a=b+1/t\), its derivative
is \(f(a)-(a-b)f'(a)\), vanishing at \(\mu_b\). Its
second derivative is \(f''(a)/t^3<0\) there. The remaining
positive part decreases strictly, since \(\delta>0\).

For all \(j=O(d)\), \(D_j\ge\delta j-o(d)\) uniformly, hence
\[
              \Phi_j(d-D_j)\le d\,\psi(j/d)+o(d).
\]
If any of the upper rates in (4) is attained along the
chosen d, a maximizing j for \(E(d)\) therefore obeys
\(j/d\to t_*\). Necessarily \(D_j=\delta j+o(d)\), since
a larger value by any fixed positive multiple of d strictly
lowers the rate in a neighborhood of \(t_*\).
The bounded increments of \(D_j\) give
\(D_{m(d)}/m(d)\to\delta\). Conversely this last limit
allows the inverse construction at \(j=m(d)\) with n equal
to j and cost \(d+G_j\), whose ratio to j tends to
\(\mu_b>2\). This already attains exponent \(s_b\) at
grade zero and height \(2^dM_0\), proving (4).

There is no change for cumulative counts, since replacing d
by \(d+O(1)\) leaves both \(E(d)\) and \(D_{m(d)}\)
unchanged to \(O(1)\). If the counting exponent exists
it equals \(s_b\) by RIVAL_WINDOWS. Every sufficiently large
index lies within bounded distance of some \(m(d)\).
Consequently the exponent exists only if \(D_j/j\to\delta\).
The converse follows from (4), using rounding for cumulative
counts and the lower construction at \(j=\lfloor t_*L\rfloor\)
for real shell parameters L.
