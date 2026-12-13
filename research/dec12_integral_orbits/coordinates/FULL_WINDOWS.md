# Full interval counts and fast states in an escaping component

**Proposed written theorem.** Use the escaping grade, height H,
minimum \(M_i\), gaps, costs \(T_k\), correction \(A=H-x\)
and notation of [RIVAL_WINDOWS](RIVAL_WINDOWS.md). Put
\[
 \gamma=\log_2 3,\qquad \kappa=2-\gamma,\qquad
 \delta=\liminf_{i\to\infty}i^{-1}\log_2 M_i=\gamma-b.
\]
Here we study the part of the interval problem **below**
\(r_2=\kappa/(\kappa+\delta)\).

Fix \(0<r\le1\). Call the upper interval count full at r if
along some integers \(d\to\infty\) there are
\(2^{rd-o(d)}\) distinct grade-zero z with
\[
                  H(z)=2^dM_0,\qquad A(z)\le 2^{rd+o(d)}.         \tag{1}
\]
One may require \(A(z)=2^{rd+o(d)}\) as well, by the trivial
integer count at smaller exponents. Thus fullness means exponent r
in the shrinking-annulus sense of RIVAL_WINDOWS (2).

## Criterion

For \(0<r\le1\) put \(\alpha=\kappa(1-r)/r\). Then
\[
 \boxed{\quad
   \text{Full at r}\quad\Longleftrightarrow\quad
   \begin{array}{l}
     \text{there are grades }i\to\infty\text{ and members }y_i\\
     \text{at grade i with } H(y_i)=2^{\alpha i+o(i)},\
                                  A(y_i)=2^{o(i)} .
   \end{array}\quad}                                             \tag{2}
\]
The forward implication uses only parity coding, the integer
lattice and the affine branch equations. The reverse implication
uses the uniform inverse lower bound in RIVAL_WINDOWS §4 from
[PR 231, MULTIPLICITY](https://github.com/GettysburgResearch/collatz/blob/a73ba2968d8a53010349ba275ee7034a74fad55d/research/ordinary-descent-20261212/trit/MULTIPLICITY.md).
No growth regularity of the component is assumed.
Fullness requires \(\alpha\ge\delta\). At \(\alpha=\delta\)
the grade minima along a subsequence work by RIVAL_WINDOWS §5.

### From a single state to many points

At \(y_i\) take inverse lists of i odd steps with total cost
\(2i\) and \(|T_j-2j|\le C_\epsilon\) throughout. These give
at least \(2^{(\kappa-\epsilon)i}\) distinct unit sources z.
They all have the same height
\(H(z)=2^{\kappa i}H(y_i)=2^dM_0\) at grade zero, hence
\(d=(\kappa+\alpha)i+o(i)\). The identity
\[
          A(z)=\tfrac13\sum_{j<i}2^{T_j-\gamma j}
                            +2^{T_i-\gamma i}A(y_i)               \tag{3}
\]
gives \(A(z)=2^{\kappa i+o(i)}\) for fixed \(\epsilon\).
Take \(\epsilon\downarrow0\) along a sufficiently slow diagonal
to get (1).

### From many points to a single state

Start with a set of at least \(2^{p d-o(d)}\) states in one grade
at one height h, all with correction at most \(2^{p d+o(d)}\),
for a fixed \(p>0\). Both the grade and h may depend on d.
Set \(n=\lfloor pd/3\rfloor\). We prove that after n odd steps
there is a new such set with
\[
 \begin{split}
    p'&=(1-\kappa/3)p,\\
    \log_2 h'&=\log_2 h-\kappa n+o(d).                            \tag{4}
 \end{split}
\]

Indeed the initial states lie in a real interval of length
\(2^{pd+o(d)}\). For the shortcut map
\(T(2v)=v,\ T(2v+1)=3v+2\), each parity word of length
\(m=\lfloor 5pd/6\rfloor\) fixes one residue modulo \(2^m\),
by the familiar bit lifting. At most \(2^{pd-m+o(d)}\) states
have that word. Fix \(\epsilon>0\) small. The number of words
with any prefix containing a number of ones differing from
half its length by more than \(\epsilon d\) is at most
\(2^{m-c_\epsilon d}\), by the binomial bound and a union
bound over the prefixes. Here \(c_\epsilon>0\) can depend on p.
Discard these exceptional states. Since \(m/2>n\) with linear
slack, the remaining states have at least \(n+1\) odd
departures before date m. The j-th gap sum \(T_j\) is the
position of the \((j+1)\)-st one counting positions from zero.
It follows, taking \(\epsilon\) to zero slowly, that
\[
           |T_j-2j|=o(d)\quad (0\le j\le n)
\]
uniformly on a set of at least \(2^{pd-o(d)}\) starts.

Pigeonhole the integer \(T_n\), losing only a polynomial
factor. The new height \(h'=3^n2^{-T_n}h\) has the claimed
value. By (3), all new corrections are at most
\(2^{pd-\kappa n+o(d)}\). To see that many states remain
**distinct**, fix one terminal y. Every possible starting
integer x under consideration satisfies
\[
             0<2^{T_n-\gamma n}y-x
                       =\tfrac13\sum_{j<n}2^{T_j-\gamma j}
                       \le 2^{\kappa n+o(d)}.
\]
Thus each y accounts for at most \(2^{\kappa n+o(d)}\) starts,
proving (4).

Starting at (1), iterate (4) any fixed l times, putting
\(p_l=r(1-\kappa/3)^l\). The resulting states have grade
\((r-p_l)d/\kappa+o(d)\), log height
\((1-r+p_l)d+o(d)\) and corrections bounded by
\(2^{p_l d+o(d)}\). Choose one such state. Now take
\(l\to\infty\) diagonally, choosing d sufficiently large at
each stage, to obtain (2).

## Saturation forced by a faster escaping ray

For any component state put
\[
           W(x)=\frac{H(x)}{A(x)}
            =\frac3{\sum_{k\ge0}1/H(S^k x)} .
\]
This is proportional to the reciprocal distance to the limiting
endpoint in
[PR 235, COMPONENT](https://github.com/GettysburgResearch/collatz/blob/0d1e6079cc6b1f26e60fcf65512e3a5a75982846/research/orbit-arithmetic-20261212/law/COMPONENT.md).
The height recurrence gives
\[
          \frac{W(Sx)}{W(x)}
                   =\frac1{1-1/(3A(x))}\in(1,3/2].               \tag{5}
\]
For one fixed ray \(x_i=S^i x_0\) at increasing grades put
\[
    \lambda=\limsup_i i^{-1}\log_2 W(x_i),\qquad
    \alpha_-=\liminf_i i^{-1}\log_2 H(x_i),\qquad
    \alpha_+=\limsup_i i^{-1}\log_2 H(x_i).
\]
These rates are independent of the chosen member of the
component because all rays eventually agree after grading.
With \(c=\gamma-1\), one has
\[
        0\le\delta\le\alpha_-\le\lambda\le\alpha_+\le c .
\]
In fact \(\liminf i^{-1}\log_2 W(x_i)=\alpha_-\).
For \(\alpha_->0\) this follows by bounding the tail in W by
a geometric series at any rate strictly below \(\alpha_-\).
For \(\alpha_-=0\) use \(1<W\le H\).

**Every slope \(\delta\le\alpha\le\lambda\) occurs in (2)**.
Take \(\delta<\alpha<\lambda\). Start at a grade minimum
at an arbitrarily large grade j where
\(W\le M_j<2^{\alpha j}\). Its forward trajectory eventually
meets the fixed ray and exceeds \(2^{\alpha i}\) at some
later grade i. At the step crossing this moving bound from
below, the departing state y at grade t satisfies
\[
       2^{\alpha(t+1)}/(3/2)< W(y)\le 2^{\alpha t},\qquad
       A(y)\le \big[3(1-2^{-\alpha})\big]^{-1}
\]
by (5), taking the first strict exceedance. This provides the
states in (2). The endpoint \(\lambda\) follows by a diagonal
limit if larger than \(\delta\), and \(\delta\) was handled
above. In particular a ray of regular exponential rate
\(\alpha>\delta\) forces **all** exponents r from
\(\kappa/(\kappa+\alpha)\) to \(r_2\) to be full.

The following bound can help even for an oscillating ray.
When \(\lambda>0\),
\[
           \alpha_+\ \le\
                  \alpha_- + c(1-\alpha_-/\lambda).               \tag{6}
\]
To check it, take a subsequence of i along which
\(\log_2 H(x_i)/i\to\alpha_+\) and
\(\log_2 W(x_i)/i\to p\in[\alpha_-,\lambda]\).
If \(p=\alpha_+\) the assertion follows immediately.
Otherwise fix \(0<e<\alpha_+-p\) and take
\(t=i-\lfloor(\alpha_+-p-e)i/c\rfloor\). As H can increase
by at most a factor \(3/2\) per step,
\(H(x_j)\ge2^{(p+e-o(1))i}\) for \(t\le j\le i\).
Throughout this interval \(W(x_j)\le2^{(p+o(1))i}\), so (5)
shows that \(\log_2 W\) increases in total by \(o(1)\).
Consequently
\(p\le\lambda(1-(\alpha_+-p-e)/c)\).
Let e decrease to zero and use \(p\ge\alpha_-\), proving (6).
For example if \(\lambda=\delta>0\), the actual ray must have
a regular exponential rate \(\delta\).

## A dichotomy for two explicit periodic references

For the all-one and alternating references of RIVAL_WINDOWS §6
the same criterion has a concrete interpretation without an
escaping component. In each case count formal competitors of
excess d whose \(A_0\le2^{rd+o(d)}\), with fullness meaning
\(2^{rd-o(d)}\) of them along a sequence of d.

Use the map on positive odd integers
\[
                   R(u)=\frac{3u-1}{2^{v_2(3u-1)}} .
\]
The references are realized on negative integers by the fixed
point \(-1\) and the cycle \(-5,-7\), respectively. Their
absolute values form cycles \(\mathcal C=\{1\}\) and
\(\mathcal C=\{5,7\}\) of R. In the chosen basin write
\(q(u)\) for the number of iterations to first reach
\(\mathcal C\). Use \(b=1\) or \(3/2\), respectively, and
\(\delta=\gamma-b>0\).

For either reference the following are equivalent.

* The interval count is full for **some** \(0<r<r_2\).
* The interval count is full for **every** \(0<r<r_2\).
* The ratios \(q(u)/\log_2(2u)\) in this basin are unbounded.

To verify this, grade i simply specifies the time relative
to the reference cycle. A positive odd u is available at
grade i if \(R^q u=B_{i+q}\) for some q, where \(B_i\)
is the positive cycle in its specified phase. Then the first
such q is the entrance time to the cycle, since meeting in
the wrong phase can never be corrected. Define
\[
       j_i=T_q(u)-(G_{i+q}-G_i),\qquad
       H_i^*(u)=2^{j_i+\gamma i-G_i},\qquad A_i^*(u)=u.
\]
Here \(T_q(u)\) uses the R gaps. At grade zero the starts
outside the cycle correspond exactly to the formal competitors,
with d equal to \(j_0\). Indeed a finite inverse list is
integral at the negative terminal precisely when it is legal
at an ordinary positive realization with the same terminal
residue modulo \(3^q\). All inverse odd states from the
negative terminal are negative. At every step \(H^*\) scales by
\(3\cdot 2^{-h}\), and \(A^*\) obeys the affine equation (3).
In particular the distance \(A_0\) in the formal problem equals u.

The proof of (2) applies with \(H^*,A^*\). In the forward
direction the parity lifting is identical on negative integers,
and for a fixed terminal the affine inverse formula still
confines the starts to an interval of the same length.
In the reverse direction use (7)–(8) of RIVAL_WINDOWS at a
positive trit unit lifting the residue of the negative terminal
modulo \(3^{i+1}\). If u is not a trit unit, first pass
to \(R(u)\) at grade \(i+1\). Under the right side of (2),
\(u=2^{o(i)}\), so that one gap is \(o(i)\) and the two
required asymptotics persist.

Finally the pre-entrance states of an R path are distinct.
Taking logarithms in the product of its step ratios gives
\[
             j_i=\delta q+\log_2 u+O(\log(q+2)).
\]
Indeed the terminal is bounded, the reference has bounded
discrepancy from b, and
\(\sum_{k<q}|\log_2(1-1/(3R^k u))|=O(\log(q+2))\)
by the harmonic sum over distinct integers.
For \(r<r_2\), (2) requires
\(j_i=(\alpha-\delta)i+o(i)\) with \(\alpha>\delta\),
and \(u=2^{o(i)}\). These force \(q\gg i\) and the
unbounded ratios. Conversely, given those ratios along a
sequence tending to infinity, \(j_i=\delta q+o(q)\).
Choose a grade i in the correct phase within two of
\(\delta q/(\alpha-\delta)\) for any prescribed
\(\alpha>\delta\). This satisfies the right side of (2).

The dichotomy identifies a stopping-time question for these
specific negative basins. It does not decide which alternative
holds or imply positivity of a formal reference.

## Formal scope

[FullWindows.lean](FullWindows.lean) checks finite arithmetic
for the positive-direction interval transfer. The theorem
`exceptional` bounds the number of inputs with any given set of
length-m parity words in an interval. For a common total cost t
and \(T_j\le 2j+e\) at all earlier dates, `affine` bounds the
integer error by \(2^e(4^n-3^n)\). The theorems `image_size`
and `image_spread` bound both the loss of distinct points
and the diameter of their image. The binomial estimate, selection
of the common clock, asymptotic arguments and inverse lower
bound are written steps. From this directory with Lean and
Mathlib 4.36.0 run

~~~sh
lean -DwarningAsError=true FullWindows.lean
~~~
