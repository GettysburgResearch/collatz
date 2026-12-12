# Weighting repeated letters in the fourfold range test

**Proposed written theorem with two kernel-checked ingredients.** Keep
the physical hypothesis and rotation energy \(E(P)\) of
[SPREAD](../arithmetic/SPREAD.md). Use a longer range of shifts
and fewer multipliers. With \(\gamma=\log_2 3\) and
\(r_j=3^j/2^{\lfloor j\gamma\rfloor}\), let
\[
 T=\lfloor P^{0.718}\rfloor,\qquad \delta=P^{-0.718},\qquad
 K_0=\lfloor P^{1.564}\rfloor,\qquad
 M_*(P)=\max_{v\in\mathbb R}
 \#\{1\le j\le T,\ 1\le k\le K_0: |k r_j-v|\le\delta\}.
\]
Here P tends to infinity through positive integers. Suppose there
are P consecutive positive odd Collatz states, counted with
multiplicity, all at least \(P^3\) and all but \(o(P)\) at most
\((4+o(1))P^3\). Then eventually
\[
                     \boxed{ E(P) M_*(P)\ge P^{2.172}. }             \tag{1}
\]
In particular the required exponent of the product is larger than
in SPREAD, with different parameters in the multiplicity. As there,
one can test a sequence of cycles of growing **actual** minimum s by
taking \(P=\lfloor s^{1/3}\rfloor\) and a window of P odd steps
obtained by cyclic averaging, whenever only a vanishing fraction of
their odd states exceed \((4+o(1))s\).

The change comes from a weighted test for **one pair** of words. It
has uniformly small squared norm at the sampling scale even if the
neighborhoods of many symbolic differences overlap. Truncation at
a high number of letter agreements controls the zero frequency. No
equidistribution of actual parity words is required.

## A comparison for arbitrary word distributions

Let \(X,Y\) be independent with the same arbitrary distribution on
words in a product of alphabets of sizes \(a_i\in\{2,3\}\). Allow
different real parameters \(v_i\ge1\) for each letter. Set
\[
  w(X,Y)=\prod_i v_i^{[X_i=Y_i]},\qquad
  L=\prod_i (v_i+a_i-1)/a_i .
\]
Then \(\mathbb E w/L\) is nondecreasing in each \(v_i\), and is
at least one. Indeed, the normalized kernel at i is
\[
 1+\frac{v_i-1}{v_i+a_i-1}\left(a_i [X_i=Y_i]-1\right).
\]
The contrast in parentheses is positive semidefinite, being the
inner product of centered coordinate vectors scaled by
\(\sqrt{a_i}\). Products of these kernels are inner products of
tensor products. Expanding the product of the displayed expressions
therefore gives a polynomial in the increasing fractions, all of
whose coefficients are nonnegative squared norms.

For the finite version [Direct63Tilt.lean](Direct63Tilt.lean)
proves the positive semidefinite order for arbitrary lists of binary
and ternary letter functions, allowing arbitrary repeated words and
integer row weights. A factor with cleared denominator u is
\(u+v(a_i[X_i=Y_i]-1)\) in that file, so its v/u is the fraction
in the display. The theorem `Direct63.Tilt.monotone` allows any
coordinatewise increases of nonnegative rational fractions.
The elementary continuity extension and the application to
probabilities here are written.

Use common values \(v_2,v_3>1\) within each alphabet size. For
\(a=2,3\) write \(n_a\) for the number of letters of size a and
\(Z_a\) for the number where the pair agrees. Define
\[
                         p_a=v_a/(v_a+a-1).
\]
Under probability reweighted by w, the event
\(Z_a<p_a n_a-n_a^{2/3}\) has probability \(o(1)\) as
\(n_a\to\infty\), uniformly over the original distribution. In
fact, replace \(v_a\) by \(v_a e^{-t}\ge1\). Monotonicity gives
\[
 \frac{\mathbb E[w e^{-tZ_a}]}{\mathbb E w}
                  \le (1-p_a+p_a e^{-t})^{n_a}.
\]
Since \(\log(1-p+p e^{-t})\le-pt+t^2/2\) for \(t\ge0\), multiply
by \(\exp(t(p_a n_a-n_a^{2/3}))\) and take
\(t=n_a^{-1/3}\) for large \(n_a\). The probability is at most
\(\exp(-n_a^{1/3}/2)\).

Encode a difference d by recording a common zero symbol on equal
letters and the ordered pair on distinct letters. Write \(w_d\)
for its weight w. Keep the set D of differences satisfying both
lower cutoffs on \(Z_a\). With both \(n_a\to\infty\), this gives
\[
 \begin{split}
 \mathbb E\left[w(X,Y)[d(X,Y)\in D]\right]&\ge(1-o(1))L,\\
 \sum_{d\in D} w_d &\le
       L\prod_{a=2,3} a^{(2-p_a)n_a+n_a^{2/3}},\\
 \sum_{d\in D} w_d^2 &\le
       L^2\prod_{a=2,3}
        \left(\frac{v_a^2+a(a-1)}{((v_a+a-1)/a)^2}\right)^{n_a}.
 \end{split}                                                       \tag{2}
\]
For the middle inequality multiply the summands by
\(\prod a^{Z_a-p_a n_a+n_a^{2/3}}\ge1\), then drop the restriction
to D. Each modified local sum is \(av_a+a(a-1)\) before the
common scalar. The last inequality just drops the restriction.

## Constants and folded launches

Put
\[
 q=\lfloor2.282\log_3 P\rfloor,\quad Q=3^q,\quad
 K=\lfloor Q/(4096T)\rfloor,\quad
 v_2=5/2,\quad v_3=43/10 .
\]
Use the fixed launch set I and \(F(z)=\sum_{i\in I}e(z Z_i)\)
of SPREAD, with \(e(z)=\exp(2\pi i z)\). For clarity, the
following facts come from its folded-launch argument.

* Fold each odd state \(x_i\) to \(Z_i=2^{g_i}x_i\in[4P^3,8P^3)\).
  For the odd departure \(2^{a_i}x_{i+1}=3x_i+1\), put
  \(b_i=a_i+g_i-g_{i+1}\). Thus
  \(2^{b_i}Z_{i+1}=3Z_i+2^{g_i}\), with \(b_i=1,2\).
  Write \(u_{ij}=\sum_{i\le t<i+j} b_t-\lfloor j\gamma\rfloor\).
  Then \(|2^{u_{ij}}Z_{i+j}-r_j Z_i|\le64j\) and
  \(u_{ij}\in\{0,1,2\}\).
* Choose \(\gg P\) unmarked integers \(i\in[P/4,P/2]\) with the
  same \(u_{0i}\) for I. A mark means \(x_i\ge4P^3\), and there
  are \(o(P)\) marks. One has \(Z_i=A r_i+O(64P)\) on I with
  \(A\ge P^3\). Every quadruple with pair sums of Z within T is
  therefore counted in
  \[
     E(P)=\#\{0\le i,j,k,l<P:\ |r_i+r_j-r_k-r_l|\le10000/P^2\}.
  \]
* For each \(1\le j\le T\), the q dates preceding \(i+j\) have,
  on a class \(I_j\subset I\) of size \(P^{1-o(1)}\), common
  windings, marked positions, grades at the marks, and a common
  \(u_{ij}\). The endpoints are unmarked. This follows from
  the calendar and grade counts of SPREAD. Those counts need only
  \(T=o(P)\) and \(q\asymp\log P\), and are uniform in j.
  The unmarked tags are \(2+2w\) for bits w. At a winding one
  with both dates unmarked, the transition allows only
  \(00,01,11\). Join these disjoint pairs into ternary letters
  and leave the remaining bits as binary letters. Their counts are
  \[
                  n_2=(2\gamma-3)q+o(q),\qquad
                  n_3=(2-\gamma)q+o(q).
  \]

For two launches in this class, the difference d of their words
fixes the tag differences on the q dates. Iterating the recurrence
shows that d determines the residue \(R_d\) modulo Q of
\(2^{u_{ij}}(Z_{i+j}-Z_{i'+j})\). Indeed the common q-step
left multiplier is a power of two, the initial state difference
is multiplied by Q, and any dyadic denominators are invertible
modulo Q. Therefore
\[
         \left\|\frac{r_j(Z_i-Z_{i'})-R_d}{Q}\right\|_{\mathbb R/\mathbb Z}
                         \le128T/Q.                                \tag{3}
\]
Ignore unrealized symbols when forming the test below.

Let \(\theta_2=2\gamma-3,\ \theta_3=2-\gamma\). By (2),
the sums of \(w_d/L\) and its square are bounded above by
\(Q^{\psi+o(1)}\) and \(Q^{\rho+o(1)}\), respectively, where
\[
 \begin{split}
 \psi &=\sum_{a=2,3}\theta_a(2-p_a)\log_3 a <0.685,\\
 \rho &=\theta_2\log_3(132/49)+
          \theta_3\log_3(2449/441)<0.801 .
 \end{split}
\]
Here \(p_2=5/7,p_3=43/63\). The Lean theorem `margin` checks
the cleared bounds via \(1.58496<\gamma<1.58497\) and upper
binary logarithms \(1.4297,2.4734\) for the two rational numbers.
It also checks
\[
                   2.282\psi<1.564,\qquad 2.282\rho<1.828.         \tag{4}
\]
To replay, run `lean -DwarningAsError=true Direct63Tilt.lean` with
Lean 4.36.0. The printed axiom list of `monotone` consists of
`propext`, `Classical.choice` and `Quot.sound`. The list of
`margin` is empty.

## A positive test built by taking a maximum

On the circle with probability length measure define the nonnegative
function
\[
 h_j(z)=\max\big(\{0\}\cup
   \{w_d/L:d\in D,\ \|z-R_d/Q\|_{\mathbb R/\mathbb Z}\le1/K\}\big).
\]
This maximum only uses realized differences of the class. It gives
the required weight at each nearby point. Bounding the maximum and
its square by sums gives, without assumptions about overlaps,
\[
           \int h_j\le 2Q^{\psi+o(1)}/K,\qquad
           \int h_j^2\le 2Q^{\rho+o(1)}/K.                          \tag{5}
\]
In particular the first bound tends to zero by a fixed power of P.
The second would require accounting for all cross terms if the
definition used the sum of weights on overlapping neighborhoods.

Convolve \(h_j\) with the positive Fejér kernel
\(K^{-1}|\sum_{0\le n<K}e(nz)|^2\) and denote the coefficients of
the result by
\[
          V_j(k)=(1-|k|/K)_+\int h_j(z)e(-kz)\,dz.
\]
On (3) this convolution is \(\gg w_d/L\) for \(d\in D\), by
integrating over \(|z|\le1/(4K)\) in the kernel variable. The
kernel is \(\gg K\) there by the geometric sum, and
\(128T/Q\le1/(32K)\). Sum the convolution over **all ordered
pairs in I** at the arguments \(r_j(Z_i-Z_{i'})/Q\). Nonnegativity
allows us to retain only the pairs in \(I_j\) with \(d\in D\)
for a lower bound. The first line of (2) with the uniform law
on launch indices in \(I_j\) gives \(\gg P^{2-o(1)}\). The
zero Fourier term \(|I|^2\int h_j\) is negligible by (4) and (5).
Consequently
\[
 \sum_{1\le k\le K}|F(k r_j/Q)|^2 |V_j(k)|\gg P^{2-o(1)},\qquad
 \sum_{1\le k\le K}|V_j(k)|^2\le 2Q^{\rho+o(1)}/K.                 \tag{6}
\]
The second inequality follows from Bessel's inequality and (5).
Cauchy gives \(\sum_{1\le k\le K}|F(k r_j/Q)|^4
\gg K P^{4-o(1)}Q^{-\rho}\).

The sampling inequality (9) of SPREAD has exactly the same proof
with the present parameters. The intervals of radius \(P^{-3}\)
around \(k r_j/Q\) have multiplicity at most \(M_*\) since
\(Q/P^3\le\delta\). The frequencies lie within \(1/T\) of zero,
and the same near quadruples are bounded by \(E(P)\). Summing the
row lower bounds and using that inequality gives
\[
     T K P^{4-o(1)}Q^{-\rho}\ll M_* E(P)P^3/T .
\]
Now \(TK\asymp Q\) and \(TQ\asymp P^3\). Equation (4) proves (1).

## A weighted obstruction still to overcome

For this paragraph define \(N_*(v)\) by counting pairs \((j,k)\)
as in \(M_*\) within \(2\delta\) of v. The same proof gives
\[
   E(P)\,
   \frac{\sum_{j,k}N_*(k r_j)|V_j(k)|^2}{TQ^\rho/K}
               \ge P^{4-2.282\rho-o(1)},                            \tag{7}
\]
where \(1\le j\le T,1\le k\le K\). Indeed the sampling inequality
with weights \(1/N_*(k r_j)\) has multiplicity factor at most
one. Every sample interval covering a point counts all the other
covering samples in its own denominator. Sum the first inequality
of (6) over j and apply Cauchy with these weights, giving (7).
Here the zero frequency has already been removed.

Neither (1) nor (7) bounds the rotation counts from above. The
analytic steps, limiting arguments and application to physical
trajectories are written mathematics. This test does not yet
exclude the indicated windows, or show descent from every start.
