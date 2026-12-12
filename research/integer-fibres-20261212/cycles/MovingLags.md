# A classification at every word length up to log base three of the period

**Proposed written theorem.** Let p be the least odd period of
a primitive positive cycle
\[
     2^{a_i}x_{i+1}=3x_i+1,\qquad a_i\ge1,\qquad
     s=\min_i x_i,\qquad x_i<4s .
\]
Put \(c_i=2\) for \(x_i<2s\), 1 otherwise. Take I uniform
modulo p, use binary entropy, and put
\[
 \begin{gathered}
       N=\lceil\log_3 p\rceil,\qquad
       \|l\|_p=\min_{k\in\mathbb Z}|l-kp|,\qquad
       U_l(n)=(c_{I+l+t})_{0\le t<n},\\
       d(l,n)=H(U_l(n)\mid U_0(n)).
 \end{gathered}
\]
On any sequence with \(p\to\infty\) and \(1\le n\le N\), for
arbitrary lags l we have
\[
             \boxed{\qquad
          d(l,n)=o(n) \quad\Longleftrightarrow\quad
          \|l\|_p=o(n).\qquad}                                      \tag{1}
\]
This holds also on the tape of native valuations \(a_i\).
Equivalently, for each \(\epsilon>0\) the normalized conditional
entropy is bounded away from zero uniformly over these lengths
and \(\|l\|_p\ge\epsilon n\) on sufficiently large cycles.

The size and approximation inputs are those of
[RankPacking](RankPacking.md), including the exponent bound in
[G. Chudnovsky, Theorem 11.1](https://arxiv.org/pdf/2610.28079),
without local replay of its reported formalization. We use
[HalfEntropy](HalfEntropy.md), including the Subspace Theorem
there, only for halves of bounded temporal shifts.
[EntropyLags](EntropyLags.md) is used for its finite trit tests.
Its fixed-window limiting theorem and HalfEntropy do not by
themselves settle the logarithmically growing word case.

The main new point concerns a quadratic approximation whose
roots separate over the 3-adics, possibly in a changing
quadratic field. We align a grid with both 3-adic rates.
The information in the preceding letter can grow only if
**exactly one** of two lines through it is constant.
Thus the two directions have little room for a
mixed second difference. The angular size estimate nevertheless
forces that difference to encode the entire launch.
Sections 4–7 quantify the contradiction.

## 1. Starting assumptions

We use (2)–(4) of EntropyLags. Write
\[
 \begin{gathered}
   \gamma=\log_2 3,\quad e=\sum_i a_i-p,\quad \delta_p=e/p,\quad
   h=(2-\gamma)\gamma+2\gamma-3<0.829,\\
   p^{2+1/63}\ll s\le p^{3+o(1)},\quad
   \delta_p=\gamma-1+O(1/s),\quad \gcd(e,p)=1,\\
   r_{i+1}=r_i+e\bmod p,\qquad b_i=1+\lfloor(r_i+e)/p\rfloor,\\
   Y_{r_i}=c_i x_i,\qquad C_{r_i}=c_i,\qquad
   Y_r=2s\,2^{r/p}+O(p)\quad(0\le r<p),\\
   Y_{r+p}=2Y_r,\quad C_{r+p}=2C_r,\quad
       2^{b_i}Y_{r_{i+1}+z}=3Y_{r_i+z}+C_{r_i+z}
                         \qquad(z\in\mathbb Z).
 \end{gathered}                                                       \tag{2}
\]
Here \(r_i\) is the increasing rank starting with 0. The
slightly stronger lower bound on s is [FourForms (6)](FourForms.md),
from [PolynomialPackets](PolynomialPackets.md). We only need
a fixed exponent above two.

Pair a winding one with its successor. A **letter** is the
tag on a remaining singleton or the two tags on one of the
pairs. Its alphabet of size \(a=2\) or \(a=3\) is respectively
\(\{1,2\}\) or \(\{11,12,22\}\). Rates per date are
\(2\gamma-3\) singletons and \(2-\gamma\) pairs in the limit.
Thus \(H(U_0(n))\le hn+O(\log(n+1))\) at lengths \(O(N)\).
For finitely many fixed columns at displacements \(z=O(p)\),
all calendars, including their wrap integers
\(\lfloor(r_{I+t}+z)/p\rfloor\), cost \(O(\log(N+1))\)
bits on such an interval, by the cuts of the initial phase.

Suppose \(d(l,N)=o(N)\) and, for contradiction, take a sequence
with \(\|l\|_p\gg N\). Subsequences can be taken throughout.
Every shift
\[
                        k=Dl-u\bmod p,\quad
           D\ne0\text{ fixed},\qquad u=o(N)\text{ integral}          \tag{3}
\]
has \(d(k,N)=o(N)\), by subadditivity in the lag and the cost
of the extra \(|u|\) symbols. The joint entropy of the tag
words and calendars of any fixed finite list of such columns,
including the base column, at length \(n\asymp N,\ n\ge N\)
is at most \(hn+o(N)\). Use a bounded number of overlapping
N-words for each conditional cost, as in RankPacking §1.
The same holds at \(n=N-o(N)\) by supplying \(o(N)\) symbols.

For \(z_l=le\bmod p\) in \([0,p)\), RankPacking B gives a
positive algebraic \(\alpha_l\) of degree one or two and height
\(p^{o(1)}\) with
\[
      |\alpha_l-2^{z_l/p}|
         \le\begin{cases}p^{-0.85+o(1)}&\text{in degree one},\\
                          p^{-1.70+o(1)}&\text{in degree two}.
            \end{cases}                                               \tag{4}
\]
For (3) take any displacement \(z=Dz_l-ue-wp=O(p)\)
and put
\[
                   \alpha=\alpha_l^D(3/2)^{-u}2^{-w},
                   \qquad \lambda=2^{z/p}.
\]
The same conclusions hold for \(\alpha,\lambda\).
Indeed \(w=o(N)\), so rational multipliers have height
\(p^{o(1)}\), their real magnitudes stay bounded above and
away from zero, and the additional relative error is
\(O(|u|/s)\).

No lag (3) can vanish along an infinite subsequence.
Otherwise (4) implies
\(\alpha_l^D=(3/2)^u2^w\) exactly by the elementary height
separation of EntropyLags §2, still valid with rational
height \(p^{o(1)}\). Thus \(\alpha_l^2\) is rational, by
conjugating if needed. The valuations at 3 and 2 give
\(D\mid2u,\ D\mid2w\). Consequently
\(2l=2u/D\bmod p\) by (2). Subtracting the integer part
of \(u/D\) from l costs \(o(N)\) symbols and gives an
unbounded lag whose double is bounded, contrary to
HalfEntropy (1). This also deals with the possibility of
fixed-order lag relations after any further fixed multiplications.

In particular RankPacking A implies that every lag of the
form (3) satisfies
\[
               \|ke\|_p/p\ \ge\ p^{-o(1)} .                          \tag{5}
\]
This permits a limiting rank angle of zero.

## 2. Matching future columns and learning the past

For a shift k as above use columns \(j k\) with displacements
\(j z\) for consecutive j. At time t the observed packet P
consists of their ordinary tags and calendar, including
the base windings. Other columns of type (3) may be added.
Suppose two launches \(i,i'\) have identical packet over
\([0,n)\). Write
\[
                       D_j=Y_{r_i+jz}-Y_{r_{i'}+jz}.
\]
Throughout, a fixed power of two suffices to clear the
denominators of all such differences in a fixed packet.
They are 3-adic integers. After clearing, each is divisible
by \(2^{\sum_{t<n} b_{i+t}}\asymp 3^n\) by (2). Also
\(D_j=\lambda^jD_0+O(p)\), with the constant allowed to
depend on the packet. Thus \(F(E)D=0\) with E the j-shift
on all available groups whenever F has fixed degree,
rational coefficients of height \(p^{o(1)}\) and
\(p^{o(1)}(p+s|F(\lambda)|)\) smaller than \(3^n\)
by a fixed power of p. This is EntropyLags §3.
The argument also works on a row translated by any other
fixed displacement of size \(O(p)\).

The entropy gain
\[
                G=H(P[-N,0)\mid P[0,n))
\]
is at least \((\log_2 p-H(P[0,n)))N/(J-n)\) whenever
\(J\ge n+N\) and the J-word identifies the launch.
This follows by stationarity and nonincreasing increments
of block entropy. One may always take \(J=(3+o(1))N\)
when the lengths permit, using (2) and divisibility from
the base column as in EntropyLags (9). In the quadratic
case even three columns \(0,k,2k\) identify the launch
on \(J=\lceil(2+\epsilon)N\rceil\) dates with any fixed
\(0<\epsilon<1/4\). In fact take the three differences of
two matching launches divided by \(2^{\sum_{t<J}b_{i+t}}\),
with a fixed power of two to clear denominators. For distinct
launches this yields integers \(v_0,v_1,v_2\), with
\[
    0<|v_0|\le p^{1-\epsilon+o(1)},\qquad
            v_j=v_0\lambda^j+O(p^{-1-\epsilon}).
\]
Thus \(v_0v_2=v_1^2\). The denominator of \(v_1/v_0\)
is at most \(\sqrt{|v_0|}\), impossible by (4) and the
lower bound \(p^{-1+\epsilon-o(1)}\) from evaluating the
primitive quadratic at that rational. This is the argument
of EntropyLags §4, applied directly to Y.

## 3. A single 3-adic rate

Let v be the 3-adic valuation with \(v(3)=1\).
In degree one, use (3) with \(D=1,\ u=v(\alpha_l)\).
For the monic quadratic \(T^2-BT+A\) in (4), if
\(2v(B)\ge v(A)\) use \(D=2,\ u=v(A)\). These u are
\(o(N)\) by the height bound. In the latter case both
squared roots after rescaling have integral trace and unit
norm at 3, by \(B^2-2A,A^2\) before rescaling. In either
case the transformed minimal polynomial has 3-integral
coefficients and unit constant term. A further positive
fixed power and rescaling by a power of two preserves
this property. Pass to a limiting angle \(z/p\). If
rational, use such a power to make the new angle zero,
with a signed displacement \(z=o(p)\).

Use the following choices of future length \(n=\lceil\rho N\rceil\)
and recurrence F according to the final degree.

| Degree | \(\rho\) | F |
|---|---|---|
| 1 | \(11/10\) | \((T-\alpha)^3\) |
| 2 | \(3/2\) | the monic minimal polynomial |

Equation (4) gives the recurrence by §2. With \(J=(3+o(1))N\)
we obtain
\[
     \liminf G/N\ge (\gamma-h\rho)/(3-\rho)
          >\begin{cases}0.35&\text{in degree one},\\
                          0.22&\text{in degree two}.
            \end{cases}                                              \tag{6}
\]

At an irrational limiting angle the unit recurrence test of
EntropyLags §5 applies on a sufficiently long **fixed** packet
with \(L=N\). The irrational rotation covering there is
uniform in the starting point, including a depth growing
with N. Supply calendars through \(-N-4\), costing \(o(N)\).
All matched differences are divisible by \(3^N\), so the past
tags are known by backwards reading. This contradicts (6).

At angle zero use the same test with \(q=11232\) and a fixed
packet of at least \(3+64q\) columns, with one modification.
On the \(N+4\) preceding dates supply all tags of the packet
at any date where some column wraps, and also within distance
five of any such date, including possible wrap at time zero.
The expected number of supplied dates is \(o(N)\), since
\(z=o(p)\). Their locations are known from the calendar.
For two launches still matched, on a supplied date all
their tag differences vanish. Consequently the conclusion
\[
                            D_{j+q}=D_j\bmod3^N                    \tag{7}
\]
of EntropyLags (15) is unchanged. In detail, if (7) fails,
its proof gives eight selected columns agreeing modulo
\(3^b\) and distinct modulo \(3^{b+2}\), \(b\le N+1\),
with base windings \(1,2\) immediately before \(-b\).
In reading those b latest signed digits, at each step they
are common by unique reduction modulo 3 with no wrap, or
all vanish at supplied dates. Thus at \(-b\) the unwrapped
differences are distinct modulo 9. If either of the two
preceding dates has a wrap, both were supplied and the
differences are all zero modulo 9. Otherwise there are at
most seven residues from the triangle, again impossible.

By (7) and the same backwards reading, the given data predict
the N preceding entries of the signed tape
\[
                M_t=(c_{I+t+(j+q)k}-c_{I+t+j k})_{0\le j\le2}.
\]
Here a signed tape entry is taken at each date. Its N-word
has entropy at least \((\gamma/3-o(1))N\) in degree one and
\((\gamma/2-o(1))N\) in degree two. Indeed replacing the
ordinary tags by the unwrapped ones costs \(o(N)\) over
\(O(N)\) dates. In degree one the first unwrapped component
over \((3+o(1))N\) dates identifies the launch given b,
by strict monotonicity of \(Y_{r+qz}-Y_r\) and divisibility.
In degree two all three unwrapped components do so over
\(\lceil(2+\epsilon)N\rceil\) dates, as in §2, applied to
that strictly monotone difference. See EntropyLags §4.
Tile by three or two N-words, paying for the leftover dates,
and let \(\epsilon\downarrow0\).

Since M is a function of the past packet and predicted by
the future with \(o(N)\) additional bits, the upper bound
on the N-word packet entropy from §1 yields respectively
\(\limsup G/N\le h-\gamma/3\) or \(h-\gamma/2\).
Both contradict (6).


## 4. A grid for two distinct 3-adic rates

It remains that \(2v(B)<v(A)\). As in EntropyLags §7 the two
roots in \(\mathbb Q_3\) have distinct integer valuations
\(r_1=v(B)<r_2=v(A)-v(B)\), both \(o(N)\).
Choose
\[
      \tau=D(l-r_1),\qquad \sigma=-D(l-r_2),\qquad
            R=\tau+\sigma=D(r_2-r_1)>0,\qquad R=o(N),              \tag{8}
\]
with D a fixed positive multiple of 162. To specify D,
first take limiting angles of the two shifts for \(D=1\).
Include in D the denominators of any rational limiting angles,
so that for each shift now the limiting angle is zero or
irrational. Choose signed displacements \(z,w\) of these
shifts respectively, each of size at most p and \(o(p)\)
in the case of a zero limiting angle. By (5) neither is zero.
We have \(z+w=Re+dp\) for an integer d. Put
\[
            L_0=(3/2)^R2^d .
\]

The approximant of (4) for \(\tau,z\) still has degree two,
since its conjugates have distinct 3-adic valuations. Denote
its monic minimal polynomial by f. Write its 3-adic roots
as U,W with \(v(U)=0,\ v(W)=R\), and set
\[
                 V=L_0/U,\qquad Z=L_0/W .
\]
Then \(v(V)=R,\ v(Z)=0\). Moreover
\[
                     U\equiv Z\equiv1\pmod{3^5}                    \tag{9}
\]
when the corresponding angle is zero, **after a possible
further common powering of the shifts**. Here is the precise
choice. First choose a power \(D_0\) clearing the rational
angles and displacements \(z_0,w_0\) with the indicated limits.
Then take \(D=162D_0,\ z=162z_0,\ w=162w_0\).
Allow the fixed bound \(162p\) instead of p on these final
displacements, without reducing modulo p. Both units are
now 162nd powers of units, giving (9) even for irrational
angles by the order of the units modulo \(3^5\).
All calendar and size arguments allow this larger fixed bound.

Use the whole grid of columns
\[
     (j,k)\ \longleftrightarrow\ j\tau+k\sigma,\qquad
       0\le j\le m+4,\quad 0\le k\le m
\]
with unwrapped displacement \(jz+kw\). Take m large and fixed.
Use
\[
        n=\lceil1.001N\rceil,\qquad J=n+N,\qquad
                     F=f^2 .
\]
For a future-matched pair of launches let \(D_{j,k}\) be
the corresponding unwrapped label difference on this grid.
By (4), \(|f(2^{z/p})|\le p^{-1.70+o(1)}\), so §2 gives
the order-four recurrence on every row in j. By the quadratic
readout there we have
\[
                         \liminf G/N\ge \gamma-1.001h .             \tag{10}
\]
The power two on f allows n to be very close to N.

For every such pair there are 3-adic integers \(X,X',Y,Y'\)
such that
\[
       D_{j,k}=(X+(j-k)X')U^j V^k+
                    (Y+(j-k)Y')W^j Z^k .                         \tag{11}
\]
First solve the recurrence on row zero over \(\mathbb Q_3\).
The four sequences \(U^j,jU^j,W^j,jW^j\) are independent
there. For instance applying \((E-U)^2\) kills the first
two and is invertible on the span of the other two since
\(W\ne U\). If \(j\ge k\), the grid column is obtained from
\((j-k,0)\) by advancing \(kR<n\) dates and adjusting by
\(2^{kd}\). The unwrapped spatial recurrence
\(2Y_{r+e}=3Y_r+C_r\) has the same forcing for the two launches
on these intervening dates, using the matched tags and wraps
and the common accumulated base windings. Hence
\(D_{j,k}=L_0^k D_{j-k,0}\), proving (11) when \(j\ge k\).
The order-four recurrence with nonzero constant coefficient
continues it backwards on that row, since there are at least
four known entries. The system at
\((0,0),(1,0),(2,0),(0,1)\) has integral coefficients at 3
and invertible reduction modulo 3. Indeed the middle two
rows give \(X+X',X+2X'\) modulo 3, the first gives \(X+Y\),
and the last gives \(Y-Y'\). Thus its solution is 3-integral.

## 5. At most one varying symbol

Supply calendars including the preceding five dates.
We first analyze one backwards step on whole letters,
conditional on the grid words on the next n dates.
The ending date of the preceding letter is \(-1\).
For an axis of zero angle, suppose there is no wrap on
that axis on these preceding five dates and date zero,
so all its windings there agree with those of the base.
This condition omits a probability tending to zero for
each fixed m. It is not imposed on an irrational axis.
Each of the two axes has the following property.

* On the positive j-axis, at zero angle \(D_{j,0}\equiv X\bmod9\)
  for every \(j\ge1\), and at irrational angle all these
  quantities and X are zero modulo 9.
* On the positive k-axis the same holds for \(D_{0,k}\) and Y.

Here m need only exceed a fixed constant. To verify the
first assertion, for \(j\ge1\) equation (11) gives
\(D_{j,0}\equiv X+jX'\bmod 3^5\).
At zero angle, if \(v(X')=a\le1\), choose
\(0\le u\le2\) such that the pair of windings ending at
\(-(a+u)\) is \(1,2\). Such a pair exists by (2), since
there are no consecutive ones and no three consecutive
twos. The eight indices \(j=1+t3^u,\ 0\le t<8\)
give differences equal modulo \(3^{a+u}\) and distinct
modulo \(3^{a+u+2}\). Reading the common latest signed
digits leaves eight distinct differences modulo 9, impossible
at that pair of windings by EntropyLags (13). This proves
\(X'\equiv0\bmod9\). At irrational angle, if either
\(X+X'\) or \(X+2X'\) is nonzero modulo 9, use respectively
\(j=1+162t\) or \(j=2+162t\). The valuation is constant
and at most one on this progression, with constant normalized
unit modulo 9. This contradicts the irrational angle test
of EntropyLags §5 at slope zero, for sufficiently many
indices. Explicitly, the angular progression modulo 6
visits all six translates of a short subinterval in
\((2(\gamma-1)-1,\gamma-1)\), uniformly in the initial
phase. Thus a preceding pair \(1,2\) occurs with a wrap
power of two giving a forbidden unit modulo nine.
This forces both X and \(X'\) to vanish modulo 9.
Use \(Y-kY'\) instead on the other axis. All interior
entries with \(j,k\ge1\) vanish modulo 9 by (11), and
the entry at the corner is \(X+Y\).

A signed tag difference at a singleton is determined by
the label difference at the endpoint modulo 3, using the
calendar. On a pair \(1,2\) the signed two-tag difference
is determined modulo 9 in the same way. In fact its two
digits in \(\{-1,0,1\}\) are read successively modulo 3.
On either alphabet a nonzero signed difference determines
both symbols, by inspection of the three triangle symbols
or the two singleton symbols. For an irrational axis
the last two dates have identical tags for the two launches
by the vanishing result, irrespective of its windings.

Pass to a subsequence with all fixed grid and time window
laws converging, including the winding and tag data.
These limiting laws are invariant under both grid shifts
and the time shift by uniformity of I. On a letter at the
base define A to be the event that the entire two-sided
j-axis has that same letter, for zero angle on that axis.
For an irrational angle define A to be false.
Define B symmetrically on the k-axis. The assignment of
a letter to its ending date is determined by the base
windings, which agree at every fixed translate along
a zero-angle axis in the limit.

We claim
\[
       \gamma-1.001h\ \le\
       \mathbb E\!\left[\mathbf1_{A\mathbin{\triangle} B}
                                    \log_2 a\right].              \tag{12}
\]
Here and below the expectation includes only dates ending
a letter, with contribution zero at all other dates.
To see the claim, first test constancy of the positive
part of each axis through the whole finite grid, excluding
the corner. The test is false by definition at irrational
angle. Each test result is determined by the future data
and calendars, on the allowed wraps. Indeed on the first
axis the signed differences between launches are all
identical. If nonzero, both strings are constant by the
alphabet property. Otherwise the strings agree. The
same argument applies to the second axis.

Except for an error probability tending to zero as
\(p\to\infty\) then \(m\to\infty\), each constant positive
axis in this test also includes the corner in its constant
string. In the limiting stationary law a constant positive
ray agrees almost surely with the whole line. For instance
the probabilities of constancy on the positive ray and
on that ray with any fixed finite extension to the left
are equal by translation invariance and continuity of
probability. Taking all extensions proves the assertion.

On the good event, if both tests succeed then between
two candidate launches the signed differences on the
two positive axes and at the corner are identical.
Modulo 3 for a singleton or 9 for a pair this gives
\(X=Y=X+Y\), hence no variation. If neither succeeds,
both axis differences are zero and the same conclusion
holds. If exactly one succeeds, one letter on that axis
suffices to determine the whole grid over the letter.
Interior tags agree for every comparison. Even on the
exceptional event where a constant ray omits the corner,
at most one symbol on each axis suffices since the corner
difference is the sum and the interiors are determined.
Thus the error cost is bounded by binary entropy of the
error flag plus its probability times \(2\log_2 3\).
The separate wrap exceptions cost \(o(1)\) for fixed m.

Now use the entropy chain rule backwards on the N past
dates, conditioned on all their calendars and those of
the next n dates, with five extra calendar dates at the
start. These calendars cost \(o(N)\) for fixed m.
The last and first incomplete letters cost \(O_m(1)\).
At each complete letter the next n dates of grid tags
are already known. Even on columns with different windings,
two dates of tags are determined by vanishing modulo nine.
The preceding bounds therefore apply. Averaging over I
gives the stated expectation per date in the limit. More
explicitly each possible ending position contributes its
bound multiplied by the indicator that it ends a complete
letter, since the partition is known from the calendar.
Take the cycle limit and then \(m\to\infty\) in (10) to
obtain (12).

Put \(C_*=\neg A\cap\neg B,\ D_*=A\cap B\).
It follows that
\[
     \mathbb E[(\mathbf1_{C_*}+\mathbf1_{D_*})\log_2 a]
                      \le 2.001h-\gamma .                         \tag{13}
\]

## 6. Coding a mixed second difference

If both angles are irrational, (12) is impossible.
First suppose both are zero. Consider the ordinary grid
difference at each date, where \(S^u\) shifts time by u,
\[
                 K=(S^\tau-1)(S^\sigma-1)c .                      \tag{14}
\]
Its word on \(J_0=(3+o(1))N\) dates, with \(J_0\)
sufficiently large as described below, has entropy
at least \((1-o(1))\log_2 p\). To prove this, let E
shift rank by one, and take the unwrapped arrays
\[
                    Q=(E^z-1)(E^w-1)Y,\qquad
                    P_*=(E^z-1)(E^w-1)C .
\]
By (2),
\[
   Q_r=2s\,2^{r/p}(2^{z/p}-1)(2^{w/p}-1)+O(p)
                       \qquad(0\le r<p).
\]
The absolute difference of consecutive main terms is
\(\gg (s/p)p^{-o(1)}\) by (5), hence much larger than p
by (2). So \(Q_r\) is strictly monotone on the fundamental
ranks. A fixed power of two clears all denominators.
The recurrence with forcing \(P_*\) and common b now
identifies the launch from a \(J_0\)-word of \(P_*\)
and b by divisibility, taking \(3^{J_0}\gg s\) with
a sufficiently large factor and \(J_0\ge3N\).
The ordinary and unwrapped tapes agree except at an
\(o(1)\) fraction of dates. This gives the claimed entropy
by supplying the exceptional symbols and calendars. In particular
\[
       \liminf H(K_{I+[0,J_0)})/J_0\ \ge\ \gamma/3 .               \tag{15}
\]

In the limiting grid law let \(\mathcal I\) be the
sigma-field of events invariant under both grid shifts.
Put \(u=\mathbb P(A\mid\mathcal I)\) and
\(v=\mathbb P(B\mid\mathcal I)\). The common winding
and letter type are invariant. Since A is invariant
along the first axis and B along the second,
\[
       \mathbb P(D_*\mid\mathcal I)=uv,\qquad
       \mathbb P(C_*\mid\mathcal I)=(1-u)(1-v).                    \tag{16}
\]
Indeed averaging \(\mathbf1_A\mathbf1_B\) over square
grids factors into the product of the two line averages.
The latter converge in mean square to u and v by the
mean ergodic theorem, since each average retains invariance
in the other direction. Integrating against any bounded
invariant function proves (16).

Write \(\mathcal B(t)=-t\log_2 t-(1-t)\log_2(1-t)\)
with the usual zero convention. We have the upper bound
\[
 \limsup H(K_{I+[0,J_0)})/J_0
   \le\mathbb E\!\left[\mathcal B(u)+\mathcal B(v)
                            +3(1-u)(1-v)\log_2 a\right].           \tag{17}
\]
We give the coding details because the coefficient three
and the entropy cost of the two flags are important.

* Grid-invariant information of any **fixed finite alphabet**
  that is measurable in the limiting arrays costs an arbitrarily
  small rate on the actual cycles. Approximate the information
  by a function of a fixed finite window with arbitrarily
  small error probability in the limit. Such approximations
  exist by the generating cylinder algebra. The resulting
  function agrees with its translate by \(\tau+\sigma=R\)
  except at an arbitrarily small probability in the cycle
  limit, by the invariance and convergence of the fixed grid
  laws. Supply its first R symbols and then the rare changes.
  Since \(R=o(N)\), the cost per date is bounded in the limit
  by binary entropy of the error probability plus that
  probability times the log alphabet size. All finite
  approximations here are chosen before the cycle limit.
* In particular supply a fixed fine quantization of \(u,v\),
  the indicators of their being positive, and the following
  invariant symbol when \(uv>0\). In this case almost surely
  at least one constant row and at least one constant column
  occur in the infinite grid. For example the event of no
  constant row is invariant and has conditional row probability
  zero there. Every such row meets every such column, so all
  their letters have a common value. This value is invariant.
  On \(uv=0\) use a dummy symbol. If \(u=0\) there are
  almost surely no A positions anywhere on the grid, and
  similarly for v and B.
* Supply the two flags A,B on the base time word, approximated
  by fixed finite windows. Conditional on the supplied
  quantization, the rate is at most the expectation of
  \(\mathcal B(u)+\mathcal B(v)\) to an arbitrarily small error.
  Indeed drop conditioning to just the quantized symbol
  at the same time and use the chain rule, convergence
  of the finite-window laws and continuity of finite-alphabet
  entropy. Then refine the quantization, using uniform
  continuity of \(\mathcal B\). A on the other three
  corners of (14) follows from its invariance along the
  first axis and a time translation by R. The same holds
  for B on interchanging the axes. Errors of the approximations
  can be supplied at vanishing rate by the same error bound.
* Supply the ordinary letters at \(C_*\) positions on the
  three time words launched at \(I,I+\tau,I+\sigma\).
  The fourth word starts only R dates from the first.
  Thus the cost is at most \(3\mathbb E[\mathbf1_{C_*}\log_2 a]\)
  per date to arbitrarily small errors, using stationarity
  and \(O(R+1)\) extra dates. The masks of these positions
  are known by the previous step. Where \(uv>0\), the other
  letters are the invariant common value. Where \(v=0\),
  the A rows cancel out of (14), leaving only \(C_*\)
  positions. Where \(u=0\), use the corresponding column
  cancellation. These are exact identities almost surely
  in the limiting grid. With the fixed finite approximations
  they hold on the cycles except at arbitrarily small
  error probability in the limit. Pay for any erroneous
  output letters by the error bound. The calendars and
  incomplete end letters have negligible cost.

This proves (17), using (16).

If just one angle is zero, say for \(\tau\), instead use
\(K=(S^\tau-1)c\). The proof of (15) is unchanged using
only z. The flag B is always false, A is invariant along
\(\tau\), and the calendar is the same along that axis in
the limit. Put u equal to the probability of A conditional
on the letter type, and \(v=0\). Use just the base flag
and two words of the letters where A fails. This gives
(16) in expectation conditional on the letter type, and
(17) with coefficient two, so also with three. No
grid-invariant information needs to be supplied in
this case. The same proof applies to the other axis.


## 7. The numerical contradiction

For \(\ell=\log_2 a\), \(a=2,3\), put \(C=(1-u)(1-v)\),
\(D'=uv\). The following elementary inequality holds on
the whole unit square.
\[
   \mathcal B(u)+\mathcal B(v)+3C\ell
       \ \le\ 6(C+D')\ell+
          \begin{cases}0.290 & (a=2),\\0.075 & (a=3).\end{cases}   \tag{18}
\]
Here is a rational certificate. Interchange u,v to arrange
\(u\le v\), and put \(x=u,\ y=1-v\). Thus \(x+y\le1\).
For integer i use the cross entropy bound
\[
       \mathcal B(t)\le it+\log_2(1+2^{-i})\le it+L_i,\qquad
       (1000L_i)_{i=0}^8=(1000,585,322,170,88,45,23,12,6).
\]
The latter inequalities follow by taking thousandth powers.
Use \(g=1\) or \(1.584\) as a lower bound on \(\ell\).
For each line of the table, use the indicated bounds for
x and y respectively. The expression to bound from above is
then at most
\[
           ix+jy+L_i+L_j-g(6x+3y-9xy).
\]
Check its four corners on \(0\le x\le1-y_0,\ y_0\le y\le y_1\).
It is affine in each variable separately.

| a | \(y_0\) | \(y_1\) | i | j | Maximum |
|---|---:|---:|---:|---:|---:|
| 2 | 0 | .22 | 4 | 3 | .258 |
| 2 | .22 | .35 | 3 | 2 | .272 |
| 2 | .35 | .55 | 2 | 0 | .2895 |
| 2 | .55 | .90 | 1 | 0 | .280 |
| 2 | .90 | 1 | 4 | 0 | −1.002 |
| 3 | 0 | .08 | 8 | 5 | .07084 |
| 3 | .08 | .35 | 5 | 3 | .07484 |
| 3 | .35 | .85 | 1 | 0 | −.0782 |
| 3 | .85 | 1 | 3 | 0 | −2.02716 |

By (13), (15)–(18) we must have
\[
        \gamma/3
        \le 6(2.001h-\gamma)+0.290(2\gamma-3)
                                   +0.075(2-\gamma)<0.511 .
\]
But \(\gamma/3>0.528\). This excludes the last 3-adic
case and proves the forward implication at length N.

## 8. Other word lengths and native valuations

The winding and one endpoint tag convert either tape to
the other, by \(a_i=b_i+c_{i+1}-c_i\). Thus at length N
changing tapes affects the conditional entropy by
\(O(\log(N+1))\). For either tape, if the conditional
entropy at length \(1\le n\le N\) is \(o(n)\), then by
covering the N-word by \(\lceil N/n\rceil\) possibly
overlapping n-words the conditional entropy at N is
\(o(N)\). We have proved \(l_*=\|l\|_p=o(N)\).
By symmetry use the positive lag \(l_*\).

For either tape the single-word entropy at the length
\(J_0\) of §6 is at least \(\log_2 p-O(\log N)\) by
base-column divisibility and the winding and endpoint
conversion. The increments of single-word entropy at all
lengths up to \(l_*+n\) are bounded below by a positive
constant. Indeed \(l_*+n\le N+o(N)\), so the entropy at
that length is at most \(hN+o(N)\) from §1, and the
average subsequent increment out to \(J_0\) is bounded
away from zero. Use nonincreasing increments. Given
the base n-word, the shifted n-word therefore costs
at least a fixed positive constant times \(\min(l_*,n)\).
For \(l_*\ge n\) supply even the intervening symbols for
free to get this lower bound. Hence \(l_*=o(n)\).
The converse costs at most the extra \(l_*\) symbols
of a bounded alphabet. This proves (1).

The proof is ineffective. It neither shows that any lag
of size comparable to N must have sublinear conditional
entropy, nor rules out all fourfold cycles or escape.


## Finite verification

[MovingLags.lean](MovingLags.lean) checks the four-position
invertibility, the row substitution identity, the five-trit
suppression on an axis (using the full common-calendar
triangle obstruction), the corner congruence, (18) for **all**
\(u,v\in[0,1]\) using Gibbs' inequality and the rational
corner certificate, and the final numerical margins.
The row substitution is checked as a rational identity.
The limiting, number-theoretic, grid and entropy arguments
are written proofs. Lean 4.36.0 with Mathlib and warnings
as errors reports only standard logical axioms on the
printed results.

[test_moving_lags.py](test_moving_lags.py) checks the
36 corners and 245 admissible letter comparisons, 648
axis tests, 81 invertible images and 181,755 mixed difference
readouts on finite grids. Run in this directory with the
current directory on LEAN_PATH.

~~~sh
lean -DwarningAsError=true -o PolynomialPackets.olean PolynomialPackets.lean
lean -DwarningAsError=true -o EntropyLags.olean EntropyLags.lean
lean -DwarningAsError=true -o HalfEntropy.olean HalfEntropy.lean
lean -DwarningAsError=true MovingLags.lean
python -OB test_moving_lags.py
~~~
