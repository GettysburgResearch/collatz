# Two sides of one residue interval distinguish cycles from escape

**Proposed written theorem.** For \(j\ge2\) take \(n=128j\) and
all binary words w of length n. As in [Residual](../symbolic/Symbolic63Residual.md)
use
\[
 B_w=\sum_{i=0}^{n-1}w_i2^i3^{\sum_{k>i}w_k},\qquad
 M_j(d)=\#\{w:B_w\equiv 2^n+3^j d\bmod 2^{n+1}\}
\]
for **signed** integers d. Set \(D=\ln(4/3)\), \(m=\lfloor j/2\rfloor\)
and \(X_j=2^n(3/4)^m/3^j\). For \(3/4\le u\le1\) let
\[
      C_j^\pm(u)=\frac1{uX_j}\sum_{1\le d\le u X_j} M_j(\pm d).
\]
Write h for the logarithmic density of the basin of 1, and
\(\beta=2\sum f(x)\) over the positive odd starts never hitting 1,
using the [real density](DENSITY.md). Then uniformly in u,
\[
      C_j^+(u)=\beta/2+o(1),\qquad
      C_j^-(u)=\beta/2+F(-\ln u/D)+o(1),                          \tag{1}
\]
where F is the nonconstant continuous profile from
[the finite gap sum](ANNULUS.md). Consequently
\[
 \boxed{\ \lim_j\int_{3/4}^1 \big(C_j^-(u)-C_j^+(u)\big)
                                   \,\frac{du}u=\tfrac12 D h .\ }  \tag{2}
\]
The integral is a **finite rational sum** with weights
\[
      \frac{1}{X_j}
       \left(\frac1{\max(3/4,d/X_j)}-1\right)_+ .
\]
A lower bound of \(D/2\) along any subsequence would prove
universal arrival. We have no such bound.

We also give the profile at all other positive exponential rates
apart from the transition values. This distinguishes different
cycle frequencies using the **same** word counts and varying
only the size of the interval.

## 1. Comparing the two windows

For the joint stationary real and ternary pair \((R,Z)\) let
\[
 L_j^\pm(\epsilon)=\frac{3^j}{\epsilon}
       \sum_{y>0\ {\rm odd}}\Pr\{Z\equiv y\bmod3^j,\
                                      0<\pm(R-y)\le\epsilon\}.
\]
For \(0<\epsilon<1\) put \(X=2^n\epsilon/3^j\). Then
\[
       X^{-1}\sum_{1\le d\le X} M_j(\pm d)
         =L_j^\pm(\epsilon)+o(1)                                 \tag{3}
\]
uniformly for \(\epsilon\ge (3/4)^j\).
Indeed on the truncated series with \(R_n=Z_n=B_w/2^n\)
the event corresponds exactly to
\(B_w=2^ny\pm3^jd\), with odd positive y and the indicated d.
A solution of the congruence has the required positivity since
\(3^j d<2^n\). See [the two lifts in Lean](Sides.lean) and
[the right-hand test](../symbolic/Symbolic63Residual.lean).
There is no overlap of two different y. Restoring the infinite
tail changes the probability by \(o(4^{-j})\) by the truncation
estimate in [Residual, §3](../symbolic/Symbolic63Residual.md).
The boundary strips around y and \(y\pm\epsilon\) cost
\(O(2^{-4j})\) uniformly after summing over y, by the density
bound. This proves (3).

For an odd positive x put \(y=U^j x\), where U is the odd map.
Let \(s_j(x)\) denote the **total number of halvings** in those
j odd steps in this note. Put
\[
       v_j(x)=x3^j2^{-s_j(x)}
               =y\prod_{i<j}\frac{3U^i x}{3U^i x+1},\qquad
                  b_x=x\epsilon/v_j(x).
\]
The exact identity from [Diagonal](DIAGONAL.md) and
[Plateau](../pointwise/Pointwise63Plateau.md) gives
\[
              L_j^\pm(\epsilon)=\sum_{x>0\ {\rm odd}}
                         \frac1{b_x}\int_0^{b_x} f(x\pm t)\,dt.     \tag{4}
\]
This uses the same positive x for both signs. Extend f by zero
at nonpositive arguments.

With \(\epsilon=u(3/4)^m\), for every x avoiding 1 we have
\(v_j(x)\ge(9/10)^j\) as all odd states are at least three.
In particular \(\epsilon/v_j(x)\ll(25/27)^{j/2}\).
[Lean](Sides.lean) verifies the cleared estimate for the total
time. On both sides the summand is bounded by \(O(x^{-2})\)
for large j and tends to \(f(x)\), uniformly in u for each x.
These sources therefore give \(\beta/2\) on **both** sides.
For each x reaching 1 we have \(v_j(x)\ll_x(3/4)^j\).
On the plus side its contribution tends to zero by
\(1/b_x\to0\) and the same summable upper bound \(O(x^{-2})\).
On the minus side the interval can cross the origin, and
domination by \(O(x^{-2})\) no longer follows.

## 2. The contribution from a periodic target

We give the argument for any positive periodic odd y. Write C for
the cycle, P for its least odd period, S for the total halvings
on one lap, and put
\[
    D_C=\ln(2^S/3^P)>0,\qquad \lambda_C=D_C/P,\qquad
    h_C=\text{logarithmic density of its basin}.
\]
For first arrivals at y, including y at time zero, use the
notation of [Annulus, §§1–3](ANNULUS.md) with changes
\[
     H_x=y2^s/3^k,\qquad u_x=x/H_x,\qquad r_x=-\ln u_x/D_C ,
\]
where k and s denote first arrival depth and elapsed time to y.
The measures \(\mu_{y,k}=\sum_{x:\ k(x)=k}\delta_{r_x}/x\)
converge weakly to a continuous measure \(\mu_y\) of mass
\(D h_C/2\), with compact null support.

For clarity, the modifications to that proof are as follows.
The path before first arrival is simple, so now the support
bound can be \(2204/(3D_C)+1\). In the crossing formula remove
the one edge from y to \(Uy\), adding \(w(y)\) to the defect
at \(Uy\). To count heights use a prefix shorter by the fixed
\(\lceil\log_2(2y)\rceil\) clocks if necessary, since a visit
to y from x requires at least \(\log_2(x/y)\) halvings.
The residue cancellation is unchanged. For the total mass
identity (8) there, the exceptional input y itself has
\(b_k(Ty)=b_k(y)=1\) for \(k\ge P-1\). The other inputs
obey the same first-visit test. The correction cover applies to
any fixed y.

Take \(T_y=\ln(y/\epsilon)/D_C\) with \(T_y\to\infty\)
and \(j-P T_y\to\infty\). Among x with \(U^j x=y\), the
first visit must be at \(k=j-P l\) for an integer \(l\ge0\).
Then
\[
                    v_j(x)=y\exp(-D_C(l+r_x)).
\]
Thus, exactly as in the sum of translated intervals in
[Annulus, §4](ANNULUS.md),
\[
  \sum_{U^jx=y,\ v_j(x)\le\epsilon}
       \frac{v_j(x)}{x\epsilon}=F_y(T_y)+o(1),\qquad
  F_y(t)=\sum_{i\in\mathbb Z}\int_{i+r\ge t}
                        e^{-D_C(i+r-t)}\,d\mu_y(r).                \tag{5}
\]
Use \(l=\lfloor T_y\rfloor+i\) and \(t=\{T_y\}\) in the formula.
Every bounded i then has \(k\to\infty\). Both the limit and
the error are uniform in the fractional part. The function is
continuous of period one and has mean \(D h_C/(2D_C)\).

The left side of (5) differs by \(o(1)\) from the entire
contribution to \(L_j^-\) at y. To see this, first take
\(v_j(x)>2\epsilon\). The average of f in (4) is bounded by
\(O(x^{-2})\) and every fixed x is eventually absent from this
part. For \(v_j(x)\le2\epsilon\), write that average as
\[
       \frac{v_j(x)}{x\epsilon}
                    \int_{x(1-\epsilon/v_j(x))}^{x} f(t)\,dt .
\]
If \(|\epsilon/v_j(x)-1|>\eta\) for fixed \(0<\eta<1/2\),
replacing the integral by \(\mathbf1_{v_j(x)\le\epsilon}\)
costs \(O(1/(\eta x^2))\) after the prefactor, by the tail
of f. Each fixed term has vanishing error because for any fixed
x reaching y we have \(v_j(x)/\epsilon\to0\) on the relevant
dates. In the remaining band the sum of \(2/x\) is uniformly
small as \(\eta\to0\), after taking the upper limit in j.
Indeed \(l+r_x\) lies within \(O_C(\eta)\) of \(T_y\), with only
a bounded number of possible l. Apply uniform convergence of
the distribution functions to the atomless limit. This proves
the replacement.

For (1), every fixed x reaching 1 eventually has \(U^j x=1\).
Any such x still before its first visit is covered by the
summable estimate for a path avoiding 1 up to j and so gives
vanishing total mass. Take \(y=1\) in (5). Then
\(T_1=m-\ln(u)/D\) and \(F_1=F\). This proves (1) and (2).

## 3. Varying the observation rate

For \(0<a<D\) different from every \(\lambda_C\), put
\(\epsilon=e^{-aj}\). The preceding proof gives
\[
 L_j^-(\epsilon)-L_j^+(\epsilon)=
        \sum_{C:\lambda_C>a}\ \sum_{y\in C}
                         F_y((aj+\ln y)/D_C)+o(1).                 \tag{6}
\]
Indeed there are finitely many cycles with \(\lambda_C\ge a/2\)
since \(\lambda_C\le\ln(1+1/(3\min C))\). All smaller rates
including escape allow \(\epsilon/v_j(x)\to0\) uniformly.
Split off the simple part and a last partial lap, each incurring
a bounded correction by (3) of Annulus. Whole laps cost at most
\(e^{(a/2)j}\). The finitely many other rates strictly less than
a admit the same argument using their positive margin. For the
cycles above a apply (5) at each point. Inputs not yet on these
cycles have simple paths, so their total contribution within
these basins vanishes by domination, as for 1. These bounds are
uniform on compact subintervals avoiding transition values.

Averaging (6) in a over any fixed closed interval in \((0,D)\)
and using (3) gives a finite word statistic whose limiting average
is the average of the decreasing step function
\[
                a\longmapsto
             \frac D2\sum_{C:\lambda_C>a}\frac{h_C}{\lambda_C}.    \tag{7}
\]
To justify crossing a transition in the integral, (4) is bounded
uniformly there. The part \(v_j(x)>2\epsilon\) is summable and
the part below that threshold can only come from the finite list
of cycles with rates at least half the lower endpoint, for large
j. At each of their points use bounded mass of \(\mu_{y,k}\)
and sum \(v_j(x)/\epsilon\) geometrically in l, starting where
\(l\ge T_y-O_C(1)\). One may thus discard small neighborhoods
of the finitely many transition values and average the remaining
periodic terms. Each distinct cycle rate gives a jump in (7)
by positivity of the component densities. Rates shared by several
cycles yield the sum of their contributions.

**Verification boundary.** The two finite lifts and scale separation
are checked in Lean. The profile uses all the proposed written
inputs of [Annulus](ANNULUS.md) and the real density theorem.
No upper bound on the mass of potential additional cycles or
escapes follows from these formulas alone.
