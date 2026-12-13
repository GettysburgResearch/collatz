# Uniform small intervals for the real correction, including separated lists

**Proposed written theorem.** Use the positive shortcut map
\(T(2v)=v,\ T(2v+1)=3v+2\). Throughout this file logs are natural.
Write
\[
       b(x)=\log\frac{2Tx}{3^{x\bmod2}x}
         =\begin{cases}0&x\text{ even},\\
           \log(1+1/(3x))&x\text{ odd}.\end{cases}
\]
Take \(\eta=0.08873\) with the written inputs of
[PR 237, FLOOR](https://github.com/GettysburgResearch/collatz/blob/c3f835d39544f66026c2ee5580ecc8ccd173a084/research/delayed-parity-20261212/slopes/FLOOR.md).
Alternatively one may take **any**
\(0<\eta<1-H_2(\log_3 2)=0.050044\ldots\) using just the
binomial estimate and the strict record-cone estimate of that
note. The latter uses Tao's Fourier estimate. We specify the
inputs precisely below.

## 1. Statement

Allow a set of stopping states \(\mathcal V\) with, uniformly
over all integers \(j\ge0\),
\[
     \#\{u\in\mathcal V:T^j u\le Z\}\le C Z^{1-\eta}\quad(Z\ge1).
\]
On a set of positive inputs closed under T until stopping, assign
a real value f and a label c, subject only to
\[
      f(x)=b(x)+f(Tx),\qquad c(x)=c(Tx)
                           \quad(x\notin\mathcal V).                \tag{1}
\]
In particular values and labels at the stops are unrestricted.
Take \(X,Y\ge 2\), \(P\ge1\), and assign a subset
\(A_c\subset\mathbb R\) separately to **every** label, with
distinct points at distance at least \(1/P\). The lists can be
infinite, unbounded, and chosen after seeing the data. Put
\(M=\min(X,Y)\). There is a constant K depending just on the
inputs such that
\[
 \boxed{\displaystyle
 \frac1X\#\{1\le x\le X:\operatorname{dist}(f(x),A_{c(x)})\le Y^{-1}\}
   \ll M^{-\eta}+\frac{P}{M}
                    \exp(K(\log\log(10M))^2).}                    \tag{2}
\]
Only inputs in the assigned set are counted. All constants can
depend on C and the fixed exponent and its inputs. For example,
one can prescribe a grid of spacing \(M^{-0.91}\) on a unit
interval **in each component** at the stated numerical
exponent and still obtain \(O(M^{-0.08873})\).
There is no convergence-rate requirement on X relative to Y.

Applications include the following.

* On the set of escaping inputs take
  \(f(x)=\sum_{j\ge0} b(T^j x)=-\log V(x)\)
  where \(V=x/H(x)\) and \(H\) is the corrected height.
  Use the component as the label, or any label constant along
  each forward path. The sum converges by the simple-path
  estimate in FLOOR. One can use the **same** estimate for
  V since \(V\in[c_0,1]\) for an absolute \(c_0>0\).
* Stop on first visit to any specified single target and use
  the sum up to, but excluding, the visit. The estimate is
  uniform in the target. One may instead stop a trajectory
  upon first entry into the set of all periodic points, using
  FLOOR's simultaneous injective-set bound, or into the set of
  all orbit minima by its minimum estimate. Indeed at an orbit
  minimum u every subsequent state is at least u. For periodic
  points use injectivity and invariance of the set. Use the visited
  point as the label. Inputs missing the set may be omitted.
* For \(R\ge2,\ 0<\delta\le1/2\) take one arc of length
  \(\delta\) on \(\mathbb R/\mathbb Z\) per label. Test
  \(R f(x)\bmod1\) against its arc. For every
  \(X\ge R/\delta\), the fraction passing is
  \[
       \ll (\delta/R)^\eta+
           \delta\exp(K(\log\log(10R/\delta))^2).                 \tag{3}
  \]
  Here the points are the lifts of the center divided by R.
  For \(\delta=R^{-0.09}\) this is \(O(\delta R^{o(1)})\)
  at the numerical exponent.

Compare the inverse-logarithmic small-interval bound for the
escaping correction in [PR 237, CORRECTION](https://github.com/GettysburgResearch/collatz/blob/a226900d/research/delayed-parity-20261212/bit/CORRECTION.md),
and the logarithmic Fourier bound with marks in
[PR 233, PHASE](https://github.com/GettysburgResearch/collatz/blob/52975dae/research/coordinates-20261212/section/PHASE.md).
See also [PR 230, EXACT](https://github.com/GettysburgResearch/collatz/blob/f5fd2bf1/research/ordinary-rigidity-20261212/fiber/EXACT.md)
for the Hausdorff gauge of an individual precursor set. The
quantifier in (2) is a uniform **finite input count**. It applies
even when the label densities have no given rate of convergence.

[Concentration.lean](Concentration.lean) proves the logarithmic
telescoping rule, the two inequalities at the first maximum,
a shift bound and the integer count for a single interval.
The orbit estimates, recursion and Fourier corollary are written.

## 2. Inputs

Let \(q_i(x)\) be the odd count before step i and
\(R_i(x)=2^i 3^{-q_i(x)}\), with \(q_0=0\).
We use two statements.

1. For a constant \(a>0\), which can be made arbitrarily
   small, at most \(O(Z^{1-\eta})\) starts in \([Z,2Z)\)
   satisfy \(R_i(x)\le Z^a\) for all \(1\le i\le n(Z)\),
   where \(n(Z)\ll\log(2Z)\). This follows from FLOOR (3)
   by taking a small a. One can use integer powers of two
   as Z and \(n(Z)=170\log_2 Z\) there. For the alternative
   exponent, use \(n(Z)=\log_2 Z\) and just the last date.
   The complete binary period gives a fair binomial law at
   that date, by the parity bijection. Choose a so that
   \(1-H_2((1-a)\log_3 2)>\eta\).
2. Fix any \(1/2<\beta<\log_3 2\). Write
   \(D_i(x)=\beta i-q_i(x)\). For any integer z the number
   of positive starts \(x\le X\) for which some \(t\ge0\)
   satisfies
   \[
                  T^t x=z,\qquad D_t>D_i\quad(0\le i<t)
   \]
   is \(O_\beta(X/z)\) for \(z\ge1\). This is FLOOR (4).
   The empty prefix is allowed. Every such segment has
   \(R_i/R_t\le e^{-\gamma(t-i)}\) for \(i<t\), with
   \(\gamma=\log2-\beta\log3>0\). Hence
   \[
      0\le z-x/R_t=\sum_{i<t,\ T^ix\ {\rm odd}}
                   R_{i+1}/(2R_t)\le C_\beta .                   \tag{4}
   \]
   This last estimate uses just the affine recurrence.

In particular the second input does not require equidistribution
of V or any regularity of the labels. In both inputs we can work
with integer dyadic Z throughout.

## 3. Compression on one octave

For dyadic \(Z\ge1\) let F(Z) be the supremum, over the allowed
assignments with fixed C and P, of the count of x in \([Z,2Z)\) with
\(\operatorname{dist}(f(x),A_{c(x)})\le1/Z\).
For sufficiently large Z choose the *first* \(t\le n(Z)\) with
\(R_t>Z^a\). The first input discards at most \(O(Z^{1-\eta})\)
exceptions. Put \(W=Z^{1-a}\). Since \(R_t\le2Z^a\) and
\(R_i\le Z^a\) for \(i<t\),
\[
       y=T^t x\in[W/2,2W+n(Z)],\qquad
       0\le \log(R_t y/x)\ll \log(2Z)/W .                         \tag{5}
\]
The same affine sum as in (4) bounds the additive part by t.
At fixed t the count \(q_t\) is determined, since the possible
ratios differ by factors of three in an interval of ratio two.

Account first for an earlier stop, including a stop at date zero.
If its date is \(i<t\), the value \(u=T^i x\) lies between
\(Z/R_i\) and \(2Z/R_i+O(n(Z) Z^a/R_i)\le 3Z/R_i\).
For fixed i and t, there are \(O(W^{1-\eta})\)
possible u by the hypothesis on the stops, since
\(T^{t-i}u=y\le 3W\). For each u and fixed grade at i,
(1) along the preceding
steps gives
\[
                       f(x)=\log(R_i u/x)+f(u).                  \tag{6}
\]
If there is no earlier stop, use \(i=t,\ u=y\) in (6).
In both cases \(\log(R_i u/x)\in[0,O(\log(2Z)/W)]\).
Indeed the numerator \(R_i u-x\) is at most
\(n(Z) Z^a/2\) by the affine formula. For each fixed
\(i,q_i,u\), the list is \(A_{c(u)}\), and
\(\log(R_i u/x)\) decreases with consecutive spacing at
least \(1/(2Z)\) on the octave.

We prove a slightly stronger, one-step estimate with test
radius \(B/Z\), where \(B\ge1\) and \(B/Z\le 1/W\).
For fixed \(i,q_i,u\) the possible x therefore number
\[
           O\big(B(1+P\log(2Z)/W)\big).                          \tag{7}
\]
There are \(O(\log^3(2Z))\) choices of \(i,q_i,t\).
If \(P>W\), the total count of possible u for each choice
is \(O(W)\), giving cost \(O(B P\log^4(2Z))\).
If \(P\le W\), the early stops cost
\(O(B W^{1-\eta}\log^4(2Z))\).
In the other case \(i=t\) the surviving y lie within a bounded
number of dyadic octaves of W. Their values f(y) lie within
\(O(\log(2Z)/W)\) of the same lists. Cover the enlarged
intervals by \(O(\log(2Z))\) translates of the original lists
with radius \(1/Z'\) on each such octave of size \(Z'\).
The translations preserve the separation. Thus, writing \(F_B(Z)\)
for the count supremum at radius \(B/Z\), we have
\[
 F_B(Z)\ll Z^{1-\eta}+ B\log^5(2Z)
       \left(P+W^{1-\eta}
             +\max_{W/4\le Z'\le 4W} F(Z')\right).                 \tag{8}
\]
Only the last term uses recursion, always at radius \(1/Z'\).

For \(B=1\), induction gives
\[
                    F(Z)\ll Z^{1-\eta}+P\,E(Z),\qquad
          E(Z)=\exp(K_0(\log\log(10 Z))^2).                       \tag{9}
\]
Here \(K_0\) is a sufficiently large constant. For clarity,
\((4W)^{1-\eta}\log^5(2Z)=o(Z^{1-\eta})\), and
\(\log\log(10Z)-\log\log(40W)\to-\log(1-a)>0\).
Thus \(E(4W)\log^5(2Z)=o(E(Z))\) by taking \(K_0\) large.
Beyond a fixed scale both recursive coefficients including the
implied constant in (8) can be bounded by \(1/2\). Enlarge
the inductive constant for the other terms and smaller octaves.

Put \(e=a(1-\eta)/4\), taking \(0<a<1/4\).
Substituting (9) back into (8) gives, after increasing \(K_0\)
in the definition of E if needed,
\[
                F_B(Z)\ll Z^{1-\eta}+B P\,E(Z)
                  \qquad(1\le B\le Z^e).                          \tag{10}
\]
Fixed constant factors on the right endpoint for B or in the test
radius can be allowed by a fixed finite number of translates.
The spare power \(Z^{a(1-\eta)}\) in the recursion is essential
here. Applying (9) to B separate intervals would lose that power
on the first term.

## 4. From one octave to all larger launches

For \(X\le Y\), sum (9) over octaves up to X. The number of octaves
is absorbed by increasing the constant K in (2).
For \(X\ge Y\), the same argument accounts for \(x\le Y\).
For each remaining x cut its path at the first event among
arrival at a state at most Y and a stop. If neither occurs the
whole orbit remains above Y. FLOOR (1) bounds the number of
these launches by \(O(XY^{-\eta})\). Equivalently one can prove
this from our two inputs by taking the first global record
maximum as in FLOOR §3.

Up to and including the cut, take the **first** maximum of
\(D_i=\beta i-q_i\), reached at state z. Write d for the number
of steps still to the cut and u for its state. Then
\[
 z\ge Y/2,\quad q_i(z)\ge\beta i\quad (1\le i\le d),\qquad
             |f(x)-f(z)|\ll_\beta 1/z .                           \tag{11}
\]
The first property uses the fact that one step cannot more than
halve. For the last use (4), (6) and large Y, absorbing bounded
Y in the final constant. The labels of x and z agree. For each
possible z the number of such x is \(O_\beta(X/z)\) by the
second input.

On the octave \([Z,2Z)\) of z choose \(\beta\) in advance so close
to \(\log_3 2\) that
\[
    \exp(\gamma n(Z))\le Z^{e/2}
\]
for all sufficiently large Z. If \(d\ge n(Z)\), the first input
bounds the number of possible z by \(O(Z^{1-\eta})\).
If \(d<n(Z)\) and \(u\le Y\), then
\(Z\le z\le R_d(z)u\le Z^{e/2}Y\). By (11) we can use (10)
with \(B\ll_\beta 1+Z/Y\).

It remains to handle \(d<n(Z)\) with a stop \(u>Y\), where there
is no such upper bound on Z. Discard the \(O(Z^{1-\eta})\)
exceptions of the first input. From z take the first contraction
at t as in §3 even if this runs past the stop. Indeed \(d<t\)
by (11) and the choice of \(\beta\). There are \(O(W^{1-\eta})\)
choices for u given d and t, since again
\(T^{t-d}u\le 3W\). For fixed d, grade and u, the identity
\[
       0\le R_d(z)u-z
             =\tfrac12\sum_{i<d,\ T^i z\ {\rm odd}} R_{i+1}(z)
                  \le n(Z)Z^{e/2}
\]
allows \(O(1+n(Z) Z^{e/2})\) integers z. Even after all
\(O(\log^3(2Z))\) choices of dates and grades, this costs
\(O(Z^{1-\eta})\).

Multiplying by \(O(X/Z)\) and summing the first terms over
dyadic \(Z\ge Y/4\) costs \(O(XY^{-\eta})\).
The extra terms from (10) occur only when
\(Y/4\le Z\le Y^{1/(1-e/2)}\). Their sum is
\[
       \ll \frac{XP}{Y}\sum_{Y/4\le Z\le Y^{1/(1-e/2)}} E(Z)
       \ll \frac{XP}{Y}\exp(K(\log\log(10Y))^2),
\]
where again only dyadic Z occur. This proves (2).

## 5. A Fourier consequence on arithmetic progressions

For the escaping labels let \(\sigma_c\) be the measures of
PR 237, CORRECTION, pushed to \(f=-\log V\) and divided by
\(\nu=\frac12\log(4/3)\), so the total mass is at most one.
The bound passes to their sum with separate lists and with
\(M=Y\). Indeed the finite bound gives the same upper bound
on upper logarithmic density by partial summation. Use slightly
larger open neighborhoods and the limiting measures first for
a finite number of labels, and then exhaust the labels.

With \(\widehat\sigma(t)=\int e^{2\pi i t u}\,d\sigma(u)\),
for every real \(R\ge2\) and integer \(J\ge2\),
\[
  \boxed{\displaystyle
   \sum_c\sum_{j=1}^J |\widehat\sigma_c(jR)|^2
           \ll J(JR)^{-\eta}+\exp(K'(\log\log(10JR))^2).}          \tag{12}
\]
In particular the right hand side is \(J^{o(1)}\) if
\(R=J^b\) for fixed \(b\ge1/\eta-1\).
One can also use the sum measure in place of the family,
or weight the components by arbitrary fixed complex numbers
of modulus at most one before summing them.

Indeed the Fejér kernel of order \(2J\) has nonnegative Fourier
weights of at least \(1/2\) for \(|j|\le J\). Integrate
it on differences \(R(u-v)\). On an arc of radius \(1/J\)
about an integer it is \(O(J)\). On the successive annuli
out to distance \(2^k/J\le1/2\) it is \(O(J4^{-k})\).
By (3) the mass in the corresponding neighborhoods for each
fixed v is at most
\[
      O\left((2^k/(J R))^\eta+
          (2^k/J)\exp(K'(\log\log(10JR))^2)\right).
\]
Integration in v and geometric summation give (12), including
the remaining outer annulus by its elementary kernel bound.
For complex weights take absolute values after expanding the
kernel integral.

These bounds control a distribution over starts. They do not
prove that the escaping mass is zero.
