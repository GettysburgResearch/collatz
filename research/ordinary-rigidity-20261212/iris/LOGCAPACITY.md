# A logarithmic gain in the uniform displacement bound

**Proposed written theorem.** Let x have independent fair low binary
digits, let \(T(2n)=n,\ T(2n+1)=3n+2\), and let \(Q_t\) count odd
departures in t shortcuts. For \(m=\lfloor\log_2 h\rfloor\) and all
sufficiently large positive integers h,
\[
 \boxed{\quad
 H(h)=\lim_{t\to\infty}\mathbb E |Q_t(x+h)-Q_t(x)|
         \ \gg\ m^{1/4}\log m\log\log m .
       \quad}                                                     \tag{1}
\]
This strengthens the uniform lower bound in
[DISPLACEMENT](DISPLACEMENT.md). Its \(O(\sqrt m)\) upper bound
still leaves a gap. The estimate uses the local kernel in
[CAPACITY](../ramanujan/CAPACITY.md), the horizontal slicing of
[SLICES](SLICES.md), and the arithmetic idea in
[BREAKS](../noether/BREAKS.md). The latter is quantified and used on
many separated scales. The argument also gives the following criterion
for the sharp order, with a summable potential at the critical exponent.

## 1. A deterministic support for a capacity test

Put \(\gamma=\log_2 3,\ c=2-\gamma,\ \mu=c/2,\ B=\sqrt m\) and
\[
 N=\left\lfloor\log_{4/3} h\right\rfloor,\qquad
 C=h(3/4)^N\in[1,4/3),\qquad
 A_j=\operatorname{nint}(C(4/3)^j),\qquad e_j=3A_{j+1}-4A_j .
\]
Use either tie convention. For any probability weights \(w_j\)
supported on
\[
         B\log m\le j\le N/4,\qquad e_j\ne0,
\]
we claim
\[
         H(h)\gg\left(\sup_{y\in\mathbb R}
                     \sum_j \frac{w_j}{\sqrt{B+|j-y|}}\right)^{-1}.
                                                                    \tag{2}
\]
For example, if there are \(\gg m^{1/4}\) such indices with mutual
spacing at least \(c_0 m^{3/4}\), the sharp lower bound
\(H(h)\gg_{c_0}\sqrt m\) follows by equal weights, with the
constant also depending on the supply constant. We do not establish
such a supply in general.

An index with \(e_j\ne0\) forces
\(\|h(3/4)^n\|_{\mathbb R/\mathbb Z}\ge1/7\) at either
\(n=N-j\) or \(n=N-j-1\), since the two rounding errors have
weights 4 and 3. The first three fractional binary digits therefore
include a change. In other words \(h3^n\) has a change at
\(t=2n-1\) or \(2n-2\), where a change at t compares bits t and
\(t-1\).

Use [QUADRATIC](../altitude/QUADRATIC.md) for
\(X=2^{-m}h\), taking at least \(10m\) rows. This change corresponds
to a point outside all open tiles,
\[
             u=(t-m)/\gamma,\qquad v=n-u,
                     \qquad w=v+\mu u=m/2+O(1) .
\]
Indeed at the integer row n every open tile interval is contained
in the interior of one run, away from the run boundary. Here
\(u\asymp m\) and \(v=c j/\gamma+O(1)\), so the distance to all
board boundaries is much larger than B.

There is an admissible rectangle of [SLICES §1](SLICES.md) of width
\(\asymp B\) within \(O(B)\) of the point. Take a centered rectangle
of width B if it meets no tile larger than B. Otherwise one such tile
has an edge within \(O(B)\), since the point is not in its interior.
On that edge one can move \(O(B)\) to obtain an interval of w
values of length \(\beta B/10^4\), whose points are a distance at
least \(B/100\) from both ends. Here \(\beta=1/32\), and w varies
at a speed bounded below along every edge direction. Use the
corresponding protected placement of width \(B/10^4\) in SLICES.

Fix \(1/2<\alpha<1\), for example \(3/4\). By SLICES (1) there is
a probability \(\nu_j\) on changed bits of \(h3^q\) in coordinates
\((t,z)\), with \(z=q-t/2\), satisfying
\[
 \begin{split}
     &|t-2(N-j)|+|z|\ll B,\\
     &\nu_j(I\times J)\ll\min(1,|I|/B)^\alpha\min(1,|J|/B)
                         \qquad (|I|,|J|\ge1).                   \tag{3}
 \end{split}
\]
This changes the horizontal coordinate by the fixed scale factor
\(\gamma\) and translates both coordinates. If a test interval
after dividing by \(\gamma\) is shorter than one, enlarge it to one.

## 2. Integrating the excursion estimate

We recall the exact input from [CAPACITY (7)](../ramanujan/CAPACITY.md).
Let \(D_t=Q_t(x+h)-Q_t(x)\) and let \(M_t\) indicate different
parities at date t. Put
\[
          a(s,r)=\Pr\{D_s=0,M_s=1,Q_s(x)=r\}.
\]
Then \(\sum_{s,r} a(s,r)=H(h)\). At any change used in (3),
\[
   \frac1B\ll \sum_{s,r} a(s,r)\,
   \frac{1}{1+|t-s|}
   \exp\!\left(-c_1\frac{(z-r+s/2)^2}{1+|t-s|}\right) .          \tag{4}
\]
Here \(c_1>0\) is absolute. This uses dates \(t\asymp m\) and the
bounded diffusive width in (3).

For fixed \((s,r)\), integrate the kernel against \(\nu_j\).
Write \(d_j=|2(N-j)-s|\). If \(d_j\gg B\) with sufficiently
large implied constant, the time denominator is comparable to
\(d_j\). Summing the Gaussian on strips of z width
\(\sqrt{d_j}\) costs \(O(\sqrt{d_j}/B)\) by (3). For
\(d_j=O(B)\) use dyadic ranges \(d\le1+|t-s|<2d\) up to
\(O(B)\) and the same strip bound at width \(\sqrt d\). The
integral then costs
\[
           \ll B^{-1-\alpha}\sum_{d\ll B}d^{\alpha-1/2}
               \ll B^{-3/2}
\]
on this dyadic sum. Thus in either case the cost is
\(O(1/(B\sqrt{B+d_j}))\). Integrate (4) against
\(\sum w_j\nu_j\) and use the total mass of a. This gives (2).

## 3. Many changes on many scales

We prove an arithmetic estimate independently of the binary dynamics.
For **every** real \(1\le C<4/3\) and integer N sufficiently large,
there are
\[
             \gg (\log N)\log\log N                              \tag{5}
\]
indices j in \([N^{2/3}/4,N/4]\) with \(e_j\ne0\), at mutual
distances at least \(N^{2/3}/(C_2\log\log N)\). All constants in
this estimate are absolute and effective. In fact the set of good
scales used to prove it works simultaneously for all such C.
The key economy in the quantitative argument is monotonicity of
three lists of exponents.

Fix a power of two K and consider dyadic integer scales M with
\(M\ge 1000(K+1)^2\). Split \([0,M)\) into \(128K\) equal
integer blocks of length \(D=M/(128K)\). Call a scale bad if for
some C fewer than \(2K\) blocks of \([M/4,M)\) contain a nonzero
change \(e_j\). We prove there are at most
\[
                              \exp(O(K))                           \tag{6}
\]
bad scales. To see the need for a quantitative statement, an
elementary estimate already supplies one change in \([M/2,M)\).
In its absence \(3^{M/2}\) would divide the positive integer
\(A_{M/2}\ll(4/3)^{M/2}\). This gives only a logarithm without
the extra factor from (6).

On a bad scale, take the interval \([0,M/4)\) and the occupied
blocks beyond it. Merge consecutive intervals that touch. In
increasing order write the resulting intervals as
\([l_i,r_i)\), \(1\le i\le b\). Then
\[
           b\le 2K+1,\qquad W=\sum_i(r_i-l_i)\le 17M/64 .
\]
Every interval contains a change. For the first, use the same
elementary observation on \([M/8,M/4)\), valid at these M.
Writing \(R_i\) for one plus the last change index in each interval,
we have
\[
              R_1\ge M/8,\qquad R_{i+1}-R_i\ge D.
\]
As in [BREAKS §1](../noether/BREAKS.md) let
\[
  Y_0=4^M,\qquad
  Y_i=\sum_{l_i\le j<r_i}e_j 3^j4^{M-1-j}
          \quad(1\le i\le b).
\]
By telescoping, since \(A_0=1\),
\[
                       \sum_{i=0}^b Y_i=3^M A_M .                 \tag{7}
\]
Every \(e_j\) is an integer of absolute value at most three.
In particular all \(Y_i\) are nonzero, since after removal of the
common power \(4^{M-R_i}\) the last nonzero summand is nonzero
modulo four. The estimates to use are
\[
 \begin{split}
        &v_2(Y_i)=2(M-R_i)+O(1),\quad
                      v_3(Y_i)\ge l_i,\\
        &|Y_i|\le 3\cdot4^M(3/4)^{l_i}
                                   \qquad(1\le i\le b).           \tag{8}
 \end{split}
\]
The \(O(1)\) in the first line is zero or one. Also the largest
absolute coordinate is \(Y_0\). For \(i>1\) this follows by
\(l_i\ge M/4\), and for the first use
\(Y_1/Y_0=A_{r_1}(3/4)^{r_1}-1\) and the bounds on C.

## 4. Counting the bad scales

Use [Evertse–Ferretti, *A further improvement of the Quantitative
Subspace Theorem*, Theorem 3.1](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf#page=12),
with the same normalization as [EFFECTIVE §1](EFFECTIVE.md).
Write \(d=b+1\), divide \((Y_0,\ldots,Y_b)\) by its gcd
\(2^a\) to obtain a primitive integer vector x, and put
\[
             H=\max_i|x_i|=2^{2M-a},\qquad h_*=2M-a .
\]
By (7) the gcd divides \(A_M\), so \(h_*\ge\gamma M-1\).
In particular \(H>d^{8d}\) under our size assumption on M.

Use coordinate forms at infinity and two. At three replace the
zeroth coordinate by the sum of all coordinates. With
\(\lambda_{ip}=|L_{ip}(x)|_p/\max_j|x_j|_p\), we have
\(\lambda_{ip}\le H^{-f_{ip}}\) for the following nonnegative
exponents. For \(i=0\) take \((0,1,\gamma M/h_*)\) at infinity,
two, three respectively. For \(i>0\) take
\[
   f_{i\infty}=\max(0,(c l_i-2)/h_*),\qquad
   f_{i2}=\max(0,1-2r_i/h_*),\qquad f_{i3}=\gamma l_i/h_* .
\]
These inequalities follow directly from (7)–(8). Their sum satisfies
\[
       \sum_{i,p} f_{ip}\ge
          d+\frac{\gamma M-2W-2b}{h_*}\ge d+1/3 .
\]
All exponents are at most two. Round down to multiples of
\(1/(24d)\), losing at most \(1/8\) in total. In deterministic
index order, decrease them further on that grid until the sum is
\(d+1/8\). The number of possible resulting lists is
\(\exp(O(d))\). Indeed before the final decrease the entries for
\(i>0\) in each of the three lists are monotone, so the number of
choices for one list is at most \(\binom{48d+b}{b}\). The zeroth
entries give at most a polynomial extra factor.

For each list, Theorem 3.1 applies over \(\mathbb Q\) with negatives
of the final exponents, theorem parameter \(1/8\), degree and
coefficient height one, determinant factors one and at most \(3d\)
forms. Its height threshold is at most \(d^{8d}\), and its formula
(3.10) gives \(\exp(O(d))\) proper rational linear subspaces.
Combining lists and dimensions still gives \(\exp(O(K))\)
subspaces.

For each such subspace take any fixed nonzero rational equation
\(\sum c_i x_i=0\) holding on it. At least two nonzero terms must
tie for smallest 2-adic valuation. For those indices,
\[
                |v_2(c_i)-v_2(c_j)|=|v_2(Y_i)-v_2(Y_j)|.
\]
The right side lies between D and \(2M\), by (8) and the separation
of the \(R_i\), also putting \(R_0=0\). A fixed left side therefore
accounts for \(O(1+\log K)\) dyadic M. Even after all pairs this
gives (6). The argument needs only the number of subspaces, without
any height bound for their equations.

Now choose K a power of two comparable to a sufficiently small
constant times \(\log\log N\). The right side of (6) is
\(o(\log N)\). Of the \(\gg\log N\) powers of eight M between
\(N^{2/3}\) and \(N/4\), all but \(o(\log N)\) are good. At each
take K occupied blocks of one parity in \([M/4,M)\), and one change
per chosen block. Within a scale the separation is at least D.
Across the selected scales the intervals themselves have gaps
\(\gg N^{2/3}\). This proves (5).

## 5. The uniform consequence

Use equal weights in (2) on just the indices selected in (5). Write
P for their number, so \(P\asymp\log N\log\log N\), and
\(D_*\gg N^{2/3}/\log\log N\) for their separation. At any y
at most one lies within \(D_*/3\). The potential is at most
\[
              \frac{1}{P\sqrt B}+O(1/\sqrt{D_*})
                           \ll \frac{1}{P\sqrt B}.
\]
This proves (1). The arithmetic count in §3 is effective but the
use of SLICES still gives an ineffective onset for the displacement
estimate. All new assertions in this note are written arguments.
