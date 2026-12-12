# The square difference of two trit rows

**PROPOSED written theorem.** This strengthens the adjacent-grade
test of [ENERGY](ENERGY.md) in a different norm. A single
nearest-neighbor square sum has a finite limit. It is positive
exactly in case of an unbounded ordinary orbit. The test has
only nonnegative rational summands. Allowing the grade separation
to grow gives a second limit independent of the growth rate
through the full range below the square root of the date.

## 1. Statements

At fixed n use the counts \(N_n(k,y)\) from [ENERGY](ENERGY.md).
They count binary words w of length n with k ones, where starting
at zero and applying \(r\mapsto (3^b r+b)/2\bmod3^k\) for each
bit b of w gives the residue of y. At \(k=0\) the count is one.
Write
\[
 A_n(k,y)=\frac{3^k N_n(k,y)}{2^n y}\quad(0\le k\le n)
\]
and set it to zero outside the grade range. For positive integer h put
\[
 B_n(h)=\sum_{k=0}^{n}\sum_{y=1}^{3^k}
                   |A_n(k+h,y)-A_n(k,y)|^2 .
\]
Both entries use only the least positive representatives when
their grades are in range.

* Uniformly in n and h, \(B_n(h)\ll h\).
* For **each fixed h**, \(B_n(h)\to M_h\) with \(M_h\) finite.
  Every \(M_h\) is positive if any positive integer escapes under
  \(T(2a)=a,\ T(2a+1)=3a+2\). Otherwise they are all zero.
  In particular
  \[
    \boxed{\displaystyle
     \liminf_{n\to\infty} B_n(1)=0
      \quad\Longleftrightarrow\quad
               \text{every positive orbit is bounded}.}           \tag{1}
  \]
* For **any** integers \(h=h_n\to\infty,\ h=o(\sqrt n)\),
  \[
       \boxed{\displaystyle
         \lim_n B_n(h_n)/h_n
           =\lim_{h\to\infty} M_h/h
           =4\sum_{C\ {\rm escaping}}(\nu\bar U_C)^2.}           \tag{2}
  \]
  The component constants are those of [ENERGY (1)](ENERGY.md).

All statements remain valid with **all** integer k and positive y
in \(B_n\). The proof also gives a binomial formula for \(M_h\)
in §4. No estimate forcing \(M_1=0\) is proved.

## 2. Single trajectory

Use the notation of [ENERGY](ENERGY.md), including
\(U_j(x),D(x),q_j(x)\), the binomial probabilities \(\pi_s\)
and \(\nabla f(k)=f(k)-f(k-1)\). Define
\(L_h f(k)=f(k+h)-f(k)\) and
\(R_h f(k)=\sum_{a=1}^h f(k+a)\).
With \(P f(k)=(f(k)+f(k-1))/2\), one has
\[
 L_h=\nabla R_h,\qquad
 \langle\nabla f,\nabla g\rangle
             =4(\langle f,g\rangle-\langle Pf,Pg\rangle).
\]
Hence for every \(n,h\ge1\)
\[
 \sum_{s=0}^{n-1}\|L_h\pi_s\|_2^2
       =4h-4\|R_h\pi_n\|_2^2,\qquad
 \|R_h\pi_n\|_2^2\ll h^2/\sqrt n.                                \tag{3}
\]
Here \(P\pi_s=\pi_{s+1}\), and the last bound uses the binomial
maximum.

The analogue of the uniform estimate [ENERGY (3)](ENERGY.md) is
\[
 \sup_{n,x}\left\|\sum_{0\le j<n}
     U_j(x)\mathbf1_{T^jx=y} L_h\pi_{n-1-j}(k-1-q_j(x))
                     \right\|_2^2\ll h .                         \tag{4}
\]
For distinct outputs use (3). For the standard cycle use geometric
decay as in [ENERGY §2](ENERGY.md). To handle arbitrary other
cycles, use that section with **period b** in place of its h.
We give the changes needed to keep the loss linear in h.

On the cycle write \(s=n-1-j,\ P_j(k)=\pi_s(k-1-q_j(x))\),
\(m_j=1+q_j(x)+s/2\).
At fixed y successive centers are spaced by
\(\delta\ge c_0 b>0\). Write
\(g_j(k)=\exp(-c(k-m_j)^2/(s+1))\) for a sufficiently small c.

* For \(s<2b^2\), the sum of \(g_j(k)+g_j(k+h)\) over the
  visits to y is bounded by an absolute constant. We have
  \[
   |L_h P_j(k)|\ll(s+1)^{-1/2}\min(1,h/\sqrt{s+1})
                               (g_j(k)+g_j(k+h)).
  \]
  This follows by summing first differences if \(h\le\sqrt{s+1}\),
  and otherwise by adding the two masses.
  Weighted Cauchy–Schwarz then bounds the squared norm by
  \[
     C\sum_{s\ge0}(s+1)^{-1/2}\min(1,h^2/(s+1))\ll h .
  \]
* For \(2b^2\le s<S_0:=\max(2b^2,hb)\) use dyadic groups
  \(S\le s<2S\) clipped to this range. For each group the sum
  of the undifferenced \(U_j P_j\), placed at their respective
  outputs, has 1-norm \(O(S)\). Its supremum is \(O(1/b)\)
  by the center spacing. The 2-norm even after taking \(L_h\)
  is \(O(\sqrt{S/b})\). If the range is nonempty, these sum
  geometrically to \(O(\sqrt h)\).
* For \(s\ge S_0\) apply \(R_h\) to the derivative decomposition
  [ENERGY (6)](ENERGY.md). The main differences
  \((P_j-P_{j+b})/\delta\) telescope at each y with decreasing
  weights \(U_j\). Since \(\|R_h P_j\|_2\le\sqrt h\), they
  contribute at most \(4bh/\delta^2\) to the squared norm.
  For the remainders **before** applying \(R_h\) the dyadic group
  \(S\le s<2S\) has 1-norm \(O(b)\) and supremum \(O(1/S)\),
  exactly as in that proof. After applying \(R_h\) its 2-norm
  is \(O(h\sqrt{b/S})\), summable over the dyadic groups to
  \(O(h\sqrt{b/S_0})=O(\sqrt h)\).

This proves (4), uniformly even over all hypothetical other cycles.

## 3. Reducing to a finite list of escaping sources

By [ENERGY (2)](ENERGY.md) the full array \(L_h A_n\) equals
\(y^{-1} L_h\pi_n\) plus the sum of the packets in (4) with
coefficients \(D(x)\). For any \(X\ge1,\ B>0\) the part with \(x>X\)
has 2-norm at most
\[
                      C_B(1+\log X)^{-B}\sqrt h.                  \tag{5}
\]
Indeed use exactly [ENERGY §3](ENERGY.md), on integer dyadic
octaves with cutoffs at their ends or partway through. For
\(j<r\) the 1-norm and supremum estimates there still apply
because \(\|L_h\pi_s\|_1\le2\). Their interpolation costs
\(O((2^j/Y)^{1/2})\) per octave and date. For later dates use
(4) after grouping, with the same coefficients. The initial term
\(y^{-1}L_h\pi_n\) has 2-norm \(O((n+1)^{-1/4})\). This proves
the uniform upper bound.

Now fix X. For a fixed nonescaping x the 2-norm of its contribution
tends to zero, uniformly in h, by summability of \(U_j(x)\)
and \(\|\pi_s\|_2\to0\). On each escaping trajectory replace
\(U_j(x)\) by \(U(x)\) at a cost \(o_x(\sqrt h)\) by (3).
Indeed the late dates have arbitrarily small coefficient errors
and distinct outputs, and each of the finitely many early dates
has a norm tending to zero.

Projection to the finite summation region in \(B_n(h)\) makes
a negligible difference in both regimes. For a fixed escaping x
the least grade of the packet from j is \(1+q_j(x)-h\), and
its greatest grade is at most n. We have
\(T^jx=3^{q_j(x)} x/(2^j U_j(x))\), with \(U_j(x)\ge U(x)>0\).
Thus \(j\ge C_x+h\log_2 3\) ensures
\(T^j x\le3^{1+q_j(x)-h}\), also making the lowest grade
nonnegative. For the earlier dates the total squared norm is
\(O_x((1+h)/\sqrt n)=o(h)\) as \(h=o(\sqrt n)\), using
distinctness and the binomial maximum. Projection is a contraction
for the tail in (5).

## 4. The fixed separation limit

In each escaping component choose an anchor z. For each x in
that component there are integers \(t_x,a_x\) such that for all
sufficiently large j,
\[
            T^j x=T^{j+t_x}z,\qquad
            q_j(x)=q_{j+t_x}(z)+a_x.
\]
This follows by the first meeting with the anchor trajectory.
Only differences between labels in the same component will matter.
Write \(\tau_a f(k)=f(k-a)\) and take \(\pi_s=0\) when \(s<0\).

For fixed h the limiting squared norm from the truncated sources
of §3 is
\[
 M_{h,X}=\sum_{C\ {\rm escaping}}\sum_{s\in\mathbb Z}
  \left\|\sum_{\substack{x\in C\\x\le X}}
                 D(x)U(x)\,\tau_{a_x} L_h\pi_{s+t_x}\right\|_2^2. \tag{6}
\]
To see this, align each contribution at the common anchor date
\(i=j+t_x\), remove the common grade shift \(1+q_i(z)\)
and put \(s=n-1-i\). The initial dates before alignment cost a
norm tending to zero per source. Once i is sufficiently large
for every selected source, the only condition on j still needed
is \(j<n\), imposed by the convention for negative durations.
Different i give distinct y, and different escaping components
have disjoint outputs. Thus we get the sum over s up to a bound
tending to infinity. It converges by (3). Now (5) proves existence
of \(M_h=\lim_{X\to\infty}M_{h,X}=\lim_{n\to\infty}B_n(h)\)
by applying the triangle inequality to the norms.

For an explicit form expand (6) in pairs x and w in the same
component. For \(t_x\ge t_w\) their inner product summed over s is
\[
             4\sum_r\pi_{t_x-t_w}(r)
                       \big(h-|a_w-a_x-r|\big)_+ .                \tag{7}
\]
Use symmetry in the other order. This is the polarized telescoping
identity of (3) with starting masses
\(\tau_{a_x}\pi_{t_x-t_w}\) and \(\tau_{a_w}\pi_0\).
The remaining expression counts the overlap length of two integer
intervals of length h. For \(h=1\) it is just
\(4\pi_{t_x-t_w}(a_w-a_x)\). The weighting of (7) is
\(D(x)U(x)D(w)U(w)\), taking a common cutoff X on both sources
before passage to the limit.

## 5. Growing separation

If \(h\to\infty\), the normalized inner product (7) divided by h
tends to four for every fixed pair. This proves, for fixed X,
\[
           \lim_{h\to\infty}M_{h,X}/h
              =4\sum_C\left(\sum_{\substack{x\in C\\x\le X}}
                                D(x)U(x)\right)^2,
\]
with C ranging over escaping components. The same result holds
directly for the truncated sources at \(h=h_n\to\infty\),
\(h_n=o(\sqrt n)\). Indeed in the alignment leading to (6) the
omitted large s have squared norm \(O_X(h^2/\sqrt n)=o(h)\),
by (3) starting the telescope at \(s=n-O_X(1)\).
Now (5) allows removal of the finite cutoff uniformly after
division of norms by \(\sqrt h\). The coefficient vector on the
right converges in 1-norm to \((\nu\bar U_C)_C\) by
[ENERGY §4](ENERGY.md). This proves (2).

If there is an escaping component then (2) is strictly positive.
For every pair of positive integers h and m we have
\(M_{mh}\le m^2 M_h\), by writing \(L_{mh}\) as a sum of m
translates of \(L_h\) on the full grid and taking limits.
Hence **every** \(M_h\) must be positive. If there is no escape
then (6) is empty, proving the other implication of (1).

[Finite checks](check_square.py) cover (3), the finite polarized
version of (7), and the branching update of the trit rows.
They do not test a limit or the analytic input to (5).
